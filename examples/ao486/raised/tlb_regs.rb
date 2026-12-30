# frozen_string_literal: true

# /*
#  * Copyright (c) 2014, Aleksander Osman
#  * All rights reserved.
#  *
#  * Redistribution and use in source and binary forms, with or without
#  * modification, are permitted provided that the following conditions are met:
#  *
#  * * Redistributions of source code must retain the above copyright notice, this
#  *   list of conditions and the following disclaimer.
#  *
#  * * Redistributions in binary form must reproduce the above copyright notice,
#  *   this list of conditions and the following disclaimer in the documentation
#  *   and/or other materials provided with the distribution.
#  *
#  * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
#  * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
#  * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
#  * DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
#  * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
#  * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
#  * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
#  * CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
#  * OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
#  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#  */

# ao486/memory/tlb_regs.v:29 (fixed configuration)
class TlbRegs < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "tlb_regs"
  end

  TLB0_MASK = 0x808b
  TLB0_VALUE = 0x808b
  TLB1_MASK = 0x808b
  TLB1_VALUE = 139
  TLB2_MASK = 0x1008b
  TLB2_VALUE = 0x1000b
  TLB3_MASK = 0x1008b
  TLB3_VALUE = 11
  TLB4_MASK = 0x2010b
  TLB4_VALUE = 0x20103
  TLB5_MASK = 0x2010b
  TLB5_VALUE = 0x103
  TLB6_MASK = 0x4010b
  TLB6_VALUE = 0x40003
  TLB7_MASK = 0x4010b
  TLB7_VALUE = 3
  TLB8_MASK = 0x80213
  TLB8_VALUE = 0x80211
  TLB9_MASK = 0x80213
  TLB9_VALUE = 0x211
  TLB10_MASK = 0x100213
  TLB10_VALUE = 0x100011
  TLB11_MASK = 0x100213
  TLB11_VALUE = 17
  TLB12_MASK = 0x200413
  TLB12_VALUE = 0x200401
  TLB13_MASK = 0x200413
  TLB13_VALUE = 0x401
  TLB14_MASK = 0x400413
  TLB14_VALUE = 0x400001
  TLB15_MASK = 0x400413
  TLB15_VALUE = 1
  TLB16_MASK = 0x800825
  TLB16_VALUE = 0x800824
  TLB17_MASK = 0x800825
  TLB17_VALUE = 0x824
  TLB18_MASK = 0x1000825
  TLB18_VALUE = 0x1000024
  TLB19_MASK = 0x1000825
  TLB19_VALUE = 36
  TLB20_MASK = 0x2001025
  TLB20_VALUE = 0x2001004
  TLB21_MASK = 0x2001025
  TLB21_VALUE = 0x1004
  TLB22_MASK = 0x4001025
  TLB22_VALUE = 0x4000004
  TLB23_MASK = 0x4001025
  TLB23_VALUE = 4
  TLB24_MASK = 0x8002045
  TLB24_VALUE = 0x8002040
  TLB25_MASK = 0x8002045
  TLB25_VALUE = 0x2040
  TLB26_MASK = 0x10002045
  TLB26_VALUE = 0x10000040
  TLB27_MASK = 0x10002045
  TLB27_VALUE = 64
  TLB28_MASK = 0x20004045
  TLB28_VALUE = 0x20004000
  TLB29_MASK = 0x20004045
  TLB29_VALUE = 0x4000
  TLB30_MASK = 0x40004045
  TLB30_VALUE = 0x40000000
  TLB31_MASK = 0x40004045
  TLB31_VALUE = 0

  input :clk
  input :rst_n
  input :tlbflushsingle_do
  input :tlbflushsingle_address, width: 32
  input :tlbflushall_do
  input :rw
  input :tlbregs_write_do
  input :tlbregs_write_linear, width: 32
  input :tlbregs_write_physical, width: 32
  input :tlbregs_write_pwt
  input :tlbregs_write_pcd
  input :tlbregs_write_combined_rw
  input :tlbregs_write_combined_su
  input :translate_do
  input :translate_linear, width: 32
  output :translate_valid
  output :translate_physical, width: 32
  output :translate_pwt
  output :translate_pcd
  output :translate_combined_rw
  output :translate_combined_su

  wire :plru, width: 31
  wire :tlb0, width: 46
  wire :tlb1, width: 46
  wire :tlb2, width: 46
  wire :tlb3, width: 46
  wire :tlb4, width: 46
  wire :tlb5, width: 46
  wire :tlb6, width: 46
  wire :tlb7, width: 46
  wire :tlb8, width: 46
  wire :tlb9, width: 46
  wire :tlb10, width: 46
  wire :tlb11, width: 46
  wire :tlb12, width: 46
  wire :tlb13, width: 46
  wire :tlb14, width: 46
  wire :tlb15, width: 46
  wire :tlb16, width: 46
  wire :tlb17, width: 46
  wire :tlb18, width: 46
  wire :tlb19, width: 46
  wire :tlb20, width: 46
  wire :tlb21, width: 46
  wire :tlb22, width: 46
  wire :tlb23, width: 46
  wire :tlb24, width: 46
  wire :tlb25, width: 46
  wire :tlb26, width: 46
  wire :tlb27, width: 46
  wire :tlb28, width: 46
  wire :tlb29, width: 46
  wire :tlb30, width: 46
  wire :tlb31, width: 46
  wire :tlb0_sel
  wire :tlb1_sel
  wire :tlb2_sel
  wire :tlb3_sel
  wire :tlb4_sel
  wire :tlb5_sel
  wire :tlb6_sel
  wire :tlb7_sel
  wire :tlb8_sel
  wire :tlb9_sel
  wire :tlb10_sel
  wire :tlb11_sel
  wire :tlb12_sel
  wire :tlb13_sel
  wire :tlb14_sel
  wire :tlb15_sel
  wire :tlb16_sel
  wire :tlb17_sel
  wire :tlb18_sel
  wire :tlb19_sel
  wire :tlb20_sel
  wire :tlb21_sel
  wire :tlb22_sel
  wire :tlb23_sel
  wire :tlb24_sel
  wire :tlb25_sel
  wire :tlb26_sel
  wire :tlb27_sel
  wire :tlb28_sel
  wire :tlb29_sel
  wire :tlb30_sel
  wire :tlb31_sel
  wire :tlb0_ena
  wire :tlb1_ena
  wire :tlb2_ena
  wire :tlb3_ena
  wire :tlb4_ena
  wire :tlb5_ena
  wire :tlb6_ena
  wire :tlb7_ena
  wire :tlb8_ena
  wire :tlb9_ena
  wire :tlb10_ena
  wire :tlb11_ena
  wire :tlb12_ena
  wire :tlb13_ena
  wire :tlb14_ena
  wire :tlb15_ena
  wire :tlb16_ena
  wire :tlb17_ena
  wire :tlb18_ena
  wire :tlb19_ena
  wire :tlb20_ena
  wire :tlb21_ena
  wire :tlb22_ena
  wire :tlb23_ena
  wire :tlb24_ena
  wire :tlb25_ena
  wire :tlb26_ena
  wire :tlb27_ena
  wire :tlb28_ena
  wire :tlb29_ena
  wire :tlb30_ena
  wire :tlb31_ena
  wire :full
  wire :tlb0_write
  wire :tlb1_write
  wire :tlb2_write
  wire :tlb3_write
  wire :tlb4_write
  wire :tlb5_write
  wire :tlb6_write
  wire :tlb7_write
  wire :tlb8_write
  wire :tlb9_write
  wire :tlb10_write
  wire :tlb11_write
  wire :tlb12_write
  wire :tlb13_write
  wire :tlb14_write
  wire :tlb15_write
  wire :tlb16_write
  wire :tlb17_write
  wire :tlb18_write
  wire :tlb19_write
  wire :tlb20_write
  wire :tlb21_write
  wire :tlb22_write
  wire :tlb23_write
  wire :tlb24_write
  wire :tlb25_write
  wire :tlb26_write
  wire :tlb27_write
  wire :tlb28_write
  wire :tlb29_write
  wire :tlb30_write
  wire :tlb31_write
  wire :tlb0_tlbflush
  wire :tlb1_tlbflush
  wire :tlb2_tlbflush
  wire :tlb3_tlbflush
  wire :tlb4_tlbflush
  wire :tlb5_tlbflush
  wire :tlb6_tlbflush
  wire :tlb7_tlbflush
  wire :tlb8_tlbflush
  wire :tlb9_tlbflush
  wire :tlb10_tlbflush
  wire :tlb11_tlbflush
  wire :tlb12_tlbflush
  wire :tlb13_tlbflush
  wire :tlb14_tlbflush
  wire :tlb15_tlbflush
  wire :tlb16_tlbflush
  wire :tlb17_tlbflush
  wire :tlb18_tlbflush
  wire :tlb19_tlbflush
  wire :tlb20_tlbflush
  wire :tlb21_tlbflush
  wire :tlb22_tlbflush
  wire :tlb23_tlbflush
  wire :tlb24_tlbflush
  wire :tlb25_tlbflush
  wire :tlb26_tlbflush
  wire :tlb27_tlbflush
  wire :tlb28_tlbflush
  wire :tlb29_tlbflush
  wire :tlb30_tlbflush
  wire :tlb31_tlbflush
  wire :selected, width: 46
  wire :write_data, width: 46
  wire :translate_valid_but_not_dirty
  wire :_unused_ok

  sequential clock: :clk do
    _plru_1 = mux((tlb31_write | tlb31_sel), ((plru & lit(0x3fffbfba, width: 31)) | lit(TLB31_VALUE, width: 31)), plru)
    _plru_2 = mux((tlb30_write | tlb30_sel), ((plru & lit(0x3fffbfba, width: 31)) | lit(TLB30_VALUE, width: 31)), _plru_1)
    _plru_3 = mux((tlb29_write | tlb29_sel), ((plru & lit(0x5fffbfba, width: 31)) | lit(TLB29_VALUE, width: 31)), _plru_2)
    _plru_4 = mux((tlb28_write | tlb28_sel), ((plru & lit(0x5fffbfba, width: 31)) | lit(TLB28_VALUE, width: 31)), _plru_3)
    _plru_5 = mux((tlb27_write | tlb27_sel), ((plru & lit(0x6fffdfba, width: 31)) | lit(TLB27_VALUE, width: 31)), _plru_4)
    _plru_6 = mux((tlb26_write | tlb26_sel), ((plru & lit(0x6fffdfba, width: 31)) | lit(TLB26_VALUE, width: 31)), _plru_5)
    _plru_7 = mux((tlb25_write | tlb25_sel), ((plru & lit(0x77ffdfba, width: 31)) | lit(TLB25_VALUE, width: 31)), _plru_6)
    _plru_8 = mux((tlb24_write | tlb24_sel), ((plru & lit(0x77ffdfba, width: 31)) | lit(TLB24_VALUE, width: 31)), _plru_7)
    _plru_9 = mux((tlb23_write | tlb23_sel), ((plru & lit(0x7bffefda, width: 31)) | lit(TLB23_VALUE, width: 31)), _plru_8)
    _plru_10 = mux((tlb22_write | tlb22_sel), ((plru & lit(0x7bffefda, width: 31)) | lit(TLB22_VALUE, width: 31)), _plru_9)
    _plru_11 = mux((tlb21_write | tlb21_sel), ((plru & lit(0x7dffefda, width: 31)) | lit(TLB21_VALUE, width: 31)), _plru_10)
    _plru_12 = mux((tlb20_write | tlb20_sel), ((plru & lit(0x7dffefda, width: 31)) | lit(TLB20_VALUE, width: 31)), _plru_11)
    _plru_13 = mux((tlb19_write | tlb19_sel), ((plru & lit(0x7efff7da, width: 31)) | lit(TLB19_VALUE, width: 31)), _plru_12)
    _plru_14 = mux((tlb18_write | tlb18_sel), ((plru & lit(0x7efff7da, width: 31)) | lit(TLB18_VALUE, width: 31)), _plru_13)
    _plru_15 = mux((tlb17_write | tlb17_sel), ((plru & lit(0x7f7ff7da, width: 31)) | lit(TLB17_VALUE, width: 31)), _plru_14)
    _plru_16 = mux((tlb16_write | tlb16_sel), ((plru & lit(0x7f7ff7da, width: 31)) | lit(TLB16_VALUE, width: 31)), _plru_15)
    _plru_17 = mux((tlb15_write | tlb15_sel), ((plru & lit(0x7fbffbec, width: 31)) | lit(TLB15_VALUE, width: 31)), _plru_16)
    _plru_18 = mux((tlb14_write | tlb14_sel), ((plru & lit(0x7fbffbec, width: 31)) | lit(TLB14_VALUE, width: 31)), _plru_17)
    _plru_19 = mux((tlb13_write | tlb13_sel), ((plru & lit(0x7fdffbec, width: 31)) | lit(TLB13_VALUE, width: 31)), _plru_18)
    _plru_20 = mux((tlb12_write | tlb12_sel), ((plru & lit(0x7fdffbec, width: 31)) | lit(TLB12_VALUE, width: 31)), _plru_19)
    _plru_21 = mux((tlb11_write | tlb11_sel), ((plru & lit(0x7feffdec, width: 31)) | lit(TLB11_VALUE, width: 31)), _plru_20)
    _plru_22 = mux((tlb10_write | tlb10_sel), ((plru & lit(0x7feffdec, width: 31)) | lit(TLB10_VALUE, width: 31)), _plru_21)
    _plru_23 = mux((tlb9_write | tlb9_sel), ((plru & lit(0x7ff7fdec, width: 31)) | lit(TLB9_VALUE, width: 31)), _plru_22)
    _plru_24 = mux((tlb8_write | tlb8_sel), ((plru & lit(0x7ff7fdec, width: 31)) | lit(TLB8_VALUE, width: 31)), _plru_23)
    _plru_25 = mux((tlb7_write | tlb7_sel), ((plru & lit(0x7ffbfef4, width: 31)) | lit(TLB7_VALUE, width: 31)), _plru_24)
    _plru_26 = mux((tlb6_write | tlb6_sel), ((plru & lit(0x7ffbfef4, width: 31)) | lit(TLB6_VALUE, width: 31)), _plru_25)
    _plru_27 = mux((tlb5_write | tlb5_sel), ((plru & lit(0x7ffdfef4, width: 31)) | lit(TLB5_VALUE, width: 31)), _plru_26)
    _plru_28 = mux((tlb4_write | tlb4_sel), ((plru & lit(0x7ffdfef4, width: 31)) | lit(TLB4_VALUE, width: 31)), _plru_27)
    _plru_29 = mux((tlb3_write | tlb3_sel), ((plru & lit(0x7ffeff74, width: 31)) | lit(TLB3_VALUE, width: 31)), _plru_28)
    _plru_30 = mux((tlb2_write | tlb2_sel), ((plru & lit(0x7ffeff74, width: 31)) | lit(TLB2_VALUE, width: 31)), _plru_29)
    _plru_31 = mux((tlb1_write | tlb1_sel), ((plru & lit(0x7fff7f74, width: 31)) | lit(TLB1_VALUE, width: 31)), _plru_30)
    _plru_32 = mux((tlb0_write | tlb0_sel), ((plru & lit(0x7fff7f74, width: 31)) | lit(TLB0_VALUE, width: 31)), _plru_31)
    plru <= mux((rst_n == lit(0, width: 1)), lit(0, width: 31), mux(tlbflushall_do, lit(0, width: 31), _plru_32))
  end

  sequential clock: :clk do
    tlb0 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb0_tlbflush), lit(0, width: 46), mux(tlb0_write, write_data, tlb0)))
  end

  sequential clock: :clk do
    tlb1 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb1_tlbflush), lit(0, width: 46), mux(tlb1_write, write_data, tlb1)))
  end

  sequential clock: :clk do
    tlb2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb2_tlbflush), lit(0, width: 46), mux(tlb2_write, write_data, tlb2)))
  end

  sequential clock: :clk do
    tlb3 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb3_tlbflush), lit(0, width: 46), mux(tlb3_write, write_data, tlb3)))
  end

  sequential clock: :clk do
    tlb4 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb4_tlbflush), lit(0, width: 46), mux(tlb4_write, write_data, tlb4)))
  end

  sequential clock: :clk do
    tlb5 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb5_tlbflush), lit(0, width: 46), mux(tlb5_write, write_data, tlb5)))
  end

  sequential clock: :clk do
    tlb6 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb6_tlbflush), lit(0, width: 46), mux(tlb6_write, write_data, tlb6)))
  end

  sequential clock: :clk do
    tlb7 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb7_tlbflush), lit(0, width: 46), mux(tlb7_write, write_data, tlb7)))
  end

  sequential clock: :clk do
    tlb8 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb8_tlbflush), lit(0, width: 46), mux(tlb8_write, write_data, tlb8)))
  end

  sequential clock: :clk do
    tlb9 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb9_tlbflush), lit(0, width: 46), mux(tlb9_write, write_data, tlb9)))
  end

  sequential clock: :clk do
    tlb10 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb10_tlbflush), lit(0, width: 46), mux(tlb10_write, write_data, tlb10)))
  end

  sequential clock: :clk do
    tlb11 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb11_tlbflush), lit(0, width: 46), mux(tlb11_write, write_data, tlb11)))
  end

  sequential clock: :clk do
    tlb12 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb12_tlbflush), lit(0, width: 46), mux(tlb12_write, write_data, tlb12)))
  end

  sequential clock: :clk do
    tlb13 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb13_tlbflush), lit(0, width: 46), mux(tlb13_write, write_data, tlb13)))
  end

  sequential clock: :clk do
    tlb14 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb14_tlbflush), lit(0, width: 46), mux(tlb14_write, write_data, tlb14)))
  end

  sequential clock: :clk do
    tlb15 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb15_tlbflush), lit(0, width: 46), mux(tlb15_write, write_data, tlb15)))
  end

  sequential clock: :clk do
    tlb16 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb16_tlbflush), lit(0, width: 46), mux(tlb16_write, write_data, tlb16)))
  end

  sequential clock: :clk do
    tlb17 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb17_tlbflush), lit(0, width: 46), mux(tlb17_write, write_data, tlb17)))
  end

  sequential clock: :clk do
    tlb18 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb18_tlbflush), lit(0, width: 46), mux(tlb18_write, write_data, tlb18)))
  end

  sequential clock: :clk do
    tlb19 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb19_tlbflush), lit(0, width: 46), mux(tlb19_write, write_data, tlb19)))
  end

  sequential clock: :clk do
    tlb20 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb20_tlbflush), lit(0, width: 46), mux(tlb20_write, write_data, tlb20)))
  end

  sequential clock: :clk do
    tlb21 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb21_tlbflush), lit(0, width: 46), mux(tlb21_write, write_data, tlb21)))
  end

  sequential clock: :clk do
    tlb22 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb22_tlbflush), lit(0, width: 46), mux(tlb22_write, write_data, tlb22)))
  end

  sequential clock: :clk do
    tlb23 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb23_tlbflush), lit(0, width: 46), mux(tlb23_write, write_data, tlb23)))
  end

  sequential clock: :clk do
    tlb24 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb24_tlbflush), lit(0, width: 46), mux(tlb24_write, write_data, tlb24)))
  end

  sequential clock: :clk do
    tlb25 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb25_tlbflush), lit(0, width: 46), mux(tlb25_write, write_data, tlb25)))
  end

  sequential clock: :clk do
    tlb26 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb26_tlbflush), lit(0, width: 46), mux(tlb26_write, write_data, tlb26)))
  end

  sequential clock: :clk do
    tlb27 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb27_tlbflush), lit(0, width: 46), mux(tlb27_write, write_data, tlb27)))
  end

  sequential clock: :clk do
    tlb28 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb28_tlbflush), lit(0, width: 46), mux(tlb28_write, write_data, tlb28)))
  end

  sequential clock: :clk do
    tlb29 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb29_tlbflush), lit(0, width: 46), mux(tlb29_write, write_data, tlb29)))
  end

  sequential clock: :clk do
    tlb30 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb30_tlbflush), lit(0, width: 46), mux(tlb30_write, write_data, tlb30)))
  end

  sequential clock: :clk do
    tlb31 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 46), mux((tlbflushall_do | tlb31_tlbflush), lit(0, width: 46), mux(tlb31_write, write_data, tlb31)))
  end

  behavior do
    translate_valid_but_not_dirty <= ((selected[42] & rw) & (~selected[45]))
    translate_valid <= (selected[42] & ((~rw) | selected[45]))
    translate_physical <= mux(translate_valid, cat(selected[39..20], translate_linear[11..0]), translate_linear)
    translate_pwt <= selected[40]
    translate_pcd <= selected[41]
    translate_combined_rw <= selected[43]
    translate_combined_su <= selected[44]
    tlb0_sel <= ((translate_do & (translate_linear[31..12] == tlb0[19..0])) & tlb0[42])
    tlb1_sel <= ((translate_do & (translate_linear[31..12] == tlb1[19..0])) & tlb1[42])
    tlb2_sel <= ((translate_do & (translate_linear[31..12] == tlb2[19..0])) & tlb2[42])
    tlb3_sel <= ((translate_do & (translate_linear[31..12] == tlb3[19..0])) & tlb3[42])
    tlb4_sel <= ((translate_do & (translate_linear[31..12] == tlb4[19..0])) & tlb4[42])
    tlb5_sel <= ((translate_do & (translate_linear[31..12] == tlb5[19..0])) & tlb5[42])
    tlb6_sel <= ((translate_do & (translate_linear[31..12] == tlb6[19..0])) & tlb6[42])
    tlb7_sel <= ((translate_do & (translate_linear[31..12] == tlb7[19..0])) & tlb7[42])
    tlb8_sel <= ((translate_do & (translate_linear[31..12] == tlb8[19..0])) & tlb8[42])
    tlb9_sel <= ((translate_do & (translate_linear[31..12] == tlb9[19..0])) & tlb9[42])
    tlb10_sel <= ((translate_do & (translate_linear[31..12] == tlb10[19..0])) & tlb10[42])
    tlb11_sel <= ((translate_do & (translate_linear[31..12] == tlb11[19..0])) & tlb11[42])
    tlb12_sel <= ((translate_do & (translate_linear[31..12] == tlb12[19..0])) & tlb12[42])
    tlb13_sel <= ((translate_do & (translate_linear[31..12] == tlb13[19..0])) & tlb13[42])
    tlb14_sel <= ((translate_do & (translate_linear[31..12] == tlb14[19..0])) & tlb14[42])
    tlb15_sel <= ((translate_do & (translate_linear[31..12] == tlb15[19..0])) & tlb15[42])
    tlb16_sel <= ((translate_do & (translate_linear[31..12] == tlb16[19..0])) & tlb16[42])
    tlb17_sel <= ((translate_do & (translate_linear[31..12] == tlb17[19..0])) & tlb17[42])
    tlb18_sel <= ((translate_do & (translate_linear[31..12] == tlb18[19..0])) & tlb18[42])
    tlb19_sel <= ((translate_do & (translate_linear[31..12] == tlb19[19..0])) & tlb19[42])
    tlb20_sel <= ((translate_do & (translate_linear[31..12] == tlb20[19..0])) & tlb20[42])
    tlb21_sel <= ((translate_do & (translate_linear[31..12] == tlb21[19..0])) & tlb21[42])
    tlb22_sel <= ((translate_do & (translate_linear[31..12] == tlb22[19..0])) & tlb22[42])
    tlb23_sel <= ((translate_do & (translate_linear[31..12] == tlb23[19..0])) & tlb23[42])
    tlb24_sel <= ((translate_do & (translate_linear[31..12] == tlb24[19..0])) & tlb24[42])
    tlb25_sel <= ((translate_do & (translate_linear[31..12] == tlb25[19..0])) & tlb25[42])
    tlb26_sel <= ((translate_do & (translate_linear[31..12] == tlb26[19..0])) & tlb26[42])
    tlb27_sel <= ((translate_do & (translate_linear[31..12] == tlb27[19..0])) & tlb27[42])
    tlb28_sel <= ((translate_do & (translate_linear[31..12] == tlb28[19..0])) & tlb28[42])
    tlb29_sel <= ((translate_do & (translate_linear[31..12] == tlb29[19..0])) & tlb29[42])
    tlb30_sel <= ((translate_do & (translate_linear[31..12] == tlb30[19..0])) & tlb30[42])
    tlb31_sel <= ((translate_do & (translate_linear[31..12] == tlb31[19..0])) & tlb31[42])
    _selected_33 = mux(tlb28_sel, tlb28, mux(tlb29_sel, tlb29, mux(tlb30_sel, tlb30, mux(tlb31_sel, tlb31, lit(0, width: 46)))))
    _selected_34 = mux(tlb24_sel, tlb24, mux(tlb25_sel, tlb25, mux(tlb26_sel, tlb26, mux(tlb27_sel, tlb27, _selected_33))))
    _selected_35 = mux(tlb20_sel, tlb20, mux(tlb21_sel, tlb21, mux(tlb22_sel, tlb22, mux(tlb23_sel, tlb23, _selected_34))))
    _selected_36 = mux(tlb16_sel, tlb16, mux(tlb17_sel, tlb17, mux(tlb18_sel, tlb18, mux(tlb19_sel, tlb19, _selected_35))))
    _selected_37 = mux(tlb12_sel, tlb12, mux(tlb13_sel, tlb13, mux(tlb14_sel, tlb14, mux(tlb15_sel, tlb15, _selected_36))))
    _selected_38 = mux(tlb8_sel, tlb8, mux(tlb9_sel, tlb9, mux(tlb10_sel, tlb10, mux(tlb11_sel, tlb11, _selected_37))))
    _selected_39 = mux(tlb4_sel, tlb4, mux(tlb5_sel, tlb5, mux(tlb6_sel, tlb6, mux(tlb7_sel, tlb7, _selected_38))))
    selected <= mux(tlb0_sel, tlb0, mux(tlb1_sel, tlb1, mux(tlb2_sel, tlb2, mux(tlb3_sel, tlb3, _selected_39))))
    tlb0_ena <= lit(1, width: 1)
    tlb1_ena <= (tlb0_ena & tlb0[42])
    tlb2_ena <= (tlb1_ena & tlb1[42])
    tlb3_ena <= (tlb2_ena & tlb2[42])
    tlb4_ena <= (tlb3_ena & tlb3[42])
    tlb5_ena <= (tlb4_ena & tlb4[42])
    tlb6_ena <= (tlb5_ena & tlb5[42])
    tlb7_ena <= (tlb6_ena & tlb6[42])
    tlb8_ena <= (tlb7_ena & tlb7[42])
    tlb9_ena <= (tlb8_ena & tlb8[42])
    tlb10_ena <= (tlb9_ena & tlb9[42])
    tlb11_ena <= (tlb10_ena & tlb10[42])
    tlb12_ena <= (tlb11_ena & tlb11[42])
    tlb13_ena <= (tlb12_ena & tlb12[42])
    tlb14_ena <= (tlb13_ena & tlb13[42])
    tlb15_ena <= (tlb14_ena & tlb14[42])
    tlb16_ena <= (tlb15_ena & tlb15[42])
    tlb17_ena <= (tlb16_ena & tlb16[42])
    tlb18_ena <= (tlb17_ena & tlb17[42])
    tlb19_ena <= (tlb18_ena & tlb18[42])
    tlb20_ena <= (tlb19_ena & tlb19[42])
    tlb21_ena <= (tlb20_ena & tlb20[42])
    tlb22_ena <= (tlb21_ena & tlb21[42])
    tlb23_ena <= (tlb22_ena & tlb22[42])
    tlb24_ena <= (tlb23_ena & tlb23[42])
    tlb25_ena <= (tlb24_ena & tlb24[42])
    tlb26_ena <= (tlb25_ena & tlb25[42])
    tlb27_ena <= (tlb26_ena & tlb26[42])
    tlb28_ena <= (tlb27_ena & tlb27[42])
    tlb29_ena <= (tlb28_ena & tlb28[42])
    tlb30_ena <= (tlb29_ena & tlb29[42])
    tlb31_ena <= (tlb30_ena & tlb30[42])
    full <= (tlb31_ena & tlb31[42])
    _tlb0_write_40 = (((~tlb0[42]) & tlb0_ena) | (((((full & (~plru[0])) & (~plru[1])) & (~plru[3])) & (~plru[7])) & (~plru[15])))
    tlb0_write <= (tlbregs_write_do & _tlb0_write_40)
    _tlb1_write_41 = (((~tlb1[42]) & tlb1_ena) | (((((full & (~plru[0])) & (~plru[1])) & (~plru[3])) & (~plru[7])) & plru[15]))
    tlb1_write <= (tlbregs_write_do & _tlb1_write_41)
    _tlb2_write_42 = (((~tlb2[42]) & tlb2_ena) | (((((full & (~plru[0])) & (~plru[1])) & (~plru[3])) & plru[7]) & (~plru[16])))
    tlb2_write <= (tlbregs_write_do & _tlb2_write_42)
    _tlb3_write_43 = (((~tlb3[42]) & tlb3_ena) | (((((full & (~plru[0])) & (~plru[1])) & (~plru[3])) & plru[7]) & plru[16]))
    tlb3_write <= (tlbregs_write_do & _tlb3_write_43)
    _tlb4_write_44 = (((~tlb4[42]) & tlb4_ena) | (((((full & (~plru[0])) & (~plru[1])) & plru[3]) & (~plru[8])) & (~plru[17])))
    tlb4_write <= (tlbregs_write_do & _tlb4_write_44)
    _tlb5_write_45 = (((~tlb5[42]) & tlb5_ena) | (((((full & (~plru[0])) & (~plru[1])) & plru[3]) & (~plru[8])) & plru[17]))
    tlb5_write <= (tlbregs_write_do & _tlb5_write_45)
    _tlb6_write_46 = (((~tlb6[42]) & tlb6_ena) | (((((full & (~plru[0])) & (~plru[1])) & plru[3]) & plru[8]) & (~plru[18])))
    tlb6_write <= (tlbregs_write_do & _tlb6_write_46)
    _tlb7_write_47 = (((~tlb7[42]) & tlb7_ena) | (((((full & (~plru[0])) & (~plru[1])) & plru[3]) & plru[8]) & plru[18]))
    tlb7_write <= (tlbregs_write_do & _tlb7_write_47)
    _tlb8_write_48 = (((~tlb8[42]) & tlb8_ena) | (((((full & (~plru[0])) & plru[1]) & (~plru[4])) & (~plru[9])) & (~plru[19])))
    tlb8_write <= (tlbregs_write_do & _tlb8_write_48)
    _tlb9_write_49 = (((~tlb9[42]) & tlb9_ena) | (((((full & (~plru[0])) & plru[1]) & (~plru[4])) & (~plru[9])) & plru[19]))
    tlb9_write <= (tlbregs_write_do & _tlb9_write_49)
    _tlb10_write_50 = (((~tlb10[42]) & tlb10_ena) | (((((full & (~plru[0])) & plru[1]) & (~plru[4])) & plru[9]) & (~plru[20])))
    tlb10_write <= (tlbregs_write_do & _tlb10_write_50)
    _tlb11_write_51 = (((~tlb11[42]) & tlb11_ena) | (((((full & (~plru[0])) & plru[1]) & (~plru[4])) & plru[9]) & plru[20]))
    tlb11_write <= (tlbregs_write_do & _tlb11_write_51)
    _tlb12_write_52 = (((~tlb12[42]) & tlb12_ena) | (((((full & (~plru[0])) & plru[1]) & plru[4]) & (~plru[10])) & (~plru[21])))
    tlb12_write <= (tlbregs_write_do & _tlb12_write_52)
    _tlb13_write_53 = (((~tlb13[42]) & tlb13_ena) | (((((full & (~plru[0])) & plru[1]) & plru[4]) & (~plru[10])) & plru[21]))
    tlb13_write <= (tlbregs_write_do & _tlb13_write_53)
    _tlb14_write_54 = (((~tlb14[42]) & tlb14_ena) | (((((full & (~plru[0])) & plru[1]) & plru[4]) & plru[10]) & (~plru[22])))
    tlb14_write <= (tlbregs_write_do & _tlb14_write_54)
    _tlb15_write_55 = (((~tlb15[42]) & tlb15_ena) | (((((full & (~plru[0])) & plru[1]) & plru[4]) & plru[10]) & plru[22]))
    tlb15_write <= (tlbregs_write_do & _tlb15_write_55)
    _tlb16_write_56 = (((~tlb16[42]) & tlb16_ena) | (((((full & plru[0]) & (~plru[2])) & (~plru[5])) & (~plru[11])) & (~plru[23])))
    tlb16_write <= (tlbregs_write_do & _tlb16_write_56)
    _tlb17_write_57 = (((~tlb17[42]) & tlb17_ena) | (((((full & plru[0]) & (~plru[2])) & (~plru[5])) & (~plru[11])) & plru[23]))
    tlb17_write <= (tlbregs_write_do & _tlb17_write_57)
    _tlb18_write_58 = (((~tlb18[42]) & tlb18_ena) | (((((full & plru[0]) & (~plru[2])) & (~plru[5])) & plru[11]) & (~plru[24])))
    tlb18_write <= (tlbregs_write_do & _tlb18_write_58)
    _tlb19_write_59 = (((~tlb19[42]) & tlb19_ena) | (((((full & plru[0]) & (~plru[2])) & (~plru[5])) & plru[11]) & plru[24]))
    tlb19_write <= (tlbregs_write_do & _tlb19_write_59)
    _tlb20_write_60 = (((~tlb20[42]) & tlb20_ena) | (((((full & plru[0]) & (~plru[2])) & plru[5]) & (~plru[12])) & (~plru[25])))
    tlb20_write <= (tlbregs_write_do & _tlb20_write_60)
    _tlb21_write_61 = (((~tlb21[42]) & tlb21_ena) | (((((full & plru[0]) & (~plru[2])) & plru[5]) & (~plru[12])) & plru[25]))
    tlb21_write <= (tlbregs_write_do & _tlb21_write_61)
    _tlb22_write_62 = (((~tlb22[42]) & tlb22_ena) | (((((full & plru[0]) & (~plru[2])) & plru[5]) & plru[12]) & (~plru[26])))
    tlb22_write <= (tlbregs_write_do & _tlb22_write_62)
    _tlb23_write_63 = (((~tlb23[42]) & tlb23_ena) | (((((full & plru[0]) & (~plru[2])) & plru[5]) & plru[12]) & plru[26]))
    tlb23_write <= (tlbregs_write_do & _tlb23_write_63)
    _tlb24_write_64 = (((~tlb24[42]) & tlb24_ena) | (((((full & plru[0]) & plru[2]) & (~plru[6])) & (~plru[13])) & (~plru[27])))
    tlb24_write <= (tlbregs_write_do & _tlb24_write_64)
    _tlb25_write_65 = (((~tlb25[42]) & tlb25_ena) | (((((full & plru[0]) & plru[2]) & (~plru[6])) & (~plru[13])) & plru[27]))
    tlb25_write <= (tlbregs_write_do & _tlb25_write_65)
    _tlb26_write_66 = (((~tlb26[42]) & tlb26_ena) | (((((full & plru[0]) & plru[2]) & (~plru[6])) & plru[13]) & (~plru[28])))
    tlb26_write <= (tlbregs_write_do & _tlb26_write_66)
    _tlb27_write_67 = (((~tlb27[42]) & tlb27_ena) | (((((full & plru[0]) & plru[2]) & (~plru[6])) & plru[13]) & plru[28]))
    tlb27_write <= (tlbregs_write_do & _tlb27_write_67)
    _tlb28_write_68 = (((~tlb28[42]) & tlb28_ena) | (((((full & plru[0]) & plru[2]) & plru[6]) & (~plru[14])) & (~plru[29])))
    tlb28_write <= (tlbregs_write_do & _tlb28_write_68)
    _tlb29_write_69 = (((~tlb29[42]) & tlb29_ena) | (((((full & plru[0]) & plru[2]) & plru[6]) & (~plru[14])) & plru[29]))
    tlb29_write <= (tlbregs_write_do & _tlb29_write_69)
    _tlb30_write_70 = (((~tlb30[42]) & tlb30_ena) | (((((full & plru[0]) & plru[2]) & plru[6]) & plru[14]) & (~plru[30])))
    tlb30_write <= (tlbregs_write_do & _tlb30_write_70)
    _tlb31_write_71 = (((~tlb31[42]) & tlb31_ena) | (((((full & plru[0]) & plru[2]) & plru[6]) & plru[14]) & plru[30]))
    tlb31_write <= (tlbregs_write_do & _tlb31_write_71)
    tlb0_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb0[19..0])) | (translate_valid_but_not_dirty & tlb0_sel))
    tlb1_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb1[19..0])) | (translate_valid_but_not_dirty & tlb1_sel))
    tlb2_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb2[19..0])) | (translate_valid_but_not_dirty & tlb2_sel))
    tlb3_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb3[19..0])) | (translate_valid_but_not_dirty & tlb3_sel))
    tlb4_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb4[19..0])) | (translate_valid_but_not_dirty & tlb4_sel))
    tlb5_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb5[19..0])) | (translate_valid_but_not_dirty & tlb5_sel))
    tlb6_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb6[19..0])) | (translate_valid_but_not_dirty & tlb6_sel))
    tlb7_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb7[19..0])) | (translate_valid_but_not_dirty & tlb7_sel))
    tlb8_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb8[19..0])) | (translate_valid_but_not_dirty & tlb8_sel))
    tlb9_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb9[19..0])) | (translate_valid_but_not_dirty & tlb9_sel))
    tlb10_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb10[19..0])) | (translate_valid_but_not_dirty & tlb10_sel))
    tlb11_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb11[19..0])) | (translate_valid_but_not_dirty & tlb11_sel))
    tlb12_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb12[19..0])) | (translate_valid_but_not_dirty & tlb12_sel))
    tlb13_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb13[19..0])) | (translate_valid_but_not_dirty & tlb13_sel))
    tlb14_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb14[19..0])) | (translate_valid_but_not_dirty & tlb14_sel))
    tlb15_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb15[19..0])) | (translate_valid_but_not_dirty & tlb15_sel))
    tlb16_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb16[19..0])) | (translate_valid_but_not_dirty & tlb16_sel))
    tlb17_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb17[19..0])) | (translate_valid_but_not_dirty & tlb17_sel))
    tlb18_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb18[19..0])) | (translate_valid_but_not_dirty & tlb18_sel))
    tlb19_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb19[19..0])) | (translate_valid_but_not_dirty & tlb19_sel))
    tlb20_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb20[19..0])) | (translate_valid_but_not_dirty & tlb20_sel))
    tlb21_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb21[19..0])) | (translate_valid_but_not_dirty & tlb21_sel))
    tlb22_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb22[19..0])) | (translate_valid_but_not_dirty & tlb22_sel))
    tlb23_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb23[19..0])) | (translate_valid_but_not_dirty & tlb23_sel))
    tlb24_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb24[19..0])) | (translate_valid_but_not_dirty & tlb24_sel))
    tlb25_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb25[19..0])) | (translate_valid_but_not_dirty & tlb25_sel))
    tlb26_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb26[19..0])) | (translate_valid_but_not_dirty & tlb26_sel))
    tlb27_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb27[19..0])) | (translate_valid_but_not_dirty & tlb27_sel))
    tlb28_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb28[19..0])) | (translate_valid_but_not_dirty & tlb28_sel))
    tlb29_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb29[19..0])) | (translate_valid_but_not_dirty & tlb29_sel))
    tlb30_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb30[19..0])) | (translate_valid_but_not_dirty & tlb30_sel))
    tlb31_tlbflush <= ((tlbflushsingle_do & (tlbflushsingle_address[31..12] == tlb31[19..0])) | (translate_valid_but_not_dirty & tlb31_sel))
    write_data <= cat(
      rw, tlbregs_write_combined_su, tlbregs_write_combined_rw, lit(1, width: 1), tlbregs_write_pcd,
      tlbregs_write_pwt, tlbregs_write_physical[31..12], tlbregs_write_linear[31..12]
    )
    __unused_ok_72 = cat(
      lit(0, width: 1), tlbflushsingle_address[11..0], tlbregs_write_linear[11..0], selected[19..0],
      tlbregs_write_physical[11..0], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_72)
  end
end

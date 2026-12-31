# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# //********************************************************************
# //*
# //* TITLE: Performance Event Mux Component - 1 Thread; 4 bits
# //*
# //* NAME:  tri_event_mux1t.v
# //*
# //********************************************************************

# dev/verilog/trilib/tri_event_mux1t.v:39 (fixed configuration)
class TriEventMux1t160 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_event_mux1t_160"
  end

  input :vd
  input :gd
  input :select_bits, width: 16
  input :unit_events_in, width: 15
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4

  wire :inMuxDec, width: 64
  wire :inMuxOut, width: 64
  wire :inMuxDec_15_0, width: 16
  wire :inMuxDec_31_16, width: 16
  wire :inMuxDec_47_32, width: 16
  wire :inMuxDec_63_48, width: 16
  wire :inMuxOut_0_0
  wire :inMuxOut_1_1
  wire :inMuxOut_2_2
  wire :inMuxOut_3_3
  wire :inMuxOut_4_4
  wire :inMuxOut_5_5
  wire :inMuxOut_6_6
  wire :inMuxOut_7_7
  wire :inMuxOut_8_8
  wire :inMuxOut_9_9
  wire :inMuxOut_10_10
  wire :inMuxOut_11_11
  wire :inMuxOut_12_12
  wire :inMuxOut_13_13
  wire :inMuxOut_14_14
  wire :inMuxOut_15_15
  wire :inMuxOut_16_16
  wire :inMuxOut_17_17
  wire :inMuxOut_18_18
  wire :inMuxOut_19_19
  wire :inMuxOut_20_20
  wire :inMuxOut_21_21
  wire :inMuxOut_22_22
  wire :inMuxOut_23_23
  wire :inMuxOut_24_24
  wire :inMuxOut_25_25
  wire :inMuxOut_26_26
  wire :inMuxOut_27_27
  wire :inMuxOut_28_28
  wire :inMuxOut_29_29
  wire :inMuxOut_30_30
  wire :inMuxOut_31_31
  wire :inMuxOut_32_32
  wire :inMuxOut_33_33
  wire :inMuxOut_34_34
  wire :inMuxOut_35_35
  wire :inMuxOut_36_36
  wire :inMuxOut_37_37
  wire :inMuxOut_38_38
  wire :inMuxOut_39_39
  wire :inMuxOut_40_40
  wire :inMuxOut_41_41
  wire :inMuxOut_42_42
  wire :inMuxOut_43_43
  wire :inMuxOut_44_44
  wire :inMuxOut_45_45
  wire :inMuxOut_46_46
  wire :inMuxOut_47_47
  wire :inMuxOut_48_48
  wire :inMuxOut_49_49
  wire :inMuxOut_50_50
  wire :inMuxOut_51_51
  wire :inMuxOut_52_52
  wire :inMuxOut_53_53
  wire :inMuxOut_54_54
  wire :inMuxOut_55_55
  wire :inMuxOut_56_56
  wire :inMuxOut_57_57
  wire :inMuxOut_58_58
  wire :inMuxOut_59_59
  wire :inMuxOut_60_60
  wire :inMuxOut_61_61
  wire :inMuxOut_62_62
  wire :inMuxOut_63_63
  wire :event_bus_out_0_0
  wire :event_bus_out_1_1
  wire :event_bus_out_2_2
  wire :event_bus_out_3_3

  behavior do
    _inmuxdec_15_0_1 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(0, width: 32)), lit(0x8000, width: 16), lit(0, width: 16))
    _inmuxdec_15_0_2 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(1, width: 32)), cat(_inmuxdec_15_0_1[15], lit(1, width: 1), _inmuxdec_15_0_1[13..0]), cat(_inmuxdec_15_0_1[15], lit(0, width: 1), _inmuxdec_15_0_1[13..0]))
    _inmuxdec_15_0_3 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(2, width: 32)), cat(_inmuxdec_15_0_2[15..14], lit(1, width: 1), _inmuxdec_15_0_2[12..0]), cat(_inmuxdec_15_0_2[15..14], lit(0, width: 1), _inmuxdec_15_0_2[12..0]))
    _inmuxdec_15_0_4 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(3, width: 32)), cat(_inmuxdec_15_0_3[15..13], lit(1, width: 1), _inmuxdec_15_0_3[11..0]), cat(_inmuxdec_15_0_3[15..13], lit(0, width: 1), _inmuxdec_15_0_3[11..0]))
    _inmuxdec_15_0_5 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(4, width: 32)), cat(_inmuxdec_15_0_4[15..12], lit(1, width: 1), _inmuxdec_15_0_4[10..0]), cat(_inmuxdec_15_0_4[15..12], lit(0, width: 1), _inmuxdec_15_0_4[10..0]))
    _inmuxdec_15_0_6 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(5, width: 32)), cat(_inmuxdec_15_0_5[15..11], lit(1, width: 1), _inmuxdec_15_0_5[9..0]), cat(_inmuxdec_15_0_5[15..11], lit(0, width: 1), _inmuxdec_15_0_5[9..0]))
    _inmuxdec_15_0_7 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(6, width: 32)), cat(_inmuxdec_15_0_6[15..10], lit(1, width: 1), _inmuxdec_15_0_6[8..0]), cat(_inmuxdec_15_0_6[15..10], lit(0, width: 1), _inmuxdec_15_0_6[8..0]))
    _inmuxdec_15_0_8 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(7, width: 32)), cat(_inmuxdec_15_0_7[15..9], lit(1, width: 1), _inmuxdec_15_0_7[7..0]), cat(_inmuxdec_15_0_7[15..9], lit(0, width: 1), _inmuxdec_15_0_7[7..0]))
    _inmuxdec_15_0_9 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(8, width: 32)), cat(_inmuxdec_15_0_8[15..8], lit(1, width: 1), _inmuxdec_15_0_8[6..0]), cat(_inmuxdec_15_0_8[15..8], lit(0, width: 1), _inmuxdec_15_0_8[6..0]))
    _inmuxdec_15_0_10 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(9, width: 32)), cat(_inmuxdec_15_0_9[15..7], lit(1, width: 1), _inmuxdec_15_0_9[5..0]), cat(_inmuxdec_15_0_9[15..7], lit(0, width: 1), _inmuxdec_15_0_9[5..0]))
    _inmuxdec_15_0_11 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(10, width: 32)), cat(_inmuxdec_15_0_10[15..6], lit(1, width: 1), _inmuxdec_15_0_10[4..0]), cat(_inmuxdec_15_0_10[15..6], lit(0, width: 1), _inmuxdec_15_0_10[4..0]))
    _inmuxdec_15_0_12 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(11, width: 32)), cat(_inmuxdec_15_0_11[15..5], lit(1, width: 1), _inmuxdec_15_0_11[3..0]), cat(_inmuxdec_15_0_11[15..5], lit(0, width: 1), _inmuxdec_15_0_11[3..0]))
    _inmuxdec_15_0_13 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(12, width: 32)), cat(_inmuxdec_15_0_12[15..4], lit(1, width: 1), _inmuxdec_15_0_12[2..0]), cat(_inmuxdec_15_0_12[15..4], lit(0, width: 1), _inmuxdec_15_0_12[2..0]))
    _inmuxdec_15_0_14 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(13, width: 32)), cat(_inmuxdec_15_0_13[15..3], lit(1, width: 1), _inmuxdec_15_0_13[1..0]), cat(_inmuxdec_15_0_13[15..3], lit(0, width: 1), _inmuxdec_15_0_13[1..0]))
    _inmuxdec_15_0_15 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(14, width: 32)), cat(_inmuxdec_15_0_14[15..2], lit(1, width: 1), _inmuxdec_15_0_14[0]), cat(_inmuxdec_15_0_14[15..2], lit(0, width: 1), _inmuxdec_15_0_14[0]))
    inMuxDec_15_0 <= mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(15, width: 32)), cat(_inmuxdec_15_0_15[15..1], lit(1, width: 1)), cat(_inmuxdec_15_0_15[15..1], lit(0, width: 1)))
    _inmuxdec_31_16_16 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(0, width: 32)), lit(0x8000, width: 16), lit(0, width: 16))
    _inmuxdec_31_16_17 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(1, width: 32)), cat(_inmuxdec_31_16_16[15], lit(1, width: 1), _inmuxdec_31_16_16[13..0]), cat(_inmuxdec_31_16_16[15], lit(0, width: 1), _inmuxdec_31_16_16[13..0]))
    _inmuxdec_31_16_18 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(2, width: 32)), cat(_inmuxdec_31_16_17[15..14], lit(1, width: 1), _inmuxdec_31_16_17[12..0]), cat(_inmuxdec_31_16_17[15..14], lit(0, width: 1), _inmuxdec_31_16_17[12..0]))
    _inmuxdec_31_16_19 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(3, width: 32)), cat(_inmuxdec_31_16_18[15..13], lit(1, width: 1), _inmuxdec_31_16_18[11..0]), cat(_inmuxdec_31_16_18[15..13], lit(0, width: 1), _inmuxdec_31_16_18[11..0]))
    _inmuxdec_31_16_20 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(4, width: 32)), cat(_inmuxdec_31_16_19[15..12], lit(1, width: 1), _inmuxdec_31_16_19[10..0]), cat(_inmuxdec_31_16_19[15..12], lit(0, width: 1), _inmuxdec_31_16_19[10..0]))
    _inmuxdec_31_16_21 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(5, width: 32)), cat(_inmuxdec_31_16_20[15..11], lit(1, width: 1), _inmuxdec_31_16_20[9..0]), cat(_inmuxdec_31_16_20[15..11], lit(0, width: 1), _inmuxdec_31_16_20[9..0]))
    _inmuxdec_31_16_22 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(6, width: 32)), cat(_inmuxdec_31_16_21[15..10], lit(1, width: 1), _inmuxdec_31_16_21[8..0]), cat(_inmuxdec_31_16_21[15..10], lit(0, width: 1), _inmuxdec_31_16_21[8..0]))
    _inmuxdec_31_16_23 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(7, width: 32)), cat(_inmuxdec_31_16_22[15..9], lit(1, width: 1), _inmuxdec_31_16_22[7..0]), cat(_inmuxdec_31_16_22[15..9], lit(0, width: 1), _inmuxdec_31_16_22[7..0]))
    _inmuxdec_31_16_24 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(8, width: 32)), cat(_inmuxdec_31_16_23[15..8], lit(1, width: 1), _inmuxdec_31_16_23[6..0]), cat(_inmuxdec_31_16_23[15..8], lit(0, width: 1), _inmuxdec_31_16_23[6..0]))
    _inmuxdec_31_16_25 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(9, width: 32)), cat(_inmuxdec_31_16_24[15..7], lit(1, width: 1), _inmuxdec_31_16_24[5..0]), cat(_inmuxdec_31_16_24[15..7], lit(0, width: 1), _inmuxdec_31_16_24[5..0]))
    _inmuxdec_31_16_26 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(10, width: 32)), cat(_inmuxdec_31_16_25[15..6], lit(1, width: 1), _inmuxdec_31_16_25[4..0]), cat(_inmuxdec_31_16_25[15..6], lit(0, width: 1), _inmuxdec_31_16_25[4..0]))
    _inmuxdec_31_16_27 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(11, width: 32)), cat(_inmuxdec_31_16_26[15..5], lit(1, width: 1), _inmuxdec_31_16_26[3..0]), cat(_inmuxdec_31_16_26[15..5], lit(0, width: 1), _inmuxdec_31_16_26[3..0]))
    _inmuxdec_31_16_28 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(12, width: 32)), cat(_inmuxdec_31_16_27[15..4], lit(1, width: 1), _inmuxdec_31_16_27[2..0]), cat(_inmuxdec_31_16_27[15..4], lit(0, width: 1), _inmuxdec_31_16_27[2..0]))
    _inmuxdec_31_16_29 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(13, width: 32)), cat(_inmuxdec_31_16_28[15..3], lit(1, width: 1), _inmuxdec_31_16_28[1..0]), cat(_inmuxdec_31_16_28[15..3], lit(0, width: 1), _inmuxdec_31_16_28[1..0]))
    _inmuxdec_31_16_30 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(14, width: 32)), cat(_inmuxdec_31_16_29[15..2], lit(1, width: 1), _inmuxdec_31_16_29[0]), cat(_inmuxdec_31_16_29[15..2], lit(0, width: 1), _inmuxdec_31_16_29[0]))
    inMuxDec_31_16 <= mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(15, width: 32)), cat(_inmuxdec_31_16_30[15..1], lit(1, width: 1)), cat(_inmuxdec_31_16_30[15..1], lit(0, width: 1)))
    _inmuxdec_47_32_31 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(0, width: 32)), lit(0x8000, width: 16), lit(0, width: 16))
    _inmuxdec_47_32_32 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(1, width: 32)), cat(_inmuxdec_47_32_31[15], lit(1, width: 1), _inmuxdec_47_32_31[13..0]), cat(_inmuxdec_47_32_31[15], lit(0, width: 1), _inmuxdec_47_32_31[13..0]))
    _inmuxdec_47_32_33 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(2, width: 32)), cat(_inmuxdec_47_32_32[15..14], lit(1, width: 1), _inmuxdec_47_32_32[12..0]), cat(_inmuxdec_47_32_32[15..14], lit(0, width: 1), _inmuxdec_47_32_32[12..0]))
    _inmuxdec_47_32_34 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(3, width: 32)), cat(_inmuxdec_47_32_33[15..13], lit(1, width: 1), _inmuxdec_47_32_33[11..0]), cat(_inmuxdec_47_32_33[15..13], lit(0, width: 1), _inmuxdec_47_32_33[11..0]))
    _inmuxdec_47_32_35 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(4, width: 32)), cat(_inmuxdec_47_32_34[15..12], lit(1, width: 1), _inmuxdec_47_32_34[10..0]), cat(_inmuxdec_47_32_34[15..12], lit(0, width: 1), _inmuxdec_47_32_34[10..0]))
    _inmuxdec_47_32_36 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(5, width: 32)), cat(_inmuxdec_47_32_35[15..11], lit(1, width: 1), _inmuxdec_47_32_35[9..0]), cat(_inmuxdec_47_32_35[15..11], lit(0, width: 1), _inmuxdec_47_32_35[9..0]))
    _inmuxdec_47_32_37 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(6, width: 32)), cat(_inmuxdec_47_32_36[15..10], lit(1, width: 1), _inmuxdec_47_32_36[8..0]), cat(_inmuxdec_47_32_36[15..10], lit(0, width: 1), _inmuxdec_47_32_36[8..0]))
    _inmuxdec_47_32_38 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(7, width: 32)), cat(_inmuxdec_47_32_37[15..9], lit(1, width: 1), _inmuxdec_47_32_37[7..0]), cat(_inmuxdec_47_32_37[15..9], lit(0, width: 1), _inmuxdec_47_32_37[7..0]))
    _inmuxdec_47_32_39 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(8, width: 32)), cat(_inmuxdec_47_32_38[15..8], lit(1, width: 1), _inmuxdec_47_32_38[6..0]), cat(_inmuxdec_47_32_38[15..8], lit(0, width: 1), _inmuxdec_47_32_38[6..0]))
    _inmuxdec_47_32_40 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(9, width: 32)), cat(_inmuxdec_47_32_39[15..7], lit(1, width: 1), _inmuxdec_47_32_39[5..0]), cat(_inmuxdec_47_32_39[15..7], lit(0, width: 1), _inmuxdec_47_32_39[5..0]))
    _inmuxdec_47_32_41 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(10, width: 32)), cat(_inmuxdec_47_32_40[15..6], lit(1, width: 1), _inmuxdec_47_32_40[4..0]), cat(_inmuxdec_47_32_40[15..6], lit(0, width: 1), _inmuxdec_47_32_40[4..0]))
    _inmuxdec_47_32_42 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(11, width: 32)), cat(_inmuxdec_47_32_41[15..5], lit(1, width: 1), _inmuxdec_47_32_41[3..0]), cat(_inmuxdec_47_32_41[15..5], lit(0, width: 1), _inmuxdec_47_32_41[3..0]))
    _inmuxdec_47_32_43 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(12, width: 32)), cat(_inmuxdec_47_32_42[15..4], lit(1, width: 1), _inmuxdec_47_32_42[2..0]), cat(_inmuxdec_47_32_42[15..4], lit(0, width: 1), _inmuxdec_47_32_42[2..0]))
    _inmuxdec_47_32_44 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(13, width: 32)), cat(_inmuxdec_47_32_43[15..3], lit(1, width: 1), _inmuxdec_47_32_43[1..0]), cat(_inmuxdec_47_32_43[15..3], lit(0, width: 1), _inmuxdec_47_32_43[1..0]))
    _inmuxdec_47_32_45 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(14, width: 32)), cat(_inmuxdec_47_32_44[15..2], lit(1, width: 1), _inmuxdec_47_32_44[0]), cat(_inmuxdec_47_32_44[15..2], lit(0, width: 1), _inmuxdec_47_32_44[0]))
    inMuxDec_47_32 <= mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(15, width: 32)), cat(_inmuxdec_47_32_45[15..1], lit(1, width: 1)), cat(_inmuxdec_47_32_45[15..1], lit(0, width: 1)))
    _inmuxdec_63_48_46 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(0, width: 32)), lit(0x8000, width: 16), lit(0, width: 16))
    _inmuxdec_63_48_47 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(1, width: 32)), cat(_inmuxdec_63_48_46[15], lit(1, width: 1), _inmuxdec_63_48_46[13..0]), cat(_inmuxdec_63_48_46[15], lit(0, width: 1), _inmuxdec_63_48_46[13..0]))
    _inmuxdec_63_48_48 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(2, width: 32)), cat(_inmuxdec_63_48_47[15..14], lit(1, width: 1), _inmuxdec_63_48_47[12..0]), cat(_inmuxdec_63_48_47[15..14], lit(0, width: 1), _inmuxdec_63_48_47[12..0]))
    _inmuxdec_63_48_49 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(3, width: 32)), cat(_inmuxdec_63_48_48[15..13], lit(1, width: 1), _inmuxdec_63_48_48[11..0]), cat(_inmuxdec_63_48_48[15..13], lit(0, width: 1), _inmuxdec_63_48_48[11..0]))
    _inmuxdec_63_48_50 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(4, width: 32)), cat(_inmuxdec_63_48_49[15..12], lit(1, width: 1), _inmuxdec_63_48_49[10..0]), cat(_inmuxdec_63_48_49[15..12], lit(0, width: 1), _inmuxdec_63_48_49[10..0]))
    _inmuxdec_63_48_51 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(5, width: 32)), cat(_inmuxdec_63_48_50[15..11], lit(1, width: 1), _inmuxdec_63_48_50[9..0]), cat(_inmuxdec_63_48_50[15..11], lit(0, width: 1), _inmuxdec_63_48_50[9..0]))
    _inmuxdec_63_48_52 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(6, width: 32)), cat(_inmuxdec_63_48_51[15..10], lit(1, width: 1), _inmuxdec_63_48_51[8..0]), cat(_inmuxdec_63_48_51[15..10], lit(0, width: 1), _inmuxdec_63_48_51[8..0]))
    _inmuxdec_63_48_53 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(7, width: 32)), cat(_inmuxdec_63_48_52[15..9], lit(1, width: 1), _inmuxdec_63_48_52[7..0]), cat(_inmuxdec_63_48_52[15..9], lit(0, width: 1), _inmuxdec_63_48_52[7..0]))
    _inmuxdec_63_48_54 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(8, width: 32)), cat(_inmuxdec_63_48_53[15..8], lit(1, width: 1), _inmuxdec_63_48_53[6..0]), cat(_inmuxdec_63_48_53[15..8], lit(0, width: 1), _inmuxdec_63_48_53[6..0]))
    _inmuxdec_63_48_55 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(9, width: 32)), cat(_inmuxdec_63_48_54[15..7], lit(1, width: 1), _inmuxdec_63_48_54[5..0]), cat(_inmuxdec_63_48_54[15..7], lit(0, width: 1), _inmuxdec_63_48_54[5..0]))
    _inmuxdec_63_48_56 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(10, width: 32)), cat(_inmuxdec_63_48_55[15..6], lit(1, width: 1), _inmuxdec_63_48_55[4..0]), cat(_inmuxdec_63_48_55[15..6], lit(0, width: 1), _inmuxdec_63_48_55[4..0]))
    _inmuxdec_63_48_57 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(11, width: 32)), cat(_inmuxdec_63_48_56[15..5], lit(1, width: 1), _inmuxdec_63_48_56[3..0]), cat(_inmuxdec_63_48_56[15..5], lit(0, width: 1), _inmuxdec_63_48_56[3..0]))
    _inmuxdec_63_48_58 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(12, width: 32)), cat(_inmuxdec_63_48_57[15..4], lit(1, width: 1), _inmuxdec_63_48_57[2..0]), cat(_inmuxdec_63_48_57[15..4], lit(0, width: 1), _inmuxdec_63_48_57[2..0]))
    _inmuxdec_63_48_59 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(13, width: 32)), cat(_inmuxdec_63_48_58[15..3], lit(1, width: 1), _inmuxdec_63_48_58[1..0]), cat(_inmuxdec_63_48_58[15..3], lit(0, width: 1), _inmuxdec_63_48_58[1..0]))
    _inmuxdec_63_48_60 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(14, width: 32)), cat(_inmuxdec_63_48_59[15..2], lit(1, width: 1), _inmuxdec_63_48_59[0]), cat(_inmuxdec_63_48_59[15..2], lit(0, width: 1), _inmuxdec_63_48_59[0]))
    inMuxDec_63_48 <= mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(15, width: 32)), cat(_inmuxdec_63_48_60[15..1], lit(1, width: 1)), cat(_inmuxdec_63_48_60[15..1], lit(0, width: 1)))
    inMuxDec <= cat(inMuxDec_63_48, inMuxDec_47_32, inMuxDec_31_16, inMuxDec_15_0)
    _inmuxout_0_0_61 = mux((cat(lit(0, width: 28), select_bits[3..0]) == lit(15, width: 32)), cat(_inmuxdec_15_0_15[15..1], lit(1, width: 1)), cat(_inmuxdec_15_0_15[15..1], lit(0, width: 1)))
    inMuxOut_0_0 <= (_inmuxout_0_0_61[0] & unit_events_in[0])
    inMuxOut_1_1 <= (_inmuxout_0_0_61[1] & unit_events_in[1])
    inMuxOut_2_2 <= (_inmuxout_0_0_61[2] & unit_events_in[2])
    inMuxOut_3_3 <= (_inmuxout_0_0_61[3] & unit_events_in[3])
    inMuxOut_4_4 <= (_inmuxout_0_0_61[4] & unit_events_in[4])
    inMuxOut_5_5 <= (_inmuxout_0_0_61[5] & unit_events_in[5])
    inMuxOut_6_6 <= (_inmuxout_0_0_61[6] & unit_events_in[6])
    inMuxOut_7_7 <= (_inmuxout_0_0_61[7] & unit_events_in[7])
    inMuxOut_8_8 <= (_inmuxout_0_0_61[8] & unit_events_in[8])
    inMuxOut_9_9 <= (_inmuxout_0_0_61[9] & unit_events_in[9])
    inMuxOut_10_10 <= (_inmuxout_0_0_61[10] & unit_events_in[10])
    inMuxOut_11_11 <= (_inmuxout_0_0_61[11] & unit_events_in[11])
    inMuxOut_12_12 <= (_inmuxout_0_0_61[12] & unit_events_in[12])
    inMuxOut_13_13 <= (_inmuxout_0_0_61[13] & unit_events_in[13])
    inMuxOut_14_14 <= (_inmuxout_0_0_61[14] & unit_events_in[14])
    inMuxOut_15_15 <= (_inmuxout_0_0_61[15] & event_bus_in[0])
    _inmuxout_16_16_62 = mux((cat(lit(0, width: 28), select_bits[7..4]) == lit(15, width: 32)), cat(_inmuxdec_31_16_30[15..1], lit(1, width: 1)), cat(_inmuxdec_31_16_30[15..1], lit(0, width: 1)))
    inMuxOut_16_16 <= (_inmuxout_16_16_62[0] & unit_events_in[0])
    inMuxOut_17_17 <= (_inmuxout_16_16_62[1] & unit_events_in[1])
    inMuxOut_18_18 <= (_inmuxout_16_16_62[2] & unit_events_in[2])
    inMuxOut_19_19 <= (_inmuxout_16_16_62[3] & unit_events_in[3])
    inMuxOut_20_20 <= (_inmuxout_16_16_62[4] & unit_events_in[4])
    inMuxOut_21_21 <= (_inmuxout_16_16_62[5] & unit_events_in[5])
    inMuxOut_22_22 <= (_inmuxout_16_16_62[6] & unit_events_in[6])
    inMuxOut_23_23 <= (_inmuxout_16_16_62[7] & unit_events_in[7])
    inMuxOut_24_24 <= (_inmuxout_16_16_62[8] & unit_events_in[8])
    inMuxOut_25_25 <= (_inmuxout_16_16_62[9] & unit_events_in[9])
    inMuxOut_26_26 <= (_inmuxout_16_16_62[10] & unit_events_in[10])
    inMuxOut_27_27 <= (_inmuxout_16_16_62[11] & unit_events_in[11])
    inMuxOut_28_28 <= (_inmuxout_16_16_62[12] & unit_events_in[12])
    inMuxOut_29_29 <= (_inmuxout_16_16_62[13] & unit_events_in[13])
    inMuxOut_30_30 <= (_inmuxout_16_16_62[14] & unit_events_in[14])
    inMuxOut_31_31 <= (_inmuxout_16_16_62[15] & event_bus_in[1])
    _inmuxout_32_32_63 = mux((cat(lit(0, width: 28), select_bits[11..8]) == lit(15, width: 32)), cat(_inmuxdec_47_32_45[15..1], lit(1, width: 1)), cat(_inmuxdec_47_32_45[15..1], lit(0, width: 1)))
    inMuxOut_32_32 <= (_inmuxout_32_32_63[0] & unit_events_in[0])
    inMuxOut_33_33 <= (_inmuxout_32_32_63[1] & unit_events_in[1])
    inMuxOut_34_34 <= (_inmuxout_32_32_63[2] & unit_events_in[2])
    inMuxOut_35_35 <= (_inmuxout_32_32_63[3] & unit_events_in[3])
    inMuxOut_36_36 <= (_inmuxout_32_32_63[4] & unit_events_in[4])
    inMuxOut_37_37 <= (_inmuxout_32_32_63[5] & unit_events_in[5])
    inMuxOut_38_38 <= (_inmuxout_32_32_63[6] & unit_events_in[6])
    inMuxOut_39_39 <= (_inmuxout_32_32_63[7] & unit_events_in[7])
    inMuxOut_40_40 <= (_inmuxout_32_32_63[8] & unit_events_in[8])
    inMuxOut_41_41 <= (_inmuxout_32_32_63[9] & unit_events_in[9])
    inMuxOut_42_42 <= (_inmuxout_32_32_63[10] & unit_events_in[10])
    inMuxOut_43_43 <= (_inmuxout_32_32_63[11] & unit_events_in[11])
    inMuxOut_44_44 <= (_inmuxout_32_32_63[12] & unit_events_in[12])
    inMuxOut_45_45 <= (_inmuxout_32_32_63[13] & unit_events_in[13])
    inMuxOut_46_46 <= (_inmuxout_32_32_63[14] & unit_events_in[14])
    inMuxOut_47_47 <= (_inmuxout_32_32_63[15] & event_bus_in[2])
    _inmuxout_48_48_64 = mux((cat(lit(0, width: 28), select_bits[15..12]) == lit(15, width: 32)), cat(_inmuxdec_63_48_60[15..1], lit(1, width: 1)), cat(_inmuxdec_63_48_60[15..1], lit(0, width: 1)))
    inMuxOut_48_48 <= (_inmuxout_48_48_64[0] & unit_events_in[0])
    inMuxOut_49_49 <= (_inmuxout_48_48_64[1] & unit_events_in[1])
    inMuxOut_50_50 <= (_inmuxout_48_48_64[2] & unit_events_in[2])
    inMuxOut_51_51 <= (_inmuxout_48_48_64[3] & unit_events_in[3])
    inMuxOut_52_52 <= (_inmuxout_48_48_64[4] & unit_events_in[4])
    inMuxOut_53_53 <= (_inmuxout_48_48_64[5] & unit_events_in[5])
    inMuxOut_54_54 <= (_inmuxout_48_48_64[6] & unit_events_in[6])
    inMuxOut_55_55 <= (_inmuxout_48_48_64[7] & unit_events_in[7])
    inMuxOut_56_56 <= (_inmuxout_48_48_64[8] & unit_events_in[8])
    inMuxOut_57_57 <= (_inmuxout_48_48_64[9] & unit_events_in[9])
    inMuxOut_58_58 <= (_inmuxout_48_48_64[10] & unit_events_in[10])
    inMuxOut_59_59 <= (_inmuxout_48_48_64[11] & unit_events_in[11])
    inMuxOut_60_60 <= (_inmuxout_48_48_64[12] & unit_events_in[12])
    inMuxOut_61_61 <= (_inmuxout_48_48_64[13] & unit_events_in[13])
    inMuxOut_62_62 <= (_inmuxout_48_48_64[14] & unit_events_in[14])
    inMuxOut_63_63 <= (_inmuxout_48_48_64[15] & event_bus_in[3])
    inMuxOut <= cat(
      inMuxOut_63_63, inMuxOut_62_62, inMuxOut_61_61, inMuxOut_60_60, inMuxOut_59_59, inMuxOut_58_58,
      inMuxOut_57_57, inMuxOut_56_56, inMuxOut_55_55, inMuxOut_54_54, inMuxOut_53_53, inMuxOut_52_52,
      inMuxOut_51_51, inMuxOut_50_50, inMuxOut_49_49, inMuxOut_48_48, inMuxOut_47_47, inMuxOut_46_46,
      inMuxOut_45_45, inMuxOut_44_44, inMuxOut_43_43, inMuxOut_42_42, inMuxOut_41_41, inMuxOut_40_40,
      inMuxOut_39_39, inMuxOut_38_38, inMuxOut_37_37, inMuxOut_36_36, inMuxOut_35_35, inMuxOut_34_34,
      inMuxOut_33_33, inMuxOut_32_32, inMuxOut_31_31, inMuxOut_30_30, inMuxOut_29_29, inMuxOut_28_28,
      inMuxOut_27_27, inMuxOut_26_26, inMuxOut_25_25, inMuxOut_24_24, inMuxOut_23_23, inMuxOut_22_22,
      inMuxOut_21_21, inMuxOut_20_20, inMuxOut_19_19, inMuxOut_18_18, inMuxOut_17_17, inMuxOut_16_16,
      inMuxOut_15_15, inMuxOut_14_14, inMuxOut_13_13, inMuxOut_12_12, inMuxOut_11_11, inMuxOut_10_10,
      inMuxOut_9_9, inMuxOut_8_8, inMuxOut_7_7, inMuxOut_6_6, inMuxOut_5_5, inMuxOut_4_4,
      inMuxOut_3_3, inMuxOut_2_2, inMuxOut_1_1, inMuxOut_0_0
    )
    _event_bus_out_0_0_65 = cat(
      inMuxOut_15_15, inMuxOut_14_14, inMuxOut_13_13, inMuxOut_12_12, inMuxOut_11_11, inMuxOut_10_10,
      inMuxOut_9_9, inMuxOut_8_8, inMuxOut_7_7, inMuxOut_6_6, inMuxOut_5_5, inMuxOut_4_4,
      inMuxOut_3_3, inMuxOut_2_2, inMuxOut_1_1, inMuxOut_0_0
    )
    event_bus_out_0_0 <= reduce_or(_event_bus_out_0_0_65)
    _event_bus_out_1_1_66 = cat(
      inMuxOut_31_31, inMuxOut_30_30, inMuxOut_29_29, inMuxOut_28_28, inMuxOut_27_27, inMuxOut_26_26,
      inMuxOut_25_25, inMuxOut_24_24, inMuxOut_23_23, inMuxOut_22_22, inMuxOut_21_21, inMuxOut_20_20,
      inMuxOut_19_19, inMuxOut_18_18, inMuxOut_17_17, inMuxOut_16_16
    )
    event_bus_out_1_1 <= reduce_or(_event_bus_out_1_1_66)
    _event_bus_out_2_2_67 = cat(
      inMuxOut_47_47, inMuxOut_46_46, inMuxOut_45_45, inMuxOut_44_44, inMuxOut_43_43, inMuxOut_42_42,
      inMuxOut_41_41, inMuxOut_40_40, inMuxOut_39_39, inMuxOut_38_38, inMuxOut_37_37, inMuxOut_36_36,
      inMuxOut_35_35, inMuxOut_34_34, inMuxOut_33_33, inMuxOut_32_32
    )
    event_bus_out_2_2 <= reduce_or(_event_bus_out_2_2_67)
    _event_bus_out_3_3_68 = cat(
      inMuxOut_63_63, inMuxOut_62_62, inMuxOut_61_61, inMuxOut_60_60, inMuxOut_59_59, inMuxOut_58_58,
      inMuxOut_57_57, inMuxOut_56_56, inMuxOut_55_55, inMuxOut_54_54, inMuxOut_53_53, inMuxOut_52_52,
      inMuxOut_51_51, inMuxOut_50_50, inMuxOut_49_49, inMuxOut_48_48
    )
    event_bus_out_3_3 <= reduce_or(_event_bus_out_3_3_68)
    event_bus_out <= cat(event_bus_out_3_3, event_bus_out_2_2, event_bus_out_1_1, event_bus_out_0_0)
  end
end

# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/Control.scala:145:7
class Control < RHDL::Sim::Component
  def self.verilog_module_name = "Control"

  input :clock
  input :reset
  class IoFields < RHDL::Sim::Bundle
    field :inst, width: 32, direction: :input
    field :pc_sel, width: 2, direction: :output
    field :inst_kill, direction: :output
    field :A_sel, direction: :output
    field :B_sel, direction: :output
    field :imm_sel, width: 3, direction: :output
    field :alu_op, width: 4, direction: :output
    field :br_type, width: 3, direction: :output
    field :st_type, width: 2, direction: :output
    field :ld_type, width: 3, direction: :output
    field :wb_sel, width: 2, direction: :output
    field :wb_en, direction: :output
    field :csr_cmd, width: 3, direction: :output
    field :illegal, direction: :output
  end
  output_bundle :io, IoFields, flipped: false

  wire :_ctrlSignals_T_1
  wire :_ctrlSignals_T_3
  wire :_ctrlSignals_T_5
  wire :_ctrlSignals_T_7
  wire :_ctrlSignals_T_9
  wire :_ctrlSignals_T_11
  wire :_ctrlSignals_T_13
  wire :_ctrlSignals_T_15
  wire :_ctrlSignals_T_17
  wire :_ctrlSignals_T_19
  wire :_ctrlSignals_T_21
  wire :_ctrlSignals_T_23
  wire :_ctrlSignals_T_25
  wire :_ctrlSignals_T_27
  wire :_ctrlSignals_T_29
  wire :_ctrlSignals_T_31
  wire :_ctrlSignals_T_33
  wire :_ctrlSignals_T_35
  wire :_ctrlSignals_T_37
  wire :_ctrlSignals_T_39
  wire :_ctrlSignals_T_41
  wire :_ctrlSignals_T_43
  wire :_ctrlSignals_T_45
  wire :_ctrlSignals_T_47
  wire :_ctrlSignals_T_49
  wire :_ctrlSignals_T_51
  wire :_ctrlSignals_T_53
  wire :_ctrlSignals_T_55
  wire :_ctrlSignals_T_57
  wire :_ctrlSignals_T_59
  wire :_ctrlSignals_T_61
  wire :_ctrlSignals_T_63
  wire :_ctrlSignals_T_65
  wire :_ctrlSignals_T_67
  wire :_ctrlSignals_T_69
  wire :_ctrlSignals_T_71
  wire :_ctrlSignals_T_73
  wire :_ctrlSignals_T_75
  wire :_ctrlSignals_T_77
  wire :_ctrlSignals_T_79
  wire :_ctrlSignals_T_81
  wire :_ctrlSignals_T_83
  wire :_ctrlSignals_T_85
  wire :_ctrlSignals_T_87
  wire :_ctrlSignals_T_89
  wire :_ctrlSignals_T_91
  wire :_ctrlSignals_T_93
  wire :_ctrlSignals_T_95
  wire :_ctrlSignals_T_97
  wire :_ctrlSignals_T_100, width: 2
  wire :_ctrlSignals_T_102, width: 2
  wire :_ctrlSignals_T_104, width: 2
  wire :_ctrlSignals_T_106, width: 2
  wire :_ctrlSignals_T_108, width: 2
  wire :_ctrlSignals_T_110, width: 2
  wire :_ctrlSignals_T_112, width: 2
  wire :_ctrlSignals_T_114, width: 2
  wire :_ctrlSignals_T_116, width: 2
  wire :_ctrlSignals_T_118, width: 2
  wire :_ctrlSignals_T_120, width: 2
  wire :_ctrlSignals_T_122, width: 2
  wire :_ctrlSignals_T_124, width: 2
  wire :_ctrlSignals_T_126, width: 2
  wire :_ctrlSignals_T_128, width: 2
  wire :_ctrlSignals_T_130, width: 2
  wire :_ctrlSignals_T_132, width: 2
  wire :_ctrlSignals_T_134, width: 2
  wire :_ctrlSignals_T_136, width: 2
  wire :_ctrlSignals_T_138, width: 2
  wire :_ctrlSignals_T_140, width: 2
  wire :_ctrlSignals_T_142, width: 2
  wire :_ctrlSignals_T_144, width: 2
  wire :ctrlSignals_0, width: 2
  wire :_ctrlSignals_T_155
  wire :_ctrlSignals_T_157
  wire :_ctrlSignals_T_159
  wire :_ctrlSignals_T_161
  wire :_ctrlSignals_T_163
  wire :_ctrlSignals_T_165
  wire :_ctrlSignals_T_167
  wire :_ctrlSignals_T_169
  wire :_ctrlSignals_T_171
  wire :_ctrlSignals_T_173
  wire :_ctrlSignals_T_175
  wire :_ctrlSignals_T_177
  wire :_ctrlSignals_T_179
  wire :_ctrlSignals_T_181
  wire :_ctrlSignals_T_183
  wire :_ctrlSignals_T_185
  wire :_ctrlSignals_T_187
  wire :_ctrlSignals_T_189
  wire :_ctrlSignals_T_191
  wire :_ctrlSignals_T_193
  wire :ctrlSignals_1
  wire :_ctrlSignals_T_208
  wire :_ctrlSignals_T_210
  wire :_ctrlSignals_T_212
  wire :_ctrlSignals_T_214
  wire :_ctrlSignals_T_216
  wire :_ctrlSignals_T_218
  wire :_ctrlSignals_T_220
  wire :_ctrlSignals_T_222
  wire :_ctrlSignals_T_224
  wire :_ctrlSignals_T_226
  wire :_ctrlSignals_T_228
  wire :_ctrlSignals_T_230
  wire :_ctrlSignals_T_232
  wire :_ctrlSignals_T_234
  wire :_ctrlSignals_T_236
  wire :_ctrlSignals_T_238
  wire :_ctrlSignals_T_240
  wire :ctrlSignals_2
  wire :_ctrlSignals_T_247, width: 3
  wire :_ctrlSignals_T_249, width: 3
  wire :_ctrlSignals_T_251, width: 3
  wire :_ctrlSignals_T_253, width: 3
  wire :_ctrlSignals_T_255, width: 3
  wire :_ctrlSignals_T_257, width: 3
  wire :_ctrlSignals_T_259, width: 3
  wire :_ctrlSignals_T_261, width: 3
  wire :_ctrlSignals_T_263, width: 3
  wire :_ctrlSignals_T_265, width: 3
  wire :_ctrlSignals_T_267, width: 3
  wire :_ctrlSignals_T_269, width: 3
  wire :_ctrlSignals_T_271, width: 3
  wire :_ctrlSignals_T_273, width: 3
  wire :_ctrlSignals_T_275, width: 3
  wire :_ctrlSignals_T_277, width: 3
  wire :_ctrlSignals_T_279, width: 3
  wire :_ctrlSignals_T_281, width: 3
  wire :_ctrlSignals_T_283, width: 3
  wire :_ctrlSignals_T_285, width: 3
  wire :_ctrlSignals_T_287, width: 3
  wire :_ctrlSignals_T_289, width: 3
  wire :ctrlSignals_3, width: 3
  wire :_ctrlSignals_T_298, width: 4
  wire :_ctrlSignals_T_300, width: 4
  wire :_ctrlSignals_T_302, width: 4
  wire :_ctrlSignals_T_304, width: 4
  wire :_ctrlSignals_T_306, width: 4
  wire :_ctrlSignals_T_308, width: 4
  wire :_ctrlSignals_T_310, width: 4
  wire :_ctrlSignals_T_312, width: 4
  wire :_ctrlSignals_T_314, width: 4
  wire :_ctrlSignals_T_316, width: 4
  wire :_ctrlSignals_T_318, width: 4
  wire :_ctrlSignals_T_320, width: 4
  wire :_ctrlSignals_T_322, width: 4
  wire :_ctrlSignals_T_324, width: 4
  wire :_ctrlSignals_T_326, width: 4
  wire :_ctrlSignals_T_328, width: 4
  wire :_ctrlSignals_T_330, width: 4
  wire :_ctrlSignals_T_332, width: 4
  wire :_ctrlSignals_T_334, width: 4
  wire :_ctrlSignals_T_336, width: 4
  wire :ctrlSignals_4, width: 4
  wire :_ctrlSignals_T_378, width: 3
  wire :_ctrlSignals_T_380, width: 3
  wire :_ctrlSignals_T_382, width: 3
  wire :_ctrlSignals_T_384, width: 3
  wire :ctrlSignals_5, width: 3
  wire :_ctrlSignals_T_389
  wire :_ctrlSignals_T_391
  wire :_ctrlSignals_T_393
  wire :_ctrlSignals_T_395
  wire :_ctrlSignals_T_397
  wire :_ctrlSignals_T_399
  wire :_ctrlSignals_T_401
  wire :_ctrlSignals_T_403
  wire :_ctrlSignals_T_405
  wire :_ctrlSignals_T_407
  wire :_ctrlSignals_T_409
  wire :_ctrlSignals_T_411
  wire :_ctrlSignals_T_413
  wire :_ctrlSignals_T_415
  wire :_ctrlSignals_T_417
  wire :_ctrlSignals_T_419
  wire :_ctrlSignals_T_421
  wire :_ctrlSignals_T_423
  wire :_ctrlSignals_T_425
  wire :_ctrlSignals_T_427
  wire :_ctrlSignals_T_429
  wire :_ctrlSignals_T_431
  wire :_ctrlSignals_T_433
  wire :ctrlSignals_6
  wire :_ctrlSignals_T_466, width: 2
  wire :_ctrlSignals_T_468, width: 2
  wire :_ctrlSignals_T_470, width: 2
  wire :_ctrlSignals_T_472, width: 2
  wire :_ctrlSignals_T_474, width: 2
  wire :_ctrlSignals_T_476, width: 2
  wire :_ctrlSignals_T_478, width: 2
  wire :_ctrlSignals_T_480, width: 2
  wire :ctrlSignals_7, width: 2
  wire :_ctrlSignals_T_517, width: 3
  wire :_ctrlSignals_T_519, width: 3
  wire :_ctrlSignals_T_521, width: 3
  wire :_ctrlSignals_T_523, width: 3
  wire :_ctrlSignals_T_525, width: 3
  wire :_ctrlSignals_T_527, width: 3
  wire :_ctrlSignals_T_529, width: 3
  wire :ctrlSignals_8, width: 3
  wire :_ctrlSignals_T_532, width: 2
  wire :_ctrlSignals_T_534, width: 2
  wire :_ctrlSignals_T_536, width: 2
  wire :_ctrlSignals_T_538, width: 2
  wire :_ctrlSignals_T_540, width: 2
  wire :_ctrlSignals_T_542, width: 2
  wire :_ctrlSignals_T_544, width: 2
  wire :_ctrlSignals_T_546, width: 2
  wire :_ctrlSignals_T_548, width: 2
  wire :_ctrlSignals_T_550, width: 2
  wire :_ctrlSignals_T_552, width: 2
  wire :_ctrlSignals_T_554, width: 2
  wire :_ctrlSignals_T_556, width: 2
  wire :_ctrlSignals_T_558, width: 2
  wire :_ctrlSignals_T_560, width: 2
  wire :_ctrlSignals_T_562, width: 2
  wire :_ctrlSignals_T_564, width: 2
  wire :_ctrlSignals_T_566, width: 2
  wire :_ctrlSignals_T_568, width: 2
  wire :_ctrlSignals_T_570, width: 2
  wire :_ctrlSignals_T_572, width: 2
  wire :_ctrlSignals_T_574, width: 2
  wire :_ctrlSignals_T_576, width: 2
  wire :ctrlSignals_9, width: 2
  wire :_ctrlSignals_T_584
  wire :_ctrlSignals_T_586
  wire :_ctrlSignals_T_588
  wire :_ctrlSignals_T_590
  wire :_ctrlSignals_T_592
  wire :_ctrlSignals_T_594
  wire :_ctrlSignals_T_596
  wire :_ctrlSignals_T_598
  wire :_ctrlSignals_T_600
  wire :_ctrlSignals_T_602
  wire :_ctrlSignals_T_604
  wire :_ctrlSignals_T_606
  wire :_ctrlSignals_T_608
  wire :_ctrlSignals_T_610
  wire :_ctrlSignals_T_612
  wire :_ctrlSignals_T_614
  wire :_ctrlSignals_T_616
  wire :_ctrlSignals_T_618
  wire :_ctrlSignals_T_620
  wire :_ctrlSignals_T_622
  wire :_ctrlSignals_T_624
  wire :ctrlSignals_10
  wire :_ctrlSignals_T_628, width: 3
  wire :_ctrlSignals_T_630, width: 3
  wire :_ctrlSignals_T_632, width: 3
  wire :_ctrlSignals_T_634, width: 3
  wire :_ctrlSignals_T_636, width: 3
  wire :_ctrlSignals_T_638, width: 3
  wire :_ctrlSignals_T_640, width: 3
  wire :_ctrlSignals_T_642, width: 3
  wire :_ctrlSignals_T_644, width: 3
  wire :_ctrlSignals_T_646, width: 3
  wire :_ctrlSignals_T_648, width: 3
  wire :_ctrlSignals_T_650, width: 3
  wire :_ctrlSignals_T_652, width: 3
  wire :_ctrlSignals_T_654, width: 3
  wire :_ctrlSignals_T_656, width: 3
  wire :_ctrlSignals_T_658, width: 3
  wire :_ctrlSignals_T_660, width: 3
  wire :_ctrlSignals_T_662, width: 3
  wire :_ctrlSignals_T_664, width: 3
  wire :_ctrlSignals_T_666, width: 3
  wire :_ctrlSignals_T_668, width: 3
  wire :_ctrlSignals_T_670, width: 3
  wire :_ctrlSignals_T_672, width: 3
  wire :ctrlSignals_11, width: 3
  wire :_ctrlSignals_T_675
  wire :_ctrlSignals_T_677
  wire :_ctrlSignals_T_679
  wire :_ctrlSignals_T_681
  wire :_ctrlSignals_T_683
  wire :_ctrlSignals_T_685
  wire :_ctrlSignals_T_687
  wire :_ctrlSignals_T_689
  wire :_ctrlSignals_T_691
  wire :_ctrlSignals_T_693
  wire :_ctrlSignals_T_695
  wire :_ctrlSignals_T_697
  wire :_ctrlSignals_T_699
  wire :_ctrlSignals_T_701
  wire :_ctrlSignals_T_703
  wire :_ctrlSignals_T_705
  wire :_ctrlSignals_T_707
  wire :_ctrlSignals_T_709
  wire :_ctrlSignals_T_711
  wire :_ctrlSignals_T_713
  wire :_ctrlSignals_T_715
  wire :_ctrlSignals_T_717
  wire :_ctrlSignals_T_719
  wire :_ctrlSignals_T_721
  wire :ctrlSignals_12

  behavior do
    _ctrlSignals_T_1 <= (lit(55, width: 32) == (io_inst & lit(127, width: 32)))
    _ctrlSignals_T_3 <= (lit(23, width: 32) == (io_inst & lit(127, width: 32)))
    _ctrlSignals_T_5 <= (lit(111, width: 32) == (io_inst & lit(127, width: 32)))
    _ctrlSignals_T_7 <= (lit(103, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_9 <= (lit(99, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_11 <= (lit(4195, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_13 <= (lit(16483, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_15 <= (lit(20579, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_17 <= (lit(24675, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_19 <= (lit(28771, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_21 <= (lit(3, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_23 <= (lit(4099, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_25 <= (lit(8195, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_27 <= (lit(16387, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_29 <= (lit(20483, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_31 <= (lit(35, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_33 <= (lit(4131, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_35 <= (lit(8227, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_37 <= (lit(19, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_39 <= (lit(8211, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_41 <= (lit(12307, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_43 <= (lit(16403, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_45 <= (lit(24595, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_47 <= (lit(28691, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_49 <= (lit(4115, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_51 <= (lit(20499, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_53 <= (lit(1073762323, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_55 <= (lit(51, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_57 <= (lit(1073741875, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_59 <= (lit(4147, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_61 <= (lit(8243, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_63 <= (lit(12339, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_65 <= (lit(16435, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_67 <= (lit(20531, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_69 <= (lit(1073762355, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_71 <= (lit(24627, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_73 <= (lit(28723, width: 32) == (io_inst & lit(4261441663, width: 32)))
    _ctrlSignals_T_75 <= (lit(15, width: 32) == (io_inst & lit(4027580415, width: 32)))
    _ctrlSignals_T_77 <= (lit(4111, width: 32) == (io_inst & lit(4294967295, width: 32)))
    _ctrlSignals_T_79 <= (lit(4211, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_81 <= (lit(8307, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_83 <= (lit(12403, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_85 <= (lit(20595, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_87 <= (lit(24691, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_89 <= (lit(28787, width: 32) == (io_inst & lit(28799, width: 32)))
    _ctrlSignals_T_91 <= (lit(115, width: 32) == (io_inst & lit(4294967295, width: 32)))
    _ctrlSignals_T_93 <= (lit(1048691, width: 32) == (io_inst & lit(4294967295, width: 32)))
    _ctrlSignals_T_95 <= (lit(268435571, width: 32) == (io_inst & lit(4294967295, width: 32)))
    _ctrlSignals_T_97 <= (lit(270532723, width: 32) == (io_inst & lit(4294967295, width: 32)))
    _ctrlSignals_T_100 <= mux(_ctrlSignals_T_93, lit(0, width: 2), mux(_ctrlSignals_T_95, lit(3, width: 2), lit(0, width: 2)))
    _ctrlSignals_T_102 <= mux(_ctrlSignals_T_89, lit(2, width: 2), mux(_ctrlSignals_T_91, lit(0, width: 2), _ctrlSignals_T_100))
    _ctrlSignals_T_104 <= mux(_ctrlSignals_T_85, lit(2, width: 2), mux(_ctrlSignals_T_87, lit(2, width: 2), _ctrlSignals_T_102))
    _ctrlSignals_T_106 <= mux(_ctrlSignals_T_81, lit(2, width: 2), mux(_ctrlSignals_T_83, lit(2, width: 2), _ctrlSignals_T_104))
    _ctrlSignals_T_108 <= mux(_ctrlSignals_T_77, lit(2, width: 2), mux(_ctrlSignals_T_79, lit(2, width: 2), _ctrlSignals_T_106))
    _ctrlSignals_T_110 <= mux(_ctrlSignals_T_73, lit(0, width: 2), mux(_ctrlSignals_T_75, lit(0, width: 2), _ctrlSignals_T_108))
    _ctrlSignals_T_112 <= mux(_ctrlSignals_T_69, lit(0, width: 2), mux(_ctrlSignals_T_71, lit(0, width: 2), _ctrlSignals_T_110))
    _ctrlSignals_T_114 <= mux(_ctrlSignals_T_65, lit(0, width: 2), mux(_ctrlSignals_T_67, lit(0, width: 2), _ctrlSignals_T_112))
    _ctrlSignals_T_116 <= mux(_ctrlSignals_T_61, lit(0, width: 2), mux(_ctrlSignals_T_63, lit(0, width: 2), _ctrlSignals_T_114))
    _ctrlSignals_T_118 <= mux(_ctrlSignals_T_57, lit(0, width: 2), mux(_ctrlSignals_T_59, lit(0, width: 2), _ctrlSignals_T_116))
    _ctrlSignals_T_120 <= mux(_ctrlSignals_T_53, lit(0, width: 2), mux(_ctrlSignals_T_55, lit(0, width: 2), _ctrlSignals_T_118))
    _ctrlSignals_T_122 <= mux(_ctrlSignals_T_49, lit(0, width: 2), mux(_ctrlSignals_T_51, lit(0, width: 2), _ctrlSignals_T_120))
    _ctrlSignals_T_124 <= mux(_ctrlSignals_T_45, lit(0, width: 2), mux(_ctrlSignals_T_47, lit(0, width: 2), _ctrlSignals_T_122))
    _ctrlSignals_T_126 <= mux(_ctrlSignals_T_41, lit(0, width: 2), mux(_ctrlSignals_T_43, lit(0, width: 2), _ctrlSignals_T_124))
    _ctrlSignals_T_128 <= mux(_ctrlSignals_T_37, lit(0, width: 2), mux(_ctrlSignals_T_39, lit(0, width: 2), _ctrlSignals_T_126))
    _ctrlSignals_T_130 <= mux(_ctrlSignals_T_33, lit(0, width: 2), mux(_ctrlSignals_T_35, lit(0, width: 2), _ctrlSignals_T_128))
    _ctrlSignals_T_132 <= mux(_ctrlSignals_T_29, lit(2, width: 2), mux(_ctrlSignals_T_31, lit(0, width: 2), _ctrlSignals_T_130))
    _ctrlSignals_T_134 <= mux(_ctrlSignals_T_25, lit(2, width: 2), mux(_ctrlSignals_T_27, lit(2, width: 2), _ctrlSignals_T_132))
    _ctrlSignals_T_136 <= mux(_ctrlSignals_T_21, lit(2, width: 2), mux(_ctrlSignals_T_23, lit(2, width: 2), _ctrlSignals_T_134))
    _ctrlSignals_T_138 <= mux(_ctrlSignals_T_17, lit(0, width: 2), mux(_ctrlSignals_T_19, lit(0, width: 2), _ctrlSignals_T_136))
    _ctrlSignals_T_140 <= mux(_ctrlSignals_T_13, lit(0, width: 2), mux(_ctrlSignals_T_15, lit(0, width: 2), _ctrlSignals_T_138))
    _ctrlSignals_T_142 <= mux(_ctrlSignals_T_9, lit(0, width: 2), mux(_ctrlSignals_T_11, lit(0, width: 2), _ctrlSignals_T_140))
    _ctrlSignals_T_144 <= mux(_ctrlSignals_T_5, lit(1, width: 2), mux(_ctrlSignals_T_7, lit(1, width: 2), _ctrlSignals_T_142))
    ctrlSignals_0 <= mux(_ctrlSignals_T_1, lit(0, width: 2), mux(_ctrlSignals_T_3, lit(0, width: 2), _ctrlSignals_T_144))
    _ctrlSignals_T_155 <= mux(_ctrlSignals_T_79, lit(1, width: 1), mux(_ctrlSignals_T_81, lit(1, width: 1), _ctrlSignals_T_83))
    _ctrlSignals_T_157 <= mux(_ctrlSignals_T_75, lit(0, width: 1), mux(_ctrlSignals_T_77, lit(0, width: 1), _ctrlSignals_T_155))
    _ctrlSignals_T_159 <= mux(_ctrlSignals_T_71, lit(1, width: 1), mux(_ctrlSignals_T_73, lit(1, width: 1), _ctrlSignals_T_157))
    _ctrlSignals_T_161 <= mux(_ctrlSignals_T_67, lit(1, width: 1), mux(_ctrlSignals_T_69, lit(1, width: 1), _ctrlSignals_T_159))
    _ctrlSignals_T_163 <= mux(_ctrlSignals_T_63, lit(1, width: 1), mux(_ctrlSignals_T_65, lit(1, width: 1), _ctrlSignals_T_161))
    _ctrlSignals_T_165 <= mux(_ctrlSignals_T_59, lit(1, width: 1), mux(_ctrlSignals_T_61, lit(1, width: 1), _ctrlSignals_T_163))
    _ctrlSignals_T_167 <= mux(_ctrlSignals_T_55, lit(1, width: 1), mux(_ctrlSignals_T_57, lit(1, width: 1), _ctrlSignals_T_165))
    _ctrlSignals_T_169 <= mux(_ctrlSignals_T_51, lit(1, width: 1), mux(_ctrlSignals_T_53, lit(1, width: 1), _ctrlSignals_T_167))
    _ctrlSignals_T_171 <= mux(_ctrlSignals_T_47, lit(1, width: 1), mux(_ctrlSignals_T_49, lit(1, width: 1), _ctrlSignals_T_169))
    _ctrlSignals_T_173 <= mux(_ctrlSignals_T_43, lit(1, width: 1), mux(_ctrlSignals_T_45, lit(1, width: 1), _ctrlSignals_T_171))
    _ctrlSignals_T_175 <= mux(_ctrlSignals_T_39, lit(1, width: 1), mux(_ctrlSignals_T_41, lit(1, width: 1), _ctrlSignals_T_173))
    _ctrlSignals_T_177 <= mux(_ctrlSignals_T_35, lit(1, width: 1), mux(_ctrlSignals_T_37, lit(1, width: 1), _ctrlSignals_T_175))
    _ctrlSignals_T_179 <= mux(_ctrlSignals_T_31, lit(1, width: 1), mux(_ctrlSignals_T_33, lit(1, width: 1), _ctrlSignals_T_177))
    _ctrlSignals_T_181 <= mux(_ctrlSignals_T_27, lit(1, width: 1), mux(_ctrlSignals_T_29, lit(1, width: 1), _ctrlSignals_T_179))
    _ctrlSignals_T_183 <= mux(_ctrlSignals_T_23, lit(1, width: 1), mux(_ctrlSignals_T_25, lit(1, width: 1), _ctrlSignals_T_181))
    _ctrlSignals_T_185 <= mux(_ctrlSignals_T_19, lit(0, width: 1), mux(_ctrlSignals_T_21, lit(1, width: 1), _ctrlSignals_T_183))
    _ctrlSignals_T_187 <= mux(_ctrlSignals_T_15, lit(0, width: 1), mux(_ctrlSignals_T_17, lit(0, width: 1), _ctrlSignals_T_185))
    _ctrlSignals_T_189 <= mux(_ctrlSignals_T_11, lit(0, width: 1), mux(_ctrlSignals_T_13, lit(0, width: 1), _ctrlSignals_T_187))
    _ctrlSignals_T_191 <= mux(_ctrlSignals_T_7, lit(1, width: 1), mux(_ctrlSignals_T_9, lit(0, width: 1), _ctrlSignals_T_189))
    _ctrlSignals_T_193 <= mux(_ctrlSignals_T_3, lit(0, width: 1), mux(_ctrlSignals_T_5, lit(0, width: 1), _ctrlSignals_T_191))
    ctrlSignals_1 <= mux(_ctrlSignals_T_1, lit(0, width: 1), _ctrlSignals_T_193)
    _ctrlSignals_T_208 <= mux(_ctrlSignals_T_69, lit(1, width: 1), mux(_ctrlSignals_T_71, lit(1, width: 1), _ctrlSignals_T_73))
    _ctrlSignals_T_210 <= mux(_ctrlSignals_T_65, lit(1, width: 1), mux(_ctrlSignals_T_67, lit(1, width: 1), _ctrlSignals_T_208))
    _ctrlSignals_T_212 <= mux(_ctrlSignals_T_61, lit(1, width: 1), mux(_ctrlSignals_T_63, lit(1, width: 1), _ctrlSignals_T_210))
    _ctrlSignals_T_214 <= mux(_ctrlSignals_T_57, lit(1, width: 1), mux(_ctrlSignals_T_59, lit(1, width: 1), _ctrlSignals_T_212))
    _ctrlSignals_T_216 <= mux(_ctrlSignals_T_53, lit(0, width: 1), mux(_ctrlSignals_T_55, lit(1, width: 1), _ctrlSignals_T_214))
    _ctrlSignals_T_218 <= mux(_ctrlSignals_T_49, lit(0, width: 1), mux(_ctrlSignals_T_51, lit(0, width: 1), _ctrlSignals_T_216))
    _ctrlSignals_T_220 <= mux(_ctrlSignals_T_45, lit(0, width: 1), mux(_ctrlSignals_T_47, lit(0, width: 1), _ctrlSignals_T_218))
    _ctrlSignals_T_222 <= mux(_ctrlSignals_T_41, lit(0, width: 1), mux(_ctrlSignals_T_43, lit(0, width: 1), _ctrlSignals_T_220))
    _ctrlSignals_T_224 <= mux(_ctrlSignals_T_37, lit(0, width: 1), mux(_ctrlSignals_T_39, lit(0, width: 1), _ctrlSignals_T_222))
    _ctrlSignals_T_226 <= mux(_ctrlSignals_T_33, lit(0, width: 1), mux(_ctrlSignals_T_35, lit(0, width: 1), _ctrlSignals_T_224))
    _ctrlSignals_T_228 <= mux(_ctrlSignals_T_29, lit(0, width: 1), mux(_ctrlSignals_T_31, lit(0, width: 1), _ctrlSignals_T_226))
    _ctrlSignals_T_230 <= mux(_ctrlSignals_T_25, lit(0, width: 1), mux(_ctrlSignals_T_27, lit(0, width: 1), _ctrlSignals_T_228))
    _ctrlSignals_T_232 <= mux(_ctrlSignals_T_21, lit(0, width: 1), mux(_ctrlSignals_T_23, lit(0, width: 1), _ctrlSignals_T_230))
    _ctrlSignals_T_234 <= mux(_ctrlSignals_T_17, lit(0, width: 1), mux(_ctrlSignals_T_19, lit(0, width: 1), _ctrlSignals_T_232))
    _ctrlSignals_T_236 <= mux(_ctrlSignals_T_13, lit(0, width: 1), mux(_ctrlSignals_T_15, lit(0, width: 1), _ctrlSignals_T_234))
    _ctrlSignals_T_238 <= mux(_ctrlSignals_T_9, lit(0, width: 1), mux(_ctrlSignals_T_11, lit(0, width: 1), _ctrlSignals_T_236))
    _ctrlSignals_T_240 <= mux(_ctrlSignals_T_5, lit(0, width: 1), mux(_ctrlSignals_T_7, lit(0, width: 1), _ctrlSignals_T_238))
    ctrlSignals_2 <= mux(_ctrlSignals_T_1, lit(0, width: 1), mux(_ctrlSignals_T_3, lit(0, width: 1), _ctrlSignals_T_240))
    _ctrlSignals_T_247 <= mux(_ctrlSignals_T_87, lit(6, width: 3), mux(_ctrlSignals_T_89, lit(6, width: 3), lit(0, width: 3)))
    _ctrlSignals_T_249 <= mux(_ctrlSignals_T_83, lit(0, width: 3), mux(_ctrlSignals_T_85, lit(6, width: 3), _ctrlSignals_T_247))
    _ctrlSignals_T_251 <= mux(_ctrlSignals_T_79, lit(0, width: 3), mux(_ctrlSignals_T_81, lit(0, width: 3), _ctrlSignals_T_249))
    _ctrlSignals_T_253 <= mux(_ctrlSignals_T_75, lit(0, width: 3), mux(_ctrlSignals_T_77, lit(0, width: 3), _ctrlSignals_T_251))
    _ctrlSignals_T_255 <= mux(_ctrlSignals_T_71, lit(0, width: 3), mux(_ctrlSignals_T_73, lit(0, width: 3), _ctrlSignals_T_253))
    _ctrlSignals_T_257 <= mux(_ctrlSignals_T_67, lit(0, width: 3), mux(_ctrlSignals_T_69, lit(0, width: 3), _ctrlSignals_T_255))
    _ctrlSignals_T_259 <= mux(_ctrlSignals_T_63, lit(0, width: 3), mux(_ctrlSignals_T_65, lit(0, width: 3), _ctrlSignals_T_257))
    _ctrlSignals_T_261 <= mux(_ctrlSignals_T_59, lit(0, width: 3), mux(_ctrlSignals_T_61, lit(0, width: 3), _ctrlSignals_T_259))
    _ctrlSignals_T_263 <= mux(_ctrlSignals_T_55, lit(0, width: 3), mux(_ctrlSignals_T_57, lit(0, width: 3), _ctrlSignals_T_261))
    _ctrlSignals_T_265 <= mux(_ctrlSignals_T_51, lit(1, width: 3), mux(_ctrlSignals_T_53, lit(1, width: 3), _ctrlSignals_T_263))
    _ctrlSignals_T_267 <= mux(_ctrlSignals_T_47, lit(1, width: 3), mux(_ctrlSignals_T_49, lit(1, width: 3), _ctrlSignals_T_265))
    _ctrlSignals_T_269 <= mux(_ctrlSignals_T_43, lit(1, width: 3), mux(_ctrlSignals_T_45, lit(1, width: 3), _ctrlSignals_T_267))
    _ctrlSignals_T_271 <= mux(_ctrlSignals_T_39, lit(1, width: 3), mux(_ctrlSignals_T_41, lit(1, width: 3), _ctrlSignals_T_269))
    _ctrlSignals_T_273 <= mux(_ctrlSignals_T_35, lit(2, width: 3), mux(_ctrlSignals_T_37, lit(1, width: 3), _ctrlSignals_T_271))
    _ctrlSignals_T_275 <= mux(_ctrlSignals_T_31, lit(2, width: 3), mux(_ctrlSignals_T_33, lit(2, width: 3), _ctrlSignals_T_273))
    _ctrlSignals_T_277 <= mux(_ctrlSignals_T_27, lit(1, width: 3), mux(_ctrlSignals_T_29, lit(1, width: 3), _ctrlSignals_T_275))
    _ctrlSignals_T_279 <= mux(_ctrlSignals_T_23, lit(1, width: 3), mux(_ctrlSignals_T_25, lit(1, width: 3), _ctrlSignals_T_277))
    _ctrlSignals_T_281 <= mux(_ctrlSignals_T_19, lit(5, width: 3), mux(_ctrlSignals_T_21, lit(1, width: 3), _ctrlSignals_T_279))
    _ctrlSignals_T_283 <= mux(_ctrlSignals_T_15, lit(5, width: 3), mux(_ctrlSignals_T_17, lit(5, width: 3), _ctrlSignals_T_281))
    _ctrlSignals_T_285 <= mux(_ctrlSignals_T_11, lit(5, width: 3), mux(_ctrlSignals_T_13, lit(5, width: 3), _ctrlSignals_T_283))
    _ctrlSignals_T_287 <= mux(_ctrlSignals_T_7, lit(1, width: 3), mux(_ctrlSignals_T_9, lit(5, width: 3), _ctrlSignals_T_285))
    _ctrlSignals_T_289 <= mux(_ctrlSignals_T_3, lit(3, width: 3), mux(_ctrlSignals_T_5, lit(4, width: 3), _ctrlSignals_T_287))
    ctrlSignals_3 <= mux(_ctrlSignals_T_1, lit(3, width: 3), _ctrlSignals_T_289)
    _ctrlSignals_T_298 <= mux(_ctrlSignals_T_81, lit(10, width: 4), mux(_ctrlSignals_T_83, lit(10, width: 4), lit(15, width: 4)))
    _ctrlSignals_T_300 <= mux(_ctrlSignals_T_77, lit(15, width: 4), mux(_ctrlSignals_T_79, lit(10, width: 4), _ctrlSignals_T_298))
    _ctrlSignals_T_302 <= mux(_ctrlSignals_T_73, lit(2, width: 4), mux(_ctrlSignals_T_75, lit(15, width: 4), _ctrlSignals_T_300))
    _ctrlSignals_T_304 <= mux(_ctrlSignals_T_69, lit(9, width: 4), mux(_ctrlSignals_T_71, lit(3, width: 4), _ctrlSignals_T_302))
    _ctrlSignals_T_306 <= mux(_ctrlSignals_T_65, lit(4, width: 4), mux(_ctrlSignals_T_67, lit(8, width: 4), _ctrlSignals_T_304))
    _ctrlSignals_T_308 <= mux(_ctrlSignals_T_61, lit(5, width: 4), mux(_ctrlSignals_T_63, lit(7, width: 4), _ctrlSignals_T_306))
    _ctrlSignals_T_310 <= mux(_ctrlSignals_T_57, lit(1, width: 4), mux(_ctrlSignals_T_59, lit(6, width: 4), _ctrlSignals_T_308))
    _ctrlSignals_T_312 <= mux(_ctrlSignals_T_53, lit(9, width: 4), mux(_ctrlSignals_T_55, lit(0, width: 4), _ctrlSignals_T_310))
    _ctrlSignals_T_314 <= mux(_ctrlSignals_T_49, lit(6, width: 4), mux(_ctrlSignals_T_51, lit(8, width: 4), _ctrlSignals_T_312))
    _ctrlSignals_T_316 <= mux(_ctrlSignals_T_45, lit(3, width: 4), mux(_ctrlSignals_T_47, lit(2, width: 4), _ctrlSignals_T_314))
    _ctrlSignals_T_318 <= mux(_ctrlSignals_T_41, lit(7, width: 4), mux(_ctrlSignals_T_43, lit(4, width: 4), _ctrlSignals_T_316))
    _ctrlSignals_T_320 <= mux(_ctrlSignals_T_37, lit(0, width: 4), mux(_ctrlSignals_T_39, lit(5, width: 4), _ctrlSignals_T_318))
    _ctrlSignals_T_322 <= mux(_ctrlSignals_T_33, lit(0, width: 4), mux(_ctrlSignals_T_35, lit(0, width: 4), _ctrlSignals_T_320))
    _ctrlSignals_T_324 <= mux(_ctrlSignals_T_29, lit(0, width: 4), mux(_ctrlSignals_T_31, lit(0, width: 4), _ctrlSignals_T_322))
    _ctrlSignals_T_326 <= mux(_ctrlSignals_T_25, lit(0, width: 4), mux(_ctrlSignals_T_27, lit(0, width: 4), _ctrlSignals_T_324))
    _ctrlSignals_T_328 <= mux(_ctrlSignals_T_21, lit(0, width: 4), mux(_ctrlSignals_T_23, lit(0, width: 4), _ctrlSignals_T_326))
    _ctrlSignals_T_330 <= mux(_ctrlSignals_T_17, lit(0, width: 4), mux(_ctrlSignals_T_19, lit(0, width: 4), _ctrlSignals_T_328))
    _ctrlSignals_T_332 <= mux(_ctrlSignals_T_13, lit(0, width: 4), mux(_ctrlSignals_T_15, lit(0, width: 4), _ctrlSignals_T_330))
    _ctrlSignals_T_334 <= mux(_ctrlSignals_T_9, lit(0, width: 4), mux(_ctrlSignals_T_11, lit(0, width: 4), _ctrlSignals_T_332))
    _ctrlSignals_T_336 <= mux(_ctrlSignals_T_5, lit(0, width: 4), mux(_ctrlSignals_T_7, lit(0, width: 4), _ctrlSignals_T_334))
    ctrlSignals_4 <= mux(_ctrlSignals_T_1, lit(11, width: 4), mux(_ctrlSignals_T_3, lit(0, width: 4), _ctrlSignals_T_336))
    _ctrlSignals_T_378 <= mux(_ctrlSignals_T_17, lit(1, width: 3), mux(_ctrlSignals_T_19, lit(4, width: 3), lit(0, width: 3)))
    _ctrlSignals_T_380 <= mux(_ctrlSignals_T_13, lit(2, width: 3), mux(_ctrlSignals_T_15, lit(5, width: 3), _ctrlSignals_T_378))
    _ctrlSignals_T_382 <= mux(_ctrlSignals_T_9, lit(3, width: 3), mux(_ctrlSignals_T_11, lit(6, width: 3), _ctrlSignals_T_380))
    _ctrlSignals_T_384 <= mux(_ctrlSignals_T_5, lit(0, width: 3), mux(_ctrlSignals_T_7, lit(0, width: 3), _ctrlSignals_T_382))
    ctrlSignals_5 <= mux(_ctrlSignals_T_1, lit(0, width: 3), mux(_ctrlSignals_T_3, lit(0, width: 3), _ctrlSignals_T_384))
    _ctrlSignals_T_389 <= mux(_ctrlSignals_T_91, lit(0, width: 1), mux(_ctrlSignals_T_93, lit(0, width: 1), _ctrlSignals_T_95))
    _ctrlSignals_T_391 <= mux(_ctrlSignals_T_87, lit(1, width: 1), mux(_ctrlSignals_T_89, lit(1, width: 1), _ctrlSignals_T_389))
    _ctrlSignals_T_393 <= mux(_ctrlSignals_T_83, lit(1, width: 1), mux(_ctrlSignals_T_85, lit(1, width: 1), _ctrlSignals_T_391))
    _ctrlSignals_T_395 <= mux(_ctrlSignals_T_79, lit(1, width: 1), mux(_ctrlSignals_T_81, lit(1, width: 1), _ctrlSignals_T_393))
    _ctrlSignals_T_397 <= mux(_ctrlSignals_T_75, lit(0, width: 1), mux(_ctrlSignals_T_77, lit(1, width: 1), _ctrlSignals_T_395))
    _ctrlSignals_T_399 <= mux(_ctrlSignals_T_71, lit(0, width: 1), mux(_ctrlSignals_T_73, lit(0, width: 1), _ctrlSignals_T_397))
    _ctrlSignals_T_401 <= mux(_ctrlSignals_T_67, lit(0, width: 1), mux(_ctrlSignals_T_69, lit(0, width: 1), _ctrlSignals_T_399))
    _ctrlSignals_T_403 <= mux(_ctrlSignals_T_63, lit(0, width: 1), mux(_ctrlSignals_T_65, lit(0, width: 1), _ctrlSignals_T_401))
    _ctrlSignals_T_405 <= mux(_ctrlSignals_T_59, lit(0, width: 1), mux(_ctrlSignals_T_61, lit(0, width: 1), _ctrlSignals_T_403))
    _ctrlSignals_T_407 <= mux(_ctrlSignals_T_55, lit(0, width: 1), mux(_ctrlSignals_T_57, lit(0, width: 1), _ctrlSignals_T_405))
    _ctrlSignals_T_409 <= mux(_ctrlSignals_T_51, lit(0, width: 1), mux(_ctrlSignals_T_53, lit(0, width: 1), _ctrlSignals_T_407))
    _ctrlSignals_T_411 <= mux(_ctrlSignals_T_47, lit(0, width: 1), mux(_ctrlSignals_T_49, lit(0, width: 1), _ctrlSignals_T_409))
    _ctrlSignals_T_413 <= mux(_ctrlSignals_T_43, lit(0, width: 1), mux(_ctrlSignals_T_45, lit(0, width: 1), _ctrlSignals_T_411))
    _ctrlSignals_T_415 <= mux(_ctrlSignals_T_39, lit(0, width: 1), mux(_ctrlSignals_T_41, lit(0, width: 1), _ctrlSignals_T_413))
    _ctrlSignals_T_417 <= mux(_ctrlSignals_T_35, lit(0, width: 1), mux(_ctrlSignals_T_37, lit(0, width: 1), _ctrlSignals_T_415))
    _ctrlSignals_T_419 <= mux(_ctrlSignals_T_31, lit(0, width: 1), mux(_ctrlSignals_T_33, lit(0, width: 1), _ctrlSignals_T_417))
    _ctrlSignals_T_421 <= mux(_ctrlSignals_T_27, lit(1, width: 1), mux(_ctrlSignals_T_29, lit(1, width: 1), _ctrlSignals_T_419))
    _ctrlSignals_T_423 <= mux(_ctrlSignals_T_23, lit(1, width: 1), mux(_ctrlSignals_T_25, lit(1, width: 1), _ctrlSignals_T_421))
    _ctrlSignals_T_425 <= mux(_ctrlSignals_T_19, lit(0, width: 1), mux(_ctrlSignals_T_21, lit(1, width: 1), _ctrlSignals_T_423))
    _ctrlSignals_T_427 <= mux(_ctrlSignals_T_15, lit(0, width: 1), mux(_ctrlSignals_T_17, lit(0, width: 1), _ctrlSignals_T_425))
    _ctrlSignals_T_429 <= mux(_ctrlSignals_T_11, lit(0, width: 1), mux(_ctrlSignals_T_13, lit(0, width: 1), _ctrlSignals_T_427))
    _ctrlSignals_T_431 <= mux(_ctrlSignals_T_7, lit(1, width: 1), mux(_ctrlSignals_T_9, lit(0, width: 1), _ctrlSignals_T_429))
    _ctrlSignals_T_433 <= mux(_ctrlSignals_T_3, lit(0, width: 1), mux(_ctrlSignals_T_5, lit(1, width: 1), _ctrlSignals_T_431))
    ctrlSignals_6 <= mux(_ctrlSignals_T_1, lit(0, width: 1), _ctrlSignals_T_433)
    _ctrlSignals_T_466 <= mux(_ctrlSignals_T_33, lit(2, width: 2), mux(_ctrlSignals_T_35, lit(1, width: 2), lit(0, width: 2)))
    _ctrlSignals_T_468 <= mux(_ctrlSignals_T_29, lit(0, width: 2), mux(_ctrlSignals_T_31, lit(3, width: 2), _ctrlSignals_T_466))
    _ctrlSignals_T_470 <= mux(_ctrlSignals_T_25, lit(0, width: 2), mux(_ctrlSignals_T_27, lit(0, width: 2), _ctrlSignals_T_468))
    _ctrlSignals_T_472 <= mux(_ctrlSignals_T_21, lit(0, width: 2), mux(_ctrlSignals_T_23, lit(0, width: 2), _ctrlSignals_T_470))
    _ctrlSignals_T_474 <= mux(_ctrlSignals_T_17, lit(0, width: 2), mux(_ctrlSignals_T_19, lit(0, width: 2), _ctrlSignals_T_472))
    _ctrlSignals_T_476 <= mux(_ctrlSignals_T_13, lit(0, width: 2), mux(_ctrlSignals_T_15, lit(0, width: 2), _ctrlSignals_T_474))
    _ctrlSignals_T_478 <= mux(_ctrlSignals_T_9, lit(0, width: 2), mux(_ctrlSignals_T_11, lit(0, width: 2), _ctrlSignals_T_476))
    _ctrlSignals_T_480 <= mux(_ctrlSignals_T_5, lit(0, width: 2), mux(_ctrlSignals_T_7, lit(0, width: 2), _ctrlSignals_T_478))
    ctrlSignals_7 <= mux(_ctrlSignals_T_1, lit(0, width: 2), mux(_ctrlSignals_T_3, lit(0, width: 2), _ctrlSignals_T_480))
    _ctrlSignals_T_517 <= mux(_ctrlSignals_T_27, lit(5, width: 3), mux(_ctrlSignals_T_29, lit(4, width: 3), lit(0, width: 3)))
    _ctrlSignals_T_519 <= mux(_ctrlSignals_T_23, lit(2, width: 3), mux(_ctrlSignals_T_25, lit(1, width: 3), _ctrlSignals_T_517))
    _ctrlSignals_T_521 <= mux(_ctrlSignals_T_19, lit(0, width: 3), mux(_ctrlSignals_T_21, lit(3, width: 3), _ctrlSignals_T_519))
    _ctrlSignals_T_523 <= mux(_ctrlSignals_T_15, lit(0, width: 3), mux(_ctrlSignals_T_17, lit(0, width: 3), _ctrlSignals_T_521))
    _ctrlSignals_T_525 <= mux(_ctrlSignals_T_11, lit(0, width: 3), mux(_ctrlSignals_T_13, lit(0, width: 3), _ctrlSignals_T_523))
    _ctrlSignals_T_527 <= mux(_ctrlSignals_T_7, lit(0, width: 3), mux(_ctrlSignals_T_9, lit(0, width: 3), _ctrlSignals_T_525))
    _ctrlSignals_T_529 <= mux(_ctrlSignals_T_3, lit(0, width: 3), mux(_ctrlSignals_T_5, lit(0, width: 3), _ctrlSignals_T_527))
    ctrlSignals_8 <= mux(_ctrlSignals_T_1, lit(0, width: 3), _ctrlSignals_T_529)
    _ctrlSignals_T_532 <= mux(_ctrlSignals_T_93, lit(3, width: 2), mux(_ctrlSignals_T_95, lit(3, width: 2), lit(0, width: 2)))
    _ctrlSignals_T_534 <= mux(_ctrlSignals_T_89, lit(3, width: 2), mux(_ctrlSignals_T_91, lit(3, width: 2), _ctrlSignals_T_532))
    _ctrlSignals_T_536 <= mux(_ctrlSignals_T_85, lit(3, width: 2), mux(_ctrlSignals_T_87, lit(3, width: 2), _ctrlSignals_T_534))
    _ctrlSignals_T_538 <= mux(_ctrlSignals_T_81, lit(3, width: 2), mux(_ctrlSignals_T_83, lit(3, width: 2), _ctrlSignals_T_536))
    _ctrlSignals_T_540 <= mux(_ctrlSignals_T_77, lit(0, width: 2), mux(_ctrlSignals_T_79, lit(3, width: 2), _ctrlSignals_T_538))
    _ctrlSignals_T_542 <= mux(_ctrlSignals_T_73, lit(0, width: 2), mux(_ctrlSignals_T_75, lit(0, width: 2), _ctrlSignals_T_540))
    _ctrlSignals_T_544 <= mux(_ctrlSignals_T_69, lit(0, width: 2), mux(_ctrlSignals_T_71, lit(0, width: 2), _ctrlSignals_T_542))
    _ctrlSignals_T_546 <= mux(_ctrlSignals_T_65, lit(0, width: 2), mux(_ctrlSignals_T_67, lit(0, width: 2), _ctrlSignals_T_544))
    _ctrlSignals_T_548 <= mux(_ctrlSignals_T_61, lit(0, width: 2), mux(_ctrlSignals_T_63, lit(0, width: 2), _ctrlSignals_T_546))
    _ctrlSignals_T_550 <= mux(_ctrlSignals_T_57, lit(0, width: 2), mux(_ctrlSignals_T_59, lit(0, width: 2), _ctrlSignals_T_548))
    _ctrlSignals_T_552 <= mux(_ctrlSignals_T_53, lit(0, width: 2), mux(_ctrlSignals_T_55, lit(0, width: 2), _ctrlSignals_T_550))
    _ctrlSignals_T_554 <= mux(_ctrlSignals_T_49, lit(0, width: 2), mux(_ctrlSignals_T_51, lit(0, width: 2), _ctrlSignals_T_552))
    _ctrlSignals_T_556 <= mux(_ctrlSignals_T_45, lit(0, width: 2), mux(_ctrlSignals_T_47, lit(0, width: 2), _ctrlSignals_T_554))
    _ctrlSignals_T_558 <= mux(_ctrlSignals_T_41, lit(0, width: 2), mux(_ctrlSignals_T_43, lit(0, width: 2), _ctrlSignals_T_556))
    _ctrlSignals_T_560 <= mux(_ctrlSignals_T_37, lit(0, width: 2), mux(_ctrlSignals_T_39, lit(0, width: 2), _ctrlSignals_T_558))
    _ctrlSignals_T_562 <= mux(_ctrlSignals_T_33, lit(0, width: 2), mux(_ctrlSignals_T_35, lit(0, width: 2), _ctrlSignals_T_560))
    _ctrlSignals_T_564 <= mux(_ctrlSignals_T_29, lit(1, width: 2), mux(_ctrlSignals_T_31, lit(0, width: 2), _ctrlSignals_T_562))
    _ctrlSignals_T_566 <= mux(_ctrlSignals_T_25, lit(1, width: 2), mux(_ctrlSignals_T_27, lit(1, width: 2), _ctrlSignals_T_564))
    _ctrlSignals_T_568 <= mux(_ctrlSignals_T_21, lit(1, width: 2), mux(_ctrlSignals_T_23, lit(1, width: 2), _ctrlSignals_T_566))
    _ctrlSignals_T_570 <= mux(_ctrlSignals_T_17, lit(0, width: 2), mux(_ctrlSignals_T_19, lit(0, width: 2), _ctrlSignals_T_568))
    _ctrlSignals_T_572 <= mux(_ctrlSignals_T_13, lit(0, width: 2), mux(_ctrlSignals_T_15, lit(0, width: 2), _ctrlSignals_T_570))
    _ctrlSignals_T_574 <= mux(_ctrlSignals_T_9, lit(0, width: 2), mux(_ctrlSignals_T_11, lit(0, width: 2), _ctrlSignals_T_572))
    _ctrlSignals_T_576 <= mux(_ctrlSignals_T_5, lit(2, width: 2), mux(_ctrlSignals_T_7, lit(2, width: 2), _ctrlSignals_T_574))
    ctrlSignals_9 <= mux(_ctrlSignals_T_1, lit(0, width: 2), mux(_ctrlSignals_T_3, lit(0, width: 2), _ctrlSignals_T_576))
    _ctrlSignals_T_584 <= mux(_ctrlSignals_T_85, lit(1, width: 1), mux(_ctrlSignals_T_87, lit(1, width: 1), _ctrlSignals_T_89))
    _ctrlSignals_T_586 <= mux(_ctrlSignals_T_81, lit(1, width: 1), mux(_ctrlSignals_T_83, lit(1, width: 1), _ctrlSignals_T_584))
    _ctrlSignals_T_588 <= mux(_ctrlSignals_T_77, lit(0, width: 1), mux(_ctrlSignals_T_79, lit(1, width: 1), _ctrlSignals_T_586))
    _ctrlSignals_T_590 <= mux(_ctrlSignals_T_73, lit(1, width: 1), mux(_ctrlSignals_T_75, lit(0, width: 1), _ctrlSignals_T_588))
    _ctrlSignals_T_592 <= mux(_ctrlSignals_T_69, lit(1, width: 1), mux(_ctrlSignals_T_71, lit(1, width: 1), _ctrlSignals_T_590))
    _ctrlSignals_T_594 <= mux(_ctrlSignals_T_65, lit(1, width: 1), mux(_ctrlSignals_T_67, lit(1, width: 1), _ctrlSignals_T_592))
    _ctrlSignals_T_596 <= mux(_ctrlSignals_T_61, lit(1, width: 1), mux(_ctrlSignals_T_63, lit(1, width: 1), _ctrlSignals_T_594))
    _ctrlSignals_T_598 <= mux(_ctrlSignals_T_57, lit(1, width: 1), mux(_ctrlSignals_T_59, lit(1, width: 1), _ctrlSignals_T_596))
    _ctrlSignals_T_600 <= mux(_ctrlSignals_T_53, lit(1, width: 1), mux(_ctrlSignals_T_55, lit(1, width: 1), _ctrlSignals_T_598))
    _ctrlSignals_T_602 <= mux(_ctrlSignals_T_49, lit(1, width: 1), mux(_ctrlSignals_T_51, lit(1, width: 1), _ctrlSignals_T_600))
    _ctrlSignals_T_604 <= mux(_ctrlSignals_T_45, lit(1, width: 1), mux(_ctrlSignals_T_47, lit(1, width: 1), _ctrlSignals_T_602))
    _ctrlSignals_T_606 <= mux(_ctrlSignals_T_41, lit(1, width: 1), mux(_ctrlSignals_T_43, lit(1, width: 1), _ctrlSignals_T_604))
    _ctrlSignals_T_608 <= mux(_ctrlSignals_T_37, lit(1, width: 1), mux(_ctrlSignals_T_39, lit(1, width: 1), _ctrlSignals_T_606))
    _ctrlSignals_T_610 <= mux(_ctrlSignals_T_33, lit(0, width: 1), mux(_ctrlSignals_T_35, lit(0, width: 1), _ctrlSignals_T_608))
    _ctrlSignals_T_612 <= mux(_ctrlSignals_T_29, lit(1, width: 1), mux(_ctrlSignals_T_31, lit(0, width: 1), _ctrlSignals_T_610))
    _ctrlSignals_T_614 <= mux(_ctrlSignals_T_25, lit(1, width: 1), mux(_ctrlSignals_T_27, lit(1, width: 1), _ctrlSignals_T_612))
    _ctrlSignals_T_616 <= mux(_ctrlSignals_T_21, lit(1, width: 1), mux(_ctrlSignals_T_23, lit(1, width: 1), _ctrlSignals_T_614))
    _ctrlSignals_T_618 <= mux(_ctrlSignals_T_17, lit(0, width: 1), mux(_ctrlSignals_T_19, lit(0, width: 1), _ctrlSignals_T_616))
    _ctrlSignals_T_620 <= mux(_ctrlSignals_T_13, lit(0, width: 1), mux(_ctrlSignals_T_15, lit(0, width: 1), _ctrlSignals_T_618))
    _ctrlSignals_T_622 <= mux(_ctrlSignals_T_9, lit(0, width: 1), mux(_ctrlSignals_T_11, lit(0, width: 1), _ctrlSignals_T_620))
    _ctrlSignals_T_624 <= mux(_ctrlSignals_T_5, lit(1, width: 1), mux(_ctrlSignals_T_7, lit(1, width: 1), _ctrlSignals_T_622))
    ctrlSignals_10 <= mux(_ctrlSignals_T_1, lit(1, width: 1), mux(_ctrlSignals_T_3, lit(1, width: 1), _ctrlSignals_T_624))
    _ctrlSignals_T_628 <= mux(_ctrlSignals_T_93, lit(4, width: 3), mux(_ctrlSignals_T_95, lit(4, width: 3), lit(0, width: 3)))
    _ctrlSignals_T_630 <= mux(_ctrlSignals_T_89, lit(3, width: 3), mux(_ctrlSignals_T_91, lit(4, width: 3), _ctrlSignals_T_628))
    _ctrlSignals_T_632 <= mux(_ctrlSignals_T_85, lit(1, width: 3), mux(_ctrlSignals_T_87, lit(2, width: 3), _ctrlSignals_T_630))
    _ctrlSignals_T_634 <= mux(_ctrlSignals_T_81, lit(2, width: 3), mux(_ctrlSignals_T_83, lit(3, width: 3), _ctrlSignals_T_632))
    _ctrlSignals_T_636 <= mux(_ctrlSignals_T_77, lit(0, width: 3), mux(_ctrlSignals_T_79, lit(1, width: 3), _ctrlSignals_T_634))
    _ctrlSignals_T_638 <= mux(_ctrlSignals_T_73, lit(0, width: 3), mux(_ctrlSignals_T_75, lit(0, width: 3), _ctrlSignals_T_636))
    _ctrlSignals_T_640 <= mux(_ctrlSignals_T_69, lit(0, width: 3), mux(_ctrlSignals_T_71, lit(0, width: 3), _ctrlSignals_T_638))
    _ctrlSignals_T_642 <= mux(_ctrlSignals_T_65, lit(0, width: 3), mux(_ctrlSignals_T_67, lit(0, width: 3), _ctrlSignals_T_640))
    _ctrlSignals_T_644 <= mux(_ctrlSignals_T_61, lit(0, width: 3), mux(_ctrlSignals_T_63, lit(0, width: 3), _ctrlSignals_T_642))
    _ctrlSignals_T_646 <= mux(_ctrlSignals_T_57, lit(0, width: 3), mux(_ctrlSignals_T_59, lit(0, width: 3), _ctrlSignals_T_644))
    _ctrlSignals_T_648 <= mux(_ctrlSignals_T_53, lit(0, width: 3), mux(_ctrlSignals_T_55, lit(0, width: 3), _ctrlSignals_T_646))
    _ctrlSignals_T_650 <= mux(_ctrlSignals_T_49, lit(0, width: 3), mux(_ctrlSignals_T_51, lit(0, width: 3), _ctrlSignals_T_648))
    _ctrlSignals_T_652 <= mux(_ctrlSignals_T_45, lit(0, width: 3), mux(_ctrlSignals_T_47, lit(0, width: 3), _ctrlSignals_T_650))
    _ctrlSignals_T_654 <= mux(_ctrlSignals_T_41, lit(0, width: 3), mux(_ctrlSignals_T_43, lit(0, width: 3), _ctrlSignals_T_652))
    _ctrlSignals_T_656 <= mux(_ctrlSignals_T_37, lit(0, width: 3), mux(_ctrlSignals_T_39, lit(0, width: 3), _ctrlSignals_T_654))
    _ctrlSignals_T_658 <= mux(_ctrlSignals_T_33, lit(0, width: 3), mux(_ctrlSignals_T_35, lit(0, width: 3), _ctrlSignals_T_656))
    _ctrlSignals_T_660 <= mux(_ctrlSignals_T_29, lit(0, width: 3), mux(_ctrlSignals_T_31, lit(0, width: 3), _ctrlSignals_T_658))
    _ctrlSignals_T_662 <= mux(_ctrlSignals_T_25, lit(0, width: 3), mux(_ctrlSignals_T_27, lit(0, width: 3), _ctrlSignals_T_660))
    _ctrlSignals_T_664 <= mux(_ctrlSignals_T_21, lit(0, width: 3), mux(_ctrlSignals_T_23, lit(0, width: 3), _ctrlSignals_T_662))
    _ctrlSignals_T_666 <= mux(_ctrlSignals_T_17, lit(0, width: 3), mux(_ctrlSignals_T_19, lit(0, width: 3), _ctrlSignals_T_664))
    _ctrlSignals_T_668 <= mux(_ctrlSignals_T_13, lit(0, width: 3), mux(_ctrlSignals_T_15, lit(0, width: 3), _ctrlSignals_T_666))
    _ctrlSignals_T_670 <= mux(_ctrlSignals_T_9, lit(0, width: 3), mux(_ctrlSignals_T_11, lit(0, width: 3), _ctrlSignals_T_668))
    _ctrlSignals_T_672 <= mux(_ctrlSignals_T_5, lit(0, width: 3), mux(_ctrlSignals_T_7, lit(0, width: 3), _ctrlSignals_T_670))
    ctrlSignals_11 <= mux(_ctrlSignals_T_1, lit(0, width: 3), mux(_ctrlSignals_T_3, lit(0, width: 3), _ctrlSignals_T_672))
    _ctrlSignals_T_675 <= mux(_ctrlSignals_T_95, lit(0, width: 1), mux(_ctrlSignals_T_97, lit(0, width: 1), lit(1, width: 1)))
    _ctrlSignals_T_677 <= mux(_ctrlSignals_T_91, lit(0, width: 1), mux(_ctrlSignals_T_93, lit(0, width: 1), _ctrlSignals_T_675))
    _ctrlSignals_T_679 <= mux(_ctrlSignals_T_87, lit(0, width: 1), mux(_ctrlSignals_T_89, lit(0, width: 1), _ctrlSignals_T_677))
    _ctrlSignals_T_681 <= mux(_ctrlSignals_T_83, lit(0, width: 1), mux(_ctrlSignals_T_85, lit(0, width: 1), _ctrlSignals_T_679))
    _ctrlSignals_T_683 <= mux(_ctrlSignals_T_79, lit(0, width: 1), mux(_ctrlSignals_T_81, lit(0, width: 1), _ctrlSignals_T_681))
    _ctrlSignals_T_685 <= mux(_ctrlSignals_T_75, lit(0, width: 1), mux(_ctrlSignals_T_77, lit(0, width: 1), _ctrlSignals_T_683))
    _ctrlSignals_T_687 <= mux(_ctrlSignals_T_71, lit(0, width: 1), mux(_ctrlSignals_T_73, lit(0, width: 1), _ctrlSignals_T_685))
    _ctrlSignals_T_689 <= mux(_ctrlSignals_T_67, lit(0, width: 1), mux(_ctrlSignals_T_69, lit(0, width: 1), _ctrlSignals_T_687))
    _ctrlSignals_T_691 <= mux(_ctrlSignals_T_63, lit(0, width: 1), mux(_ctrlSignals_T_65, lit(0, width: 1), _ctrlSignals_T_689))
    _ctrlSignals_T_693 <= mux(_ctrlSignals_T_59, lit(0, width: 1), mux(_ctrlSignals_T_61, lit(0, width: 1), _ctrlSignals_T_691))
    _ctrlSignals_T_695 <= mux(_ctrlSignals_T_55, lit(0, width: 1), mux(_ctrlSignals_T_57, lit(0, width: 1), _ctrlSignals_T_693))
    _ctrlSignals_T_697 <= mux(_ctrlSignals_T_51, lit(0, width: 1), mux(_ctrlSignals_T_53, lit(0, width: 1), _ctrlSignals_T_695))
    _ctrlSignals_T_699 <= mux(_ctrlSignals_T_47, lit(0, width: 1), mux(_ctrlSignals_T_49, lit(0, width: 1), _ctrlSignals_T_697))
    _ctrlSignals_T_701 <= mux(_ctrlSignals_T_43, lit(0, width: 1), mux(_ctrlSignals_T_45, lit(0, width: 1), _ctrlSignals_T_699))
    _ctrlSignals_T_703 <= mux(_ctrlSignals_T_39, lit(0, width: 1), mux(_ctrlSignals_T_41, lit(0, width: 1), _ctrlSignals_T_701))
    _ctrlSignals_T_705 <= mux(_ctrlSignals_T_35, lit(0, width: 1), mux(_ctrlSignals_T_37, lit(0, width: 1), _ctrlSignals_T_703))
    _ctrlSignals_T_707 <= mux(_ctrlSignals_T_31, lit(0, width: 1), mux(_ctrlSignals_T_33, lit(0, width: 1), _ctrlSignals_T_705))
    _ctrlSignals_T_709 <= mux(_ctrlSignals_T_27, lit(0, width: 1), mux(_ctrlSignals_T_29, lit(0, width: 1), _ctrlSignals_T_707))
    _ctrlSignals_T_711 <= mux(_ctrlSignals_T_23, lit(0, width: 1), mux(_ctrlSignals_T_25, lit(0, width: 1), _ctrlSignals_T_709))
    _ctrlSignals_T_713 <= mux(_ctrlSignals_T_19, lit(0, width: 1), mux(_ctrlSignals_T_21, lit(0, width: 1), _ctrlSignals_T_711))
    _ctrlSignals_T_715 <= mux(_ctrlSignals_T_15, lit(0, width: 1), mux(_ctrlSignals_T_17, lit(0, width: 1), _ctrlSignals_T_713))
    _ctrlSignals_T_717 <= mux(_ctrlSignals_T_11, lit(0, width: 1), mux(_ctrlSignals_T_13, lit(0, width: 1), _ctrlSignals_T_715))
    _ctrlSignals_T_719 <= mux(_ctrlSignals_T_7, lit(0, width: 1), mux(_ctrlSignals_T_9, lit(0, width: 1), _ctrlSignals_T_717))
    _ctrlSignals_T_721 <= mux(_ctrlSignals_T_3, lit(0, width: 1), mux(_ctrlSignals_T_5, lit(0, width: 1), _ctrlSignals_T_719))
    ctrlSignals_12 <= mux(_ctrlSignals_T_1, lit(0, width: 1), _ctrlSignals_T_721)
    io_pc_sel <= ctrlSignals_0
    io_inst_kill <= ctrlSignals_6
    io_A_sel <= ctrlSignals_1
    io_B_sel <= ctrlSignals_2
    io_imm_sel <= ctrlSignals_3
    io_alu_op <= ctrlSignals_4
    io_br_type <= ctrlSignals_5
    io_st_type <= ctrlSignals_7
    io_ld_type <= ctrlSignals_8
    io_wb_sel <= ctrlSignals_9
    io_wb_en <= ctrlSignals_10
    io_csr_cmd <= ctrlSignals_11
    io_illegal <= ctrlSignals_12
  end
end

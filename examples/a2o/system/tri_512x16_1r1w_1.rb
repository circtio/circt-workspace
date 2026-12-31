# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2022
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
# //*****************************************************************************
# //  Description:  Tri Array Wrapper
# //
# //*****************************************************************************
#
# // sim version, clk1x

# dev/verilog/trilib/tri_512x16_1r1w_1.v:40 (fixed configuration)
class Tri512x161r1w1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "tri_512x16_1r1w_1"
  end

  input :vdd
  input :vcs
  input :gnd
  input :clk
  input :rst
  input :rd_act
  input :wr_act
  input :lcb_d_mode_dc
  input :lcb_clkoff_dc_b
  input :lcb_mpw1_dc_b, width: 5
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc, width: 5
  input :ccflush_dc
  input :scan_dis_dc_b
  input :scan_diag_dc
  input :func_scan_in
  output :func_scan_out
  input :lcb_sg_0
  input :lcb_sl_thold_0_b
  input :lcb_time_sl_thold_0
  input :lcb_abst_sl_thold_0
  input :lcb_ary_nsl_thold_0
  input :lcb_repr_sl_thold_0
  input :time_scan_in
  output :time_scan_out
  input :abst_scan_in
  output :abst_scan_out
  input :repr_scan_in
  output :repr_scan_out
  input :abist_di, width: 4
  input :abist_bw_odd
  input :abist_bw_even
  input :abist_wr_adr, width: 7
  input :wr_abst_act
  input :abist_rd0_adr, width: 7
  input :rd0_abst_act
  input :tc_lbist_ary_wrt_thru_dc
  input :abist_ena_1
  input :abist_g8t_rd0_comp_ena
  input :abist_raw_dc_b
  input :obs0_abist_cmp, width: 4
  input :lcb_bolt_sl_thold_0
  input :pc_bo_enable_2
  input :pc_bo_reset
  input :pc_bo_unload
  input :pc_bo_repair
  input :pc_bo_shdata
  input :pc_bo_select
  output :bo_pc_failout
  output :bo_pc_diagloop
  input :tri_lcb_mpw1_dc_b
  input :tri_lcb_mpw2_dc_b
  input :tri_lcb_delay_lclkr_dc
  input :tri_lcb_clkoff_dc_b
  input :tri_lcb_act_dis_dc
  input :bw, width: 16
  input :wr_adr, width: 9
  input :rd_adr, width: 9
  input :di, width: 16
  output :dout, width: 16

  wire :b0addra, width: 9
  wire :b0addrb, width: 9
  wire :wea
  wire :web
  wire :wren_a
  wire :w_data_in_0, width: 16
  wire :r_data_out_0_bram, width: 16
  wire :r_data_out_1_q, width: 16
  wire :unused
  wire :i, width: 32
  wire :loc_0_dat, width: 16
  wire :loc_1_dat, width: 16
  wire :loc_2_dat, width: 16
  wire :loc_3_dat, width: 16
  wire :loc_4_dat, width: 16
  wire :loc_5_dat, width: 16
  wire :loc_6_dat, width: 16
  wire :loc_7_dat, width: 16
  wire :loc_8_dat, width: 16
  wire :loc_9_dat, width: 16
  wire :loc_10_dat, width: 16
  wire :loc_11_dat, width: 16
  wire :loc_12_dat, width: 16
  wire :loc_13_dat, width: 16
  wire :loc_14_dat, width: 16
  wire :loc_15_dat, width: 16
  wire :loc_16_dat, width: 16
  wire :loc_17_dat, width: 16
  wire :loc_18_dat, width: 16
  wire :loc_19_dat, width: 16
  wire :loc_20_dat, width: 16
  wire :loc_21_dat, width: 16
  wire :loc_22_dat, width: 16
  wire :loc_23_dat, width: 16
  wire :loc_24_dat, width: 16
  wire :loc_25_dat, width: 16
  wire :loc_26_dat, width: 16
  wire :loc_27_dat, width: 16
  wire :loc_28_dat, width: 16
  wire :loc_29_dat, width: 16
  wire :loc_30_dat, width: 16
  wire :loc_31_dat, width: 16
  wire :loc_32_dat, width: 16
  wire :loc_33_dat, width: 16
  wire :loc_34_dat, width: 16
  wire :loc_35_dat, width: 16
  wire :loc_36_dat, width: 16
  wire :loc_37_dat, width: 16
  wire :loc_38_dat, width: 16
  wire :loc_39_dat, width: 16
  wire :loc_40_dat, width: 16
  wire :loc_41_dat, width: 16
  wire :loc_42_dat, width: 16
  wire :loc_43_dat, width: 16
  wire :loc_44_dat, width: 16
  wire :loc_45_dat, width: 16
  wire :loc_46_dat, width: 16
  wire :loc_47_dat, width: 16
  wire :loc_48_dat, width: 16
  wire :loc_49_dat, width: 16
  wire :loc_50_dat, width: 16
  wire :loc_51_dat, width: 16
  wire :loc_52_dat, width: 16
  wire :loc_53_dat, width: 16
  wire :loc_54_dat, width: 16
  wire :loc_55_dat, width: 16
  wire :loc_56_dat, width: 16
  wire :loc_57_dat, width: 16
  wire :loc_58_dat, width: 16
  wire :loc_59_dat, width: 16
  wire :loc_60_dat, width: 16
  wire :loc_61_dat, width: 16
  wire :loc_62_dat, width: 16
  wire :loc_63_dat, width: 16
  wire :loc_64_dat, width: 16
  wire :loc_65_dat, width: 16
  wire :loc_66_dat, width: 16
  wire :loc_67_dat, width: 16
  wire :loc_68_dat, width: 16
  wire :loc_69_dat, width: 16
  wire :loc_70_dat, width: 16
  wire :loc_71_dat, width: 16
  wire :loc_72_dat, width: 16
  wire :loc_73_dat, width: 16
  wire :loc_74_dat, width: 16
  wire :loc_75_dat, width: 16
  wire :loc_76_dat, width: 16
  wire :loc_77_dat, width: 16
  wire :loc_78_dat, width: 16
  wire :loc_79_dat, width: 16
  wire :loc_80_dat, width: 16
  wire :loc_81_dat, width: 16
  wire :loc_82_dat, width: 16
  wire :loc_83_dat, width: 16
  wire :loc_84_dat, width: 16
  wire :loc_85_dat, width: 16
  wire :loc_86_dat, width: 16
  wire :loc_87_dat, width: 16
  wire :loc_88_dat, width: 16
  wire :loc_89_dat, width: 16
  wire :loc_90_dat, width: 16
  wire :loc_91_dat, width: 16
  wire :loc_92_dat, width: 16
  wire :loc_93_dat, width: 16
  wire :loc_94_dat, width: 16
  wire :loc_95_dat, width: 16
  wire :loc_96_dat, width: 16
  wire :loc_97_dat, width: 16
  wire :loc_98_dat, width: 16
  wire :loc_99_dat, width: 16
  wire :loc_100_dat, width: 16
  wire :loc_101_dat, width: 16
  wire :loc_102_dat, width: 16
  wire :loc_103_dat, width: 16
  wire :loc_104_dat, width: 16
  wire :loc_105_dat, width: 16
  wire :loc_106_dat, width: 16
  wire :loc_107_dat, width: 16
  wire :loc_108_dat, width: 16
  wire :loc_109_dat, width: 16
  wire :loc_110_dat, width: 16
  wire :loc_111_dat, width: 16
  wire :loc_112_dat, width: 16
  wire :loc_113_dat, width: 16
  wire :loc_114_dat, width: 16
  wire :loc_115_dat, width: 16
  wire :loc_116_dat, width: 16
  wire :loc_117_dat, width: 16
  wire :loc_118_dat, width: 16
  wire :loc_119_dat, width: 16
  wire :loc_120_dat, width: 16
  wire :loc_121_dat, width: 16
  wire :loc_122_dat, width: 16
  wire :loc_123_dat, width: 16
  wire :loc_124_dat, width: 16
  wire :loc_125_dat, width: 16
  wire :loc_126_dat, width: 16
  wire :loc_127_dat, width: 16
  wire :loc_128_dat, width: 16
  wire :loc_129_dat, width: 16
  wire :loc_130_dat, width: 16
  wire :loc_131_dat, width: 16
  wire :loc_132_dat, width: 16
  wire :loc_133_dat, width: 16
  wire :loc_134_dat, width: 16
  wire :loc_135_dat, width: 16
  wire :loc_136_dat, width: 16
  wire :loc_137_dat, width: 16
  wire :loc_138_dat, width: 16
  wire :loc_139_dat, width: 16
  wire :loc_140_dat, width: 16
  wire :loc_141_dat, width: 16
  wire :loc_142_dat, width: 16
  wire :loc_143_dat, width: 16
  wire :loc_144_dat, width: 16
  wire :loc_145_dat, width: 16
  wire :loc_146_dat, width: 16
  wire :loc_147_dat, width: 16
  wire :loc_148_dat, width: 16
  wire :loc_149_dat, width: 16
  wire :loc_150_dat, width: 16
  wire :loc_151_dat, width: 16
  wire :loc_152_dat, width: 16
  wire :loc_153_dat, width: 16
  wire :loc_154_dat, width: 16
  wire :loc_155_dat, width: 16
  wire :loc_156_dat, width: 16
  wire :loc_157_dat, width: 16
  wire :loc_158_dat, width: 16
  wire :loc_159_dat, width: 16
  wire :loc_160_dat, width: 16
  wire :loc_161_dat, width: 16
  wire :loc_162_dat, width: 16
  wire :loc_163_dat, width: 16
  wire :loc_164_dat, width: 16
  wire :loc_165_dat, width: 16
  wire :loc_166_dat, width: 16
  wire :loc_167_dat, width: 16
  wire :loc_168_dat, width: 16
  wire :loc_169_dat, width: 16
  wire :loc_170_dat, width: 16
  wire :loc_171_dat, width: 16
  wire :loc_172_dat, width: 16
  wire :loc_173_dat, width: 16
  wire :loc_174_dat, width: 16
  wire :loc_175_dat, width: 16
  wire :loc_176_dat, width: 16
  wire :loc_177_dat, width: 16
  wire :loc_178_dat, width: 16
  wire :loc_179_dat, width: 16
  wire :loc_180_dat, width: 16
  wire :loc_181_dat, width: 16
  wire :loc_182_dat, width: 16
  wire :loc_183_dat, width: 16
  wire :loc_184_dat, width: 16
  wire :loc_185_dat, width: 16
  wire :loc_186_dat, width: 16
  wire :loc_187_dat, width: 16
  wire :loc_188_dat, width: 16
  wire :loc_189_dat, width: 16
  wire :loc_190_dat, width: 16
  wire :loc_191_dat, width: 16
  wire :loc_192_dat, width: 16
  wire :loc_193_dat, width: 16
  wire :loc_194_dat, width: 16
  wire :loc_195_dat, width: 16
  wire :loc_196_dat, width: 16
  wire :loc_197_dat, width: 16
  wire :loc_198_dat, width: 16
  wire :loc_199_dat, width: 16
  wire :loc_200_dat, width: 16
  wire :loc_201_dat, width: 16
  wire :loc_202_dat, width: 16
  wire :loc_203_dat, width: 16
  wire :loc_204_dat, width: 16
  wire :loc_205_dat, width: 16
  wire :loc_206_dat, width: 16
  wire :loc_207_dat, width: 16
  wire :loc_208_dat, width: 16
  wire :loc_209_dat, width: 16
  wire :loc_210_dat, width: 16
  wire :loc_211_dat, width: 16
  wire :loc_212_dat, width: 16
  wire :loc_213_dat, width: 16
  wire :loc_214_dat, width: 16
  wire :loc_215_dat, width: 16
  wire :loc_216_dat, width: 16
  wire :loc_217_dat, width: 16
  wire :loc_218_dat, width: 16
  wire :loc_219_dat, width: 16
  wire :loc_220_dat, width: 16
  wire :loc_221_dat, width: 16
  wire :loc_222_dat, width: 16
  wire :loc_223_dat, width: 16
  wire :loc_224_dat, width: 16
  wire :loc_225_dat, width: 16
  wire :loc_226_dat, width: 16
  wire :loc_227_dat, width: 16
  wire :loc_228_dat, width: 16
  wire :loc_229_dat, width: 16
  wire :loc_230_dat, width: 16
  wire :loc_231_dat, width: 16
  wire :loc_232_dat, width: 16
  wire :loc_233_dat, width: 16
  wire :loc_234_dat, width: 16
  wire :loc_235_dat, width: 16
  wire :loc_236_dat, width: 16
  wire :loc_237_dat, width: 16
  wire :loc_238_dat, width: 16
  wire :loc_239_dat, width: 16
  wire :loc_240_dat, width: 16
  wire :loc_241_dat, width: 16
  wire :loc_242_dat, width: 16
  wire :loc_243_dat, width: 16
  wire :loc_244_dat, width: 16
  wire :loc_245_dat, width: 16
  wire :loc_246_dat, width: 16
  wire :loc_247_dat, width: 16
  wire :loc_248_dat, width: 16
  wire :loc_249_dat, width: 16
  wire :loc_250_dat, width: 16
  wire :loc_251_dat, width: 16
  wire :loc_252_dat, width: 16
  wire :loc_253_dat, width: 16
  wire :loc_254_dat, width: 16
  wire :loc_255_dat, width: 16
  wire :loc_256_dat, width: 16
  wire :loc_257_dat, width: 16
  wire :loc_258_dat, width: 16
  wire :loc_259_dat, width: 16
  wire :loc_260_dat, width: 16
  wire :loc_261_dat, width: 16
  wire :loc_262_dat, width: 16
  wire :loc_263_dat, width: 16
  wire :loc_264_dat, width: 16
  wire :loc_265_dat, width: 16
  wire :loc_266_dat, width: 16
  wire :loc_267_dat, width: 16
  wire :loc_268_dat, width: 16
  wire :loc_269_dat, width: 16
  wire :loc_270_dat, width: 16
  wire :loc_271_dat, width: 16
  wire :loc_272_dat, width: 16
  wire :loc_273_dat, width: 16
  wire :loc_274_dat, width: 16
  wire :loc_275_dat, width: 16
  wire :loc_276_dat, width: 16
  wire :loc_277_dat, width: 16
  wire :loc_278_dat, width: 16
  wire :loc_279_dat, width: 16
  wire :loc_280_dat, width: 16
  wire :loc_281_dat, width: 16
  wire :loc_282_dat, width: 16
  wire :loc_283_dat, width: 16
  wire :loc_284_dat, width: 16
  wire :loc_285_dat, width: 16
  wire :loc_286_dat, width: 16
  wire :loc_287_dat, width: 16
  wire :loc_288_dat, width: 16
  wire :loc_289_dat, width: 16
  wire :loc_290_dat, width: 16
  wire :loc_291_dat, width: 16
  wire :loc_292_dat, width: 16
  wire :loc_293_dat, width: 16
  wire :loc_294_dat, width: 16
  wire :loc_295_dat, width: 16
  wire :loc_296_dat, width: 16
  wire :loc_297_dat, width: 16
  wire :loc_298_dat, width: 16
  wire :loc_299_dat, width: 16
  wire :loc_300_dat, width: 16
  wire :loc_301_dat, width: 16
  wire :loc_302_dat, width: 16
  wire :loc_303_dat, width: 16
  wire :loc_304_dat, width: 16
  wire :loc_305_dat, width: 16
  wire :loc_306_dat, width: 16
  wire :loc_307_dat, width: 16
  wire :loc_308_dat, width: 16
  wire :loc_309_dat, width: 16
  wire :loc_310_dat, width: 16
  wire :loc_311_dat, width: 16
  wire :loc_312_dat, width: 16
  wire :loc_313_dat, width: 16
  wire :loc_314_dat, width: 16
  wire :loc_315_dat, width: 16
  wire :loc_316_dat, width: 16
  wire :loc_317_dat, width: 16
  wire :loc_318_dat, width: 16
  wire :loc_319_dat, width: 16
  wire :loc_320_dat, width: 16
  wire :loc_321_dat, width: 16
  wire :loc_322_dat, width: 16
  wire :loc_323_dat, width: 16
  wire :loc_324_dat, width: 16
  wire :loc_325_dat, width: 16
  wire :loc_326_dat, width: 16
  wire :loc_327_dat, width: 16
  wire :loc_328_dat, width: 16
  wire :loc_329_dat, width: 16
  wire :loc_330_dat, width: 16
  wire :loc_331_dat, width: 16
  wire :loc_332_dat, width: 16
  wire :loc_333_dat, width: 16
  wire :loc_334_dat, width: 16
  wire :loc_335_dat, width: 16
  wire :loc_336_dat, width: 16
  wire :loc_337_dat, width: 16
  wire :loc_338_dat, width: 16
  wire :loc_339_dat, width: 16
  wire :loc_340_dat, width: 16
  wire :loc_341_dat, width: 16
  wire :loc_342_dat, width: 16
  wire :loc_343_dat, width: 16
  wire :loc_344_dat, width: 16
  wire :loc_345_dat, width: 16
  wire :loc_346_dat, width: 16
  wire :loc_347_dat, width: 16
  wire :loc_348_dat, width: 16
  wire :loc_349_dat, width: 16
  wire :loc_350_dat, width: 16
  wire :loc_351_dat, width: 16
  wire :loc_352_dat, width: 16
  wire :loc_353_dat, width: 16
  wire :loc_354_dat, width: 16
  wire :loc_355_dat, width: 16
  wire :loc_356_dat, width: 16
  wire :loc_357_dat, width: 16
  wire :loc_358_dat, width: 16
  wire :loc_359_dat, width: 16
  wire :loc_360_dat, width: 16
  wire :loc_361_dat, width: 16
  wire :loc_362_dat, width: 16
  wire :loc_363_dat, width: 16
  wire :loc_364_dat, width: 16
  wire :loc_365_dat, width: 16
  wire :loc_366_dat, width: 16
  wire :loc_367_dat, width: 16
  wire :loc_368_dat, width: 16
  wire :loc_369_dat, width: 16
  wire :loc_370_dat, width: 16
  wire :loc_371_dat, width: 16
  wire :loc_372_dat, width: 16
  wire :loc_373_dat, width: 16
  wire :loc_374_dat, width: 16
  wire :loc_375_dat, width: 16
  wire :loc_376_dat, width: 16
  wire :loc_377_dat, width: 16
  wire :loc_378_dat, width: 16
  wire :loc_379_dat, width: 16
  wire :loc_380_dat, width: 16
  wire :loc_381_dat, width: 16
  wire :loc_382_dat, width: 16
  wire :loc_383_dat, width: 16
  wire :loc_384_dat, width: 16
  wire :loc_385_dat, width: 16
  wire :loc_386_dat, width: 16
  wire :loc_387_dat, width: 16
  wire :loc_388_dat, width: 16
  wire :loc_389_dat, width: 16
  wire :loc_390_dat, width: 16
  wire :loc_391_dat, width: 16
  wire :loc_392_dat, width: 16
  wire :loc_393_dat, width: 16
  wire :loc_394_dat, width: 16
  wire :loc_395_dat, width: 16
  wire :loc_396_dat, width: 16
  wire :loc_397_dat, width: 16
  wire :loc_398_dat, width: 16
  wire :loc_399_dat, width: 16
  wire :loc_400_dat, width: 16
  wire :loc_401_dat, width: 16
  wire :loc_402_dat, width: 16
  wire :loc_403_dat, width: 16
  wire :loc_404_dat, width: 16
  wire :loc_405_dat, width: 16
  wire :loc_406_dat, width: 16
  wire :loc_407_dat, width: 16
  wire :loc_408_dat, width: 16
  wire :loc_409_dat, width: 16
  wire :loc_410_dat, width: 16
  wire :loc_411_dat, width: 16
  wire :loc_412_dat, width: 16
  wire :loc_413_dat, width: 16
  wire :loc_414_dat, width: 16
  wire :loc_415_dat, width: 16
  wire :loc_416_dat, width: 16
  wire :loc_417_dat, width: 16
  wire :loc_418_dat, width: 16
  wire :loc_419_dat, width: 16
  wire :loc_420_dat, width: 16
  wire :loc_421_dat, width: 16
  wire :loc_422_dat, width: 16
  wire :loc_423_dat, width: 16
  wire :loc_424_dat, width: 16
  wire :loc_425_dat, width: 16
  wire :loc_426_dat, width: 16
  wire :loc_427_dat, width: 16
  wire :loc_428_dat, width: 16
  wire :loc_429_dat, width: 16
  wire :loc_430_dat, width: 16
  wire :loc_431_dat, width: 16
  wire :loc_432_dat, width: 16
  wire :loc_433_dat, width: 16
  wire :loc_434_dat, width: 16
  wire :loc_435_dat, width: 16
  wire :loc_436_dat, width: 16
  wire :loc_437_dat, width: 16
  wire :loc_438_dat, width: 16
  wire :loc_439_dat, width: 16
  wire :loc_440_dat, width: 16
  wire :loc_441_dat, width: 16
  wire :loc_442_dat, width: 16
  wire :loc_443_dat, width: 16
  wire :loc_444_dat, width: 16
  wire :loc_445_dat, width: 16
  wire :loc_446_dat, width: 16
  wire :loc_447_dat, width: 16
  wire :loc_448_dat, width: 16
  wire :loc_449_dat, width: 16
  wire :loc_450_dat, width: 16
  wire :loc_451_dat, width: 16
  wire :loc_452_dat, width: 16
  wire :loc_453_dat, width: 16
  wire :loc_454_dat, width: 16
  wire :loc_455_dat, width: 16
  wire :loc_456_dat, width: 16
  wire :loc_457_dat, width: 16
  wire :loc_458_dat, width: 16
  wire :loc_459_dat, width: 16
  wire :loc_460_dat, width: 16
  wire :loc_461_dat, width: 16
  wire :loc_462_dat, width: 16
  wire :loc_463_dat, width: 16
  wire :loc_464_dat, width: 16
  wire :loc_465_dat, width: 16
  wire :loc_466_dat, width: 16
  wire :loc_467_dat, width: 16
  wire :loc_468_dat, width: 16
  wire :loc_469_dat, width: 16
  wire :loc_470_dat, width: 16
  wire :loc_471_dat, width: 16
  wire :loc_472_dat, width: 16
  wire :loc_473_dat, width: 16
  wire :loc_474_dat, width: 16
  wire :loc_475_dat, width: 16
  wire :loc_476_dat, width: 16
  wire :loc_477_dat, width: 16
  wire :loc_478_dat, width: 16
  wire :loc_479_dat, width: 16
  wire :loc_480_dat, width: 16
  wire :loc_481_dat, width: 16
  wire :loc_482_dat, width: 16
  wire :loc_483_dat, width: 16
  wire :loc_484_dat, width: 16
  wire :loc_485_dat, width: 16
  wire :loc_486_dat, width: 16
  wire :loc_487_dat, width: 16
  wire :loc_488_dat, width: 16
  wire :loc_489_dat, width: 16
  wire :loc_490_dat, width: 16
  wire :loc_491_dat, width: 16
  wire :loc_492_dat, width: 16
  wire :loc_493_dat, width: 16
  wire :loc_494_dat, width: 16
  wire :loc_495_dat, width: 16
  wire :loc_496_dat, width: 16
  wire :loc_497_dat, width: 16
  wire :loc_498_dat, width: 16
  wire :loc_499_dat, width: 16
  wire :loc_500_dat, width: 16
  wire :loc_501_dat, width: 16
  wire :loc_502_dat, width: 16
  wire :loc_503_dat, width: 16
  wire :loc_504_dat, width: 16
  wire :loc_505_dat, width: 16
  wire :loc_506_dat, width: 16
  wire :loc_507_dat, width: 16
  wire :loc_508_dat, width: 16
  wire :loc_509_dat, width: 16
  wire :loc_510_dat, width: 16
  wire :loc_511_dat, width: 16
  wire :w_data_in_0_0_0
  wire :w_data_in_0_1_1
  wire :w_data_in_0_2_2
  wire :w_data_in_0_3_3
  wire :w_data_in_0_4_4
  wire :w_data_in_0_5_5
  wire :w_data_in_0_6_6
  wire :w_data_in_0_7_7
  wire :w_data_in_0_8_8
  wire :w_data_in_0_9_9
  wire :w_data_in_0_10_10
  wire :w_data_in_0_11_11
  wire :w_data_in_0_12_12
  wire :w_data_in_0_13_13
  wire :w_data_in_0_14_14
  wire :w_data_in_0_15_15

  memory :mem, depth: 512, width: 16, initial: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  sync_write :mem, clock: :clk, enable: :wea,
             addr: :b0addra, data: :w_data_in_0

  sequential clock: :clk do
    r_data_out_1_q <= mem_read_expr(:mem, b0addrb, width: 16)
  end

  behavior do
    loc_0_dat <= mem_read_expr(:mem, lit(0, width: 32), width: 16)
    loc_1_dat <= mem_read_expr(:mem, lit(1, width: 32), width: 16)
    loc_2_dat <= mem_read_expr(:mem, lit(2, width: 32), width: 16)
    loc_3_dat <= mem_read_expr(:mem, lit(3, width: 32), width: 16)
    loc_4_dat <= mem_read_expr(:mem, lit(4, width: 32), width: 16)
    loc_5_dat <= mem_read_expr(:mem, lit(5, width: 32), width: 16)
    loc_6_dat <= mem_read_expr(:mem, lit(6, width: 32), width: 16)
    loc_7_dat <= mem_read_expr(:mem, lit(7, width: 32), width: 16)
    loc_8_dat <= mem_read_expr(:mem, lit(8, width: 32), width: 16)
    loc_9_dat <= mem_read_expr(:mem, lit(9, width: 32), width: 16)
    loc_10_dat <= mem_read_expr(:mem, lit(10, width: 32), width: 16)
    loc_11_dat <= mem_read_expr(:mem, lit(11, width: 32), width: 16)
    loc_12_dat <= mem_read_expr(:mem, lit(12, width: 32), width: 16)
    loc_13_dat <= mem_read_expr(:mem, lit(13, width: 32), width: 16)
    loc_14_dat <= mem_read_expr(:mem, lit(14, width: 32), width: 16)
    loc_15_dat <= mem_read_expr(:mem, lit(15, width: 32), width: 16)
    loc_16_dat <= mem_read_expr(:mem, lit(16, width: 32), width: 16)
    loc_17_dat <= mem_read_expr(:mem, lit(17, width: 32), width: 16)
    loc_18_dat <= mem_read_expr(:mem, lit(18, width: 32), width: 16)
    loc_19_dat <= mem_read_expr(:mem, lit(19, width: 32), width: 16)
    loc_20_dat <= mem_read_expr(:mem, lit(20, width: 32), width: 16)
    loc_21_dat <= mem_read_expr(:mem, lit(21, width: 32), width: 16)
    loc_22_dat <= mem_read_expr(:mem, lit(22, width: 32), width: 16)
    loc_23_dat <= mem_read_expr(:mem, lit(23, width: 32), width: 16)
    loc_24_dat <= mem_read_expr(:mem, lit(24, width: 32), width: 16)
    loc_25_dat <= mem_read_expr(:mem, lit(25, width: 32), width: 16)
    loc_26_dat <= mem_read_expr(:mem, lit(26, width: 32), width: 16)
    loc_27_dat <= mem_read_expr(:mem, lit(27, width: 32), width: 16)
    loc_28_dat <= mem_read_expr(:mem, lit(28, width: 32), width: 16)
    loc_29_dat <= mem_read_expr(:mem, lit(29, width: 32), width: 16)
    loc_30_dat <= mem_read_expr(:mem, lit(30, width: 32), width: 16)
    loc_31_dat <= mem_read_expr(:mem, lit(31, width: 32), width: 16)
    loc_32_dat <= mem_read_expr(:mem, lit(32, width: 32), width: 16)
    loc_33_dat <= mem_read_expr(:mem, lit(33, width: 32), width: 16)
    loc_34_dat <= mem_read_expr(:mem, lit(34, width: 32), width: 16)
    loc_35_dat <= mem_read_expr(:mem, lit(35, width: 32), width: 16)
    loc_36_dat <= mem_read_expr(:mem, lit(36, width: 32), width: 16)
    loc_37_dat <= mem_read_expr(:mem, lit(37, width: 32), width: 16)
    loc_38_dat <= mem_read_expr(:mem, lit(38, width: 32), width: 16)
    loc_39_dat <= mem_read_expr(:mem, lit(39, width: 32), width: 16)
    loc_40_dat <= mem_read_expr(:mem, lit(40, width: 32), width: 16)
    loc_41_dat <= mem_read_expr(:mem, lit(41, width: 32), width: 16)
    loc_42_dat <= mem_read_expr(:mem, lit(42, width: 32), width: 16)
    loc_43_dat <= mem_read_expr(:mem, lit(43, width: 32), width: 16)
    loc_44_dat <= mem_read_expr(:mem, lit(44, width: 32), width: 16)
    loc_45_dat <= mem_read_expr(:mem, lit(45, width: 32), width: 16)
    loc_46_dat <= mem_read_expr(:mem, lit(46, width: 32), width: 16)
    loc_47_dat <= mem_read_expr(:mem, lit(47, width: 32), width: 16)
    loc_48_dat <= mem_read_expr(:mem, lit(48, width: 32), width: 16)
    loc_49_dat <= mem_read_expr(:mem, lit(49, width: 32), width: 16)
    loc_50_dat <= mem_read_expr(:mem, lit(50, width: 32), width: 16)
    loc_51_dat <= mem_read_expr(:mem, lit(51, width: 32), width: 16)
    loc_52_dat <= mem_read_expr(:mem, lit(52, width: 32), width: 16)
    loc_53_dat <= mem_read_expr(:mem, lit(53, width: 32), width: 16)
    loc_54_dat <= mem_read_expr(:mem, lit(54, width: 32), width: 16)
    loc_55_dat <= mem_read_expr(:mem, lit(55, width: 32), width: 16)
    loc_56_dat <= mem_read_expr(:mem, lit(56, width: 32), width: 16)
    loc_57_dat <= mem_read_expr(:mem, lit(57, width: 32), width: 16)
    loc_58_dat <= mem_read_expr(:mem, lit(58, width: 32), width: 16)
    loc_59_dat <= mem_read_expr(:mem, lit(59, width: 32), width: 16)
    loc_60_dat <= mem_read_expr(:mem, lit(60, width: 32), width: 16)
    loc_61_dat <= mem_read_expr(:mem, lit(61, width: 32), width: 16)
    loc_62_dat <= mem_read_expr(:mem, lit(62, width: 32), width: 16)
    loc_63_dat <= mem_read_expr(:mem, lit(63, width: 32), width: 16)
    loc_64_dat <= mem_read_expr(:mem, lit(64, width: 32), width: 16)
    loc_65_dat <= mem_read_expr(:mem, lit(65, width: 32), width: 16)
    loc_66_dat <= mem_read_expr(:mem, lit(66, width: 32), width: 16)
    loc_67_dat <= mem_read_expr(:mem, lit(67, width: 32), width: 16)
    loc_68_dat <= mem_read_expr(:mem, lit(68, width: 32), width: 16)
    loc_69_dat <= mem_read_expr(:mem, lit(69, width: 32), width: 16)
    loc_70_dat <= mem_read_expr(:mem, lit(70, width: 32), width: 16)
    loc_71_dat <= mem_read_expr(:mem, lit(71, width: 32), width: 16)
    loc_72_dat <= mem_read_expr(:mem, lit(72, width: 32), width: 16)
    loc_73_dat <= mem_read_expr(:mem, lit(73, width: 32), width: 16)
    loc_74_dat <= mem_read_expr(:mem, lit(74, width: 32), width: 16)
    loc_75_dat <= mem_read_expr(:mem, lit(75, width: 32), width: 16)
    loc_76_dat <= mem_read_expr(:mem, lit(76, width: 32), width: 16)
    loc_77_dat <= mem_read_expr(:mem, lit(77, width: 32), width: 16)
    loc_78_dat <= mem_read_expr(:mem, lit(78, width: 32), width: 16)
    loc_79_dat <= mem_read_expr(:mem, lit(79, width: 32), width: 16)
    loc_80_dat <= mem_read_expr(:mem, lit(80, width: 32), width: 16)
    loc_81_dat <= mem_read_expr(:mem, lit(81, width: 32), width: 16)
    loc_82_dat <= mem_read_expr(:mem, lit(82, width: 32), width: 16)
    loc_83_dat <= mem_read_expr(:mem, lit(83, width: 32), width: 16)
    loc_84_dat <= mem_read_expr(:mem, lit(84, width: 32), width: 16)
    loc_85_dat <= mem_read_expr(:mem, lit(85, width: 32), width: 16)
    loc_86_dat <= mem_read_expr(:mem, lit(86, width: 32), width: 16)
    loc_87_dat <= mem_read_expr(:mem, lit(87, width: 32), width: 16)
    loc_88_dat <= mem_read_expr(:mem, lit(88, width: 32), width: 16)
    loc_89_dat <= mem_read_expr(:mem, lit(89, width: 32), width: 16)
    loc_90_dat <= mem_read_expr(:mem, lit(90, width: 32), width: 16)
    loc_91_dat <= mem_read_expr(:mem, lit(91, width: 32), width: 16)
    loc_92_dat <= mem_read_expr(:mem, lit(92, width: 32), width: 16)
    loc_93_dat <= mem_read_expr(:mem, lit(93, width: 32), width: 16)
    loc_94_dat <= mem_read_expr(:mem, lit(94, width: 32), width: 16)
    loc_95_dat <= mem_read_expr(:mem, lit(95, width: 32), width: 16)
    loc_96_dat <= mem_read_expr(:mem, lit(96, width: 32), width: 16)
    loc_97_dat <= mem_read_expr(:mem, lit(97, width: 32), width: 16)
    loc_98_dat <= mem_read_expr(:mem, lit(98, width: 32), width: 16)
    loc_99_dat <= mem_read_expr(:mem, lit(99, width: 32), width: 16)
    loc_100_dat <= mem_read_expr(:mem, lit(100, width: 32), width: 16)
    loc_101_dat <= mem_read_expr(:mem, lit(101, width: 32), width: 16)
    loc_102_dat <= mem_read_expr(:mem, lit(102, width: 32), width: 16)
    loc_103_dat <= mem_read_expr(:mem, lit(103, width: 32), width: 16)
    loc_104_dat <= mem_read_expr(:mem, lit(104, width: 32), width: 16)
    loc_105_dat <= mem_read_expr(:mem, lit(105, width: 32), width: 16)
    loc_106_dat <= mem_read_expr(:mem, lit(106, width: 32), width: 16)
    loc_107_dat <= mem_read_expr(:mem, lit(107, width: 32), width: 16)
    loc_108_dat <= mem_read_expr(:mem, lit(108, width: 32), width: 16)
    loc_109_dat <= mem_read_expr(:mem, lit(109, width: 32), width: 16)
    loc_110_dat <= mem_read_expr(:mem, lit(110, width: 32), width: 16)
    loc_111_dat <= mem_read_expr(:mem, lit(111, width: 32), width: 16)
    loc_112_dat <= mem_read_expr(:mem, lit(112, width: 32), width: 16)
    loc_113_dat <= mem_read_expr(:mem, lit(113, width: 32), width: 16)
    loc_114_dat <= mem_read_expr(:mem, lit(114, width: 32), width: 16)
    loc_115_dat <= mem_read_expr(:mem, lit(115, width: 32), width: 16)
    loc_116_dat <= mem_read_expr(:mem, lit(116, width: 32), width: 16)
    loc_117_dat <= mem_read_expr(:mem, lit(117, width: 32), width: 16)
    loc_118_dat <= mem_read_expr(:mem, lit(118, width: 32), width: 16)
    loc_119_dat <= mem_read_expr(:mem, lit(119, width: 32), width: 16)
    loc_120_dat <= mem_read_expr(:mem, lit(120, width: 32), width: 16)
    loc_121_dat <= mem_read_expr(:mem, lit(121, width: 32), width: 16)
    loc_122_dat <= mem_read_expr(:mem, lit(122, width: 32), width: 16)
    loc_123_dat <= mem_read_expr(:mem, lit(123, width: 32), width: 16)
    loc_124_dat <= mem_read_expr(:mem, lit(124, width: 32), width: 16)
    loc_125_dat <= mem_read_expr(:mem, lit(125, width: 32), width: 16)
    loc_126_dat <= mem_read_expr(:mem, lit(126, width: 32), width: 16)
    loc_127_dat <= mem_read_expr(:mem, lit(127, width: 32), width: 16)
    loc_128_dat <= mem_read_expr(:mem, lit(128, width: 32), width: 16)
    loc_129_dat <= mem_read_expr(:mem, lit(129, width: 32), width: 16)
    loc_130_dat <= mem_read_expr(:mem, lit(130, width: 32), width: 16)
    loc_131_dat <= mem_read_expr(:mem, lit(131, width: 32), width: 16)
    loc_132_dat <= mem_read_expr(:mem, lit(132, width: 32), width: 16)
    loc_133_dat <= mem_read_expr(:mem, lit(133, width: 32), width: 16)
    loc_134_dat <= mem_read_expr(:mem, lit(134, width: 32), width: 16)
    loc_135_dat <= mem_read_expr(:mem, lit(135, width: 32), width: 16)
    loc_136_dat <= mem_read_expr(:mem, lit(136, width: 32), width: 16)
    loc_137_dat <= mem_read_expr(:mem, lit(137, width: 32), width: 16)
    loc_138_dat <= mem_read_expr(:mem, lit(138, width: 32), width: 16)
    loc_139_dat <= mem_read_expr(:mem, lit(139, width: 32), width: 16)
    loc_140_dat <= mem_read_expr(:mem, lit(140, width: 32), width: 16)
    loc_141_dat <= mem_read_expr(:mem, lit(141, width: 32), width: 16)
    loc_142_dat <= mem_read_expr(:mem, lit(142, width: 32), width: 16)
    loc_143_dat <= mem_read_expr(:mem, lit(143, width: 32), width: 16)
    loc_144_dat <= mem_read_expr(:mem, lit(144, width: 32), width: 16)
    loc_145_dat <= mem_read_expr(:mem, lit(145, width: 32), width: 16)
    loc_146_dat <= mem_read_expr(:mem, lit(146, width: 32), width: 16)
    loc_147_dat <= mem_read_expr(:mem, lit(147, width: 32), width: 16)
    loc_148_dat <= mem_read_expr(:mem, lit(148, width: 32), width: 16)
    loc_149_dat <= mem_read_expr(:mem, lit(149, width: 32), width: 16)
    loc_150_dat <= mem_read_expr(:mem, lit(150, width: 32), width: 16)
    loc_151_dat <= mem_read_expr(:mem, lit(151, width: 32), width: 16)
    loc_152_dat <= mem_read_expr(:mem, lit(152, width: 32), width: 16)
    loc_153_dat <= mem_read_expr(:mem, lit(153, width: 32), width: 16)
    loc_154_dat <= mem_read_expr(:mem, lit(154, width: 32), width: 16)
    loc_155_dat <= mem_read_expr(:mem, lit(155, width: 32), width: 16)
    loc_156_dat <= mem_read_expr(:mem, lit(156, width: 32), width: 16)
    loc_157_dat <= mem_read_expr(:mem, lit(157, width: 32), width: 16)
    loc_158_dat <= mem_read_expr(:mem, lit(158, width: 32), width: 16)
    loc_159_dat <= mem_read_expr(:mem, lit(159, width: 32), width: 16)
    loc_160_dat <= mem_read_expr(:mem, lit(160, width: 32), width: 16)
    loc_161_dat <= mem_read_expr(:mem, lit(161, width: 32), width: 16)
    loc_162_dat <= mem_read_expr(:mem, lit(162, width: 32), width: 16)
    loc_163_dat <= mem_read_expr(:mem, lit(163, width: 32), width: 16)
    loc_164_dat <= mem_read_expr(:mem, lit(164, width: 32), width: 16)
    loc_165_dat <= mem_read_expr(:mem, lit(165, width: 32), width: 16)
    loc_166_dat <= mem_read_expr(:mem, lit(166, width: 32), width: 16)
    loc_167_dat <= mem_read_expr(:mem, lit(167, width: 32), width: 16)
    loc_168_dat <= mem_read_expr(:mem, lit(168, width: 32), width: 16)
    loc_169_dat <= mem_read_expr(:mem, lit(169, width: 32), width: 16)
    loc_170_dat <= mem_read_expr(:mem, lit(170, width: 32), width: 16)
    loc_171_dat <= mem_read_expr(:mem, lit(171, width: 32), width: 16)
    loc_172_dat <= mem_read_expr(:mem, lit(172, width: 32), width: 16)
    loc_173_dat <= mem_read_expr(:mem, lit(173, width: 32), width: 16)
    loc_174_dat <= mem_read_expr(:mem, lit(174, width: 32), width: 16)
    loc_175_dat <= mem_read_expr(:mem, lit(175, width: 32), width: 16)
    loc_176_dat <= mem_read_expr(:mem, lit(176, width: 32), width: 16)
    loc_177_dat <= mem_read_expr(:mem, lit(177, width: 32), width: 16)
    loc_178_dat <= mem_read_expr(:mem, lit(178, width: 32), width: 16)
    loc_179_dat <= mem_read_expr(:mem, lit(179, width: 32), width: 16)
    loc_180_dat <= mem_read_expr(:mem, lit(180, width: 32), width: 16)
    loc_181_dat <= mem_read_expr(:mem, lit(181, width: 32), width: 16)
    loc_182_dat <= mem_read_expr(:mem, lit(182, width: 32), width: 16)
    loc_183_dat <= mem_read_expr(:mem, lit(183, width: 32), width: 16)
    loc_184_dat <= mem_read_expr(:mem, lit(184, width: 32), width: 16)
    loc_185_dat <= mem_read_expr(:mem, lit(185, width: 32), width: 16)
    loc_186_dat <= mem_read_expr(:mem, lit(186, width: 32), width: 16)
    loc_187_dat <= mem_read_expr(:mem, lit(187, width: 32), width: 16)
    loc_188_dat <= mem_read_expr(:mem, lit(188, width: 32), width: 16)
    loc_189_dat <= mem_read_expr(:mem, lit(189, width: 32), width: 16)
    loc_190_dat <= mem_read_expr(:mem, lit(190, width: 32), width: 16)
    loc_191_dat <= mem_read_expr(:mem, lit(191, width: 32), width: 16)
    loc_192_dat <= mem_read_expr(:mem, lit(192, width: 32), width: 16)
    loc_193_dat <= mem_read_expr(:mem, lit(193, width: 32), width: 16)
    loc_194_dat <= mem_read_expr(:mem, lit(194, width: 32), width: 16)
    loc_195_dat <= mem_read_expr(:mem, lit(195, width: 32), width: 16)
    loc_196_dat <= mem_read_expr(:mem, lit(196, width: 32), width: 16)
    loc_197_dat <= mem_read_expr(:mem, lit(197, width: 32), width: 16)
    loc_198_dat <= mem_read_expr(:mem, lit(198, width: 32), width: 16)
    loc_199_dat <= mem_read_expr(:mem, lit(199, width: 32), width: 16)
    loc_200_dat <= mem_read_expr(:mem, lit(200, width: 32), width: 16)
    loc_201_dat <= mem_read_expr(:mem, lit(201, width: 32), width: 16)
    loc_202_dat <= mem_read_expr(:mem, lit(202, width: 32), width: 16)
    loc_203_dat <= mem_read_expr(:mem, lit(203, width: 32), width: 16)
    loc_204_dat <= mem_read_expr(:mem, lit(204, width: 32), width: 16)
    loc_205_dat <= mem_read_expr(:mem, lit(205, width: 32), width: 16)
    loc_206_dat <= mem_read_expr(:mem, lit(206, width: 32), width: 16)
    loc_207_dat <= mem_read_expr(:mem, lit(207, width: 32), width: 16)
    loc_208_dat <= mem_read_expr(:mem, lit(208, width: 32), width: 16)
    loc_209_dat <= mem_read_expr(:mem, lit(209, width: 32), width: 16)
    loc_210_dat <= mem_read_expr(:mem, lit(210, width: 32), width: 16)
    loc_211_dat <= mem_read_expr(:mem, lit(211, width: 32), width: 16)
    loc_212_dat <= mem_read_expr(:mem, lit(212, width: 32), width: 16)
    loc_213_dat <= mem_read_expr(:mem, lit(213, width: 32), width: 16)
    loc_214_dat <= mem_read_expr(:mem, lit(214, width: 32), width: 16)
    loc_215_dat <= mem_read_expr(:mem, lit(215, width: 32), width: 16)
    loc_216_dat <= mem_read_expr(:mem, lit(216, width: 32), width: 16)
    loc_217_dat <= mem_read_expr(:mem, lit(217, width: 32), width: 16)
    loc_218_dat <= mem_read_expr(:mem, lit(218, width: 32), width: 16)
    loc_219_dat <= mem_read_expr(:mem, lit(219, width: 32), width: 16)
    loc_220_dat <= mem_read_expr(:mem, lit(220, width: 32), width: 16)
    loc_221_dat <= mem_read_expr(:mem, lit(221, width: 32), width: 16)
    loc_222_dat <= mem_read_expr(:mem, lit(222, width: 32), width: 16)
    loc_223_dat <= mem_read_expr(:mem, lit(223, width: 32), width: 16)
    loc_224_dat <= mem_read_expr(:mem, lit(224, width: 32), width: 16)
    loc_225_dat <= mem_read_expr(:mem, lit(225, width: 32), width: 16)
    loc_226_dat <= mem_read_expr(:mem, lit(226, width: 32), width: 16)
    loc_227_dat <= mem_read_expr(:mem, lit(227, width: 32), width: 16)
    loc_228_dat <= mem_read_expr(:mem, lit(228, width: 32), width: 16)
    loc_229_dat <= mem_read_expr(:mem, lit(229, width: 32), width: 16)
    loc_230_dat <= mem_read_expr(:mem, lit(230, width: 32), width: 16)
    loc_231_dat <= mem_read_expr(:mem, lit(231, width: 32), width: 16)
    loc_232_dat <= mem_read_expr(:mem, lit(232, width: 32), width: 16)
    loc_233_dat <= mem_read_expr(:mem, lit(233, width: 32), width: 16)
    loc_234_dat <= mem_read_expr(:mem, lit(234, width: 32), width: 16)
    loc_235_dat <= mem_read_expr(:mem, lit(235, width: 32), width: 16)
    loc_236_dat <= mem_read_expr(:mem, lit(236, width: 32), width: 16)
    loc_237_dat <= mem_read_expr(:mem, lit(237, width: 32), width: 16)
    loc_238_dat <= mem_read_expr(:mem, lit(238, width: 32), width: 16)
    loc_239_dat <= mem_read_expr(:mem, lit(239, width: 32), width: 16)
    loc_240_dat <= mem_read_expr(:mem, lit(240, width: 32), width: 16)
    loc_241_dat <= mem_read_expr(:mem, lit(241, width: 32), width: 16)
    loc_242_dat <= mem_read_expr(:mem, lit(242, width: 32), width: 16)
    loc_243_dat <= mem_read_expr(:mem, lit(243, width: 32), width: 16)
    loc_244_dat <= mem_read_expr(:mem, lit(244, width: 32), width: 16)
    loc_245_dat <= mem_read_expr(:mem, lit(245, width: 32), width: 16)
    loc_246_dat <= mem_read_expr(:mem, lit(246, width: 32), width: 16)
    loc_247_dat <= mem_read_expr(:mem, lit(247, width: 32), width: 16)
    loc_248_dat <= mem_read_expr(:mem, lit(248, width: 32), width: 16)
    loc_249_dat <= mem_read_expr(:mem, lit(249, width: 32), width: 16)
    loc_250_dat <= mem_read_expr(:mem, lit(250, width: 32), width: 16)
    loc_251_dat <= mem_read_expr(:mem, lit(251, width: 32), width: 16)
    loc_252_dat <= mem_read_expr(:mem, lit(252, width: 32), width: 16)
    loc_253_dat <= mem_read_expr(:mem, lit(253, width: 32), width: 16)
    loc_254_dat <= mem_read_expr(:mem, lit(254, width: 32), width: 16)
    loc_255_dat <= mem_read_expr(:mem, lit(255, width: 32), width: 16)
    loc_256_dat <= mem_read_expr(:mem, lit(0x100, width: 32), width: 16)
    loc_257_dat <= mem_read_expr(:mem, lit(0x101, width: 32), width: 16)
    loc_258_dat <= mem_read_expr(:mem, lit(0x102, width: 32), width: 16)
    loc_259_dat <= mem_read_expr(:mem, lit(0x103, width: 32), width: 16)
    loc_260_dat <= mem_read_expr(:mem, lit(0x104, width: 32), width: 16)
    loc_261_dat <= mem_read_expr(:mem, lit(0x105, width: 32), width: 16)
    loc_262_dat <= mem_read_expr(:mem, lit(0x106, width: 32), width: 16)
    loc_263_dat <= mem_read_expr(:mem, lit(0x107, width: 32), width: 16)
    loc_264_dat <= mem_read_expr(:mem, lit(0x108, width: 32), width: 16)
    loc_265_dat <= mem_read_expr(:mem, lit(0x109, width: 32), width: 16)
    loc_266_dat <= mem_read_expr(:mem, lit(0x10a, width: 32), width: 16)
    loc_267_dat <= mem_read_expr(:mem, lit(0x10b, width: 32), width: 16)
    loc_268_dat <= mem_read_expr(:mem, lit(0x10c, width: 32), width: 16)
    loc_269_dat <= mem_read_expr(:mem, lit(0x10d, width: 32), width: 16)
    loc_270_dat <= mem_read_expr(:mem, lit(0x10e, width: 32), width: 16)
    loc_271_dat <= mem_read_expr(:mem, lit(0x10f, width: 32), width: 16)
    loc_272_dat <= mem_read_expr(:mem, lit(0x110, width: 32), width: 16)
    loc_273_dat <= mem_read_expr(:mem, lit(0x111, width: 32), width: 16)
    loc_274_dat <= mem_read_expr(:mem, lit(0x112, width: 32), width: 16)
    loc_275_dat <= mem_read_expr(:mem, lit(0x113, width: 32), width: 16)
    loc_276_dat <= mem_read_expr(:mem, lit(0x114, width: 32), width: 16)
    loc_277_dat <= mem_read_expr(:mem, lit(0x115, width: 32), width: 16)
    loc_278_dat <= mem_read_expr(:mem, lit(0x116, width: 32), width: 16)
    loc_279_dat <= mem_read_expr(:mem, lit(0x117, width: 32), width: 16)
    loc_280_dat <= mem_read_expr(:mem, lit(0x118, width: 32), width: 16)
    loc_281_dat <= mem_read_expr(:mem, lit(0x119, width: 32), width: 16)
    loc_282_dat <= mem_read_expr(:mem, lit(0x11a, width: 32), width: 16)
    loc_283_dat <= mem_read_expr(:mem, lit(0x11b, width: 32), width: 16)
    loc_284_dat <= mem_read_expr(:mem, lit(0x11c, width: 32), width: 16)
    loc_285_dat <= mem_read_expr(:mem, lit(0x11d, width: 32), width: 16)
    loc_286_dat <= mem_read_expr(:mem, lit(0x11e, width: 32), width: 16)
    loc_287_dat <= mem_read_expr(:mem, lit(0x11f, width: 32), width: 16)
    loc_288_dat <= mem_read_expr(:mem, lit(0x120, width: 32), width: 16)
    loc_289_dat <= mem_read_expr(:mem, lit(0x121, width: 32), width: 16)
    loc_290_dat <= mem_read_expr(:mem, lit(0x122, width: 32), width: 16)
    loc_291_dat <= mem_read_expr(:mem, lit(0x123, width: 32), width: 16)
    loc_292_dat <= mem_read_expr(:mem, lit(0x124, width: 32), width: 16)
    loc_293_dat <= mem_read_expr(:mem, lit(0x125, width: 32), width: 16)
    loc_294_dat <= mem_read_expr(:mem, lit(0x126, width: 32), width: 16)
    loc_295_dat <= mem_read_expr(:mem, lit(0x127, width: 32), width: 16)
    loc_296_dat <= mem_read_expr(:mem, lit(0x128, width: 32), width: 16)
    loc_297_dat <= mem_read_expr(:mem, lit(0x129, width: 32), width: 16)
    loc_298_dat <= mem_read_expr(:mem, lit(0x12a, width: 32), width: 16)
    loc_299_dat <= mem_read_expr(:mem, lit(0x12b, width: 32), width: 16)
    loc_300_dat <= mem_read_expr(:mem, lit(0x12c, width: 32), width: 16)
    loc_301_dat <= mem_read_expr(:mem, lit(0x12d, width: 32), width: 16)
    loc_302_dat <= mem_read_expr(:mem, lit(0x12e, width: 32), width: 16)
    loc_303_dat <= mem_read_expr(:mem, lit(0x12f, width: 32), width: 16)
    loc_304_dat <= mem_read_expr(:mem, lit(0x130, width: 32), width: 16)
    loc_305_dat <= mem_read_expr(:mem, lit(0x131, width: 32), width: 16)
    loc_306_dat <= mem_read_expr(:mem, lit(0x132, width: 32), width: 16)
    loc_307_dat <= mem_read_expr(:mem, lit(0x133, width: 32), width: 16)
    loc_308_dat <= mem_read_expr(:mem, lit(0x134, width: 32), width: 16)
    loc_309_dat <= mem_read_expr(:mem, lit(0x135, width: 32), width: 16)
    loc_310_dat <= mem_read_expr(:mem, lit(0x136, width: 32), width: 16)
    loc_311_dat <= mem_read_expr(:mem, lit(0x137, width: 32), width: 16)
    loc_312_dat <= mem_read_expr(:mem, lit(0x138, width: 32), width: 16)
    loc_313_dat <= mem_read_expr(:mem, lit(0x139, width: 32), width: 16)
    loc_314_dat <= mem_read_expr(:mem, lit(0x13a, width: 32), width: 16)
    loc_315_dat <= mem_read_expr(:mem, lit(0x13b, width: 32), width: 16)
    loc_316_dat <= mem_read_expr(:mem, lit(0x13c, width: 32), width: 16)
    loc_317_dat <= mem_read_expr(:mem, lit(0x13d, width: 32), width: 16)
    loc_318_dat <= mem_read_expr(:mem, lit(0x13e, width: 32), width: 16)
    loc_319_dat <= mem_read_expr(:mem, lit(0x13f, width: 32), width: 16)
    loc_320_dat <= mem_read_expr(:mem, lit(0x140, width: 32), width: 16)
    loc_321_dat <= mem_read_expr(:mem, lit(0x141, width: 32), width: 16)
    loc_322_dat <= mem_read_expr(:mem, lit(0x142, width: 32), width: 16)
    loc_323_dat <= mem_read_expr(:mem, lit(0x143, width: 32), width: 16)
    loc_324_dat <= mem_read_expr(:mem, lit(0x144, width: 32), width: 16)
    loc_325_dat <= mem_read_expr(:mem, lit(0x145, width: 32), width: 16)
    loc_326_dat <= mem_read_expr(:mem, lit(0x146, width: 32), width: 16)
    loc_327_dat <= mem_read_expr(:mem, lit(0x147, width: 32), width: 16)
    loc_328_dat <= mem_read_expr(:mem, lit(0x148, width: 32), width: 16)
    loc_329_dat <= mem_read_expr(:mem, lit(0x149, width: 32), width: 16)
    loc_330_dat <= mem_read_expr(:mem, lit(0x14a, width: 32), width: 16)
    loc_331_dat <= mem_read_expr(:mem, lit(0x14b, width: 32), width: 16)
    loc_332_dat <= mem_read_expr(:mem, lit(0x14c, width: 32), width: 16)
    loc_333_dat <= mem_read_expr(:mem, lit(0x14d, width: 32), width: 16)
    loc_334_dat <= mem_read_expr(:mem, lit(0x14e, width: 32), width: 16)
    loc_335_dat <= mem_read_expr(:mem, lit(0x14f, width: 32), width: 16)
    loc_336_dat <= mem_read_expr(:mem, lit(0x150, width: 32), width: 16)
    loc_337_dat <= mem_read_expr(:mem, lit(0x151, width: 32), width: 16)
    loc_338_dat <= mem_read_expr(:mem, lit(0x152, width: 32), width: 16)
    loc_339_dat <= mem_read_expr(:mem, lit(0x153, width: 32), width: 16)
    loc_340_dat <= mem_read_expr(:mem, lit(0x154, width: 32), width: 16)
    loc_341_dat <= mem_read_expr(:mem, lit(0x155, width: 32), width: 16)
    loc_342_dat <= mem_read_expr(:mem, lit(0x156, width: 32), width: 16)
    loc_343_dat <= mem_read_expr(:mem, lit(0x157, width: 32), width: 16)
    loc_344_dat <= mem_read_expr(:mem, lit(0x158, width: 32), width: 16)
    loc_345_dat <= mem_read_expr(:mem, lit(0x159, width: 32), width: 16)
    loc_346_dat <= mem_read_expr(:mem, lit(0x15a, width: 32), width: 16)
    loc_347_dat <= mem_read_expr(:mem, lit(0x15b, width: 32), width: 16)
    loc_348_dat <= mem_read_expr(:mem, lit(0x15c, width: 32), width: 16)
    loc_349_dat <= mem_read_expr(:mem, lit(0x15d, width: 32), width: 16)
    loc_350_dat <= mem_read_expr(:mem, lit(0x15e, width: 32), width: 16)
    loc_351_dat <= mem_read_expr(:mem, lit(0x15f, width: 32), width: 16)
    loc_352_dat <= mem_read_expr(:mem, lit(0x160, width: 32), width: 16)
    loc_353_dat <= mem_read_expr(:mem, lit(0x161, width: 32), width: 16)
    loc_354_dat <= mem_read_expr(:mem, lit(0x162, width: 32), width: 16)
    loc_355_dat <= mem_read_expr(:mem, lit(0x163, width: 32), width: 16)
    loc_356_dat <= mem_read_expr(:mem, lit(0x164, width: 32), width: 16)
    loc_357_dat <= mem_read_expr(:mem, lit(0x165, width: 32), width: 16)
    loc_358_dat <= mem_read_expr(:mem, lit(0x166, width: 32), width: 16)
    loc_359_dat <= mem_read_expr(:mem, lit(0x167, width: 32), width: 16)
    loc_360_dat <= mem_read_expr(:mem, lit(0x168, width: 32), width: 16)
    loc_361_dat <= mem_read_expr(:mem, lit(0x169, width: 32), width: 16)
    loc_362_dat <= mem_read_expr(:mem, lit(0x16a, width: 32), width: 16)
    loc_363_dat <= mem_read_expr(:mem, lit(0x16b, width: 32), width: 16)
    loc_364_dat <= mem_read_expr(:mem, lit(0x16c, width: 32), width: 16)
    loc_365_dat <= mem_read_expr(:mem, lit(0x16d, width: 32), width: 16)
    loc_366_dat <= mem_read_expr(:mem, lit(0x16e, width: 32), width: 16)
    loc_367_dat <= mem_read_expr(:mem, lit(0x16f, width: 32), width: 16)
    loc_368_dat <= mem_read_expr(:mem, lit(0x170, width: 32), width: 16)
    loc_369_dat <= mem_read_expr(:mem, lit(0x171, width: 32), width: 16)
    loc_370_dat <= mem_read_expr(:mem, lit(0x172, width: 32), width: 16)
    loc_371_dat <= mem_read_expr(:mem, lit(0x173, width: 32), width: 16)
    loc_372_dat <= mem_read_expr(:mem, lit(0x174, width: 32), width: 16)
    loc_373_dat <= mem_read_expr(:mem, lit(0x175, width: 32), width: 16)
    loc_374_dat <= mem_read_expr(:mem, lit(0x176, width: 32), width: 16)
    loc_375_dat <= mem_read_expr(:mem, lit(0x177, width: 32), width: 16)
    loc_376_dat <= mem_read_expr(:mem, lit(0x178, width: 32), width: 16)
    loc_377_dat <= mem_read_expr(:mem, lit(0x179, width: 32), width: 16)
    loc_378_dat <= mem_read_expr(:mem, lit(0x17a, width: 32), width: 16)
    loc_379_dat <= mem_read_expr(:mem, lit(0x17b, width: 32), width: 16)
    loc_380_dat <= mem_read_expr(:mem, lit(0x17c, width: 32), width: 16)
    loc_381_dat <= mem_read_expr(:mem, lit(0x17d, width: 32), width: 16)
    loc_382_dat <= mem_read_expr(:mem, lit(0x17e, width: 32), width: 16)
    loc_383_dat <= mem_read_expr(:mem, lit(0x17f, width: 32), width: 16)
    loc_384_dat <= mem_read_expr(:mem, lit(0x180, width: 32), width: 16)
    loc_385_dat <= mem_read_expr(:mem, lit(0x181, width: 32), width: 16)
    loc_386_dat <= mem_read_expr(:mem, lit(0x182, width: 32), width: 16)
    loc_387_dat <= mem_read_expr(:mem, lit(0x183, width: 32), width: 16)
    loc_388_dat <= mem_read_expr(:mem, lit(0x184, width: 32), width: 16)
    loc_389_dat <= mem_read_expr(:mem, lit(0x185, width: 32), width: 16)
    loc_390_dat <= mem_read_expr(:mem, lit(0x186, width: 32), width: 16)
    loc_391_dat <= mem_read_expr(:mem, lit(0x187, width: 32), width: 16)
    loc_392_dat <= mem_read_expr(:mem, lit(0x188, width: 32), width: 16)
    loc_393_dat <= mem_read_expr(:mem, lit(0x189, width: 32), width: 16)
    loc_394_dat <= mem_read_expr(:mem, lit(0x18a, width: 32), width: 16)
    loc_395_dat <= mem_read_expr(:mem, lit(0x18b, width: 32), width: 16)
    loc_396_dat <= mem_read_expr(:mem, lit(0x18c, width: 32), width: 16)
    loc_397_dat <= mem_read_expr(:mem, lit(0x18d, width: 32), width: 16)
    loc_398_dat <= mem_read_expr(:mem, lit(0x18e, width: 32), width: 16)
    loc_399_dat <= mem_read_expr(:mem, lit(0x18f, width: 32), width: 16)
    loc_400_dat <= mem_read_expr(:mem, lit(0x190, width: 32), width: 16)
    loc_401_dat <= mem_read_expr(:mem, lit(0x191, width: 32), width: 16)
    loc_402_dat <= mem_read_expr(:mem, lit(0x192, width: 32), width: 16)
    loc_403_dat <= mem_read_expr(:mem, lit(0x193, width: 32), width: 16)
    loc_404_dat <= mem_read_expr(:mem, lit(0x194, width: 32), width: 16)
    loc_405_dat <= mem_read_expr(:mem, lit(0x195, width: 32), width: 16)
    loc_406_dat <= mem_read_expr(:mem, lit(0x196, width: 32), width: 16)
    loc_407_dat <= mem_read_expr(:mem, lit(0x197, width: 32), width: 16)
    loc_408_dat <= mem_read_expr(:mem, lit(0x198, width: 32), width: 16)
    loc_409_dat <= mem_read_expr(:mem, lit(0x199, width: 32), width: 16)
    loc_410_dat <= mem_read_expr(:mem, lit(0x19a, width: 32), width: 16)
    loc_411_dat <= mem_read_expr(:mem, lit(0x19b, width: 32), width: 16)
    loc_412_dat <= mem_read_expr(:mem, lit(0x19c, width: 32), width: 16)
    loc_413_dat <= mem_read_expr(:mem, lit(0x19d, width: 32), width: 16)
    loc_414_dat <= mem_read_expr(:mem, lit(0x19e, width: 32), width: 16)
    loc_415_dat <= mem_read_expr(:mem, lit(0x19f, width: 32), width: 16)
    loc_416_dat <= mem_read_expr(:mem, lit(0x1a0, width: 32), width: 16)
    loc_417_dat <= mem_read_expr(:mem, lit(0x1a1, width: 32), width: 16)
    loc_418_dat <= mem_read_expr(:mem, lit(0x1a2, width: 32), width: 16)
    loc_419_dat <= mem_read_expr(:mem, lit(0x1a3, width: 32), width: 16)
    loc_420_dat <= mem_read_expr(:mem, lit(0x1a4, width: 32), width: 16)
    loc_421_dat <= mem_read_expr(:mem, lit(0x1a5, width: 32), width: 16)
    loc_422_dat <= mem_read_expr(:mem, lit(0x1a6, width: 32), width: 16)
    loc_423_dat <= mem_read_expr(:mem, lit(0x1a7, width: 32), width: 16)
    loc_424_dat <= mem_read_expr(:mem, lit(0x1a8, width: 32), width: 16)
    loc_425_dat <= mem_read_expr(:mem, lit(0x1a9, width: 32), width: 16)
    loc_426_dat <= mem_read_expr(:mem, lit(0x1aa, width: 32), width: 16)
    loc_427_dat <= mem_read_expr(:mem, lit(0x1ab, width: 32), width: 16)
    loc_428_dat <= mem_read_expr(:mem, lit(0x1ac, width: 32), width: 16)
    loc_429_dat <= mem_read_expr(:mem, lit(0x1ad, width: 32), width: 16)
    loc_430_dat <= mem_read_expr(:mem, lit(0x1ae, width: 32), width: 16)
    loc_431_dat <= mem_read_expr(:mem, lit(0x1af, width: 32), width: 16)
    loc_432_dat <= mem_read_expr(:mem, lit(0x1b0, width: 32), width: 16)
    loc_433_dat <= mem_read_expr(:mem, lit(0x1b1, width: 32), width: 16)
    loc_434_dat <= mem_read_expr(:mem, lit(0x1b2, width: 32), width: 16)
    loc_435_dat <= mem_read_expr(:mem, lit(0x1b3, width: 32), width: 16)
    loc_436_dat <= mem_read_expr(:mem, lit(0x1b4, width: 32), width: 16)
    loc_437_dat <= mem_read_expr(:mem, lit(0x1b5, width: 32), width: 16)
    loc_438_dat <= mem_read_expr(:mem, lit(0x1b6, width: 32), width: 16)
    loc_439_dat <= mem_read_expr(:mem, lit(0x1b7, width: 32), width: 16)
    loc_440_dat <= mem_read_expr(:mem, lit(0x1b8, width: 32), width: 16)
    loc_441_dat <= mem_read_expr(:mem, lit(0x1b9, width: 32), width: 16)
    loc_442_dat <= mem_read_expr(:mem, lit(0x1ba, width: 32), width: 16)
    loc_443_dat <= mem_read_expr(:mem, lit(0x1bb, width: 32), width: 16)
    loc_444_dat <= mem_read_expr(:mem, lit(0x1bc, width: 32), width: 16)
    loc_445_dat <= mem_read_expr(:mem, lit(0x1bd, width: 32), width: 16)
    loc_446_dat <= mem_read_expr(:mem, lit(0x1be, width: 32), width: 16)
    loc_447_dat <= mem_read_expr(:mem, lit(0x1bf, width: 32), width: 16)
    loc_448_dat <= mem_read_expr(:mem, lit(0x1c0, width: 32), width: 16)
    loc_449_dat <= mem_read_expr(:mem, lit(0x1c1, width: 32), width: 16)
    loc_450_dat <= mem_read_expr(:mem, lit(0x1c2, width: 32), width: 16)
    loc_451_dat <= mem_read_expr(:mem, lit(0x1c3, width: 32), width: 16)
    loc_452_dat <= mem_read_expr(:mem, lit(0x1c4, width: 32), width: 16)
    loc_453_dat <= mem_read_expr(:mem, lit(0x1c5, width: 32), width: 16)
    loc_454_dat <= mem_read_expr(:mem, lit(0x1c6, width: 32), width: 16)
    loc_455_dat <= mem_read_expr(:mem, lit(0x1c7, width: 32), width: 16)
    loc_456_dat <= mem_read_expr(:mem, lit(0x1c8, width: 32), width: 16)
    loc_457_dat <= mem_read_expr(:mem, lit(0x1c9, width: 32), width: 16)
    loc_458_dat <= mem_read_expr(:mem, lit(0x1ca, width: 32), width: 16)
    loc_459_dat <= mem_read_expr(:mem, lit(0x1cb, width: 32), width: 16)
    loc_460_dat <= mem_read_expr(:mem, lit(0x1cc, width: 32), width: 16)
    loc_461_dat <= mem_read_expr(:mem, lit(0x1cd, width: 32), width: 16)
    loc_462_dat <= mem_read_expr(:mem, lit(0x1ce, width: 32), width: 16)
    loc_463_dat <= mem_read_expr(:mem, lit(0x1cf, width: 32), width: 16)
    loc_464_dat <= mem_read_expr(:mem, lit(0x1d0, width: 32), width: 16)
    loc_465_dat <= mem_read_expr(:mem, lit(0x1d1, width: 32), width: 16)
    loc_466_dat <= mem_read_expr(:mem, lit(0x1d2, width: 32), width: 16)
    loc_467_dat <= mem_read_expr(:mem, lit(0x1d3, width: 32), width: 16)
    loc_468_dat <= mem_read_expr(:mem, lit(0x1d4, width: 32), width: 16)
    loc_469_dat <= mem_read_expr(:mem, lit(0x1d5, width: 32), width: 16)
    loc_470_dat <= mem_read_expr(:mem, lit(0x1d6, width: 32), width: 16)
    loc_471_dat <= mem_read_expr(:mem, lit(0x1d7, width: 32), width: 16)
    loc_472_dat <= mem_read_expr(:mem, lit(0x1d8, width: 32), width: 16)
    loc_473_dat <= mem_read_expr(:mem, lit(0x1d9, width: 32), width: 16)
    loc_474_dat <= mem_read_expr(:mem, lit(0x1da, width: 32), width: 16)
    loc_475_dat <= mem_read_expr(:mem, lit(0x1db, width: 32), width: 16)
    loc_476_dat <= mem_read_expr(:mem, lit(0x1dc, width: 32), width: 16)
    loc_477_dat <= mem_read_expr(:mem, lit(0x1dd, width: 32), width: 16)
    loc_478_dat <= mem_read_expr(:mem, lit(0x1de, width: 32), width: 16)
    loc_479_dat <= mem_read_expr(:mem, lit(0x1df, width: 32), width: 16)
    loc_480_dat <= mem_read_expr(:mem, lit(0x1e0, width: 32), width: 16)
    loc_481_dat <= mem_read_expr(:mem, lit(0x1e1, width: 32), width: 16)
    loc_482_dat <= mem_read_expr(:mem, lit(0x1e2, width: 32), width: 16)
    loc_483_dat <= mem_read_expr(:mem, lit(0x1e3, width: 32), width: 16)
    loc_484_dat <= mem_read_expr(:mem, lit(0x1e4, width: 32), width: 16)
    loc_485_dat <= mem_read_expr(:mem, lit(0x1e5, width: 32), width: 16)
    loc_486_dat <= mem_read_expr(:mem, lit(0x1e6, width: 32), width: 16)
    loc_487_dat <= mem_read_expr(:mem, lit(0x1e7, width: 32), width: 16)
    loc_488_dat <= mem_read_expr(:mem, lit(0x1e8, width: 32), width: 16)
    loc_489_dat <= mem_read_expr(:mem, lit(0x1e9, width: 32), width: 16)
    loc_490_dat <= mem_read_expr(:mem, lit(0x1ea, width: 32), width: 16)
    loc_491_dat <= mem_read_expr(:mem, lit(0x1eb, width: 32), width: 16)
    loc_492_dat <= mem_read_expr(:mem, lit(0x1ec, width: 32), width: 16)
    loc_493_dat <= mem_read_expr(:mem, lit(0x1ed, width: 32), width: 16)
    loc_494_dat <= mem_read_expr(:mem, lit(0x1ee, width: 32), width: 16)
    loc_495_dat <= mem_read_expr(:mem, lit(0x1ef, width: 32), width: 16)
    loc_496_dat <= mem_read_expr(:mem, lit(0x1f0, width: 32), width: 16)
    loc_497_dat <= mem_read_expr(:mem, lit(0x1f1, width: 32), width: 16)
    loc_498_dat <= mem_read_expr(:mem, lit(0x1f2, width: 32), width: 16)
    loc_499_dat <= mem_read_expr(:mem, lit(0x1f3, width: 32), width: 16)
    loc_500_dat <= mem_read_expr(:mem, lit(0x1f4, width: 32), width: 16)
    loc_501_dat <= mem_read_expr(:mem, lit(0x1f5, width: 32), width: 16)
    loc_502_dat <= mem_read_expr(:mem, lit(0x1f6, width: 32), width: 16)
    loc_503_dat <= mem_read_expr(:mem, lit(0x1f7, width: 32), width: 16)
    loc_504_dat <= mem_read_expr(:mem, lit(0x1f8, width: 32), width: 16)
    loc_505_dat <= mem_read_expr(:mem, lit(0x1f9, width: 32), width: 16)
    loc_506_dat <= mem_read_expr(:mem, lit(0x1fa, width: 32), width: 16)
    loc_507_dat <= mem_read_expr(:mem, lit(0x1fb, width: 32), width: 16)
    loc_508_dat <= mem_read_expr(:mem, lit(0x1fc, width: 32), width: 16)
    loc_509_dat <= mem_read_expr(:mem, lit(0x1fd, width: 32), width: 16)
    loc_510_dat <= mem_read_expr(:mem, lit(0x1fe, width: 32), width: 16)
    loc_511_dat <= mem_read_expr(:mem, lit(0x1ff, width: 32), width: 16)
    b0addra <= wr_adr
    b0addrb <= rd_adr
    wren_a <= ((bw.resize(32) != lit(0, width: 32)) & wr_act)
    wea <= wren_a
    web <= lit(0, width: 1)
    r_data_out_0_bram <= mem_read_expr(:mem, b0addra, width: 16)
    dout <= r_data_out_1_q
    func_scan_out <= func_scan_in
    time_scan_out <= time_scan_in
    abst_scan_out <= abst_scan_in
    repr_scan_out <= repr_scan_in
    bo_pc_failout <= lit(0, width: 1)
    bo_pc_diagloop <= lit(0, width: 1)
    _unused_1 = cat(
      vdd, vcs, gnd, lcb_d_mode_dc, lcb_clkoff_dc_b, lcb_mpw1_dc_b, lcb_mpw2_dc_b, lcb_delay_lclkr_dc,
      ccflush_dc, scan_dis_dc_b, scan_diag_dc, lcb_sg_0, lcb_sl_thold_0_b, lcb_time_sl_thold_0,
      lcb_abst_sl_thold_0, lcb_ary_nsl_thold_0, lcb_repr_sl_thold_0, abist_di, abist_bw_odd,
      abist_bw_even, abist_wr_adr, wr_abst_act, abist_rd0_adr, rd0_abst_act, tc_lbist_ary_wrt_thru_dc,
      abist_ena_1, abist_g8t_rd0_comp_ena, abist_raw_dc_b, obs0_abist_cmp, lcb_bolt_sl_thold_0,
      pc_bo_enable_2, pc_bo_reset, pc_bo_unload, pc_bo_repair, pc_bo_shdata, pc_bo_select,
      tri_lcb_mpw1_dc_b, tri_lcb_mpw2_dc_b, tri_lcb_delay_lclkr_dc, tri_lcb_clkoff_dc_b,
      tri_lcb_act_dis_dc, rd_act
    )
    unused <= reduce_or(_unused_1)
    w_data_in_0_0_0 <= mux(bw[0], di[0], r_data_out_0_bram[0])
    w_data_in_0_1_1 <= mux(bw[1], di[1], r_data_out_0_bram[1])
    w_data_in_0_2_2 <= mux(bw[2], di[2], r_data_out_0_bram[2])
    w_data_in_0_3_3 <= mux(bw[3], di[3], r_data_out_0_bram[3])
    w_data_in_0_4_4 <= mux(bw[4], di[4], r_data_out_0_bram[4])
    w_data_in_0_5_5 <= mux(bw[5], di[5], r_data_out_0_bram[5])
    w_data_in_0_6_6 <= mux(bw[6], di[6], r_data_out_0_bram[6])
    w_data_in_0_7_7 <= mux(bw[7], di[7], r_data_out_0_bram[7])
    w_data_in_0_8_8 <= mux(bw[8], di[8], r_data_out_0_bram[8])
    w_data_in_0_9_9 <= mux(bw[9], di[9], r_data_out_0_bram[9])
    w_data_in_0_10_10 <= mux(bw[10], di[10], r_data_out_0_bram[10])
    w_data_in_0_11_11 <= mux(bw[11], di[11], r_data_out_0_bram[11])
    w_data_in_0_12_12 <= mux(bw[12], di[12], r_data_out_0_bram[12])
    w_data_in_0_13_13 <= mux(bw[13], di[13], r_data_out_0_bram[13])
    w_data_in_0_14_14 <= mux(bw[14], di[14], r_data_out_0_bram[14])
    w_data_in_0_15_15 <= mux(bw[15], di[15], r_data_out_0_bram[15])
    w_data_in_0 <= cat(
      w_data_in_0_15_15, w_data_in_0_14_14, w_data_in_0_13_13, w_data_in_0_12_12, w_data_in_0_11_11,
      w_data_in_0_10_10, w_data_in_0_9_9, w_data_in_0_8_8, w_data_in_0_7_7, w_data_in_0_6_6,
      w_data_in_0_5_5, w_data_in_0_4_4, w_data_in_0_3_3, w_data_in_0_2_2, w_data_in_0_1_1,
      w_data_in_0_0_0
    )
  end
end

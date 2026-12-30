# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_dp.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/dram/rtl/dram_dp.v:22 (fixed configuration)
class DramDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_dp"
  end

  output :dp_data_mecc0, width: 4
  output :dp_data_mecc1, width: 4
  output :dp_data_mecc2, width: 4
  output :dp_data_mecc3, width: 4
  output :dp_data_mecc4, width: 4
  output :dp_data_mecc5, width: 4
  output :dp_data_mecc6, width: 4
  output :dp_data_mecc7, width: 4
  output :dram_io_data_out, width: 288
  output :dp_data_in, width: 256
  output :dp_ecc_in, width: 32
  output :dp_data_valid
  input :clk
  input :rst_l
  input :l2if_data_mecc0, width: 4
  input :l2if_data_mecc1, width: 4
  input :l2if_data_mecc2, width: 4
  input :l2if_data_mecc3, width: 4
  input :l2if_data_mecc4, width: 4
  input :l2if_data_mecc5, width: 4
  input :l2if_data_mecc6, width: 4
  input :l2if_data_mecc7, width: 4
  input :io_dram_data_in, width: 256
  input :io_dram_ecc_in, width: 32
  input :io_dram_data_valid
  input :que_bypass_scrb_data
  input :que_mem_addr, width: 5
  input :que_mem_data, width: 256
  input :dram_fail_over_mask, width: 35
  input :l2if_scrb_data_en
  input :l2if_scrb_data, width: 256
  input :l2if_scrb_ecc, width: 34
  input :err_inj_reg
  input :err_mask_reg, width: 16
  input :que_wr_channel_mux
  input :ch1_que_mem_data, width: 256
  input :ch1_dp_data_mecc0, width: 4
  input :ch1_dp_data_mecc1, width: 4
  input :ch1_dp_data_mecc2, width: 4
  input :ch1_dp_data_mecc3, width: 4
  input :ch1_dp_data_mecc4, width: 4
  input :ch1_dp_data_mecc5, width: 4
  input :ch1_dp_data_mecc6, width: 4
  input :ch1_dp_data_mecc7, width: 4
  input :que_st_cmd_addr_parity
  input :que_channel_disabled
  input :sshot_err_reg

  wire :ecch, width: 16
  wire :eccl, width: 16
  wire :dp_mux_ecc_hi, width: 16
  wire :dp_mux_ecc_pre_xor_hi, width: 16
  wire :dp_mux_ecc_lo, width: 16
  wire :dp_mux_ecc_pre_xor_lo, width: 16
  wire :dp_pad_data, width: 288
  wire :dp_wr_data_muxed_nibbles, width: 288
  wire :dp_mux_data, width: 256
  wire :dp_scrb_ecc0, width: 34
  wire :dp_scrb_ecc1, width: 34
  wire :dp_scrb_data_en_cnt_in
  wire :dp_scrb_data_en_cnt
  wire :dp_scrb_wr_en
  wire :dp_scrb_data0_en
  wire :dp_scrb_data1_en
  wire :dp_scrb_data_en
  wire :dp_scrb_cor_data, width: 256
  wire :dp_scrb_data0, width: 256
  wire :dp_scrb_data1, width: 256
  wire :dp_scrb_cor_ecc, width: 34
  wire :dp_data_mecc0_int, width: 4
  wire :dp_data_mecc1_int, width: 4
  wire :dp_data_mecc2_int, width: 4
  wire :dp_data_mecc3_int, width: 4
  wire :dp_data_mecc4_int, width: 4
  wire :dp_data_mecc5_int, width: 4
  wire :dp_data_mecc6_int, width: 4
  wire :dp_data_mecc7_int, width: 4
  wire :dp_scrb_wr_data_en_cnt_in
  wire :dp_scrb_wr_data_en_cnt
  wire :dp_pioson_l2_data, width: 4
  wire :dp_pioson_l2_chunk, width: 2
  wire :que_mem_addr_d1, width: 4
  wire :que_dp_wr_data_vld
  wire :dp_scrb_wr_data_en
  wire :dp_mem_st_cmd_addr_parity
  wire :que_scrb_cmd_addr_parity_d1
  wire :que_scrb_cmd_addr_parity_d2
  wire :dp_st_cmd_addr_parity
  wire :dp_err_inj_vec, width: 16
  wire :dp_data_vld_cnt_in
  wire :dp_data_vld_cnt
  wire :dp_data_valid_in
  wire :dp_rd_data_muxed_nibbles, width: 256
  wire :dp_rd_ecc_muxed_nibbles, width: 32
  wire :ff_l2_scrb_data_q, width: 256
  wire :ff_l2_scrb_ecc_q, width: 34
  wire :ff_scrb_wr_data0_din, width: 256
  wire :ff_scrb_wr_data0_q, width: 256
  wire :ff_scrb_wr_ecc0_q, width: 34
  wire :ff_scrb_wr_data1_din, width: 256
  wire :ff_scrb_wr_data1_q, width: 256
  wire :ff_scrb_wr_ecc1_q, width: 34
  wire :ff_data_mecc_din, width: 32
  wire :ff_data_mecc_q, width: 32
  wire :ff_mem_addr_q, width: 5
  wire :ecc_gen_h_data, width: 128
  wire :ecc_gen_l_data, width: 128
  wire :ff_st_addr_parity_en
  wire :ff_wr_pad_data_q, width: 288
  wire :ff_l2_data_din, width: 288
  wire :ff_l2_data_q, width: 288
  wire :dram_io_data_out_3_0, width: 4
  wire :dram_io_data_out_7_4, width: 4
  wire :dram_io_data_out_11_8, width: 4
  wire :dram_io_data_out_15_12, width: 4
  wire :dram_io_data_out_19_16, width: 4
  wire :dram_io_data_out_23_20, width: 4
  wire :dram_io_data_out_27_24, width: 4
  wire :dram_io_data_out_31_28, width: 4
  wire :dram_io_data_out_35_32, width: 4
  wire :dram_io_data_out_39_36, width: 4
  wire :dram_io_data_out_43_40, width: 4
  wire :dram_io_data_out_47_44, width: 4
  wire :dram_io_data_out_51_48, width: 4
  wire :dram_io_data_out_55_52, width: 4
  wire :dram_io_data_out_59_56, width: 4
  wire :dram_io_data_out_63_60, width: 4
  wire :dram_io_data_out_67_64, width: 4
  wire :dram_io_data_out_71_68, width: 4
  wire :dram_io_data_out_75_72, width: 4
  wire :dram_io_data_out_79_76, width: 4
  wire :dram_io_data_out_83_80, width: 4
  wire :dram_io_data_out_87_84, width: 4
  wire :dram_io_data_out_91_88, width: 4
  wire :dram_io_data_out_95_92, width: 4
  wire :dram_io_data_out_99_96, width: 4
  wire :dram_io_data_out_103_100, width: 4
  wire :dram_io_data_out_107_104, width: 4
  wire :dram_io_data_out_111_108, width: 4
  wire :dram_io_data_out_115_112, width: 4
  wire :dram_io_data_out_119_116, width: 4
  wire :dram_io_data_out_123_120, width: 4
  wire :dram_io_data_out_127_124, width: 4
  wire :dram_io_data_out_131_128, width: 4
  wire :dram_io_data_out_135_132, width: 4
  wire :dram_io_data_out_139_136, width: 4
  wire :dram_io_data_out_143_140, width: 4
  wire :dram_io_data_out_147_144, width: 4
  wire :dram_io_data_out_151_148, width: 4
  wire :dram_io_data_out_155_152, width: 4
  wire :dram_io_data_out_159_156, width: 4
  wire :dram_io_data_out_163_160, width: 4
  wire :dram_io_data_out_167_164, width: 4
  wire :dram_io_data_out_171_168, width: 4
  wire :dram_io_data_out_175_172, width: 4
  wire :dram_io_data_out_179_176, width: 4
  wire :dram_io_data_out_183_180, width: 4
  wire :dram_io_data_out_187_184, width: 4
  wire :dram_io_data_out_191_188, width: 4
  wire :dram_io_data_out_195_192, width: 4
  wire :dram_io_data_out_199_196, width: 4
  wire :dram_io_data_out_203_200, width: 4
  wire :dram_io_data_out_207_204, width: 4
  wire :dram_io_data_out_211_208, width: 4
  wire :dram_io_data_out_215_212, width: 4
  wire :dram_io_data_out_219_216, width: 4
  wire :dram_io_data_out_223_220, width: 4
  wire :dram_io_data_out_227_224, width: 4
  wire :dram_io_data_out_231_228, width: 4
  wire :dram_io_data_out_235_232, width: 4
  wire :dram_io_data_out_239_236, width: 4
  wire :dram_io_data_out_243_240, width: 4
  wire :dram_io_data_out_247_244, width: 4
  wire :dram_io_data_out_251_248, width: 4
  wire :dram_io_data_out_255_252, width: 4
  wire :dram_io_data_out_259_256, width: 4
  wire :dram_io_data_out_263_260, width: 4
  wire :dram_io_data_out_267_264, width: 4
  wire :dram_io_data_out_271_268, width: 4
  wire :dram_io_data_out_275_272, width: 4
  wire :dram_io_data_out_279_276, width: 4
  wire :dram_io_data_out_283_280, width: 4
  wire :dram_io_data_out_287_284, width: 4
  wire :dp_rd_ecc_muxed_nibbles_3_0, width: 4
  wire :dp_rd_ecc_muxed_nibbles_7_4, width: 4
  wire :dp_rd_ecc_muxed_nibbles_11_8, width: 4
  wire :dp_rd_ecc_muxed_nibbles_15_12, width: 4
  wire :dp_rd_ecc_muxed_nibbles_19_16, width: 4
  wire :dp_rd_ecc_muxed_nibbles_23_20, width: 4
  wire :dp_rd_ecc_muxed_nibbles_27_24, width: 4
  wire :dp_rd_ecc_muxed_nibbles_31_28, width: 4
  wire :dp_rd_data_muxed_nibbles_3_0, width: 4
  wire :dp_rd_data_muxed_nibbles_7_4, width: 4
  wire :dp_rd_data_muxed_nibbles_11_8, width: 4
  wire :dp_rd_data_muxed_nibbles_15_12, width: 4
  wire :dp_rd_data_muxed_nibbles_19_16, width: 4
  wire :dp_rd_data_muxed_nibbles_23_20, width: 4
  wire :dp_rd_data_muxed_nibbles_27_24, width: 4
  wire :dp_rd_data_muxed_nibbles_31_28, width: 4
  wire :dp_rd_data_muxed_nibbles_35_32, width: 4
  wire :dp_rd_data_muxed_nibbles_39_36, width: 4
  wire :dp_rd_data_muxed_nibbles_43_40, width: 4
  wire :dp_rd_data_muxed_nibbles_47_44, width: 4
  wire :dp_rd_data_muxed_nibbles_51_48, width: 4
  wire :dp_rd_data_muxed_nibbles_55_52, width: 4
  wire :dp_rd_data_muxed_nibbles_59_56, width: 4
  wire :dp_rd_data_muxed_nibbles_63_60, width: 4
  wire :dp_rd_data_muxed_nibbles_67_64, width: 4
  wire :dp_rd_data_muxed_nibbles_71_68, width: 4
  wire :dp_rd_data_muxed_nibbles_75_72, width: 4
  wire :dp_rd_data_muxed_nibbles_79_76, width: 4
  wire :dp_rd_data_muxed_nibbles_83_80, width: 4
  wire :dp_rd_data_muxed_nibbles_87_84, width: 4
  wire :dp_rd_data_muxed_nibbles_91_88, width: 4
  wire :dp_rd_data_muxed_nibbles_95_92, width: 4
  wire :dp_rd_data_muxed_nibbles_99_96, width: 4
  wire :dp_rd_data_muxed_nibbles_103_100, width: 4
  wire :dp_rd_data_muxed_nibbles_107_104, width: 4
  wire :dp_rd_data_muxed_nibbles_111_108, width: 4
  wire :dp_rd_data_muxed_nibbles_115_112, width: 4
  wire :dp_rd_data_muxed_nibbles_119_116, width: 4
  wire :dp_rd_data_muxed_nibbles_123_120, width: 4
  wire :dp_rd_data_muxed_nibbles_127_124, width: 4
  wire :dp_rd_data_muxed_nibbles_131_128, width: 4
  wire :dp_rd_data_muxed_nibbles_135_132, width: 4
  wire :dp_rd_data_muxed_nibbles_139_136, width: 4
  wire :dp_rd_data_muxed_nibbles_143_140, width: 4
  wire :dp_rd_data_muxed_nibbles_147_144, width: 4
  wire :dp_rd_data_muxed_nibbles_151_148, width: 4
  wire :dp_rd_data_muxed_nibbles_155_152, width: 4
  wire :dp_rd_data_muxed_nibbles_159_156, width: 4
  wire :dp_rd_data_muxed_nibbles_163_160, width: 4
  wire :dp_rd_data_muxed_nibbles_167_164, width: 4
  wire :dp_rd_data_muxed_nibbles_171_168, width: 4
  wire :dp_rd_data_muxed_nibbles_175_172, width: 4
  wire :dp_rd_data_muxed_nibbles_179_176, width: 4
  wire :dp_rd_data_muxed_nibbles_183_180, width: 4
  wire :dp_rd_data_muxed_nibbles_187_184, width: 4
  wire :dp_rd_data_muxed_nibbles_191_188, width: 4
  wire :dp_rd_data_muxed_nibbles_195_192, width: 4
  wire :dp_rd_data_muxed_nibbles_199_196, width: 4
  wire :dp_rd_data_muxed_nibbles_203_200, width: 4
  wire :dp_rd_data_muxed_nibbles_207_204, width: 4
  wire :dp_rd_data_muxed_nibbles_211_208, width: 4
  wire :dp_rd_data_muxed_nibbles_215_212, width: 4
  wire :dp_rd_data_muxed_nibbles_219_216, width: 4
  wire :dp_rd_data_muxed_nibbles_223_220, width: 4
  wire :dp_rd_data_muxed_nibbles_227_224, width: 4
  wire :dp_rd_data_muxed_nibbles_231_228, width: 4
  wire :dp_rd_data_muxed_nibbles_235_232, width: 4
  wire :dp_rd_data_muxed_nibbles_239_236, width: 4
  wire :dp_rd_data_muxed_nibbles_243_240, width: 4
  wire :dp_rd_data_muxed_nibbles_247_244, width: 4
  wire :dp_rd_data_muxed_nibbles_251_248, width: 4
  wire :dp_rd_data_muxed_nibbles_255_252, width: 4

  instance :ff_data_en, DffrlNs20, SIZE: 1
  port :l2if_scrb_data_en => [:ff_data_en, :din]
  port :clk => [:ff_data_en, :clk]
  port :rst_l => [:ff_data_en, :rst_l]
  port [:ff_data_en, :q] => :dp_scrb_data_en

  instance :ff_l2_scrb_data, DffNs435, SIZE: 256
  port :l2if_scrb_data => [:ff_l2_scrb_data, :din]
  port :clk => [:ff_l2_scrb_data, :clk]
  port [:ff_l2_scrb_data, :q] => :ff_l2_scrb_data_q

  instance :ff_l2_scrb_ecc, DffNs465, SIZE: 34
  port :l2if_scrb_ecc => [:ff_l2_scrb_ecc, :din]
  port :clk => [:ff_l2_scrb_ecc, :clk]
  port [:ff_l2_scrb_ecc, :q] => :ff_l2_scrb_ecc_q

  instance :ff_wr_en, DffrleNs28, SIZE: 1
  port :dp_scrb_data_en_cnt_in => [:ff_wr_en, :din]
  port :rst_l => [:ff_wr_en, :rst_l]
  port :dp_scrb_wr_en => [:ff_wr_en, :en]
  port :clk => [:ff_wr_en, :clk]
  port [:ff_wr_en, :q] => :dp_scrb_data_en_cnt

  instance :ff_scrb_wr_data0, DffrleNs466, SIZE: 256
  port :ff_scrb_wr_data0_din => [:ff_scrb_wr_data0, :din]
  port :rst_l => [:ff_scrb_wr_data0, :rst_l]
  port :dp_scrb_data0_en => [:ff_scrb_wr_data0, :en]
  port :clk => [:ff_scrb_wr_data0, :clk]
  port [:ff_scrb_wr_data0, :q] => :ff_scrb_wr_data0_q

  instance :ff_scrb_wr_ecc0, DffrleNs467, SIZE: 34
  port :dp_scrb_cor_ecc => [:ff_scrb_wr_ecc0, :din]
  port :rst_l => [:ff_scrb_wr_ecc0, :rst_l]
  port :dp_scrb_data0_en => [:ff_scrb_wr_ecc0, :en]
  port :clk => [:ff_scrb_wr_ecc0, :clk]
  port [:ff_scrb_wr_ecc0, :q] => :ff_scrb_wr_ecc0_q

  instance :ff_scrb_wr_data1, DffrleNs466, SIZE: 256
  port :ff_scrb_wr_data1_din => [:ff_scrb_wr_data1, :din]
  port :rst_l => [:ff_scrb_wr_data1, :rst_l]
  port :dp_scrb_data1_en => [:ff_scrb_wr_data1, :en]
  port :clk => [:ff_scrb_wr_data1, :clk]
  port [:ff_scrb_wr_data1, :q] => :ff_scrb_wr_data1_q

  instance :ff_scrb_wr_ecc1, DffrleNs467, SIZE: 34
  port :dp_scrb_cor_ecc => [:ff_scrb_wr_ecc1, :din]
  port :rst_l => [:ff_scrb_wr_ecc1, :rst_l]
  port :dp_scrb_data1_en => [:ff_scrb_wr_ecc1, :en]
  port :clk => [:ff_scrb_wr_ecc1, :clk]
  port [:ff_scrb_wr_ecc1, :q] => :ff_scrb_wr_ecc1_q

  instance :ff_data_mecc, DffrlNs224, SIZE: 32
  port :ff_data_mecc_din => [:ff_data_mecc, :din]
  port :clk => [:ff_data_mecc, :clk]
  port :rst_l => [:ff_data_mecc, :rst_l]
  port [:ff_data_mecc, :q] => :ff_data_mecc_q

  instance :ff_mem_addr, DffNs45, SIZE: 5
  port :que_mem_addr => [:ff_mem_addr, :din]
  port :clk => [:ff_mem_addr, :clk]
  port [:ff_mem_addr, :q] => :ff_mem_addr_q

  instance :ff_wr_data_en, DffrleNs28, SIZE: 1
  port :dp_scrb_wr_data_en_cnt_in => [:ff_wr_data_en, :din]
  port :rst_l => [:ff_wr_data_en, :rst_l]
  port :dp_scrb_wr_data_en => [:ff_wr_data_en, :en]
  port :clk => [:ff_wr_data_en, :clk]
  port [:ff_wr_data_en, :q] => :dp_scrb_wr_data_en_cnt

  instance :ecc_gen_h, DramEccGen
  port :ecc_gen_h_data => [:ecc_gen_h, :data]
  port [:ecc_gen_h, :ecc] => :dp_mux_ecc_pre_xor_hi

  instance :ecc_gen_l, DramEccGen
  port :ecc_gen_l_data => [:ecc_gen_l, :data]
  port [:ecc_gen_l, :ecc] => :dp_mux_ecc_pre_xor_lo

  instance :ff_st_addr_parity, DffeNs22, SIZE: 1
  port :que_st_cmd_addr_parity => [:ff_st_addr_parity, :din]
  port :ff_st_addr_parity_en => [:ff_st_addr_parity, :en]
  port :clk => [:ff_st_addr_parity, :clk]
  port [:ff_st_addr_parity, :q] => :dp_mem_st_cmd_addr_parity

  instance :ff_st_addr_parity_d1, DffNs, SIZE: 1
  port :que_st_cmd_addr_parity => [:ff_st_addr_parity_d1, :din]
  port :clk => [:ff_st_addr_parity_d1, :clk]
  port [:ff_st_addr_parity_d1, :q] => :que_scrb_cmd_addr_parity_d1

  instance :ff_st_addr_parity_d2, DffNs, SIZE: 1
  port :que_scrb_cmd_addr_parity_d1 => [:ff_st_addr_parity_d2, :din]
  port :clk => [:ff_st_addr_parity_d2, :clk]
  port [:ff_st_addr_parity_d2, :q] => :que_scrb_cmd_addr_parity_d2

  instance :ff_wr_pad_data, DffNs468, SIZE: 288
  port :dp_pad_data => [:ff_wr_pad_data, :din]
  port :clk => [:ff_wr_pad_data, :clk]
  port [:ff_wr_pad_data, :q] => :ff_wr_pad_data_q

  instance :ff_data_valid_cnt, DffrleNs28, SIZE: 1
  port :dp_data_vld_cnt_in => [:ff_data_valid_cnt, :din]
  port :rst_l => [:ff_data_valid_cnt, :rst_l]
  port :dp_data_valid_in => [:ff_data_valid_cnt, :en]
  port :clk => [:ff_data_valid_cnt, :clk]
  port [:ff_data_valid_cnt, :q] => :dp_data_vld_cnt

  instance :ff_l2_data_valid, DffrlNs20, SIZE: 1
  port :dp_data_valid_in => [:ff_l2_data_valid, :din]
  port :clk => [:ff_l2_data_valid, :clk]
  port :rst_l => [:ff_l2_data_valid, :rst_l]
  port [:ff_l2_data_valid, :q] => :dp_data_valid

  instance :ff_l2_data, DffNs468, SIZE: 288
  port :ff_l2_data_din => [:ff_l2_data, :din]
  port :clk => [:ff_l2_data, :clk]
  port [:ff_l2_data, :q] => :ff_l2_data_q

  behavior do
    dp_scrb_wr_en <= (dp_scrb_data_en | reduce_or(dp_scrb_data_en_cnt))
    dp_scrb_data_en_cnt_in <= (dp_scrb_data_en_cnt + lit(1, width: 1)).resize(1)
    dp_scrb_data0_en <= (dp_scrb_data_en & (dp_scrb_data_en_cnt == lit(0, width: 1)))
    dp_scrb_data1_en <= (dp_scrb_data_en & (dp_scrb_data_en_cnt == lit(1, width: 1)))
    dp_data_mecc0_int <= mux(que_wr_channel_mux, ch1_dp_data_mecc0, dp_data_mecc0)
    dp_data_mecc1_int <= mux(que_wr_channel_mux, ch1_dp_data_mecc1, dp_data_mecc1)
    dp_data_mecc2_int <= mux(que_wr_channel_mux, ch1_dp_data_mecc2, dp_data_mecc2)
    dp_data_mecc3_int <= mux(que_wr_channel_mux, ch1_dp_data_mecc3, dp_data_mecc3)
    dp_data_mecc4_int <= mux(que_wr_channel_mux, ch1_dp_data_mecc4, dp_data_mecc4)
    dp_data_mecc5_int <= mux(que_wr_channel_mux, ch1_dp_data_mecc5, dp_data_mecc5)
    dp_data_mecc6_int <= mux(que_wr_channel_mux, ch1_dp_data_mecc6, dp_data_mecc6)
    dp_data_mecc7_int <= mux(que_wr_channel_mux, ch1_dp_data_mecc7, dp_data_mecc7)
    dp_pioson_l2_data <= case_expr(que_mem_addr_d1[3..1], {
      0 => dp_data_mecc0_int,
      1 => dp_data_mecc1_int,
      2 => dp_data_mecc2_int,
      3 => dp_data_mecc3_int,
      4 => dp_data_mecc4_int,
      5 => dp_data_mecc5_int,
      6 => dp_data_mecc6_int,
      7 => dp_data_mecc7_int
    }, default: lit(0, width: 4), width: 4)
    _dp_pioson_l2_chunk_1 = ((que_bypass_scrb_data & (dp_scrb_wr_data_en_cnt == lit(0, width: 1))) | ((~dp_scrb_data1_en) & (dp_scrb_wr_data_en_cnt == lit(1, width: 1))))
    dp_pioson_l2_chunk <= mux(_dp_pioson_l2_chunk_1, lit(0, width: 2), mux((que_mem_addr_d1[0] == lit(0, width: 1)), dp_pioson_l2_data[1..0], dp_pioson_l2_data[3..2]))
    dp_scrb_wr_data_en <= (que_bypass_scrb_data | dp_scrb_wr_data_en_cnt)
    dp_scrb_wr_data_en_cnt_in <= (dp_scrb_wr_data_en_cnt + lit(1, width: 1)).resize(1)
    _dp_mux_data_2 = ((~que_channel_disabled) & (que_bypass_scrb_data & (dp_scrb_wr_data_en_cnt == lit(0, width: 1))))
    _dp_mux_data_3 = ((~que_channel_disabled) & ((~dp_scrb_data1_en) & (dp_scrb_wr_data_en_cnt == lit(1, width: 1))))
    _dp_mux_data_4 = mux(((~que_channel_disabled) & (~que_dp_wr_data_vld)), que_mem_data, mux(que_wr_channel_mux, ch1_que_mem_data, lit(0, width: 256)))
    dp_mux_data <= mux(_dp_mux_data_2, dp_scrb_data0, mux(_dp_mux_data_3, dp_scrb_data1, _dp_mux_data_4))
    _dp_st_cmd_addr_parity_5 = mux(((~dp_scrb_data1_en) & (dp_scrb_wr_data_en_cnt == lit(1, width: 1))), que_scrb_cmd_addr_parity_d2, dp_mem_st_cmd_addr_parity)
    dp_st_cmd_addr_parity <= mux(que_bypass_scrb_data, que_scrb_cmd_addr_parity_d1, _dp_st_cmd_addr_parity_5)
    dp_mux_ecc_hi <= (dp_mux_ecc_pre_xor_hi ^ dp_st_cmd_addr_parity.replicate(16))
    dp_mux_ecc_lo <= (dp_mux_ecc_pre_xor_lo ^ dp_st_cmd_addr_parity.replicate(16))
    _ecch_6 = mux((((~dp_scrb_data1_en) & (dp_scrb_wr_data_en_cnt == lit(1, width: 1))) & dp_scrb_ecc1[32]), dp_scrb_ecc1[15..0], dp_mux_ecc_hi)
    ecch <= mux(((que_bypass_scrb_data & (dp_scrb_wr_data_en_cnt == lit(0, width: 1))) & dp_scrb_ecc0[32]), dp_scrb_ecc0[15..0], _ecch_6)
    _eccl_7 = mux((((~dp_scrb_data1_en) & (dp_scrb_wr_data_en_cnt == lit(1, width: 1))) & dp_scrb_ecc1[33]), dp_scrb_ecc1[31..16], dp_mux_ecc_lo)
    eccl <= mux(((que_bypass_scrb_data & (dp_scrb_wr_data_en_cnt == lit(0, width: 1))) & dp_scrb_ecc0[33]), dp_scrb_ecc0[31..16], _eccl_7)
    dp_err_inj_vec <= (err_inj_reg.replicate(16) & err_mask_reg)
    dp_pad_data <= cat(
      ((dp_pioson_l2_chunk[1] ^ ecch[15]) ^ (dp_err_inj_vec[15] & (~sshot_err_reg))),
      (ecch[14..9] ^ (dp_err_inj_vec[14..9] & (~sshot_err_reg).replicate(6))),
      ((dp_pioson_l2_chunk[1] ^ ecch[8]) ^ (dp_err_inj_vec[8] & (~sshot_err_reg))),
      (ecch[7..5] ^ (dp_err_inj_vec[7..5] & (~sshot_err_reg).replicate(3))),
      ((dp_pioson_l2_chunk[1] ^ ecch[4]) ^ (dp_err_inj_vec[4] & (~sshot_err_reg))),
      (ecch[3..1] ^ (dp_err_inj_vec[3..1] & (~sshot_err_reg).replicate(3))),
      ((dp_pioson_l2_chunk[1] ^ ecch[0]) ^ (dp_err_inj_vec[0] & (~sshot_err_reg))),
      dp_mux_data[191..128], dp_mux_data[255..192],
      ((dp_pioson_l2_chunk[0] ^ eccl[15]) ^ dp_err_inj_vec[15]),
      (eccl[14..9] ^ dp_err_inj_vec[14..9]), ((dp_pioson_l2_chunk[0] ^ eccl[8]) ^ dp_err_inj_vec[8]),
      (eccl[7..5] ^ dp_err_inj_vec[7..5]), ((dp_pioson_l2_chunk[0] ^ eccl[4]) ^ dp_err_inj_vec[4]),
      (eccl[3..1] ^ dp_err_inj_vec[3..1]), ((dp_pioson_l2_chunk[0] ^ eccl[0]) ^ dp_err_inj_vec[0]),
      dp_mux_data[63..0], dp_mux_data[127..64]
    )
    dp_data_vld_cnt_in <= (dp_data_vld_cnt + lit(1, width: 1)).resize(1)
    dp_data_valid_in <= (io_dram_data_valid | reduce_or(dp_data_vld_cnt))
    dp_scrb_cor_data <= ff_l2_scrb_data_q
    dp_scrb_cor_ecc <= ff_l2_scrb_ecc_q
    ff_scrb_wr_data0_din <= cat(
      dp_scrb_cor_data[63..0], dp_scrb_cor_data[127..64], dp_scrb_cor_data[191..128],
      dp_scrb_cor_data[255..192]
    )
    dp_scrb_data0 <= ff_scrb_wr_data0_q
    dp_scrb_ecc0 <= ff_scrb_wr_ecc0_q
    ff_scrb_wr_data1_din <= cat(
      dp_scrb_cor_data[63..0], dp_scrb_cor_data[127..64], dp_scrb_cor_data[191..128],
      dp_scrb_cor_data[255..192]
    )
    dp_scrb_data1 <= ff_scrb_wr_data1_q
    dp_scrb_ecc1 <= ff_scrb_wr_ecc1_q
    ff_data_mecc_din <= cat(
      l2if_data_mecc0, l2if_data_mecc1, l2if_data_mecc2, l2if_data_mecc3, l2if_data_mecc4,
      l2if_data_mecc5, l2if_data_mecc6, l2if_data_mecc7
    )
    dp_data_mecc7 <= ff_data_mecc_q[3..0]
    dp_data_mecc6 <= ff_data_mecc_q[7..4]
    dp_data_mecc5 <= ff_data_mecc_q[11..8]
    dp_data_mecc4 <= ff_data_mecc_q[15..12]
    dp_data_mecc3 <= ff_data_mecc_q[19..16]
    dp_data_mecc2 <= ff_data_mecc_q[23..20]
    dp_data_mecc1 <= ff_data_mecc_q[27..24]
    dp_data_mecc0 <= ff_data_mecc_q[31..28]
    que_mem_addr_d1 <= ff_mem_addr_q[3..0]
    que_dp_wr_data_vld <= ff_mem_addr_q[4]
    ecc_gen_h_data <= cat(dp_mux_data[191..128], dp_mux_data[255..192])
    ecc_gen_l_data <= cat(dp_mux_data[63..0], dp_mux_data[127..64])
    ff_st_addr_parity_en <= (~que_mem_addr[0])
    dp_wr_data_muxed_nibbles <= ff_wr_pad_data_q
    ff_l2_data_din <= cat(dp_rd_ecc_muxed_nibbles, dp_rd_data_muxed_nibbles)
    dp_data_in <= ff_l2_data_q[255..0]
    dp_ecc_in <= ff_l2_data_q[287..256]
    dram_io_data_out_3_0 <= dp_wr_data_muxed_nibbles[3..0]
    dram_io_data_out_7_4 <= mux(dram_fail_over_mask[0], dp_wr_data_muxed_nibbles[3..0], dp_wr_data_muxed_nibbles[7..4])
    dram_io_data_out_11_8 <= mux(dram_fail_over_mask[1], dp_wr_data_muxed_nibbles[7..4], dp_wr_data_muxed_nibbles[11..8])
    dram_io_data_out_15_12 <= mux(dram_fail_over_mask[2], dp_wr_data_muxed_nibbles[11..8], dp_wr_data_muxed_nibbles[15..12])
    dram_io_data_out_19_16 <= mux(dram_fail_over_mask[3], dp_wr_data_muxed_nibbles[15..12], dp_wr_data_muxed_nibbles[19..16])
    dram_io_data_out_23_20 <= mux(dram_fail_over_mask[4], dp_wr_data_muxed_nibbles[19..16], dp_wr_data_muxed_nibbles[23..20])
    dram_io_data_out_27_24 <= mux(dram_fail_over_mask[5], dp_wr_data_muxed_nibbles[23..20], dp_wr_data_muxed_nibbles[27..24])
    dram_io_data_out_31_28 <= mux(dram_fail_over_mask[6], dp_wr_data_muxed_nibbles[27..24], dp_wr_data_muxed_nibbles[31..28])
    dram_io_data_out_35_32 <= mux(dram_fail_over_mask[7], dp_wr_data_muxed_nibbles[31..28], dp_wr_data_muxed_nibbles[35..32])
    dram_io_data_out_39_36 <= mux(dram_fail_over_mask[8], dp_wr_data_muxed_nibbles[35..32], dp_wr_data_muxed_nibbles[39..36])
    dram_io_data_out_43_40 <= mux(dram_fail_over_mask[9], dp_wr_data_muxed_nibbles[39..36], dp_wr_data_muxed_nibbles[43..40])
    dram_io_data_out_47_44 <= mux(dram_fail_over_mask[10], dp_wr_data_muxed_nibbles[43..40], dp_wr_data_muxed_nibbles[47..44])
    dram_io_data_out_51_48 <= mux(dram_fail_over_mask[11], dp_wr_data_muxed_nibbles[47..44], dp_wr_data_muxed_nibbles[51..48])
    dram_io_data_out_55_52 <= mux(dram_fail_over_mask[12], dp_wr_data_muxed_nibbles[51..48], dp_wr_data_muxed_nibbles[55..52])
    dram_io_data_out_59_56 <= mux(dram_fail_over_mask[13], dp_wr_data_muxed_nibbles[55..52], dp_wr_data_muxed_nibbles[59..56])
    dram_io_data_out_63_60 <= mux(dram_fail_over_mask[14], dp_wr_data_muxed_nibbles[59..56], dp_wr_data_muxed_nibbles[63..60])
    dram_io_data_out_67_64 <= mux(dram_fail_over_mask[15], dp_wr_data_muxed_nibbles[63..60], dp_wr_data_muxed_nibbles[67..64])
    dram_io_data_out_71_68 <= mux(dram_fail_over_mask[16], dp_wr_data_muxed_nibbles[67..64], dp_wr_data_muxed_nibbles[71..68])
    dram_io_data_out_75_72 <= mux(dram_fail_over_mask[17], dp_wr_data_muxed_nibbles[71..68], dp_wr_data_muxed_nibbles[75..72])
    dram_io_data_out_79_76 <= mux(dram_fail_over_mask[18], dp_wr_data_muxed_nibbles[75..72], dp_wr_data_muxed_nibbles[79..76])
    dram_io_data_out_83_80 <= mux(dram_fail_over_mask[19], dp_wr_data_muxed_nibbles[79..76], dp_wr_data_muxed_nibbles[83..80])
    dram_io_data_out_87_84 <= mux(dram_fail_over_mask[20], dp_wr_data_muxed_nibbles[83..80], dp_wr_data_muxed_nibbles[87..84])
    dram_io_data_out_91_88 <= mux(dram_fail_over_mask[21], dp_wr_data_muxed_nibbles[87..84], dp_wr_data_muxed_nibbles[91..88])
    dram_io_data_out_95_92 <= mux(dram_fail_over_mask[22], dp_wr_data_muxed_nibbles[91..88], dp_wr_data_muxed_nibbles[95..92])
    dram_io_data_out_99_96 <= mux(dram_fail_over_mask[23], dp_wr_data_muxed_nibbles[95..92], dp_wr_data_muxed_nibbles[99..96])
    dram_io_data_out_103_100 <= mux(dram_fail_over_mask[24], dp_wr_data_muxed_nibbles[99..96], dp_wr_data_muxed_nibbles[103..100])
    dram_io_data_out_107_104 <= mux(dram_fail_over_mask[25], dp_wr_data_muxed_nibbles[103..100], dp_wr_data_muxed_nibbles[107..104])
    dram_io_data_out_111_108 <= mux(dram_fail_over_mask[26], dp_wr_data_muxed_nibbles[107..104], dp_wr_data_muxed_nibbles[111..108])
    dram_io_data_out_115_112 <= mux(dram_fail_over_mask[27], dp_wr_data_muxed_nibbles[111..108], dp_wr_data_muxed_nibbles[115..112])
    dram_io_data_out_119_116 <= mux(dram_fail_over_mask[28], dp_wr_data_muxed_nibbles[115..112], dp_wr_data_muxed_nibbles[119..116])
    dram_io_data_out_123_120 <= mux(dram_fail_over_mask[29], dp_wr_data_muxed_nibbles[119..116], dp_wr_data_muxed_nibbles[123..120])
    dram_io_data_out_127_124 <= mux(dram_fail_over_mask[30], dp_wr_data_muxed_nibbles[123..120], dp_wr_data_muxed_nibbles[127..124])
    dram_io_data_out_131_128 <= mux(dram_fail_over_mask[34], dp_wr_data_muxed_nibbles[135..132], dp_wr_data_muxed_nibbles[131..128])
    dram_io_data_out_135_132 <= mux(dram_fail_over_mask[33], dp_wr_data_muxed_nibbles[139..136], dp_wr_data_muxed_nibbles[135..132])
    dram_io_data_out_139_136 <= mux(dram_fail_over_mask[32], dp_wr_data_muxed_nibbles[143..140], dp_wr_data_muxed_nibbles[139..136])
    dram_io_data_out_143_140 <= mux(dram_fail_over_mask[31], dp_wr_data_muxed_nibbles[127..124], dp_wr_data_muxed_nibbles[143..140])
    dram_io_data_out_147_144 <= dp_wr_data_muxed_nibbles[147..144]
    dram_io_data_out_151_148 <= mux(dram_fail_over_mask[0], dp_wr_data_muxed_nibbles[147..144], dp_wr_data_muxed_nibbles[151..148])
    dram_io_data_out_155_152 <= mux(dram_fail_over_mask[1], dp_wr_data_muxed_nibbles[151..148], dp_wr_data_muxed_nibbles[155..152])
    dram_io_data_out_159_156 <= mux(dram_fail_over_mask[2], dp_wr_data_muxed_nibbles[155..152], dp_wr_data_muxed_nibbles[159..156])
    dram_io_data_out_163_160 <= mux(dram_fail_over_mask[3], dp_wr_data_muxed_nibbles[159..156], dp_wr_data_muxed_nibbles[163..160])
    dram_io_data_out_167_164 <= mux(dram_fail_over_mask[4], dp_wr_data_muxed_nibbles[163..160], dp_wr_data_muxed_nibbles[167..164])
    dram_io_data_out_171_168 <= mux(dram_fail_over_mask[5], dp_wr_data_muxed_nibbles[167..164], dp_wr_data_muxed_nibbles[171..168])
    dram_io_data_out_175_172 <= mux(dram_fail_over_mask[6], dp_wr_data_muxed_nibbles[171..168], dp_wr_data_muxed_nibbles[175..172])
    dram_io_data_out_179_176 <= mux(dram_fail_over_mask[7], dp_wr_data_muxed_nibbles[175..172], dp_wr_data_muxed_nibbles[179..176])
    dram_io_data_out_183_180 <= mux(dram_fail_over_mask[8], dp_wr_data_muxed_nibbles[179..176], dp_wr_data_muxed_nibbles[183..180])
    dram_io_data_out_187_184 <= mux(dram_fail_over_mask[9], dp_wr_data_muxed_nibbles[183..180], dp_wr_data_muxed_nibbles[187..184])
    dram_io_data_out_191_188 <= mux(dram_fail_over_mask[10], dp_wr_data_muxed_nibbles[187..184], dp_wr_data_muxed_nibbles[191..188])
    dram_io_data_out_195_192 <= mux(dram_fail_over_mask[11], dp_wr_data_muxed_nibbles[191..188], dp_wr_data_muxed_nibbles[195..192])
    dram_io_data_out_199_196 <= mux(dram_fail_over_mask[12], dp_wr_data_muxed_nibbles[195..192], dp_wr_data_muxed_nibbles[199..196])
    dram_io_data_out_203_200 <= mux(dram_fail_over_mask[13], dp_wr_data_muxed_nibbles[199..196], dp_wr_data_muxed_nibbles[203..200])
    dram_io_data_out_207_204 <= mux(dram_fail_over_mask[14], dp_wr_data_muxed_nibbles[203..200], dp_wr_data_muxed_nibbles[207..204])
    dram_io_data_out_211_208 <= mux(dram_fail_over_mask[15], dp_wr_data_muxed_nibbles[207..204], dp_wr_data_muxed_nibbles[211..208])
    dram_io_data_out_215_212 <= mux(dram_fail_over_mask[16], dp_wr_data_muxed_nibbles[211..208], dp_wr_data_muxed_nibbles[215..212])
    dram_io_data_out_219_216 <= mux(dram_fail_over_mask[17], dp_wr_data_muxed_nibbles[215..212], dp_wr_data_muxed_nibbles[219..216])
    dram_io_data_out_223_220 <= mux(dram_fail_over_mask[18], dp_wr_data_muxed_nibbles[219..216], dp_wr_data_muxed_nibbles[223..220])
    dram_io_data_out_227_224 <= mux(dram_fail_over_mask[19], dp_wr_data_muxed_nibbles[223..220], dp_wr_data_muxed_nibbles[227..224])
    dram_io_data_out_231_228 <= mux(dram_fail_over_mask[20], dp_wr_data_muxed_nibbles[227..224], dp_wr_data_muxed_nibbles[231..228])
    dram_io_data_out_235_232 <= mux(dram_fail_over_mask[21], dp_wr_data_muxed_nibbles[231..228], dp_wr_data_muxed_nibbles[235..232])
    dram_io_data_out_239_236 <= mux(dram_fail_over_mask[22], dp_wr_data_muxed_nibbles[235..232], dp_wr_data_muxed_nibbles[239..236])
    dram_io_data_out_243_240 <= mux(dram_fail_over_mask[23], dp_wr_data_muxed_nibbles[239..236], dp_wr_data_muxed_nibbles[243..240])
    dram_io_data_out_247_244 <= mux(dram_fail_over_mask[24], dp_wr_data_muxed_nibbles[243..240], dp_wr_data_muxed_nibbles[247..244])
    dram_io_data_out_251_248 <= mux(dram_fail_over_mask[25], dp_wr_data_muxed_nibbles[247..244], dp_wr_data_muxed_nibbles[251..248])
    dram_io_data_out_255_252 <= mux(dram_fail_over_mask[26], dp_wr_data_muxed_nibbles[251..248], dp_wr_data_muxed_nibbles[255..252])
    dram_io_data_out_259_256 <= mux(dram_fail_over_mask[27], dp_wr_data_muxed_nibbles[255..252], dp_wr_data_muxed_nibbles[259..256])
    dram_io_data_out_263_260 <= mux(dram_fail_over_mask[28], dp_wr_data_muxed_nibbles[259..256], dp_wr_data_muxed_nibbles[263..260])
    dram_io_data_out_267_264 <= mux(dram_fail_over_mask[29], dp_wr_data_muxed_nibbles[263..260], dp_wr_data_muxed_nibbles[267..264])
    dram_io_data_out_271_268 <= mux(dram_fail_over_mask[30], dp_wr_data_muxed_nibbles[267..264], dp_wr_data_muxed_nibbles[271..268])
    dram_io_data_out_275_272 <= mux(dram_fail_over_mask[34], dp_wr_data_muxed_nibbles[279..276], dp_wr_data_muxed_nibbles[275..272])
    dram_io_data_out_279_276 <= mux(dram_fail_over_mask[33], dp_wr_data_muxed_nibbles[283..280], dp_wr_data_muxed_nibbles[279..276])
    dram_io_data_out_283_280 <= mux(dram_fail_over_mask[32], dp_wr_data_muxed_nibbles[287..284], dp_wr_data_muxed_nibbles[283..280])
    dram_io_data_out_287_284 <= mux(dram_fail_over_mask[31], dp_wr_data_muxed_nibbles[271..268], dp_wr_data_muxed_nibbles[287..284])
    dram_io_data_out <= cat(
      dram_io_data_out_287_284, dram_io_data_out_283_280, dram_io_data_out_279_276,
      dram_io_data_out_275_272, dram_io_data_out_271_268, dram_io_data_out_267_264,
      dram_io_data_out_263_260, dram_io_data_out_259_256, dram_io_data_out_255_252,
      dram_io_data_out_251_248, dram_io_data_out_247_244, dram_io_data_out_243_240,
      dram_io_data_out_239_236, dram_io_data_out_235_232, dram_io_data_out_231_228,
      dram_io_data_out_227_224, dram_io_data_out_223_220, dram_io_data_out_219_216,
      dram_io_data_out_215_212, dram_io_data_out_211_208, dram_io_data_out_207_204,
      dram_io_data_out_203_200, dram_io_data_out_199_196, dram_io_data_out_195_192,
      dram_io_data_out_191_188, dram_io_data_out_187_184, dram_io_data_out_183_180,
      dram_io_data_out_179_176, dram_io_data_out_175_172, dram_io_data_out_171_168,
      dram_io_data_out_167_164, dram_io_data_out_163_160, dram_io_data_out_159_156,
      dram_io_data_out_155_152, dram_io_data_out_151_148, dram_io_data_out_147_144,
      dram_io_data_out_143_140, dram_io_data_out_139_136, dram_io_data_out_135_132,
      dram_io_data_out_131_128, dram_io_data_out_127_124, dram_io_data_out_123_120,
      dram_io_data_out_119_116, dram_io_data_out_115_112, dram_io_data_out_111_108,
      dram_io_data_out_107_104, dram_io_data_out_103_100, dram_io_data_out_99_96,
      dram_io_data_out_95_92, dram_io_data_out_91_88, dram_io_data_out_87_84, dram_io_data_out_83_80,
      dram_io_data_out_79_76, dram_io_data_out_75_72, dram_io_data_out_71_68, dram_io_data_out_67_64,
      dram_io_data_out_63_60, dram_io_data_out_59_56, dram_io_data_out_55_52, dram_io_data_out_51_48,
      dram_io_data_out_47_44, dram_io_data_out_43_40, dram_io_data_out_39_36, dram_io_data_out_35_32,
      dram_io_data_out_31_28, dram_io_data_out_27_24, dram_io_data_out_23_20, dram_io_data_out_19_16,
      dram_io_data_out_15_12, dram_io_data_out_11_8, dram_io_data_out_7_4, dram_io_data_out_3_0
    )
    dp_rd_ecc_muxed_nibbles_3_0 <= io_dram_ecc_in[3..0]
    dp_rd_ecc_muxed_nibbles_7_4 <= mux(dram_fail_over_mask[34], io_dram_ecc_in[3..0], io_dram_ecc_in[7..4])
    dp_rd_ecc_muxed_nibbles_11_8 <= mux(dram_fail_over_mask[33], io_dram_ecc_in[7..4], io_dram_ecc_in[11..8])
    dp_rd_ecc_muxed_nibbles_15_12 <= mux(dram_fail_over_mask[32], io_dram_ecc_in[11..8], io_dram_ecc_in[15..12])
    dp_rd_ecc_muxed_nibbles_19_16 <= io_dram_ecc_in[19..16]
    dp_rd_ecc_muxed_nibbles_23_20 <= mux(dram_fail_over_mask[34], io_dram_ecc_in[19..16], io_dram_ecc_in[23..20])
    dp_rd_ecc_muxed_nibbles_27_24 <= mux(dram_fail_over_mask[33], io_dram_ecc_in[23..20], io_dram_ecc_in[27..24])
    dp_rd_ecc_muxed_nibbles_31_28 <= mux(dram_fail_over_mask[32], io_dram_ecc_in[27..24], io_dram_ecc_in[31..28])
    dp_rd_ecc_muxed_nibbles <= cat(
      dp_rd_ecc_muxed_nibbles_31_28, dp_rd_ecc_muxed_nibbles_27_24, dp_rd_ecc_muxed_nibbles_23_20,
      dp_rd_ecc_muxed_nibbles_19_16, dp_rd_ecc_muxed_nibbles_15_12, dp_rd_ecc_muxed_nibbles_11_8,
      dp_rd_ecc_muxed_nibbles_7_4, dp_rd_ecc_muxed_nibbles_3_0
    )
    dp_rd_data_muxed_nibbles_3_0 <= mux(dram_fail_over_mask[0], io_dram_data_in[7..4], io_dram_data_in[3..0])
    dp_rd_data_muxed_nibbles_7_4 <= mux(dram_fail_over_mask[1], io_dram_data_in[11..8], io_dram_data_in[7..4])
    dp_rd_data_muxed_nibbles_11_8 <= mux(dram_fail_over_mask[2], io_dram_data_in[15..12], io_dram_data_in[11..8])
    dp_rd_data_muxed_nibbles_15_12 <= mux(dram_fail_over_mask[3], io_dram_data_in[19..16], io_dram_data_in[15..12])
    dp_rd_data_muxed_nibbles_19_16 <= mux(dram_fail_over_mask[4], io_dram_data_in[23..20], io_dram_data_in[19..16])
    dp_rd_data_muxed_nibbles_23_20 <= mux(dram_fail_over_mask[5], io_dram_data_in[27..24], io_dram_data_in[23..20])
    dp_rd_data_muxed_nibbles_27_24 <= mux(dram_fail_over_mask[6], io_dram_data_in[31..28], io_dram_data_in[27..24])
    dp_rd_data_muxed_nibbles_31_28 <= mux(dram_fail_over_mask[7], io_dram_data_in[35..32], io_dram_data_in[31..28])
    dp_rd_data_muxed_nibbles_35_32 <= mux(dram_fail_over_mask[8], io_dram_data_in[39..36], io_dram_data_in[35..32])
    dp_rd_data_muxed_nibbles_39_36 <= mux(dram_fail_over_mask[9], io_dram_data_in[43..40], io_dram_data_in[39..36])
    dp_rd_data_muxed_nibbles_43_40 <= mux(dram_fail_over_mask[10], io_dram_data_in[47..44], io_dram_data_in[43..40])
    dp_rd_data_muxed_nibbles_47_44 <= mux(dram_fail_over_mask[11], io_dram_data_in[51..48], io_dram_data_in[47..44])
    dp_rd_data_muxed_nibbles_51_48 <= mux(dram_fail_over_mask[12], io_dram_data_in[55..52], io_dram_data_in[51..48])
    dp_rd_data_muxed_nibbles_55_52 <= mux(dram_fail_over_mask[13], io_dram_data_in[59..56], io_dram_data_in[55..52])
    dp_rd_data_muxed_nibbles_59_56 <= mux(dram_fail_over_mask[14], io_dram_data_in[63..60], io_dram_data_in[59..56])
    dp_rd_data_muxed_nibbles_63_60 <= mux(dram_fail_over_mask[15], io_dram_data_in[67..64], io_dram_data_in[63..60])
    dp_rd_data_muxed_nibbles_67_64 <= mux(dram_fail_over_mask[16], io_dram_data_in[71..68], io_dram_data_in[67..64])
    dp_rd_data_muxed_nibbles_71_68 <= mux(dram_fail_over_mask[17], io_dram_data_in[75..72], io_dram_data_in[71..68])
    dp_rd_data_muxed_nibbles_75_72 <= mux(dram_fail_over_mask[18], io_dram_data_in[79..76], io_dram_data_in[75..72])
    dp_rd_data_muxed_nibbles_79_76 <= mux(dram_fail_over_mask[19], io_dram_data_in[83..80], io_dram_data_in[79..76])
    dp_rd_data_muxed_nibbles_83_80 <= mux(dram_fail_over_mask[20], io_dram_data_in[87..84], io_dram_data_in[83..80])
    dp_rd_data_muxed_nibbles_87_84 <= mux(dram_fail_over_mask[21], io_dram_data_in[91..88], io_dram_data_in[87..84])
    dp_rd_data_muxed_nibbles_91_88 <= mux(dram_fail_over_mask[22], io_dram_data_in[95..92], io_dram_data_in[91..88])
    dp_rd_data_muxed_nibbles_95_92 <= mux(dram_fail_over_mask[23], io_dram_data_in[99..96], io_dram_data_in[95..92])
    dp_rd_data_muxed_nibbles_99_96 <= mux(dram_fail_over_mask[24], io_dram_data_in[103..100], io_dram_data_in[99..96])
    dp_rd_data_muxed_nibbles_103_100 <= mux(dram_fail_over_mask[25], io_dram_data_in[107..104], io_dram_data_in[103..100])
    dp_rd_data_muxed_nibbles_107_104 <= mux(dram_fail_over_mask[26], io_dram_data_in[111..108], io_dram_data_in[107..104])
    dp_rd_data_muxed_nibbles_111_108 <= mux(dram_fail_over_mask[27], io_dram_data_in[115..112], io_dram_data_in[111..108])
    dp_rd_data_muxed_nibbles_115_112 <= mux(dram_fail_over_mask[28], io_dram_data_in[119..116], io_dram_data_in[115..112])
    dp_rd_data_muxed_nibbles_119_116 <= mux(dram_fail_over_mask[29], io_dram_data_in[123..120], io_dram_data_in[119..116])
    dp_rd_data_muxed_nibbles_123_120 <= mux(dram_fail_over_mask[30], io_dram_data_in[127..124], io_dram_data_in[123..120])
    dp_rd_data_muxed_nibbles_127_124 <= mux(dram_fail_over_mask[31], io_dram_ecc_in[15..12], io_dram_data_in[127..124])
    dp_rd_data_muxed_nibbles_131_128 <= mux(dram_fail_over_mask[0], io_dram_data_in[135..132], io_dram_data_in[131..128])
    dp_rd_data_muxed_nibbles_135_132 <= mux(dram_fail_over_mask[1], io_dram_data_in[139..136], io_dram_data_in[135..132])
    dp_rd_data_muxed_nibbles_139_136 <= mux(dram_fail_over_mask[2], io_dram_data_in[143..140], io_dram_data_in[139..136])
    dp_rd_data_muxed_nibbles_143_140 <= mux(dram_fail_over_mask[3], io_dram_data_in[147..144], io_dram_data_in[143..140])
    dp_rd_data_muxed_nibbles_147_144 <= mux(dram_fail_over_mask[4], io_dram_data_in[151..148], io_dram_data_in[147..144])
    dp_rd_data_muxed_nibbles_151_148 <= mux(dram_fail_over_mask[5], io_dram_data_in[155..152], io_dram_data_in[151..148])
    dp_rd_data_muxed_nibbles_155_152 <= mux(dram_fail_over_mask[6], io_dram_data_in[159..156], io_dram_data_in[155..152])
    dp_rd_data_muxed_nibbles_159_156 <= mux(dram_fail_over_mask[7], io_dram_data_in[163..160], io_dram_data_in[159..156])
    dp_rd_data_muxed_nibbles_163_160 <= mux(dram_fail_over_mask[8], io_dram_data_in[167..164], io_dram_data_in[163..160])
    dp_rd_data_muxed_nibbles_167_164 <= mux(dram_fail_over_mask[9], io_dram_data_in[171..168], io_dram_data_in[167..164])
    dp_rd_data_muxed_nibbles_171_168 <= mux(dram_fail_over_mask[10], io_dram_data_in[175..172], io_dram_data_in[171..168])
    dp_rd_data_muxed_nibbles_175_172 <= mux(dram_fail_over_mask[11], io_dram_data_in[179..176], io_dram_data_in[175..172])
    dp_rd_data_muxed_nibbles_179_176 <= mux(dram_fail_over_mask[12], io_dram_data_in[183..180], io_dram_data_in[179..176])
    dp_rd_data_muxed_nibbles_183_180 <= mux(dram_fail_over_mask[13], io_dram_data_in[187..184], io_dram_data_in[183..180])
    dp_rd_data_muxed_nibbles_187_184 <= mux(dram_fail_over_mask[14], io_dram_data_in[191..188], io_dram_data_in[187..184])
    dp_rd_data_muxed_nibbles_191_188 <= mux(dram_fail_over_mask[15], io_dram_data_in[195..192], io_dram_data_in[191..188])
    dp_rd_data_muxed_nibbles_195_192 <= mux(dram_fail_over_mask[16], io_dram_data_in[199..196], io_dram_data_in[195..192])
    dp_rd_data_muxed_nibbles_199_196 <= mux(dram_fail_over_mask[17], io_dram_data_in[203..200], io_dram_data_in[199..196])
    dp_rd_data_muxed_nibbles_203_200 <= mux(dram_fail_over_mask[18], io_dram_data_in[207..204], io_dram_data_in[203..200])
    dp_rd_data_muxed_nibbles_207_204 <= mux(dram_fail_over_mask[19], io_dram_data_in[211..208], io_dram_data_in[207..204])
    dp_rd_data_muxed_nibbles_211_208 <= mux(dram_fail_over_mask[20], io_dram_data_in[215..212], io_dram_data_in[211..208])
    dp_rd_data_muxed_nibbles_215_212 <= mux(dram_fail_over_mask[21], io_dram_data_in[219..216], io_dram_data_in[215..212])
    dp_rd_data_muxed_nibbles_219_216 <= mux(dram_fail_over_mask[22], io_dram_data_in[223..220], io_dram_data_in[219..216])
    dp_rd_data_muxed_nibbles_223_220 <= mux(dram_fail_over_mask[23], io_dram_data_in[227..224], io_dram_data_in[223..220])
    dp_rd_data_muxed_nibbles_227_224 <= mux(dram_fail_over_mask[24], io_dram_data_in[231..228], io_dram_data_in[227..224])
    dp_rd_data_muxed_nibbles_231_228 <= mux(dram_fail_over_mask[25], io_dram_data_in[235..232], io_dram_data_in[231..228])
    dp_rd_data_muxed_nibbles_235_232 <= mux(dram_fail_over_mask[26], io_dram_data_in[239..236], io_dram_data_in[235..232])
    dp_rd_data_muxed_nibbles_239_236 <= mux(dram_fail_over_mask[27], io_dram_data_in[243..240], io_dram_data_in[239..236])
    dp_rd_data_muxed_nibbles_243_240 <= mux(dram_fail_over_mask[28], io_dram_data_in[247..244], io_dram_data_in[243..240])
    dp_rd_data_muxed_nibbles_247_244 <= mux(dram_fail_over_mask[29], io_dram_data_in[251..248], io_dram_data_in[247..244])
    dp_rd_data_muxed_nibbles_251_248 <= mux(dram_fail_over_mask[30], io_dram_data_in[255..252], io_dram_data_in[251..248])
    dp_rd_data_muxed_nibbles_255_252 <= mux(dram_fail_over_mask[31], io_dram_ecc_in[31..28], io_dram_data_in[255..252])
    dp_rd_data_muxed_nibbles <= cat(
      dp_rd_data_muxed_nibbles_255_252, dp_rd_data_muxed_nibbles_251_248,
      dp_rd_data_muxed_nibbles_247_244, dp_rd_data_muxed_nibbles_243_240,
      dp_rd_data_muxed_nibbles_239_236, dp_rd_data_muxed_nibbles_235_232,
      dp_rd_data_muxed_nibbles_231_228, dp_rd_data_muxed_nibbles_227_224,
      dp_rd_data_muxed_nibbles_223_220, dp_rd_data_muxed_nibbles_219_216,
      dp_rd_data_muxed_nibbles_215_212, dp_rd_data_muxed_nibbles_211_208,
      dp_rd_data_muxed_nibbles_207_204, dp_rd_data_muxed_nibbles_203_200,
      dp_rd_data_muxed_nibbles_199_196, dp_rd_data_muxed_nibbles_195_192,
      dp_rd_data_muxed_nibbles_191_188, dp_rd_data_muxed_nibbles_187_184,
      dp_rd_data_muxed_nibbles_183_180, dp_rd_data_muxed_nibbles_179_176,
      dp_rd_data_muxed_nibbles_175_172, dp_rd_data_muxed_nibbles_171_168,
      dp_rd_data_muxed_nibbles_167_164, dp_rd_data_muxed_nibbles_163_160,
      dp_rd_data_muxed_nibbles_159_156, dp_rd_data_muxed_nibbles_155_152,
      dp_rd_data_muxed_nibbles_151_148, dp_rd_data_muxed_nibbles_147_144,
      dp_rd_data_muxed_nibbles_143_140, dp_rd_data_muxed_nibbles_139_136,
      dp_rd_data_muxed_nibbles_135_132, dp_rd_data_muxed_nibbles_131_128,
      dp_rd_data_muxed_nibbles_127_124, dp_rd_data_muxed_nibbles_123_120,
      dp_rd_data_muxed_nibbles_119_116, dp_rd_data_muxed_nibbles_115_112,
      dp_rd_data_muxed_nibbles_111_108, dp_rd_data_muxed_nibbles_107_104,
      dp_rd_data_muxed_nibbles_103_100, dp_rd_data_muxed_nibbles_99_96,
      dp_rd_data_muxed_nibbles_95_92, dp_rd_data_muxed_nibbles_91_88, dp_rd_data_muxed_nibbles_87_84,
      dp_rd_data_muxed_nibbles_83_80, dp_rd_data_muxed_nibbles_79_76, dp_rd_data_muxed_nibbles_75_72,
      dp_rd_data_muxed_nibbles_71_68, dp_rd_data_muxed_nibbles_67_64, dp_rd_data_muxed_nibbles_63_60,
      dp_rd_data_muxed_nibbles_59_56, dp_rd_data_muxed_nibbles_55_52, dp_rd_data_muxed_nibbles_51_48,
      dp_rd_data_muxed_nibbles_47_44, dp_rd_data_muxed_nibbles_43_40, dp_rd_data_muxed_nibbles_39_36,
      dp_rd_data_muxed_nibbles_35_32, dp_rd_data_muxed_nibbles_31_28, dp_rd_data_muxed_nibbles_27_24,
      dp_rd_data_muxed_nibbles_23_20, dp_rd_data_muxed_nibbles_19_16, dp_rd_data_muxed_nibbles_15_12,
      dp_rd_data_muxed_nibbles_11_8, dp_rd_data_muxed_nibbles_7_4, dp_rd_data_muxed_nibbles_3_0
    )
  end
end

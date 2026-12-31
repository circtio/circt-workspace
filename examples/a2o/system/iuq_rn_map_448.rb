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
# //* TITLE:
# //*
# //* NAME: iuq_rn_map.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_rn_map.v:42 (fixed configuration)
class IuqRnMap448 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_rn_map_448"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_func_sl_thold_0_b
  input :pc_iu_sg_0
  input :force_t
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :func_scan_in
  output :func_scan_out
  input :take_a
  input :take_b
  output :next_reg_a_val
  output :next_reg_a, width: 5
  output :next_reg_b_val
  output :next_reg_b, width: 5
  input :src1_a, width: 5
  output :src1_p, width: 5
  output :src1_itag, width: 7
  input :src2_a, width: 5
  output :src2_p, width: 5
  output :src2_itag, width: 7
  input :src3_a, width: 5
  output :src3_p, width: 5
  output :src3_itag, width: 7
  input :src4_a, width: 5
  output :src4_p, width: 5
  output :src4_itag, width: 7
  input :src5_a, width: 5
  output :src5_p, width: 5
  output :src5_itag, width: 7
  input :src6_a, width: 5
  output :src6_p, width: 5
  output :src6_itag, width: 7
  input :comp_0_wr_val
  input :comp_0_wr_arc, width: 5
  input :comp_0_wr_rename, width: 5
  input :comp_0_wr_itag, width: 7
  input :comp_1_wr_val
  input :comp_1_wr_arc, width: 5
  input :comp_1_wr_rename, width: 5
  input :comp_1_wr_itag, width: 7
  input :spec_0_wr_val
  input :spec_0_wr_val_fast
  input :spec_0_wr_arc, width: 5
  input :spec_0_wr_rename, width: 5
  input :spec_0_wr_itag, width: 7
  input :spec_1_dep_hit_s1
  input :spec_1_dep_hit_s2
  input :spec_1_dep_hit_s3
  input :spec_1_wr_val
  input :spec_1_wr_val_fast
  input :spec_1_wr_arc, width: 5
  input :spec_1_wr_rename, width: 5
  input :spec_1_wr_itag, width: 7
  input :flush_map

  wire :siv, width: 199
  wire :sov, width: 199
  wire :tidn
  wire :tiup
  wire :comp_map_act
  wire :comp_map_d, width: 5
  wire :comp_map_l2, width: 5
  wire :spec_map_arc_act
  wire :spec_map_arc_d, width: 5
  wire :spec_map_arc_l2, width: 5
  wire :spec_map_itag_act
  wire :spec_map_itag_d, width: 7
  wire :spec_map_itag_l2, width: 7
  wire :buffer_pool_act, width: 31
  wire :buffer_pool_d, width: 155
  wire :buffer_pool_l2, width: 155
  wire :read_ptr_act
  wire :read_ptr_d, width: 5
  wire :read_ptr_l2, width: 5
  wire :read_ptr_inc, width: 5
  wire :read_ptr, width: 31
  wire :read_ptr_p1, width: 31
  wire :write_ptr_act
  wire :write_ptr_d, width: 5
  wire :write_ptr_l2, width: 5
  wire :write_ptr, width: 31
  wire :write_ptr_p1, width: 31
  wire :write_ptr_value, width: 5
  wire :free_cnt_act
  wire :free_cnt_d, width: 5
  wire :free_cnt_l2, width: 5
  wire :pool_free_0_v_d
  wire :pool_free_0_v_l2
  wire :pool_free_0_d, width: 5
  wire :pool_free_0_l2, width: 5
  wire :pool_free_1_v_d
  wire :pool_free_1_v_l2
  wire :pool_free_1_d, width: 5
  wire :pool_free_1_l2, width: 5
  wire :src4_temp_p, width: 5
  wire :src5_temp_p, width: 5
  wire :src6_temp_p, width: 5
  wire :src4_temp_itag, width: 7
  wire :src5_temp_itag, width: 7
  wire :src6_temp_itag, width: 7
  wire :read_ptr_inc0_inc, width: 2
  wire :write_ptr_inc0_inc, width: 2
  wire :xhdl3_comp_map0_0_comp_map_latch_scin, width: 5
  wire :xhdl3_comp_map0_0_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_0_comp_map_latch_dout, width: 5
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_dout, width: 7
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_dout, width: 5
  wire :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_scin, width: 5
  wire :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_din, width: 5
  wire :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_scout, width: 5
  wire :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_dout, width: 5
  wire :read_ptr_latch_scin, width: 5
  wire :read_ptr_latch_scout, width: 5
  wire :write_ptr_latch_scin, width: 5
  wire :write_ptr_latch_scout, width: 5
  wire :free_cnt_latch_scin, width: 5
  wire :free_cnt_latch_scout, width: 5
  wire :pool_free_0_v_latch_scin
  wire :pool_free_0_v_latch_scout
  wire :pool_free_0_latch_scin, width: 5
  wire :pool_free_0_latch_scout, width: 5
  wire :pool_free_1_v_latch_scin
  wire :pool_free_1_v_latch_scout
  wire :pool_free_1_latch_scin, width: 5
  wire :pool_free_1_latch_scout, width: 5
  wire :write_ptr_0_0
  wire :write_ptr_1_1
  wire :write_ptr_2_2
  wire :write_ptr_3_3
  wire :write_ptr_4_4
  wire :write_ptr_5_5
  wire :write_ptr_6_6
  wire :write_ptr_7_7
  wire :write_ptr_8_8
  wire :write_ptr_9_9
  wire :write_ptr_10_10
  wire :write_ptr_11_11
  wire :write_ptr_12_12
  wire :write_ptr_13_13
  wire :write_ptr_14_14
  wire :write_ptr_15_15
  wire :write_ptr_16_16
  wire :write_ptr_17_17
  wire :write_ptr_18_18
  wire :write_ptr_19_19
  wire :write_ptr_20_20
  wire :write_ptr_21_21
  wire :write_ptr_22_22
  wire :write_ptr_23_23
  wire :write_ptr_24_24
  wire :write_ptr_25_25
  wire :write_ptr_26_26
  wire :write_ptr_27_27
  wire :write_ptr_28_28
  wire :write_ptr_29_29
  wire :write_ptr_30_30
  wire :buffer_pool_act_0_0
  wire :buffer_pool_act_1_1
  wire :buffer_pool_act_2_2
  wire :buffer_pool_act_3_3
  wire :buffer_pool_act_4_4
  wire :buffer_pool_act_5_5
  wire :buffer_pool_act_6_6
  wire :buffer_pool_act_7_7
  wire :buffer_pool_act_8_8
  wire :buffer_pool_act_9_9
  wire :buffer_pool_act_10_10
  wire :buffer_pool_act_11_11
  wire :buffer_pool_act_12_12
  wire :buffer_pool_act_13_13
  wire :buffer_pool_act_14_14
  wire :buffer_pool_act_15_15
  wire :buffer_pool_act_16_16
  wire :buffer_pool_act_17_17
  wire :buffer_pool_act_18_18
  wire :buffer_pool_act_19_19
  wire :buffer_pool_act_20_20
  wire :buffer_pool_act_21_21
  wire :buffer_pool_act_22_22
  wire :buffer_pool_act_23_23
  wire :buffer_pool_act_24_24
  wire :buffer_pool_act_25_25
  wire :buffer_pool_act_26_26
  wire :buffer_pool_act_27_27
  wire :buffer_pool_act_28_28
  wire :buffer_pool_act_29_29
  wire :buffer_pool_act_30_30
  wire :buffer_pool_d_4_0, width: 5
  wire :buffer_pool_d_9_5, width: 5
  wire :buffer_pool_d_14_10, width: 5
  wire :buffer_pool_d_19_15, width: 5
  wire :buffer_pool_d_24_20, width: 5
  wire :buffer_pool_d_29_25, width: 5
  wire :buffer_pool_d_34_30, width: 5
  wire :buffer_pool_d_39_35, width: 5
  wire :buffer_pool_d_44_40, width: 5
  wire :buffer_pool_d_49_45, width: 5
  wire :buffer_pool_d_54_50, width: 5
  wire :buffer_pool_d_59_55, width: 5
  wire :buffer_pool_d_64_60, width: 5
  wire :buffer_pool_d_69_65, width: 5
  wire :buffer_pool_d_74_70, width: 5
  wire :buffer_pool_d_79_75, width: 5
  wire :buffer_pool_d_84_80, width: 5
  wire :buffer_pool_d_89_85, width: 5
  wire :buffer_pool_d_94_90, width: 5
  wire :buffer_pool_d_99_95, width: 5
  wire :buffer_pool_d_104_100, width: 5
  wire :buffer_pool_d_109_105, width: 5
  wire :buffer_pool_d_114_110, width: 5
  wire :buffer_pool_d_119_115, width: 5
  wire :buffer_pool_d_124_120, width: 5
  wire :buffer_pool_d_129_125, width: 5
  wire :buffer_pool_d_134_130, width: 5
  wire :buffer_pool_d_139_135, width: 5
  wire :buffer_pool_d_144_140, width: 5
  wire :buffer_pool_d_149_145, width: 5
  wire :buffer_pool_d_154_150, width: 5
  wire :read_ptr_0_0
  wire :read_ptr_1_1
  wire :read_ptr_2_2
  wire :read_ptr_3_3
  wire :read_ptr_4_4
  wire :read_ptr_5_5
  wire :read_ptr_6_6
  wire :read_ptr_7_7
  wire :read_ptr_8_8
  wire :read_ptr_9_9
  wire :read_ptr_10_10
  wire :read_ptr_11_11
  wire :read_ptr_12_12
  wire :read_ptr_13_13
  wire :read_ptr_14_14
  wire :read_ptr_15_15
  wire :read_ptr_16_16
  wire :read_ptr_17_17
  wire :read_ptr_18_18
  wire :read_ptr_19_19
  wire :read_ptr_20_20
  wire :read_ptr_21_21
  wire :read_ptr_22_22
  wire :read_ptr_23_23
  wire :read_ptr_24_24
  wire :read_ptr_25_25
  wire :read_ptr_26_26
  wire :read_ptr_27_27
  wire :read_ptr_28_28
  wire :read_ptr_29_29
  wire :read_ptr_30_30

  instance :read_ptr_inc0, IuqRnMapInc632
  port :read_ptr_inc0_inc => [:read_ptr_inc0, :inc]
  port :read_ptr_l2 => [:read_ptr_inc0, :i]
  port [:read_ptr_inc0, :o] => :read_ptr_inc

  instance :write_ptr_inc0, IuqRnMapInc632
  port :write_ptr_inc0_inc => [:write_ptr_inc0, :inc]
  port :write_ptr_l2 => [:write_ptr_inc0, :i]
  port [:write_ptr_inc0, :o] => :write_ptr_d

  instance :xhdl3_comp_map0_0_comp_map_latch, TriRlmregP19
  port :vdd => [:xhdl3_comp_map0_0_comp_map_latch, :vd]
  port :gnd => [:xhdl3_comp_map0_0_comp_map_latch, :gd]
  port :clk => [:xhdl3_comp_map0_0_comp_map_latch, :clk]
  port :rst => [:xhdl3_comp_map0_0_comp_map_latch, :rst]
  port :comp_map_act => [:xhdl3_comp_map0_0_comp_map_latch, :act]
  port :force_t => [:xhdl3_comp_map0_0_comp_map_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl3_comp_map0_0_comp_map_latch, :thold_b]
  port :d_mode => [:xhdl3_comp_map0_0_comp_map_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl3_comp_map0_0_comp_map_latch, :sg]
  port :delay_lclkr => [:xhdl3_comp_map0_0_comp_map_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl3_comp_map0_0_comp_map_latch, :mpw1_b]
  port :mpw2_b => [:xhdl3_comp_map0_0_comp_map_latch, :mpw2_b]
  port :xhdl3_comp_map0_0_comp_map_latch_scin => [:xhdl3_comp_map0_0_comp_map_latch, :scin]
  port :comp_map_d => [:xhdl3_comp_map0_0_comp_map_latch, :din]
  port [:xhdl3_comp_map0_0_comp_map_latch, :scout] => :xhdl3_comp_map0_0_comp_map_latch_scout
  port [:xhdl3_comp_map0_0_comp_map_latch, :dout] => :xhdl3_comp_map0_0_comp_map_latch_dout

  instance :xhdl4_spec_map0_0_spec_map_arc_latch, TriRlmregP19
  port :vdd => [:xhdl4_spec_map0_0_spec_map_arc_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_0_spec_map_arc_latch, :gd]
  port :clk => [:xhdl4_spec_map0_0_spec_map_arc_latch, :clk]
  port :rst => [:xhdl4_spec_map0_0_spec_map_arc_latch, :rst]
  port :spec_map_arc_act => [:xhdl4_spec_map0_0_spec_map_arc_latch, :act]
  port :force_t => [:xhdl4_spec_map0_0_spec_map_arc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_0_spec_map_arc_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_0_spec_map_arc_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_0_spec_map_arc_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_0_spec_map_arc_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_0_spec_map_arc_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_0_spec_map_arc_latch, :mpw2_b]
  port :xhdl4_spec_map0_0_spec_map_arc_latch_scin => [:xhdl4_spec_map0_0_spec_map_arc_latch, :scin]
  port :spec_map_arc_d => [:xhdl4_spec_map0_0_spec_map_arc_latch, :din]
  port [:xhdl4_spec_map0_0_spec_map_arc_latch, :scout] => :xhdl4_spec_map0_0_spec_map_arc_latch_scout
  port [:xhdl4_spec_map0_0_spec_map_arc_latch, :dout] => :xhdl4_spec_map0_0_spec_map_arc_latch_dout

  instance :xhdl4_spec_map0_0_spec_map_itag_latch, TriRlmregP31
  port :vdd => [:xhdl4_spec_map0_0_spec_map_itag_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_0_spec_map_itag_latch, :gd]
  port :clk => [:xhdl4_spec_map0_0_spec_map_itag_latch, :clk]
  port :rst => [:xhdl4_spec_map0_0_spec_map_itag_latch, :rst]
  port :spec_map_itag_act => [:xhdl4_spec_map0_0_spec_map_itag_latch, :act]
  port :force_t => [:xhdl4_spec_map0_0_spec_map_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_0_spec_map_itag_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_0_spec_map_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_0_spec_map_itag_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_0_spec_map_itag_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_0_spec_map_itag_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_0_spec_map_itag_latch, :mpw2_b]
  port :xhdl4_spec_map0_0_spec_map_itag_latch_scin => [:xhdl4_spec_map0_0_spec_map_itag_latch, :scin]
  port :spec_map_itag_d => [:xhdl4_spec_map0_0_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_0_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_0_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_0_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_0_spec_map_itag_latch_dout

  instance :xhdl5_buffer_pool_lat_0_buffer_pool_latch0, TriRlmregP235
  port :vdd => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_0_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_1_buffer_pool_latch0, TriRlmregP601
  port :vdd => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_1_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_2_buffer_pool_latch0, TriRlmregP602
  port :vdd => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_2_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_3_buffer_pool_latch0, TriRlmregP603
  port :vdd => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_3_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_4_buffer_pool_latch0, TriRlmregP604
  port :vdd => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_4_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_5_buffer_pool_latch0, TriRlmregP129
  port :vdd => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_5_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_6_buffer_pool_latch0, TriRlmregP605
  port :vdd => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_6_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_6_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_7_buffer_pool_latch0, TriRlmregP130
  port :vdd => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_7_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_7_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_8_buffer_pool_latch0, TriRlmregP606
  port :vdd => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_8_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_8_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_9_buffer_pool_latch0, TriRlmregP126
  port :vdd => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_9_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_9_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_10_buffer_pool_latch0, TriRlmregP607
  port :vdd => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_10_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_10_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_11_buffer_pool_latch0, TriRlmregP131
  port :vdd => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_11_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_11_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_12_buffer_pool_latch0, TriRlmregP608
  port :vdd => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_12_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_12_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_13_buffer_pool_latch0, TriRlmregP127
  port :vdd => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_13_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_13_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_14_buffer_pool_latch0, TriRlmregP609
  port :vdd => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_14_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_14_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_15_buffer_pool_latch0, TriRlmregP132
  port :vdd => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_15_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_15_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_16_buffer_pool_latch0, TriRlmregP610
  port :vdd => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_16_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_16_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_17_buffer_pool_latch0, TriRlmregP611
  port :vdd => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_17_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_17_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_18_buffer_pool_latch0, TriRlmregP612
  port :vdd => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_18_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_18_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_19_buffer_pool_latch0, TriRlmregP613
  port :vdd => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_19_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_19_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_20_buffer_pool_latch0, TriRlmregP614
  port :vdd => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_20_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_20_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_21_buffer_pool_latch0, TriRlmregP615
  port :vdd => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_21_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_21_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_22_buffer_pool_latch0, TriRlmregP616
  port :vdd => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_22_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_22_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_23_buffer_pool_latch0, TriRlmregP633
  port :vdd => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_23_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_23_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_24_buffer_pool_latch0, TriRlmregP634
  port :vdd => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_24_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_24_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_25_buffer_pool_latch0, TriRlmregP635
  port :vdd => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_25_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_25_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_26_buffer_pool_latch0, TriRlmregP636
  port :vdd => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_26_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_26_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_27_buffer_pool_latch0, TriRlmregP637
  port :vdd => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_27_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_27_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_28_buffer_pool_latch0, TriRlmregP226
  port :vdd => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_28_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_28_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_29_buffer_pool_latch0, TriRlmregP128
  port :vdd => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_29_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_29_buffer_pool_latch0_dout

  instance :xhdl5_buffer_pool_lat_30_buffer_pool_latch0, TriRlmregP638
  port :vdd => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :vd]
  port :gnd => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :gd]
  port :clk => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :clk]
  port :rst => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :rst]
  port :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_act => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :act]
  port :force_t => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :thold_b]
  port :d_mode => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :d_mode]
  port :pc_iu_sg_0 => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :sg]
  port :delay_lclkr => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :delay_lclkr]
  port :mpw1_b => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :mpw1_b]
  port :mpw2_b => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :mpw2_b]
  port :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_scin => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :scin]
  port :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_din => [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :din]
  port [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :scout] => :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_scout
  port [:xhdl5_buffer_pool_lat_30_buffer_pool_latch0, :dout] => :xhdl5_buffer_pool_lat_30_buffer_pool_latch0_dout

  instance :read_ptr_latch, TriRlmregP19
  port :vdd => [:read_ptr_latch, :vd]
  port :gnd => [:read_ptr_latch, :gd]
  port :clk => [:read_ptr_latch, :clk]
  port :rst => [:read_ptr_latch, :rst]
  port :read_ptr_act => [:read_ptr_latch, :act]
  port :force_t => [:read_ptr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:read_ptr_latch, :thold_b]
  port :d_mode => [:read_ptr_latch, :d_mode]
  port :pc_iu_sg_0 => [:read_ptr_latch, :sg]
  port :delay_lclkr => [:read_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:read_ptr_latch, :mpw1_b]
  port :mpw2_b => [:read_ptr_latch, :mpw2_b]
  port :read_ptr_latch_scin => [:read_ptr_latch, :scin]
  port :read_ptr_d => [:read_ptr_latch, :din]
  port [:read_ptr_latch, :scout] => :read_ptr_latch_scout
  port [:read_ptr_latch, :dout] => :read_ptr_l2

  instance :write_ptr_latch, TriRlmregP19
  port :vdd => [:write_ptr_latch, :vd]
  port :gnd => [:write_ptr_latch, :gd]
  port :clk => [:write_ptr_latch, :clk]
  port :rst => [:write_ptr_latch, :rst]
  port :write_ptr_act => [:write_ptr_latch, :act]
  port :force_t => [:write_ptr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:write_ptr_latch, :thold_b]
  port :d_mode => [:write_ptr_latch, :d_mode]
  port :pc_iu_sg_0 => [:write_ptr_latch, :sg]
  port :delay_lclkr => [:write_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:write_ptr_latch, :mpw1_b]
  port :mpw2_b => [:write_ptr_latch, :mpw2_b]
  port :write_ptr_latch_scin => [:write_ptr_latch, :scin]
  port :write_ptr_d => [:write_ptr_latch, :din]
  port [:write_ptr_latch, :scout] => :write_ptr_latch_scout
  port [:write_ptr_latch, :dout] => :write_ptr_l2

  instance :free_cnt_latch, TriRlmregP638
  port :vdd => [:free_cnt_latch, :vd]
  port :gnd => [:free_cnt_latch, :gd]
  port :clk => [:free_cnt_latch, :clk]
  port :rst => [:free_cnt_latch, :rst]
  port :free_cnt_act => [:free_cnt_latch, :act]
  port :force_t => [:free_cnt_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:free_cnt_latch, :thold_b]
  port :d_mode => [:free_cnt_latch, :d_mode]
  port :pc_iu_sg_0 => [:free_cnt_latch, :sg]
  port :delay_lclkr => [:free_cnt_latch, :delay_lclkr]
  port :mpw1_b => [:free_cnt_latch, :mpw1_b]
  port :mpw2_b => [:free_cnt_latch, :mpw2_b]
  port :free_cnt_latch_scin => [:free_cnt_latch, :scin]
  port :free_cnt_d => [:free_cnt_latch, :din]
  port [:free_cnt_latch, :scout] => :free_cnt_latch_scout
  port [:free_cnt_latch, :dout] => :free_cnt_l2

  instance :pool_free_0_v_latch, TriRlmlatchP
  port :vdd => [:pool_free_0_v_latch, :vd]
  port :gnd => [:pool_free_0_v_latch, :gd]
  port :clk => [:pool_free_0_v_latch, :clk]
  port :rst => [:pool_free_0_v_latch, :rst]
  port :tiup => [:pool_free_0_v_latch, :act]
  port :force_t => [:pool_free_0_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:pool_free_0_v_latch, :thold_b]
  port :d_mode => [:pool_free_0_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:pool_free_0_v_latch, :sg]
  port :delay_lclkr => [:pool_free_0_v_latch, :delay_lclkr]
  port :mpw1_b => [:pool_free_0_v_latch, :mpw1_b]
  port :mpw2_b => [:pool_free_0_v_latch, :mpw2_b]
  port :pool_free_0_v_latch_scin => [:pool_free_0_v_latch, :scin]
  port :pool_free_0_v_d => [:pool_free_0_v_latch, :din]
  port [:pool_free_0_v_latch, :scout] => :pool_free_0_v_latch_scout
  port [:pool_free_0_v_latch, :dout] => :pool_free_0_v_l2

  instance :pool_free_0_latch, TriRlmregP19
  port :vdd => [:pool_free_0_latch, :vd]
  port :gnd => [:pool_free_0_latch, :gd]
  port :clk => [:pool_free_0_latch, :clk]
  port :rst => [:pool_free_0_latch, :rst]
  port :tiup => [:pool_free_0_latch, :act]
  port :force_t => [:pool_free_0_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:pool_free_0_latch, :thold_b]
  port :d_mode => [:pool_free_0_latch, :d_mode]
  port :pc_iu_sg_0 => [:pool_free_0_latch, :sg]
  port :delay_lclkr => [:pool_free_0_latch, :delay_lclkr]
  port :mpw1_b => [:pool_free_0_latch, :mpw1_b]
  port :mpw2_b => [:pool_free_0_latch, :mpw2_b]
  port :pool_free_0_latch_scin => [:pool_free_0_latch, :scin]
  port :pool_free_0_d => [:pool_free_0_latch, :din]
  port [:pool_free_0_latch, :scout] => :pool_free_0_latch_scout
  port [:pool_free_0_latch, :dout] => :pool_free_0_l2

  instance :pool_free_1_v_latch, TriRlmlatchP
  port :vdd => [:pool_free_1_v_latch, :vd]
  port :gnd => [:pool_free_1_v_latch, :gd]
  port :clk => [:pool_free_1_v_latch, :clk]
  port :rst => [:pool_free_1_v_latch, :rst]
  port :tiup => [:pool_free_1_v_latch, :act]
  port :force_t => [:pool_free_1_v_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:pool_free_1_v_latch, :thold_b]
  port :d_mode => [:pool_free_1_v_latch, :d_mode]
  port :pc_iu_sg_0 => [:pool_free_1_v_latch, :sg]
  port :delay_lclkr => [:pool_free_1_v_latch, :delay_lclkr]
  port :mpw1_b => [:pool_free_1_v_latch, :mpw1_b]
  port :mpw2_b => [:pool_free_1_v_latch, :mpw2_b]
  port :pool_free_1_v_latch_scin => [:pool_free_1_v_latch, :scin]
  port :pool_free_1_v_d => [:pool_free_1_v_latch, :din]
  port [:pool_free_1_v_latch, :scout] => :pool_free_1_v_latch_scout
  port [:pool_free_1_v_latch, :dout] => :pool_free_1_v_l2

  instance :pool_free_1_latch, TriRlmregP19
  port :vdd => [:pool_free_1_latch, :vd]
  port :gnd => [:pool_free_1_latch, :gd]
  port :clk => [:pool_free_1_latch, :clk]
  port :rst => [:pool_free_1_latch, :rst]
  port :tiup => [:pool_free_1_latch, :act]
  port :force_t => [:pool_free_1_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:pool_free_1_latch, :thold_b]
  port :d_mode => [:pool_free_1_latch, :d_mode]
  port :pc_iu_sg_0 => [:pool_free_1_latch, :sg]
  port :delay_lclkr => [:pool_free_1_latch, :delay_lclkr]
  port :mpw1_b => [:pool_free_1_latch, :mpw1_b]
  port :mpw2_b => [:pool_free_1_latch, :mpw2_b]
  port :pool_free_1_latch_scin => [:pool_free_1_latch, :scin]
  port :pool_free_1_d => [:pool_free_1_latch, :din]
  port [:pool_free_1_latch, :scout] => :pool_free_1_latch_scout
  port [:pool_free_1_latch, :dout] => :pool_free_1_l2

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    src1_p <= mux((src1_a.resize(32) == lit(0, width: 32)), spec_map_arc_l2, lit(0, width: 5))
    src2_p <= mux((src2_a.resize(32) == lit(0, width: 32)), spec_map_arc_l2, lit(0, width: 5))
    src3_p <= mux((src3_a.resize(32) == lit(0, width: 32)), spec_map_arc_l2, lit(0, width: 5))
    src4_temp_p <= mux((src4_a.resize(32) == lit(0, width: 32)), spec_map_arc_l2, lit(0, width: 5))
    src5_temp_p <= mux((src5_a.resize(32) == lit(0, width: 32)), spec_map_arc_l2, lit(0, width: 5))
    src6_temp_p <= mux((src6_a.resize(32) == lit(0, width: 32)), spec_map_arc_l2, lit(0, width: 5))
    src4_p <= mux(spec_1_dep_hit_s1, spec_0_wr_rename, src4_temp_p)
    src5_p <= mux(spec_1_dep_hit_s2, spec_0_wr_rename, src5_temp_p)
    src6_p <= mux(spec_1_dep_hit_s3, spec_0_wr_rename, src6_temp_p)
    src1_itag <= mux((src1_a.resize(32) == lit(0, width: 32)), spec_map_itag_l2, lit(0, width: 7))
    src2_itag <= mux((src2_a.resize(32) == lit(0, width: 32)), spec_map_itag_l2, lit(0, width: 7))
    src3_itag <= mux((src3_a.resize(32) == lit(0, width: 32)), spec_map_itag_l2, lit(0, width: 7))
    src4_temp_itag <= mux((src4_a.resize(32) == lit(0, width: 32)), spec_map_itag_l2, lit(0, width: 7))
    src5_temp_itag <= mux((src5_a.resize(32) == lit(0, width: 32)), spec_map_itag_l2, lit(0, width: 7))
    src6_temp_itag <= mux((src6_a.resize(32) == lit(0, width: 32)), spec_map_itag_l2, lit(0, width: 7))
    src4_itag <= mux(spec_1_dep_hit_s1, spec_0_wr_itag, src4_temp_itag)
    src5_itag <= mux(spec_1_dep_hit_s2, spec_0_wr_itag, src5_temp_itag)
    src6_itag <= mux(spec_1_dep_hit_s3, spec_0_wr_itag, src6_temp_itag)
    comp_map_act <= (comp_0_wr_val | comp_1_wr_val)
    _pool_free_0_v_d_1 = (((comp_0_wr_val == lit(1, width: 1)) & (comp_1_wr_val == lit(1, width: 1))) & (comp_0_wr_arc == comp_1_wr_arc))
    pool_free_0_v_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), lit(1, width: 1), ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(0, width: 32))))
    _pool_free_0_d_2 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), comp_map_l2, lit(0, width: 5))
    pool_free_0_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), comp_map_l2, _pool_free_0_d_2)
    pool_free_1_v_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), lit(1, width: 1), ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(0, width: 32))))
    _pool_free_1_d_3 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(0, width: 32))), comp_map_l2, lit(0, width: 5))
    pool_free_1_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), comp_0_wr_rename, _pool_free_1_d_3)
    _comp_map_d_4 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), comp_0_wr_rename, comp_map_l2)
    _comp_map_d_5 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(0, width: 32))), comp_1_wr_rename, _comp_map_d_4)
    comp_map_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), comp_1_wr_rename, _comp_map_d_5)
    spec_map_arc_act <= ((flush_map | spec_0_wr_val_fast) | spec_1_wr_val_fast)
    spec_map_itag_act <= lit(1, width: 1)
    _spec_map_arc_d_6 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(0, width: 32))), spec_0_wr_rename, spec_map_arc_l2)
    _spec_map_arc_d_7 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(0, width: 32))), spec_1_wr_rename, _spec_map_arc_d_6)
    spec_map_arc_d <= mux((flush_map == lit(1, width: 1)), comp_map_l2, _spec_map_arc_d_7)
    _spec_map_itag_d_8 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == spec_map_itag_l2)), lit(127, width: 7), spec_map_itag_l2)
    _spec_map_itag_d_9 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == spec_map_itag_l2)), lit(127, width: 7), _spec_map_itag_d_8)
    _spec_map_itag_d_10 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(0, width: 32))), spec_0_wr_itag, _spec_map_itag_d_9)
    _spec_map_itag_d_11 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(0, width: 32))), spec_1_wr_itag, _spec_map_itag_d_10)
    spec_map_itag_d <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_11)
    _write_ptr_p1_12 = cat(
      write_ptr_30_30, write_ptr_29_29, write_ptr_28_28, write_ptr_27_27, write_ptr_26_26,
      write_ptr_25_25, write_ptr_24_24, write_ptr_23_23, write_ptr_22_22, write_ptr_21_21,
      write_ptr_20_20, write_ptr_19_19, write_ptr_18_18, write_ptr_17_17, write_ptr_16_16,
      write_ptr_15_15, write_ptr_14_14, write_ptr_13_13, write_ptr_12_12, write_ptr_11_11,
      write_ptr_10_10, write_ptr_9_9, write_ptr_8_8, write_ptr_7_7, write_ptr_6_6, write_ptr_5_5,
      write_ptr_4_4, write_ptr_3_3, write_ptr_2_2, write_ptr_1_1
    )
    write_ptr_p1 <= ((pool_free_0_v_l2 & pool_free_1_v_l2).replicate(31) & cat(write_ptr_0_0, _write_ptr_p1_12))
    write_ptr_value <= mux((cat(pool_free_0_v_l2, pool_free_1_v_l2) == lit(1, width: 2)), pool_free_1_l2, pool_free_0_l2)
    read_ptr_act <= ((take_a | take_b) | flush_map)
    read_ptr_d <= mux((flush_map == lit(0, width: 1)), read_ptr_inc, write_ptr_l2)
    write_ptr_act <= (pool_free_0_v_l2 | pool_free_1_v_l2)
    free_cnt_act <= ((((flush_map | take_a) | take_b) | pool_free_0_v_l2) | pool_free_1_v_l2)
    _free_cnt_d_13 = (((take_a == lit(1, width: 1)) & (take_b == lit(1, width: 1))) & (pool_free_0_v_l2 == lit(0, width: 1)))
    _free_cnt_d_14 = (((take_a == lit(1, width: 1)) & (take_b == lit(0, width: 1))) & (pool_free_0_v_l2 == lit(0, width: 1)))
    _free_cnt_d_15 = (((take_a == lit(1, width: 1)) & (take_b == lit(1, width: 1))) & ((pool_free_0_v_l2 == lit(1, width: 1)) ^ (pool_free_1_v_l2 == lit(1, width: 1))))
    _free_cnt_d_16 = (((take_a == lit(0, width: 1)) & (pool_free_0_v_l2 == lit(1, width: 1))) & (pool_free_1_v_l2 == lit(1, width: 1)))
    _free_cnt_d_17 = ((take_a == lit(0, width: 1)) & ((pool_free_0_v_l2 == lit(1, width: 1)) ^ (pool_free_1_v_l2 == lit(1, width: 1))))
    _free_cnt_d_18 = (((take_a == lit(1, width: 1)) & (take_b == lit(0, width: 1))) & (pool_free_0_v_l2 == lit(1, width: 1)))
    _free_cnt_d_19 = mux((_free_cnt_d_17 | (_free_cnt_d_18 & (pool_free_1_v_l2 == lit(1, width: 1)))), (free_cnt_l2 + lit(1, width: 5)).resize(5), free_cnt_l2)
    _free_cnt_d_20 = mux(((_free_cnt_d_14 & (pool_free_1_v_l2 == lit(0, width: 1))) | _free_cnt_d_15), (free_cnt_l2 - lit(1, width: 5)), mux(_free_cnt_d_16, (free_cnt_l2 + lit(2, width: 5)).resize(5), _free_cnt_d_19))
    _free_cnt_d_21 = mux((_free_cnt_d_13 & (pool_free_1_v_l2 == lit(0, width: 1))), (free_cnt_l2 - lit(2, width: 5)), _free_cnt_d_20)
    free_cnt_d <= mux((flush_map == lit(1, width: 1)), lit(31, width: 5), _free_cnt_d_21)
    _read_ptr_p1_22 = cat(
      read_ptr_30_30, read_ptr_29_29, read_ptr_28_28, read_ptr_27_27, read_ptr_26_26, read_ptr_25_25,
      read_ptr_24_24, read_ptr_23_23, read_ptr_22_22, read_ptr_21_21, read_ptr_20_20, read_ptr_19_19,
      read_ptr_18_18, read_ptr_17_17, read_ptr_16_16, read_ptr_15_15, read_ptr_14_14, read_ptr_13_13,
      read_ptr_12_12, read_ptr_11_11, read_ptr_10_10, read_ptr_9_9, read_ptr_8_8, read_ptr_7_7,
      read_ptr_6_6, read_ptr_5_5, read_ptr_4_4, read_ptr_3_3, read_ptr_2_2, read_ptr_1_1
    )
    read_ptr_p1 <= cat(read_ptr_0_0, _read_ptr_p1_22)
    next_reg_a_val <= (~(free_cnt_l2.resize(32) == lit(0, width: 32)))
    next_reg_b_val <= (~(free_cnt_l2.resize(32) == lit(1, width: 32)))
    _next_reg_a_23 = mux((read_ptr_30_30 == lit(1, width: 1)), xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout, lit(0, width: 5))
    _next_reg_a_24 = mux((read_ptr_29_29 == lit(1, width: 1)), xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout, _next_reg_a_23)
    _next_reg_a_25 = mux((read_ptr_28_28 == lit(1, width: 1)), xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout, _next_reg_a_24)
    _next_reg_a_26 = mux((read_ptr_27_27 == lit(1, width: 1)), xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout, _next_reg_a_25)
    _next_reg_a_27 = mux((read_ptr_26_26 == lit(1, width: 1)), xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout, _next_reg_a_26)
    _next_reg_a_28 = mux((read_ptr_25_25 == lit(1, width: 1)), xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout, _next_reg_a_27)
    _next_reg_a_29 = mux((read_ptr_24_24 == lit(1, width: 1)), xhdl5_buffer_pool_lat_6_buffer_pool_latch0_dout, _next_reg_a_28)
    _next_reg_a_30 = mux((read_ptr_23_23 == lit(1, width: 1)), xhdl5_buffer_pool_lat_7_buffer_pool_latch0_dout, _next_reg_a_29)
    _next_reg_a_31 = mux((read_ptr_22_22 == lit(1, width: 1)), xhdl5_buffer_pool_lat_8_buffer_pool_latch0_dout, _next_reg_a_30)
    _next_reg_a_32 = mux((read_ptr_21_21 == lit(1, width: 1)), xhdl5_buffer_pool_lat_9_buffer_pool_latch0_dout, _next_reg_a_31)
    _next_reg_a_33 = mux((read_ptr_20_20 == lit(1, width: 1)), xhdl5_buffer_pool_lat_10_buffer_pool_latch0_dout, _next_reg_a_32)
    _next_reg_a_34 = mux((read_ptr_19_19 == lit(1, width: 1)), xhdl5_buffer_pool_lat_11_buffer_pool_latch0_dout, _next_reg_a_33)
    _next_reg_a_35 = mux((read_ptr_18_18 == lit(1, width: 1)), xhdl5_buffer_pool_lat_12_buffer_pool_latch0_dout, _next_reg_a_34)
    _next_reg_a_36 = mux((read_ptr_17_17 == lit(1, width: 1)), xhdl5_buffer_pool_lat_13_buffer_pool_latch0_dout, _next_reg_a_35)
    _next_reg_a_37 = mux((read_ptr_16_16 == lit(1, width: 1)), xhdl5_buffer_pool_lat_14_buffer_pool_latch0_dout, _next_reg_a_36)
    _next_reg_a_38 = mux((read_ptr_15_15 == lit(1, width: 1)), xhdl5_buffer_pool_lat_15_buffer_pool_latch0_dout, _next_reg_a_37)
    _next_reg_a_39 = mux((read_ptr_14_14 == lit(1, width: 1)), xhdl5_buffer_pool_lat_16_buffer_pool_latch0_dout, _next_reg_a_38)
    _next_reg_a_40 = mux((read_ptr_13_13 == lit(1, width: 1)), xhdl5_buffer_pool_lat_17_buffer_pool_latch0_dout, _next_reg_a_39)
    _next_reg_a_41 = mux((read_ptr_12_12 == lit(1, width: 1)), xhdl5_buffer_pool_lat_18_buffer_pool_latch0_dout, _next_reg_a_40)
    _next_reg_a_42 = mux((read_ptr_11_11 == lit(1, width: 1)), xhdl5_buffer_pool_lat_19_buffer_pool_latch0_dout, _next_reg_a_41)
    _next_reg_a_43 = mux((read_ptr_10_10 == lit(1, width: 1)), xhdl5_buffer_pool_lat_20_buffer_pool_latch0_dout, _next_reg_a_42)
    _next_reg_a_44 = mux((read_ptr_9_9 == lit(1, width: 1)), xhdl5_buffer_pool_lat_21_buffer_pool_latch0_dout, _next_reg_a_43)
    _next_reg_a_45 = mux((read_ptr_8_8 == lit(1, width: 1)), xhdl5_buffer_pool_lat_22_buffer_pool_latch0_dout, _next_reg_a_44)
    _next_reg_a_46 = mux((read_ptr_7_7 == lit(1, width: 1)), xhdl5_buffer_pool_lat_23_buffer_pool_latch0_dout, _next_reg_a_45)
    _next_reg_a_47 = mux((read_ptr_6_6 == lit(1, width: 1)), xhdl5_buffer_pool_lat_24_buffer_pool_latch0_dout, _next_reg_a_46)
    _next_reg_a_48 = mux((read_ptr_5_5 == lit(1, width: 1)), xhdl5_buffer_pool_lat_25_buffer_pool_latch0_dout, _next_reg_a_47)
    _next_reg_a_49 = mux((read_ptr_4_4 == lit(1, width: 1)), xhdl5_buffer_pool_lat_26_buffer_pool_latch0_dout, _next_reg_a_48)
    _next_reg_a_50 = mux((read_ptr_3_3 == lit(1, width: 1)), xhdl5_buffer_pool_lat_27_buffer_pool_latch0_dout, _next_reg_a_49)
    _next_reg_a_51 = mux((read_ptr_2_2 == lit(1, width: 1)), xhdl5_buffer_pool_lat_28_buffer_pool_latch0_dout, _next_reg_a_50)
    _next_reg_a_52 = mux((read_ptr_1_1 == lit(1, width: 1)), xhdl5_buffer_pool_lat_29_buffer_pool_latch0_dout, _next_reg_a_51)
    next_reg_a <= mux((read_ptr_0_0 == lit(1, width: 1)), xhdl5_buffer_pool_lat_30_buffer_pool_latch0_dout, _next_reg_a_52)
    _next_reg_b_53 = mux((read_ptr_p1[30] == lit(1, width: 1)), xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout, lit(0, width: 5))
    _next_reg_b_54 = mux((read_ptr_p1[29] == lit(1, width: 1)), xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout, _next_reg_b_53)
    _next_reg_b_55 = mux((read_ptr_p1[28] == lit(1, width: 1)), xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout, _next_reg_b_54)
    _next_reg_b_56 = mux((read_ptr_p1[27] == lit(1, width: 1)), xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout, _next_reg_b_55)
    _next_reg_b_57 = mux((read_ptr_p1[26] == lit(1, width: 1)), xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout, _next_reg_b_56)
    _next_reg_b_58 = mux((read_ptr_p1[25] == lit(1, width: 1)), xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout, _next_reg_b_57)
    _next_reg_b_59 = mux((read_ptr_p1[24] == lit(1, width: 1)), xhdl5_buffer_pool_lat_6_buffer_pool_latch0_dout, _next_reg_b_58)
    _next_reg_b_60 = mux((read_ptr_p1[23] == lit(1, width: 1)), xhdl5_buffer_pool_lat_7_buffer_pool_latch0_dout, _next_reg_b_59)
    _next_reg_b_61 = mux((read_ptr_p1[22] == lit(1, width: 1)), xhdl5_buffer_pool_lat_8_buffer_pool_latch0_dout, _next_reg_b_60)
    _next_reg_b_62 = mux((read_ptr_p1[21] == lit(1, width: 1)), xhdl5_buffer_pool_lat_9_buffer_pool_latch0_dout, _next_reg_b_61)
    _next_reg_b_63 = mux((read_ptr_p1[20] == lit(1, width: 1)), xhdl5_buffer_pool_lat_10_buffer_pool_latch0_dout, _next_reg_b_62)
    _next_reg_b_64 = mux((read_ptr_p1[19] == lit(1, width: 1)), xhdl5_buffer_pool_lat_11_buffer_pool_latch0_dout, _next_reg_b_63)
    _next_reg_b_65 = mux((read_ptr_p1[18] == lit(1, width: 1)), xhdl5_buffer_pool_lat_12_buffer_pool_latch0_dout, _next_reg_b_64)
    _next_reg_b_66 = mux((read_ptr_p1[17] == lit(1, width: 1)), xhdl5_buffer_pool_lat_13_buffer_pool_latch0_dout, _next_reg_b_65)
    _next_reg_b_67 = mux((read_ptr_p1[16] == lit(1, width: 1)), xhdl5_buffer_pool_lat_14_buffer_pool_latch0_dout, _next_reg_b_66)
    _next_reg_b_68 = mux((read_ptr_p1[15] == lit(1, width: 1)), xhdl5_buffer_pool_lat_15_buffer_pool_latch0_dout, _next_reg_b_67)
    _next_reg_b_69 = mux((read_ptr_p1[14] == lit(1, width: 1)), xhdl5_buffer_pool_lat_16_buffer_pool_latch0_dout, _next_reg_b_68)
    _next_reg_b_70 = mux((read_ptr_p1[13] == lit(1, width: 1)), xhdl5_buffer_pool_lat_17_buffer_pool_latch0_dout, _next_reg_b_69)
    _next_reg_b_71 = mux((read_ptr_p1[12] == lit(1, width: 1)), xhdl5_buffer_pool_lat_18_buffer_pool_latch0_dout, _next_reg_b_70)
    _next_reg_b_72 = mux((read_ptr_p1[11] == lit(1, width: 1)), xhdl5_buffer_pool_lat_19_buffer_pool_latch0_dout, _next_reg_b_71)
    _next_reg_b_73 = mux((read_ptr_p1[10] == lit(1, width: 1)), xhdl5_buffer_pool_lat_20_buffer_pool_latch0_dout, _next_reg_b_72)
    _next_reg_b_74 = mux((read_ptr_p1[9] == lit(1, width: 1)), xhdl5_buffer_pool_lat_21_buffer_pool_latch0_dout, _next_reg_b_73)
    _next_reg_b_75 = mux((read_ptr_p1[8] == lit(1, width: 1)), xhdl5_buffer_pool_lat_22_buffer_pool_latch0_dout, _next_reg_b_74)
    _next_reg_b_76 = mux((read_ptr_p1[7] == lit(1, width: 1)), xhdl5_buffer_pool_lat_23_buffer_pool_latch0_dout, _next_reg_b_75)
    _next_reg_b_77 = mux((read_ptr_p1[6] == lit(1, width: 1)), xhdl5_buffer_pool_lat_24_buffer_pool_latch0_dout, _next_reg_b_76)
    _next_reg_b_78 = mux((read_ptr_p1[5] == lit(1, width: 1)), xhdl5_buffer_pool_lat_25_buffer_pool_latch0_dout, _next_reg_b_77)
    _next_reg_b_79 = mux((read_ptr_p1[4] == lit(1, width: 1)), xhdl5_buffer_pool_lat_26_buffer_pool_latch0_dout, _next_reg_b_78)
    _next_reg_b_80 = mux((read_ptr_p1[3] == lit(1, width: 1)), xhdl5_buffer_pool_lat_27_buffer_pool_latch0_dout, _next_reg_b_79)
    _next_reg_b_81 = mux((read_ptr_p1[2] == lit(1, width: 1)), xhdl5_buffer_pool_lat_28_buffer_pool_latch0_dout, _next_reg_b_80)
    _next_reg_b_82 = mux((read_ptr_p1[1] == lit(1, width: 1)), xhdl5_buffer_pool_lat_29_buffer_pool_latch0_dout, _next_reg_b_81)
    next_reg_b <= mux((read_ptr_p1[0] == lit(1, width: 1)), xhdl5_buffer_pool_lat_30_buffer_pool_latch0_dout, _next_reg_b_82)
    _siv_83 = cat(
      xhdl3_comp_map0_0_comp_map_latch_scout[3..0], xhdl4_spec_map0_0_spec_map_arc_latch_scout,
      xhdl4_spec_map0_0_spec_map_itag_latch_scout, xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_15_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_16_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_17_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_18_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_19_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_20_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_21_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_22_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_23_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_24_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_25_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_26_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_27_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_28_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_29_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_30_buffer_pool_latch0_scout, read_ptr_latch_scout, write_ptr_latch_scout,
      free_cnt_latch_scout, pool_free_0_v_latch_scout, pool_free_0_latch_scout,
      pool_free_1_v_latch_scout, pool_free_1_latch_scout
    )
    siv <= cat(_siv_83, func_scan_in)
    func_scan_out <= xhdl3_comp_map0_0_comp_map_latch_scout[4]
    read_ptr_inc0_inc <= cat(take_a, take_b)
    write_ptr_inc0_inc <= cat(pool_free_0_v_l2, pool_free_1_v_l2)
    xhdl3_comp_map0_0_comp_map_latch_scin <= cat(
      xhdl3_comp_map0_0_comp_map_latch_scout[3..0], xhdl4_spec_map0_0_spec_map_arc_latch_scout[4]
    )
    comp_map_l2 <= xhdl3_comp_map0_0_comp_map_latch_dout
    xhdl4_spec_map0_0_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_0_spec_map_arc_latch_scout[3..0],
      xhdl4_spec_map0_0_spec_map_itag_latch_scout[6]
    )
    spec_map_arc_l2 <= xhdl4_spec_map0_0_spec_map_arc_latch_dout
    xhdl4_spec_map0_0_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_0_spec_map_itag_latch_scout[5..0],
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout[4]
    )
    spec_map_itag_l2 <= xhdl4_spec_map0_0_spec_map_itag_latch_dout
    xhdl5_buffer_pool_lat_0_buffer_pool_latch0_act <= buffer_pool_act_30_30
    xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_0_buffer_pool_latch0_din <= buffer_pool_d_154_150
    xhdl5_buffer_pool_lat_1_buffer_pool_latch0_act <= buffer_pool_act_29_29
    xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_1_buffer_pool_latch0_din <= buffer_pool_d_149_145
    xhdl5_buffer_pool_lat_2_buffer_pool_latch0_act <= buffer_pool_act_28_28
    xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_2_buffer_pool_latch0_din <= buffer_pool_d_144_140
    xhdl5_buffer_pool_lat_3_buffer_pool_latch0_act <= buffer_pool_act_27_27
    xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_3_buffer_pool_latch0_din <= buffer_pool_d_139_135
    xhdl5_buffer_pool_lat_4_buffer_pool_latch0_act <= buffer_pool_act_26_26
    xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_4_buffer_pool_latch0_din <= buffer_pool_d_134_130
    xhdl5_buffer_pool_lat_5_buffer_pool_latch0_act <= buffer_pool_act_25_25
    xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_5_buffer_pool_latch0_din <= buffer_pool_d_129_125
    xhdl5_buffer_pool_lat_6_buffer_pool_latch0_act <= buffer_pool_act_24_24
    xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_6_buffer_pool_latch0_din <= buffer_pool_d_124_120
    xhdl5_buffer_pool_lat_7_buffer_pool_latch0_act <= buffer_pool_act_23_23
    xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_7_buffer_pool_latch0_din <= buffer_pool_d_119_115
    xhdl5_buffer_pool_lat_8_buffer_pool_latch0_act <= buffer_pool_act_22_22
    xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_8_buffer_pool_latch0_din <= buffer_pool_d_114_110
    xhdl5_buffer_pool_lat_9_buffer_pool_latch0_act <= buffer_pool_act_21_21
    xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_9_buffer_pool_latch0_din <= buffer_pool_d_109_105
    xhdl5_buffer_pool_lat_10_buffer_pool_latch0_act <= buffer_pool_act_20_20
    xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_10_buffer_pool_latch0_din <= buffer_pool_d_104_100
    xhdl5_buffer_pool_lat_11_buffer_pool_latch0_act <= buffer_pool_act_19_19
    xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_11_buffer_pool_latch0_din <= buffer_pool_d_99_95
    xhdl5_buffer_pool_lat_12_buffer_pool_latch0_act <= buffer_pool_act_18_18
    xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_12_buffer_pool_latch0_din <= buffer_pool_d_94_90
    xhdl5_buffer_pool_lat_13_buffer_pool_latch0_act <= buffer_pool_act_17_17
    xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_13_buffer_pool_latch0_din <= buffer_pool_d_89_85
    xhdl5_buffer_pool_lat_14_buffer_pool_latch0_act <= buffer_pool_act_16_16
    xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_15_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_14_buffer_pool_latch0_din <= buffer_pool_d_84_80
    xhdl5_buffer_pool_lat_15_buffer_pool_latch0_act <= buffer_pool_act_15_15
    xhdl5_buffer_pool_lat_15_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_15_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_16_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_15_buffer_pool_latch0_din <= buffer_pool_d_79_75
    xhdl5_buffer_pool_lat_16_buffer_pool_latch0_act <= buffer_pool_act_14_14
    xhdl5_buffer_pool_lat_16_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_16_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_17_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_16_buffer_pool_latch0_din <= buffer_pool_d_74_70
    xhdl5_buffer_pool_lat_17_buffer_pool_latch0_act <= buffer_pool_act_13_13
    xhdl5_buffer_pool_lat_17_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_17_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_18_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_17_buffer_pool_latch0_din <= buffer_pool_d_69_65
    xhdl5_buffer_pool_lat_18_buffer_pool_latch0_act <= buffer_pool_act_12_12
    xhdl5_buffer_pool_lat_18_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_18_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_19_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_18_buffer_pool_latch0_din <= buffer_pool_d_64_60
    xhdl5_buffer_pool_lat_19_buffer_pool_latch0_act <= buffer_pool_act_11_11
    xhdl5_buffer_pool_lat_19_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_19_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_20_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_19_buffer_pool_latch0_din <= buffer_pool_d_59_55
    xhdl5_buffer_pool_lat_20_buffer_pool_latch0_act <= buffer_pool_act_10_10
    xhdl5_buffer_pool_lat_20_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_20_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_21_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_20_buffer_pool_latch0_din <= buffer_pool_d_54_50
    xhdl5_buffer_pool_lat_21_buffer_pool_latch0_act <= buffer_pool_act_9_9
    xhdl5_buffer_pool_lat_21_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_21_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_22_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_21_buffer_pool_latch0_din <= buffer_pool_d_49_45
    xhdl5_buffer_pool_lat_22_buffer_pool_latch0_act <= buffer_pool_act_8_8
    xhdl5_buffer_pool_lat_22_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_22_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_23_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_22_buffer_pool_latch0_din <= buffer_pool_d_44_40
    xhdl5_buffer_pool_lat_23_buffer_pool_latch0_act <= buffer_pool_act_7_7
    xhdl5_buffer_pool_lat_23_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_23_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_24_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_23_buffer_pool_latch0_din <= buffer_pool_d_39_35
    xhdl5_buffer_pool_lat_24_buffer_pool_latch0_act <= buffer_pool_act_6_6
    xhdl5_buffer_pool_lat_24_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_24_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_25_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_24_buffer_pool_latch0_din <= buffer_pool_d_34_30
    xhdl5_buffer_pool_lat_25_buffer_pool_latch0_act <= buffer_pool_act_5_5
    xhdl5_buffer_pool_lat_25_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_25_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_26_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_25_buffer_pool_latch0_din <= buffer_pool_d_29_25
    xhdl5_buffer_pool_lat_26_buffer_pool_latch0_act <= buffer_pool_act_4_4
    xhdl5_buffer_pool_lat_26_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_26_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_27_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_26_buffer_pool_latch0_din <= buffer_pool_d_24_20
    xhdl5_buffer_pool_lat_27_buffer_pool_latch0_act <= buffer_pool_act_3_3
    xhdl5_buffer_pool_lat_27_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_27_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_28_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_27_buffer_pool_latch0_din <= buffer_pool_d_19_15
    xhdl5_buffer_pool_lat_28_buffer_pool_latch0_act <= buffer_pool_act_2_2
    xhdl5_buffer_pool_lat_28_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_28_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_29_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_28_buffer_pool_latch0_din <= buffer_pool_d_14_10
    xhdl5_buffer_pool_lat_29_buffer_pool_latch0_act <= buffer_pool_act_1_1
    xhdl5_buffer_pool_lat_29_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_29_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_30_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_29_buffer_pool_latch0_din <= buffer_pool_d_9_5
    xhdl5_buffer_pool_lat_30_buffer_pool_latch0_act <= buffer_pool_act_0_0
    xhdl5_buffer_pool_lat_30_buffer_pool_latch0_scin <= cat(xhdl5_buffer_pool_lat_30_buffer_pool_latch0_scout[3..0], read_ptr_latch_scout[4])
    xhdl5_buffer_pool_lat_30_buffer_pool_latch0_din <= buffer_pool_d_4_0
    read_ptr_latch_scin <= cat(read_ptr_latch_scout[3..0], write_ptr_latch_scout[4])
    write_ptr_latch_scin <= cat(write_ptr_latch_scout[3..0], free_cnt_latch_scout[4])
    free_cnt_latch_scin <= cat(free_cnt_latch_scout[3..0], pool_free_0_v_latch_scout)
    pool_free_0_v_latch_scin <= pool_free_0_latch_scout[4]
    pool_free_0_latch_scin <= cat(pool_free_0_latch_scout[3..0], pool_free_1_v_latch_scout)
    pool_free_1_v_latch_scin <= pool_free_1_latch_scout[4]
    pool_free_1_latch_scin <= cat(pool_free_1_latch_scout[3..0], func_scan_in)
    write_ptr_0_0 <= mux((write_ptr_l2.resize(32) == lit(30, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_1_1 <= mux((write_ptr_l2.resize(32) == lit(29, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_2_2 <= mux((write_ptr_l2.resize(32) == lit(28, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_3_3 <= mux((write_ptr_l2.resize(32) == lit(27, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_4_4 <= mux((write_ptr_l2.resize(32) == lit(26, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_5_5 <= mux((write_ptr_l2.resize(32) == lit(25, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_6_6 <= mux((write_ptr_l2.resize(32) == lit(24, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_7_7 <= mux((write_ptr_l2.resize(32) == lit(23, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_8_8 <= mux((write_ptr_l2.resize(32) == lit(22, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_9_9 <= mux((write_ptr_l2.resize(32) == lit(21, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_10_10 <= mux((write_ptr_l2.resize(32) == lit(20, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_11_11 <= mux((write_ptr_l2.resize(32) == lit(19, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_12_12 <= mux((write_ptr_l2.resize(32) == lit(18, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_13_13 <= mux((write_ptr_l2.resize(32) == lit(17, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_14_14 <= mux((write_ptr_l2.resize(32) == lit(16, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_15_15 <= mux((write_ptr_l2.resize(32) == lit(15, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_16_16 <= mux((write_ptr_l2.resize(32) == lit(14, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_17_17 <= mux((write_ptr_l2.resize(32) == lit(13, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_18_18 <= mux((write_ptr_l2.resize(32) == lit(12, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_19_19 <= mux((write_ptr_l2.resize(32) == lit(11, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_20_20 <= mux((write_ptr_l2.resize(32) == lit(10, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_21_21 <= mux((write_ptr_l2.resize(32) == lit(9, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_22_22 <= mux((write_ptr_l2.resize(32) == lit(8, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_23_23 <= mux((write_ptr_l2.resize(32) == lit(7, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_24_24 <= mux((write_ptr_l2.resize(32) == lit(6, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_25_25 <= mux((write_ptr_l2.resize(32) == lit(5, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_26_26 <= mux((write_ptr_l2.resize(32) == lit(4, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_27_27 <= mux((write_ptr_l2.resize(32) == lit(3, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_28_28 <= mux((write_ptr_l2.resize(32) == lit(2, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_29_29 <= mux((write_ptr_l2.resize(32) == lit(1, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_30_30 <= mux((write_ptr_l2.resize(32) == lit(0, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr <= cat(
      write_ptr_30_30, write_ptr_29_29, write_ptr_28_28, write_ptr_27_27, write_ptr_26_26,
      write_ptr_25_25, write_ptr_24_24, write_ptr_23_23, write_ptr_22_22, write_ptr_21_21,
      write_ptr_20_20, write_ptr_19_19, write_ptr_18_18, write_ptr_17_17, write_ptr_16_16,
      write_ptr_15_15, write_ptr_14_14, write_ptr_13_13, write_ptr_12_12, write_ptr_11_11,
      write_ptr_10_10, write_ptr_9_9, write_ptr_8_8, write_ptr_7_7, write_ptr_6_6, write_ptr_5_5,
      write_ptr_4_4, write_ptr_3_3, write_ptr_2_2, write_ptr_1_1, write_ptr_0_0
    )
    buffer_pool_act_0_0 <= (write_ptr_0_0 | write_ptr_p1[0])
    buffer_pool_act_1_1 <= (write_ptr_1_1 | write_ptr_p1[1])
    buffer_pool_act_2_2 <= (write_ptr_2_2 | write_ptr_p1[2])
    buffer_pool_act_3_3 <= (write_ptr_3_3 | write_ptr_p1[3])
    buffer_pool_act_4_4 <= (write_ptr_4_4 | write_ptr_p1[4])
    buffer_pool_act_5_5 <= (write_ptr_5_5 | write_ptr_p1[5])
    buffer_pool_act_6_6 <= (write_ptr_6_6 | write_ptr_p1[6])
    buffer_pool_act_7_7 <= (write_ptr_7_7 | write_ptr_p1[7])
    buffer_pool_act_8_8 <= (write_ptr_8_8 | write_ptr_p1[8])
    buffer_pool_act_9_9 <= (write_ptr_9_9 | write_ptr_p1[9])
    buffer_pool_act_10_10 <= (write_ptr_10_10 | write_ptr_p1[10])
    buffer_pool_act_11_11 <= (write_ptr_11_11 | write_ptr_p1[11])
    buffer_pool_act_12_12 <= (write_ptr_12_12 | write_ptr_p1[12])
    buffer_pool_act_13_13 <= (write_ptr_13_13 | write_ptr_p1[13])
    buffer_pool_act_14_14 <= (write_ptr_14_14 | write_ptr_p1[14])
    buffer_pool_act_15_15 <= (write_ptr_15_15 | write_ptr_p1[15])
    buffer_pool_act_16_16 <= (write_ptr_16_16 | write_ptr_p1[16])
    buffer_pool_act_17_17 <= (write_ptr_17_17 | write_ptr_p1[17])
    buffer_pool_act_18_18 <= (write_ptr_18_18 | write_ptr_p1[18])
    buffer_pool_act_19_19 <= (write_ptr_19_19 | write_ptr_p1[19])
    buffer_pool_act_20_20 <= (write_ptr_20_20 | write_ptr_p1[20])
    buffer_pool_act_21_21 <= (write_ptr_21_21 | write_ptr_p1[21])
    buffer_pool_act_22_22 <= (write_ptr_22_22 | write_ptr_p1[22])
    buffer_pool_act_23_23 <= (write_ptr_23_23 | write_ptr_p1[23])
    buffer_pool_act_24_24 <= (write_ptr_24_24 | write_ptr_p1[24])
    buffer_pool_act_25_25 <= (write_ptr_25_25 | write_ptr_p1[25])
    buffer_pool_act_26_26 <= (write_ptr_26_26 | write_ptr_p1[26])
    buffer_pool_act_27_27 <= (write_ptr_27_27 | write_ptr_p1[27])
    buffer_pool_act_28_28 <= (write_ptr_28_28 | write_ptr_p1[28])
    buffer_pool_act_29_29 <= (write_ptr_29_29 | write_ptr_p1[29])
    buffer_pool_act_30_30 <= (write_ptr_30_30 | write_ptr_p1[30])
    buffer_pool_act <= cat(
      buffer_pool_act_30_30, buffer_pool_act_29_29, buffer_pool_act_28_28, buffer_pool_act_27_27,
      buffer_pool_act_26_26, buffer_pool_act_25_25, buffer_pool_act_24_24, buffer_pool_act_23_23,
      buffer_pool_act_22_22, buffer_pool_act_21_21, buffer_pool_act_20_20, buffer_pool_act_19_19,
      buffer_pool_act_18_18, buffer_pool_act_17_17, buffer_pool_act_16_16, buffer_pool_act_15_15,
      buffer_pool_act_14_14, buffer_pool_act_13_13, buffer_pool_act_12_12, buffer_pool_act_11_11,
      buffer_pool_act_10_10, buffer_pool_act_9_9, buffer_pool_act_8_8, buffer_pool_act_7_7,
      buffer_pool_act_6_6, buffer_pool_act_5_5, buffer_pool_act_4_4, buffer_pool_act_3_3,
      buffer_pool_act_2_2, buffer_pool_act_1_1, buffer_pool_act_0_0
    )
    buffer_pool_d_4_0 <= ((write_ptr_0_0.replicate(5) & write_ptr_value) | (write_ptr_p1[0].replicate(5) & pool_free_1_l2))
    buffer_pool_d_9_5 <= ((write_ptr_1_1.replicate(5) & write_ptr_value) | (write_ptr_p1[1].replicate(5) & pool_free_1_l2))
    buffer_pool_d_14_10 <= ((write_ptr_2_2.replicate(5) & write_ptr_value) | (write_ptr_p1[2].replicate(5) & pool_free_1_l2))
    buffer_pool_d_19_15 <= ((write_ptr_3_3.replicate(5) & write_ptr_value) | (write_ptr_p1[3].replicate(5) & pool_free_1_l2))
    buffer_pool_d_24_20 <= ((write_ptr_4_4.replicate(5) & write_ptr_value) | (write_ptr_p1[4].replicate(5) & pool_free_1_l2))
    buffer_pool_d_29_25 <= ((write_ptr_5_5.replicate(5) & write_ptr_value) | (write_ptr_p1[5].replicate(5) & pool_free_1_l2))
    buffer_pool_d_34_30 <= ((write_ptr_6_6.replicate(5) & write_ptr_value) | (write_ptr_p1[6].replicate(5) & pool_free_1_l2))
    buffer_pool_d_39_35 <= ((write_ptr_7_7.replicate(5) & write_ptr_value) | (write_ptr_p1[7].replicate(5) & pool_free_1_l2))
    buffer_pool_d_44_40 <= ((write_ptr_8_8.replicate(5) & write_ptr_value) | (write_ptr_p1[8].replicate(5) & pool_free_1_l2))
    buffer_pool_d_49_45 <= ((write_ptr_9_9.replicate(5) & write_ptr_value) | (write_ptr_p1[9].replicate(5) & pool_free_1_l2))
    buffer_pool_d_54_50 <= ((write_ptr_10_10.replicate(5) & write_ptr_value) | (write_ptr_p1[10].replicate(5) & pool_free_1_l2))
    buffer_pool_d_59_55 <= ((write_ptr_11_11.replicate(5) & write_ptr_value) | (write_ptr_p1[11].replicate(5) & pool_free_1_l2))
    buffer_pool_d_64_60 <= ((write_ptr_12_12.replicate(5) & write_ptr_value) | (write_ptr_p1[12].replicate(5) & pool_free_1_l2))
    buffer_pool_d_69_65 <= ((write_ptr_13_13.replicate(5) & write_ptr_value) | (write_ptr_p1[13].replicate(5) & pool_free_1_l2))
    buffer_pool_d_74_70 <= ((write_ptr_14_14.replicate(5) & write_ptr_value) | (write_ptr_p1[14].replicate(5) & pool_free_1_l2))
    buffer_pool_d_79_75 <= ((write_ptr_15_15.replicate(5) & write_ptr_value) | (write_ptr_p1[15].replicate(5) & pool_free_1_l2))
    buffer_pool_d_84_80 <= ((write_ptr_16_16.replicate(5) & write_ptr_value) | (write_ptr_p1[16].replicate(5) & pool_free_1_l2))
    buffer_pool_d_89_85 <= ((write_ptr_17_17.replicate(5) & write_ptr_value) | (write_ptr_p1[17].replicate(5) & pool_free_1_l2))
    buffer_pool_d_94_90 <= ((write_ptr_18_18.replicate(5) & write_ptr_value) | (write_ptr_p1[18].replicate(5) & pool_free_1_l2))
    buffer_pool_d_99_95 <= ((write_ptr_19_19.replicate(5) & write_ptr_value) | (write_ptr_p1[19].replicate(5) & pool_free_1_l2))
    buffer_pool_d_104_100 <= ((write_ptr_20_20.replicate(5) & write_ptr_value) | (write_ptr_p1[20].replicate(5) & pool_free_1_l2))
    buffer_pool_d_109_105 <= ((write_ptr_21_21.replicate(5) & write_ptr_value) | (write_ptr_p1[21].replicate(5) & pool_free_1_l2))
    buffer_pool_d_114_110 <= ((write_ptr_22_22.replicate(5) & write_ptr_value) | (write_ptr_p1[22].replicate(5) & pool_free_1_l2))
    buffer_pool_d_119_115 <= ((write_ptr_23_23.replicate(5) & write_ptr_value) | (write_ptr_p1[23].replicate(5) & pool_free_1_l2))
    buffer_pool_d_124_120 <= ((write_ptr_24_24.replicate(5) & write_ptr_value) | (write_ptr_p1[24].replicate(5) & pool_free_1_l2))
    buffer_pool_d_129_125 <= ((write_ptr_25_25.replicate(5) & write_ptr_value) | (write_ptr_p1[25].replicate(5) & pool_free_1_l2))
    buffer_pool_d_134_130 <= ((write_ptr_26_26.replicate(5) & write_ptr_value) | (write_ptr_p1[26].replicate(5) & pool_free_1_l2))
    buffer_pool_d_139_135 <= ((write_ptr_27_27.replicate(5) & write_ptr_value) | (write_ptr_p1[27].replicate(5) & pool_free_1_l2))
    buffer_pool_d_144_140 <= ((write_ptr_28_28.replicate(5) & write_ptr_value) | (write_ptr_p1[28].replicate(5) & pool_free_1_l2))
    buffer_pool_d_149_145 <= ((write_ptr_29_29.replicate(5) & write_ptr_value) | (write_ptr_p1[29].replicate(5) & pool_free_1_l2))
    buffer_pool_d_154_150 <= ((write_ptr_30_30.replicate(5) & write_ptr_value) | (write_ptr_p1[30].replicate(5) & pool_free_1_l2))
    buffer_pool_d <= cat(
      buffer_pool_d_154_150, buffer_pool_d_149_145, buffer_pool_d_144_140, buffer_pool_d_139_135,
      buffer_pool_d_134_130, buffer_pool_d_129_125, buffer_pool_d_124_120, buffer_pool_d_119_115,
      buffer_pool_d_114_110, buffer_pool_d_109_105, buffer_pool_d_104_100, buffer_pool_d_99_95,
      buffer_pool_d_94_90, buffer_pool_d_89_85, buffer_pool_d_84_80, buffer_pool_d_79_75,
      buffer_pool_d_74_70, buffer_pool_d_69_65, buffer_pool_d_64_60, buffer_pool_d_59_55,
      buffer_pool_d_54_50, buffer_pool_d_49_45, buffer_pool_d_44_40, buffer_pool_d_39_35,
      buffer_pool_d_34_30, buffer_pool_d_29_25, buffer_pool_d_24_20, buffer_pool_d_19_15,
      buffer_pool_d_14_10, buffer_pool_d_9_5, buffer_pool_d_4_0
    )
    read_ptr_0_0 <= (read_ptr_l2.resize(32) == lit(30, width: 32))
    read_ptr_1_1 <= (read_ptr_l2.resize(32) == lit(29, width: 32))
    read_ptr_2_2 <= (read_ptr_l2.resize(32) == lit(28, width: 32))
    read_ptr_3_3 <= (read_ptr_l2.resize(32) == lit(27, width: 32))
    read_ptr_4_4 <= (read_ptr_l2.resize(32) == lit(26, width: 32))
    read_ptr_5_5 <= (read_ptr_l2.resize(32) == lit(25, width: 32))
    read_ptr_6_6 <= (read_ptr_l2.resize(32) == lit(24, width: 32))
    read_ptr_7_7 <= (read_ptr_l2.resize(32) == lit(23, width: 32))
    read_ptr_8_8 <= (read_ptr_l2.resize(32) == lit(22, width: 32))
    read_ptr_9_9 <= (read_ptr_l2.resize(32) == lit(21, width: 32))
    read_ptr_10_10 <= (read_ptr_l2.resize(32) == lit(20, width: 32))
    read_ptr_11_11 <= (read_ptr_l2.resize(32) == lit(19, width: 32))
    read_ptr_12_12 <= (read_ptr_l2.resize(32) == lit(18, width: 32))
    read_ptr_13_13 <= (read_ptr_l2.resize(32) == lit(17, width: 32))
    read_ptr_14_14 <= (read_ptr_l2.resize(32) == lit(16, width: 32))
    read_ptr_15_15 <= (read_ptr_l2.resize(32) == lit(15, width: 32))
    read_ptr_16_16 <= (read_ptr_l2.resize(32) == lit(14, width: 32))
    read_ptr_17_17 <= (read_ptr_l2.resize(32) == lit(13, width: 32))
    read_ptr_18_18 <= (read_ptr_l2.resize(32) == lit(12, width: 32))
    read_ptr_19_19 <= (read_ptr_l2.resize(32) == lit(11, width: 32))
    read_ptr_20_20 <= (read_ptr_l2.resize(32) == lit(10, width: 32))
    read_ptr_21_21 <= (read_ptr_l2.resize(32) == lit(9, width: 32))
    read_ptr_22_22 <= (read_ptr_l2.resize(32) == lit(8, width: 32))
    read_ptr_23_23 <= (read_ptr_l2.resize(32) == lit(7, width: 32))
    read_ptr_24_24 <= (read_ptr_l2.resize(32) == lit(6, width: 32))
    read_ptr_25_25 <= (read_ptr_l2.resize(32) == lit(5, width: 32))
    read_ptr_26_26 <= (read_ptr_l2.resize(32) == lit(4, width: 32))
    read_ptr_27_27 <= (read_ptr_l2.resize(32) == lit(3, width: 32))
    read_ptr_28_28 <= (read_ptr_l2.resize(32) == lit(2, width: 32))
    read_ptr_29_29 <= (read_ptr_l2.resize(32) == lit(1, width: 32))
    read_ptr_30_30 <= (read_ptr_l2.resize(32) == lit(0, width: 32))
    read_ptr <= cat(
      read_ptr_30_30, read_ptr_29_29, read_ptr_28_28, read_ptr_27_27, read_ptr_26_26, read_ptr_25_25,
      read_ptr_24_24, read_ptr_23_23, read_ptr_22_22, read_ptr_21_21, read_ptr_20_20, read_ptr_19_19,
      read_ptr_18_18, read_ptr_17_17, read_ptr_16_16, read_ptr_15_15, read_ptr_14_14, read_ptr_13_13,
      read_ptr_12_12, read_ptr_11_11, read_ptr_10_10, read_ptr_9_9, read_ptr_8_8, read_ptr_7_7,
      read_ptr_6_6, read_ptr_5_5, read_ptr_4_4, read_ptr_3_3, read_ptr_2_2, read_ptr_1_1,
      read_ptr_0_0
    )
    sov <= cat(
      xhdl3_comp_map0_0_comp_map_latch_scout, xhdl4_spec_map0_0_spec_map_arc_latch_scout,
      xhdl4_spec_map0_0_spec_map_itag_latch_scout, xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_15_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_16_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_17_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_18_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_19_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_20_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_21_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_22_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_23_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_24_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_25_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_26_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_27_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_28_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_29_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_30_buffer_pool_latch0_scout, read_ptr_latch_scout, write_ptr_latch_scout,
      free_cnt_latch_scout, pool_free_0_v_latch_scout, pool_free_0_latch_scout,
      pool_free_1_v_latch_scout, pool_free_1_latch_scout
    )
    buffer_pool_l2 <= cat(
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_6_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_7_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_8_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_9_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_10_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_11_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_12_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_13_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_14_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_15_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_16_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_17_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_18_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_19_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_20_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_21_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_22_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_23_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_24_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_25_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_26_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_27_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_28_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_29_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_30_buffer_pool_latch0_dout
    )
  end
end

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
class IuqRnMap442 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_rn_map_442"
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

  wire :siv, width: 255
  wire :sov, width: 255
  wire :tidn
  wire :tiup
  wire :comp_map_act
  wire :comp_map_d, width: 45
  wire :comp_map_l2, width: 45
  wire :spec_map_arc_act
  wire :spec_map_arc_d, width: 45
  wire :spec_map_arc_l2, width: 45
  wire :spec_map_itag_act
  wire :spec_map_itag_d, width: 63
  wire :spec_map_itag_l2, width: 63
  wire :buffer_pool_act, width: 15
  wire :buffer_pool_d, width: 75
  wire :buffer_pool_l2, width: 75
  wire :read_ptr_act
  wire :read_ptr_d, width: 5
  wire :read_ptr_l2, width: 5
  wire :read_ptr_inc, width: 5
  wire :read_ptr, width: 15
  wire :read_ptr_p1, width: 15
  wire :write_ptr_act
  wire :write_ptr_d, width: 5
  wire :write_ptr_l2, width: 5
  wire :write_ptr, width: 15
  wire :write_ptr_p1, width: 15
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
  wire :xhdl3_comp_map0_0_comp_map_latch_din, width: 5
  wire :xhdl3_comp_map0_0_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_0_comp_map_latch_dout, width: 5
  wire :xhdl3_comp_map0_1_comp_map_latch_scin, width: 5
  wire :xhdl3_comp_map0_1_comp_map_latch_din, width: 5
  wire :xhdl3_comp_map0_1_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_1_comp_map_latch_dout, width: 5
  wire :xhdl3_comp_map0_2_comp_map_latch_scin, width: 5
  wire :xhdl3_comp_map0_2_comp_map_latch_din, width: 5
  wire :xhdl3_comp_map0_2_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_2_comp_map_latch_dout, width: 5
  wire :xhdl3_comp_map0_3_comp_map_latch_scin, width: 5
  wire :xhdl3_comp_map0_3_comp_map_latch_din, width: 5
  wire :xhdl3_comp_map0_3_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_3_comp_map_latch_dout, width: 5
  wire :xhdl3_comp_map0_4_comp_map_latch_scin, width: 5
  wire :xhdl3_comp_map0_4_comp_map_latch_din, width: 5
  wire :xhdl3_comp_map0_4_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_4_comp_map_latch_dout, width: 5
  wire :xhdl3_comp_map0_5_comp_map_latch_scin, width: 5
  wire :xhdl3_comp_map0_5_comp_map_latch_din, width: 5
  wire :xhdl3_comp_map0_5_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_5_comp_map_latch_dout, width: 5
  wire :xhdl3_comp_map0_6_comp_map_latch_scin, width: 5
  wire :xhdl3_comp_map0_6_comp_map_latch_din, width: 5
  wire :xhdl3_comp_map0_6_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_6_comp_map_latch_dout, width: 5
  wire :xhdl3_comp_map0_7_comp_map_latch_scin, width: 5
  wire :xhdl3_comp_map0_7_comp_map_latch_din, width: 5
  wire :xhdl3_comp_map0_7_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_7_comp_map_latch_dout, width: 5
  wire :xhdl3_comp_map0_8_comp_map_latch_scin, width: 5
  wire :xhdl3_comp_map0_8_comp_map_latch_din, width: 5
  wire :xhdl3_comp_map0_8_comp_map_latch_scout, width: 5
  wire :xhdl3_comp_map0_8_comp_map_latch_dout, width: 5
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_din, width: 5
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_dout, width: 7
  wire :xhdl4_spec_map0_1_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_1_spec_map_arc_latch_din, width: 5
  wire :xhdl4_spec_map0_1_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_1_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_1_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_1_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_1_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_1_spec_map_itag_latch_dout, width: 7
  wire :xhdl4_spec_map0_2_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_2_spec_map_arc_latch_din, width: 5
  wire :xhdl4_spec_map0_2_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_2_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_2_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_2_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_2_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_2_spec_map_itag_latch_dout, width: 7
  wire :xhdl4_spec_map0_3_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_3_spec_map_arc_latch_din, width: 5
  wire :xhdl4_spec_map0_3_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_3_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_3_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_3_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_3_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_3_spec_map_itag_latch_dout, width: 7
  wire :xhdl4_spec_map0_4_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_4_spec_map_arc_latch_din, width: 5
  wire :xhdl4_spec_map0_4_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_4_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_4_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_4_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_4_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_4_spec_map_itag_latch_dout, width: 7
  wire :xhdl4_spec_map0_5_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_5_spec_map_arc_latch_din, width: 5
  wire :xhdl4_spec_map0_5_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_5_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_5_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_5_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_5_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_5_spec_map_itag_latch_dout, width: 7
  wire :xhdl4_spec_map0_6_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_6_spec_map_arc_latch_din, width: 5
  wire :xhdl4_spec_map0_6_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_6_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_6_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_6_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_6_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_6_spec_map_itag_latch_dout, width: 7
  wire :xhdl4_spec_map0_7_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_7_spec_map_arc_latch_din, width: 5
  wire :xhdl4_spec_map0_7_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_7_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_7_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_7_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_7_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_7_spec_map_itag_latch_dout, width: 7
  wire :xhdl4_spec_map0_8_spec_map_arc_latch_scin, width: 5
  wire :xhdl4_spec_map0_8_spec_map_arc_latch_din, width: 5
  wire :xhdl4_spec_map0_8_spec_map_arc_latch_scout, width: 5
  wire :xhdl4_spec_map0_8_spec_map_arc_latch_dout, width: 5
  wire :xhdl4_spec_map0_8_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_8_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_8_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_8_spec_map_itag_latch_dout, width: 7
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
  wire :spec_map_arc_d_4_0, width: 5
  wire :spec_map_arc_d_9_5, width: 5
  wire :spec_map_arc_d_14_10, width: 5
  wire :spec_map_arc_d_19_15, width: 5
  wire :spec_map_arc_d_24_20, width: 5
  wire :spec_map_arc_d_29_25, width: 5
  wire :spec_map_arc_d_34_30, width: 5
  wire :spec_map_arc_d_39_35, width: 5
  wire :spec_map_arc_d_44_40, width: 5
  wire :spec_map_itag_d_6_0, width: 7
  wire :spec_map_itag_d_13_7, width: 7
  wire :spec_map_itag_d_20_14, width: 7
  wire :spec_map_itag_d_27_21, width: 7
  wire :spec_map_itag_d_34_28, width: 7
  wire :spec_map_itag_d_41_35, width: 7
  wire :spec_map_itag_d_48_42, width: 7
  wire :spec_map_itag_d_55_49, width: 7
  wire :spec_map_itag_d_62_56, width: 7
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

  instance :read_ptr_inc0, IuqRnMapInc600
  port :read_ptr_inc0_inc => [:read_ptr_inc0, :inc]
  port :read_ptr_l2 => [:read_ptr_inc0, :i]
  port [:read_ptr_inc0, :o] => :read_ptr_inc

  instance :write_ptr_inc0, IuqRnMapInc600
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
  port :xhdl3_comp_map0_0_comp_map_latch_din => [:xhdl3_comp_map0_0_comp_map_latch, :din]
  port [:xhdl3_comp_map0_0_comp_map_latch, :scout] => :xhdl3_comp_map0_0_comp_map_latch_scout
  port [:xhdl3_comp_map0_0_comp_map_latch, :dout] => :xhdl3_comp_map0_0_comp_map_latch_dout

  instance :xhdl3_comp_map0_1_comp_map_latch, TriRlmregP235
  port :vdd => [:xhdl3_comp_map0_1_comp_map_latch, :vd]
  port :gnd => [:xhdl3_comp_map0_1_comp_map_latch, :gd]
  port :clk => [:xhdl3_comp_map0_1_comp_map_latch, :clk]
  port :rst => [:xhdl3_comp_map0_1_comp_map_latch, :rst]
  port :comp_map_act => [:xhdl3_comp_map0_1_comp_map_latch, :act]
  port :force_t => [:xhdl3_comp_map0_1_comp_map_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl3_comp_map0_1_comp_map_latch, :thold_b]
  port :d_mode => [:xhdl3_comp_map0_1_comp_map_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl3_comp_map0_1_comp_map_latch, :sg]
  port :delay_lclkr => [:xhdl3_comp_map0_1_comp_map_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl3_comp_map0_1_comp_map_latch, :mpw1_b]
  port :mpw2_b => [:xhdl3_comp_map0_1_comp_map_latch, :mpw2_b]
  port :xhdl3_comp_map0_1_comp_map_latch_scin => [:xhdl3_comp_map0_1_comp_map_latch, :scin]
  port :xhdl3_comp_map0_1_comp_map_latch_din => [:xhdl3_comp_map0_1_comp_map_latch, :din]
  port [:xhdl3_comp_map0_1_comp_map_latch, :scout] => :xhdl3_comp_map0_1_comp_map_latch_scout
  port [:xhdl3_comp_map0_1_comp_map_latch, :dout] => :xhdl3_comp_map0_1_comp_map_latch_dout

  instance :xhdl3_comp_map0_2_comp_map_latch, TriRlmregP601
  port :vdd => [:xhdl3_comp_map0_2_comp_map_latch, :vd]
  port :gnd => [:xhdl3_comp_map0_2_comp_map_latch, :gd]
  port :clk => [:xhdl3_comp_map0_2_comp_map_latch, :clk]
  port :rst => [:xhdl3_comp_map0_2_comp_map_latch, :rst]
  port :comp_map_act => [:xhdl3_comp_map0_2_comp_map_latch, :act]
  port :force_t => [:xhdl3_comp_map0_2_comp_map_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl3_comp_map0_2_comp_map_latch, :thold_b]
  port :d_mode => [:xhdl3_comp_map0_2_comp_map_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl3_comp_map0_2_comp_map_latch, :sg]
  port :delay_lclkr => [:xhdl3_comp_map0_2_comp_map_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl3_comp_map0_2_comp_map_latch, :mpw1_b]
  port :mpw2_b => [:xhdl3_comp_map0_2_comp_map_latch, :mpw2_b]
  port :xhdl3_comp_map0_2_comp_map_latch_scin => [:xhdl3_comp_map0_2_comp_map_latch, :scin]
  port :xhdl3_comp_map0_2_comp_map_latch_din => [:xhdl3_comp_map0_2_comp_map_latch, :din]
  port [:xhdl3_comp_map0_2_comp_map_latch, :scout] => :xhdl3_comp_map0_2_comp_map_latch_scout
  port [:xhdl3_comp_map0_2_comp_map_latch, :dout] => :xhdl3_comp_map0_2_comp_map_latch_dout

  instance :xhdl3_comp_map0_3_comp_map_latch, TriRlmregP602
  port :vdd => [:xhdl3_comp_map0_3_comp_map_latch, :vd]
  port :gnd => [:xhdl3_comp_map0_3_comp_map_latch, :gd]
  port :clk => [:xhdl3_comp_map0_3_comp_map_latch, :clk]
  port :rst => [:xhdl3_comp_map0_3_comp_map_latch, :rst]
  port :comp_map_act => [:xhdl3_comp_map0_3_comp_map_latch, :act]
  port :force_t => [:xhdl3_comp_map0_3_comp_map_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl3_comp_map0_3_comp_map_latch, :thold_b]
  port :d_mode => [:xhdl3_comp_map0_3_comp_map_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl3_comp_map0_3_comp_map_latch, :sg]
  port :delay_lclkr => [:xhdl3_comp_map0_3_comp_map_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl3_comp_map0_3_comp_map_latch, :mpw1_b]
  port :mpw2_b => [:xhdl3_comp_map0_3_comp_map_latch, :mpw2_b]
  port :xhdl3_comp_map0_3_comp_map_latch_scin => [:xhdl3_comp_map0_3_comp_map_latch, :scin]
  port :xhdl3_comp_map0_3_comp_map_latch_din => [:xhdl3_comp_map0_3_comp_map_latch, :din]
  port [:xhdl3_comp_map0_3_comp_map_latch, :scout] => :xhdl3_comp_map0_3_comp_map_latch_scout
  port [:xhdl3_comp_map0_3_comp_map_latch, :dout] => :xhdl3_comp_map0_3_comp_map_latch_dout

  instance :xhdl3_comp_map0_4_comp_map_latch, TriRlmregP603
  port :vdd => [:xhdl3_comp_map0_4_comp_map_latch, :vd]
  port :gnd => [:xhdl3_comp_map0_4_comp_map_latch, :gd]
  port :clk => [:xhdl3_comp_map0_4_comp_map_latch, :clk]
  port :rst => [:xhdl3_comp_map0_4_comp_map_latch, :rst]
  port :comp_map_act => [:xhdl3_comp_map0_4_comp_map_latch, :act]
  port :force_t => [:xhdl3_comp_map0_4_comp_map_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl3_comp_map0_4_comp_map_latch, :thold_b]
  port :d_mode => [:xhdl3_comp_map0_4_comp_map_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl3_comp_map0_4_comp_map_latch, :sg]
  port :delay_lclkr => [:xhdl3_comp_map0_4_comp_map_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl3_comp_map0_4_comp_map_latch, :mpw1_b]
  port :mpw2_b => [:xhdl3_comp_map0_4_comp_map_latch, :mpw2_b]
  port :xhdl3_comp_map0_4_comp_map_latch_scin => [:xhdl3_comp_map0_4_comp_map_latch, :scin]
  port :xhdl3_comp_map0_4_comp_map_latch_din => [:xhdl3_comp_map0_4_comp_map_latch, :din]
  port [:xhdl3_comp_map0_4_comp_map_latch, :scout] => :xhdl3_comp_map0_4_comp_map_latch_scout
  port [:xhdl3_comp_map0_4_comp_map_latch, :dout] => :xhdl3_comp_map0_4_comp_map_latch_dout

  instance :xhdl3_comp_map0_5_comp_map_latch, TriRlmregP604
  port :vdd => [:xhdl3_comp_map0_5_comp_map_latch, :vd]
  port :gnd => [:xhdl3_comp_map0_5_comp_map_latch, :gd]
  port :clk => [:xhdl3_comp_map0_5_comp_map_latch, :clk]
  port :rst => [:xhdl3_comp_map0_5_comp_map_latch, :rst]
  port :comp_map_act => [:xhdl3_comp_map0_5_comp_map_latch, :act]
  port :force_t => [:xhdl3_comp_map0_5_comp_map_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl3_comp_map0_5_comp_map_latch, :thold_b]
  port :d_mode => [:xhdl3_comp_map0_5_comp_map_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl3_comp_map0_5_comp_map_latch, :sg]
  port :delay_lclkr => [:xhdl3_comp_map0_5_comp_map_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl3_comp_map0_5_comp_map_latch, :mpw1_b]
  port :mpw2_b => [:xhdl3_comp_map0_5_comp_map_latch, :mpw2_b]
  port :xhdl3_comp_map0_5_comp_map_latch_scin => [:xhdl3_comp_map0_5_comp_map_latch, :scin]
  port :xhdl3_comp_map0_5_comp_map_latch_din => [:xhdl3_comp_map0_5_comp_map_latch, :din]
  port [:xhdl3_comp_map0_5_comp_map_latch, :scout] => :xhdl3_comp_map0_5_comp_map_latch_scout
  port [:xhdl3_comp_map0_5_comp_map_latch, :dout] => :xhdl3_comp_map0_5_comp_map_latch_dout

  instance :xhdl3_comp_map0_6_comp_map_latch, TriRlmregP129
  port :vdd => [:xhdl3_comp_map0_6_comp_map_latch, :vd]
  port :gnd => [:xhdl3_comp_map0_6_comp_map_latch, :gd]
  port :clk => [:xhdl3_comp_map0_6_comp_map_latch, :clk]
  port :rst => [:xhdl3_comp_map0_6_comp_map_latch, :rst]
  port :comp_map_act => [:xhdl3_comp_map0_6_comp_map_latch, :act]
  port :force_t => [:xhdl3_comp_map0_6_comp_map_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl3_comp_map0_6_comp_map_latch, :thold_b]
  port :d_mode => [:xhdl3_comp_map0_6_comp_map_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl3_comp_map0_6_comp_map_latch, :sg]
  port :delay_lclkr => [:xhdl3_comp_map0_6_comp_map_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl3_comp_map0_6_comp_map_latch, :mpw1_b]
  port :mpw2_b => [:xhdl3_comp_map0_6_comp_map_latch, :mpw2_b]
  port :xhdl3_comp_map0_6_comp_map_latch_scin => [:xhdl3_comp_map0_6_comp_map_latch, :scin]
  port :xhdl3_comp_map0_6_comp_map_latch_din => [:xhdl3_comp_map0_6_comp_map_latch, :din]
  port [:xhdl3_comp_map0_6_comp_map_latch, :scout] => :xhdl3_comp_map0_6_comp_map_latch_scout
  port [:xhdl3_comp_map0_6_comp_map_latch, :dout] => :xhdl3_comp_map0_6_comp_map_latch_dout

  instance :xhdl3_comp_map0_7_comp_map_latch, TriRlmregP605
  port :vdd => [:xhdl3_comp_map0_7_comp_map_latch, :vd]
  port :gnd => [:xhdl3_comp_map0_7_comp_map_latch, :gd]
  port :clk => [:xhdl3_comp_map0_7_comp_map_latch, :clk]
  port :rst => [:xhdl3_comp_map0_7_comp_map_latch, :rst]
  port :comp_map_act => [:xhdl3_comp_map0_7_comp_map_latch, :act]
  port :force_t => [:xhdl3_comp_map0_7_comp_map_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl3_comp_map0_7_comp_map_latch, :thold_b]
  port :d_mode => [:xhdl3_comp_map0_7_comp_map_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl3_comp_map0_7_comp_map_latch, :sg]
  port :delay_lclkr => [:xhdl3_comp_map0_7_comp_map_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl3_comp_map0_7_comp_map_latch, :mpw1_b]
  port :mpw2_b => [:xhdl3_comp_map0_7_comp_map_latch, :mpw2_b]
  port :xhdl3_comp_map0_7_comp_map_latch_scin => [:xhdl3_comp_map0_7_comp_map_latch, :scin]
  port :xhdl3_comp_map0_7_comp_map_latch_din => [:xhdl3_comp_map0_7_comp_map_latch, :din]
  port [:xhdl3_comp_map0_7_comp_map_latch, :scout] => :xhdl3_comp_map0_7_comp_map_latch_scout
  port [:xhdl3_comp_map0_7_comp_map_latch, :dout] => :xhdl3_comp_map0_7_comp_map_latch_dout

  instance :xhdl3_comp_map0_8_comp_map_latch, TriRlmregP130
  port :vdd => [:xhdl3_comp_map0_8_comp_map_latch, :vd]
  port :gnd => [:xhdl3_comp_map0_8_comp_map_latch, :gd]
  port :clk => [:xhdl3_comp_map0_8_comp_map_latch, :clk]
  port :rst => [:xhdl3_comp_map0_8_comp_map_latch, :rst]
  port :comp_map_act => [:xhdl3_comp_map0_8_comp_map_latch, :act]
  port :force_t => [:xhdl3_comp_map0_8_comp_map_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl3_comp_map0_8_comp_map_latch, :thold_b]
  port :d_mode => [:xhdl3_comp_map0_8_comp_map_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl3_comp_map0_8_comp_map_latch, :sg]
  port :delay_lclkr => [:xhdl3_comp_map0_8_comp_map_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl3_comp_map0_8_comp_map_latch, :mpw1_b]
  port :mpw2_b => [:xhdl3_comp_map0_8_comp_map_latch, :mpw2_b]
  port :xhdl3_comp_map0_8_comp_map_latch_scin => [:xhdl3_comp_map0_8_comp_map_latch, :scin]
  port :xhdl3_comp_map0_8_comp_map_latch_din => [:xhdl3_comp_map0_8_comp_map_latch, :din]
  port [:xhdl3_comp_map0_8_comp_map_latch, :scout] => :xhdl3_comp_map0_8_comp_map_latch_scout
  port [:xhdl3_comp_map0_8_comp_map_latch, :dout] => :xhdl3_comp_map0_8_comp_map_latch_dout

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
  port :xhdl4_spec_map0_0_spec_map_arc_latch_din => [:xhdl4_spec_map0_0_spec_map_arc_latch, :din]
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
  port :xhdl4_spec_map0_0_spec_map_itag_latch_din => [:xhdl4_spec_map0_0_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_0_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_0_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_0_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_0_spec_map_itag_latch_dout

  instance :xhdl4_spec_map0_1_spec_map_arc_latch, TriRlmregP235
  port :vdd => [:xhdl4_spec_map0_1_spec_map_arc_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_1_spec_map_arc_latch, :gd]
  port :clk => [:xhdl4_spec_map0_1_spec_map_arc_latch, :clk]
  port :rst => [:xhdl4_spec_map0_1_spec_map_arc_latch, :rst]
  port :spec_map_arc_act => [:xhdl4_spec_map0_1_spec_map_arc_latch, :act]
  port :force_t => [:xhdl4_spec_map0_1_spec_map_arc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_1_spec_map_arc_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_1_spec_map_arc_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_1_spec_map_arc_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_1_spec_map_arc_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_1_spec_map_arc_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_1_spec_map_arc_latch, :mpw2_b]
  port :xhdl4_spec_map0_1_spec_map_arc_latch_scin => [:xhdl4_spec_map0_1_spec_map_arc_latch, :scin]
  port :xhdl4_spec_map0_1_spec_map_arc_latch_din => [:xhdl4_spec_map0_1_spec_map_arc_latch, :din]
  port [:xhdl4_spec_map0_1_spec_map_arc_latch, :scout] => :xhdl4_spec_map0_1_spec_map_arc_latch_scout
  port [:xhdl4_spec_map0_1_spec_map_arc_latch, :dout] => :xhdl4_spec_map0_1_spec_map_arc_latch_dout

  instance :xhdl4_spec_map0_1_spec_map_itag_latch, TriRlmregP247
  port :vdd => [:xhdl4_spec_map0_1_spec_map_itag_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_1_spec_map_itag_latch, :gd]
  port :clk => [:xhdl4_spec_map0_1_spec_map_itag_latch, :clk]
  port :rst => [:xhdl4_spec_map0_1_spec_map_itag_latch, :rst]
  port :spec_map_itag_act => [:xhdl4_spec_map0_1_spec_map_itag_latch, :act]
  port :force_t => [:xhdl4_spec_map0_1_spec_map_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_1_spec_map_itag_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_1_spec_map_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_1_spec_map_itag_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_1_spec_map_itag_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_1_spec_map_itag_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_1_spec_map_itag_latch, :mpw2_b]
  port :xhdl4_spec_map0_1_spec_map_itag_latch_scin => [:xhdl4_spec_map0_1_spec_map_itag_latch, :scin]
  port :xhdl4_spec_map0_1_spec_map_itag_latch_din => [:xhdl4_spec_map0_1_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_1_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_1_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_1_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_1_spec_map_itag_latch_dout

  instance :xhdl4_spec_map0_2_spec_map_arc_latch, TriRlmregP601
  port :vdd => [:xhdl4_spec_map0_2_spec_map_arc_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_2_spec_map_arc_latch, :gd]
  port :clk => [:xhdl4_spec_map0_2_spec_map_arc_latch, :clk]
  port :rst => [:xhdl4_spec_map0_2_spec_map_arc_latch, :rst]
  port :spec_map_arc_act => [:xhdl4_spec_map0_2_spec_map_arc_latch, :act]
  port :force_t => [:xhdl4_spec_map0_2_spec_map_arc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_2_spec_map_arc_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_2_spec_map_arc_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_2_spec_map_arc_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_2_spec_map_arc_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_2_spec_map_arc_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_2_spec_map_arc_latch, :mpw2_b]
  port :xhdl4_spec_map0_2_spec_map_arc_latch_scin => [:xhdl4_spec_map0_2_spec_map_arc_latch, :scin]
  port :xhdl4_spec_map0_2_spec_map_arc_latch_din => [:xhdl4_spec_map0_2_spec_map_arc_latch, :din]
  port [:xhdl4_spec_map0_2_spec_map_arc_latch, :scout] => :xhdl4_spec_map0_2_spec_map_arc_latch_scout
  port [:xhdl4_spec_map0_2_spec_map_arc_latch, :dout] => :xhdl4_spec_map0_2_spec_map_arc_latch_dout

  instance :xhdl4_spec_map0_2_spec_map_itag_latch, TriRlmregP540
  port :vdd => [:xhdl4_spec_map0_2_spec_map_itag_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_2_spec_map_itag_latch, :gd]
  port :clk => [:xhdl4_spec_map0_2_spec_map_itag_latch, :clk]
  port :rst => [:xhdl4_spec_map0_2_spec_map_itag_latch, :rst]
  port :spec_map_itag_act => [:xhdl4_spec_map0_2_spec_map_itag_latch, :act]
  port :force_t => [:xhdl4_spec_map0_2_spec_map_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_2_spec_map_itag_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_2_spec_map_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_2_spec_map_itag_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_2_spec_map_itag_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_2_spec_map_itag_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_2_spec_map_itag_latch, :mpw2_b]
  port :xhdl4_spec_map0_2_spec_map_itag_latch_scin => [:xhdl4_spec_map0_2_spec_map_itag_latch, :scin]
  port :xhdl4_spec_map0_2_spec_map_itag_latch_din => [:xhdl4_spec_map0_2_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_2_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_2_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_2_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_2_spec_map_itag_latch_dout

  instance :xhdl4_spec_map0_3_spec_map_arc_latch, TriRlmregP602
  port :vdd => [:xhdl4_spec_map0_3_spec_map_arc_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_3_spec_map_arc_latch, :gd]
  port :clk => [:xhdl4_spec_map0_3_spec_map_arc_latch, :clk]
  port :rst => [:xhdl4_spec_map0_3_spec_map_arc_latch, :rst]
  port :spec_map_arc_act => [:xhdl4_spec_map0_3_spec_map_arc_latch, :act]
  port :force_t => [:xhdl4_spec_map0_3_spec_map_arc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_3_spec_map_arc_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_3_spec_map_arc_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_3_spec_map_arc_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_3_spec_map_arc_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_3_spec_map_arc_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_3_spec_map_arc_latch, :mpw2_b]
  port :xhdl4_spec_map0_3_spec_map_arc_latch_scin => [:xhdl4_spec_map0_3_spec_map_arc_latch, :scin]
  port :xhdl4_spec_map0_3_spec_map_arc_latch_din => [:xhdl4_spec_map0_3_spec_map_arc_latch, :din]
  port [:xhdl4_spec_map0_3_spec_map_arc_latch, :scout] => :xhdl4_spec_map0_3_spec_map_arc_latch_scout
  port [:xhdl4_spec_map0_3_spec_map_arc_latch, :dout] => :xhdl4_spec_map0_3_spec_map_arc_latch_dout

  instance :xhdl4_spec_map0_3_spec_map_itag_latch, TriRlmregP541
  port :vdd => [:xhdl4_spec_map0_3_spec_map_itag_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_3_spec_map_itag_latch, :gd]
  port :clk => [:xhdl4_spec_map0_3_spec_map_itag_latch, :clk]
  port :rst => [:xhdl4_spec_map0_3_spec_map_itag_latch, :rst]
  port :spec_map_itag_act => [:xhdl4_spec_map0_3_spec_map_itag_latch, :act]
  port :force_t => [:xhdl4_spec_map0_3_spec_map_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_3_spec_map_itag_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_3_spec_map_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_3_spec_map_itag_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_3_spec_map_itag_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_3_spec_map_itag_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_3_spec_map_itag_latch, :mpw2_b]
  port :xhdl4_spec_map0_3_spec_map_itag_latch_scin => [:xhdl4_spec_map0_3_spec_map_itag_latch, :scin]
  port :xhdl4_spec_map0_3_spec_map_itag_latch_din => [:xhdl4_spec_map0_3_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_3_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_3_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_3_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_3_spec_map_itag_latch_dout

  instance :xhdl4_spec_map0_4_spec_map_arc_latch, TriRlmregP603
  port :vdd => [:xhdl4_spec_map0_4_spec_map_arc_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_4_spec_map_arc_latch, :gd]
  port :clk => [:xhdl4_spec_map0_4_spec_map_arc_latch, :clk]
  port :rst => [:xhdl4_spec_map0_4_spec_map_arc_latch, :rst]
  port :spec_map_arc_act => [:xhdl4_spec_map0_4_spec_map_arc_latch, :act]
  port :force_t => [:xhdl4_spec_map0_4_spec_map_arc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_4_spec_map_arc_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_4_spec_map_arc_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_4_spec_map_arc_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_4_spec_map_arc_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_4_spec_map_arc_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_4_spec_map_arc_latch, :mpw2_b]
  port :xhdl4_spec_map0_4_spec_map_arc_latch_scin => [:xhdl4_spec_map0_4_spec_map_arc_latch, :scin]
  port :xhdl4_spec_map0_4_spec_map_arc_latch_din => [:xhdl4_spec_map0_4_spec_map_arc_latch, :din]
  port [:xhdl4_spec_map0_4_spec_map_arc_latch, :scout] => :xhdl4_spec_map0_4_spec_map_arc_latch_scout
  port [:xhdl4_spec_map0_4_spec_map_arc_latch, :dout] => :xhdl4_spec_map0_4_spec_map_arc_latch_dout

  instance :xhdl4_spec_map0_4_spec_map_itag_latch, TriRlmregP542
  port :vdd => [:xhdl4_spec_map0_4_spec_map_itag_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_4_spec_map_itag_latch, :gd]
  port :clk => [:xhdl4_spec_map0_4_spec_map_itag_latch, :clk]
  port :rst => [:xhdl4_spec_map0_4_spec_map_itag_latch, :rst]
  port :spec_map_itag_act => [:xhdl4_spec_map0_4_spec_map_itag_latch, :act]
  port :force_t => [:xhdl4_spec_map0_4_spec_map_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_4_spec_map_itag_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_4_spec_map_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_4_spec_map_itag_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_4_spec_map_itag_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_4_spec_map_itag_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_4_spec_map_itag_latch, :mpw2_b]
  port :xhdl4_spec_map0_4_spec_map_itag_latch_scin => [:xhdl4_spec_map0_4_spec_map_itag_latch, :scin]
  port :xhdl4_spec_map0_4_spec_map_itag_latch_din => [:xhdl4_spec_map0_4_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_4_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_4_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_4_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_4_spec_map_itag_latch_dout

  instance :xhdl4_spec_map0_5_spec_map_arc_latch, TriRlmregP604
  port :vdd => [:xhdl4_spec_map0_5_spec_map_arc_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_5_spec_map_arc_latch, :gd]
  port :clk => [:xhdl4_spec_map0_5_spec_map_arc_latch, :clk]
  port :rst => [:xhdl4_spec_map0_5_spec_map_arc_latch, :rst]
  port :spec_map_arc_act => [:xhdl4_spec_map0_5_spec_map_arc_latch, :act]
  port :force_t => [:xhdl4_spec_map0_5_spec_map_arc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_5_spec_map_arc_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_5_spec_map_arc_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_5_spec_map_arc_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_5_spec_map_arc_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_5_spec_map_arc_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_5_spec_map_arc_latch, :mpw2_b]
  port :xhdl4_spec_map0_5_spec_map_arc_latch_scin => [:xhdl4_spec_map0_5_spec_map_arc_latch, :scin]
  port :xhdl4_spec_map0_5_spec_map_arc_latch_din => [:xhdl4_spec_map0_5_spec_map_arc_latch, :din]
  port [:xhdl4_spec_map0_5_spec_map_arc_latch, :scout] => :xhdl4_spec_map0_5_spec_map_arc_latch_scout
  port [:xhdl4_spec_map0_5_spec_map_arc_latch, :dout] => :xhdl4_spec_map0_5_spec_map_arc_latch_dout

  instance :xhdl4_spec_map0_5_spec_map_itag_latch, TriRlmregP543
  port :vdd => [:xhdl4_spec_map0_5_spec_map_itag_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_5_spec_map_itag_latch, :gd]
  port :clk => [:xhdl4_spec_map0_5_spec_map_itag_latch, :clk]
  port :rst => [:xhdl4_spec_map0_5_spec_map_itag_latch, :rst]
  port :spec_map_itag_act => [:xhdl4_spec_map0_5_spec_map_itag_latch, :act]
  port :force_t => [:xhdl4_spec_map0_5_spec_map_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_5_spec_map_itag_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_5_spec_map_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_5_spec_map_itag_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_5_spec_map_itag_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_5_spec_map_itag_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_5_spec_map_itag_latch, :mpw2_b]
  port :xhdl4_spec_map0_5_spec_map_itag_latch_scin => [:xhdl4_spec_map0_5_spec_map_itag_latch, :scin]
  port :xhdl4_spec_map0_5_spec_map_itag_latch_din => [:xhdl4_spec_map0_5_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_5_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_5_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_5_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_5_spec_map_itag_latch_dout

  instance :xhdl4_spec_map0_6_spec_map_arc_latch, TriRlmregP129
  port :vdd => [:xhdl4_spec_map0_6_spec_map_arc_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_6_spec_map_arc_latch, :gd]
  port :clk => [:xhdl4_spec_map0_6_spec_map_arc_latch, :clk]
  port :rst => [:xhdl4_spec_map0_6_spec_map_arc_latch, :rst]
  port :spec_map_arc_act => [:xhdl4_spec_map0_6_spec_map_arc_latch, :act]
  port :force_t => [:xhdl4_spec_map0_6_spec_map_arc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_6_spec_map_arc_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_6_spec_map_arc_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_6_spec_map_arc_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_6_spec_map_arc_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_6_spec_map_arc_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_6_spec_map_arc_latch, :mpw2_b]
  port :xhdl4_spec_map0_6_spec_map_arc_latch_scin => [:xhdl4_spec_map0_6_spec_map_arc_latch, :scin]
  port :xhdl4_spec_map0_6_spec_map_arc_latch_din => [:xhdl4_spec_map0_6_spec_map_arc_latch, :din]
  port [:xhdl4_spec_map0_6_spec_map_arc_latch, :scout] => :xhdl4_spec_map0_6_spec_map_arc_latch_scout
  port [:xhdl4_spec_map0_6_spec_map_arc_latch, :dout] => :xhdl4_spec_map0_6_spec_map_arc_latch_dout

  instance :xhdl4_spec_map0_6_spec_map_itag_latch, TriRlmregP544
  port :vdd => [:xhdl4_spec_map0_6_spec_map_itag_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_6_spec_map_itag_latch, :gd]
  port :clk => [:xhdl4_spec_map0_6_spec_map_itag_latch, :clk]
  port :rst => [:xhdl4_spec_map0_6_spec_map_itag_latch, :rst]
  port :spec_map_itag_act => [:xhdl4_spec_map0_6_spec_map_itag_latch, :act]
  port :force_t => [:xhdl4_spec_map0_6_spec_map_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_6_spec_map_itag_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_6_spec_map_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_6_spec_map_itag_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_6_spec_map_itag_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_6_spec_map_itag_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_6_spec_map_itag_latch, :mpw2_b]
  port :xhdl4_spec_map0_6_spec_map_itag_latch_scin => [:xhdl4_spec_map0_6_spec_map_itag_latch, :scin]
  port :xhdl4_spec_map0_6_spec_map_itag_latch_din => [:xhdl4_spec_map0_6_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_6_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_6_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_6_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_6_spec_map_itag_latch_dout

  instance :xhdl4_spec_map0_7_spec_map_arc_latch, TriRlmregP605
  port :vdd => [:xhdl4_spec_map0_7_spec_map_arc_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_7_spec_map_arc_latch, :gd]
  port :clk => [:xhdl4_spec_map0_7_spec_map_arc_latch, :clk]
  port :rst => [:xhdl4_spec_map0_7_spec_map_arc_latch, :rst]
  port :spec_map_arc_act => [:xhdl4_spec_map0_7_spec_map_arc_latch, :act]
  port :force_t => [:xhdl4_spec_map0_7_spec_map_arc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_7_spec_map_arc_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_7_spec_map_arc_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_7_spec_map_arc_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_7_spec_map_arc_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_7_spec_map_arc_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_7_spec_map_arc_latch, :mpw2_b]
  port :xhdl4_spec_map0_7_spec_map_arc_latch_scin => [:xhdl4_spec_map0_7_spec_map_arc_latch, :scin]
  port :xhdl4_spec_map0_7_spec_map_arc_latch_din => [:xhdl4_spec_map0_7_spec_map_arc_latch, :din]
  port [:xhdl4_spec_map0_7_spec_map_arc_latch, :scout] => :xhdl4_spec_map0_7_spec_map_arc_latch_scout
  port [:xhdl4_spec_map0_7_spec_map_arc_latch, :dout] => :xhdl4_spec_map0_7_spec_map_arc_latch_dout

  instance :xhdl4_spec_map0_7_spec_map_itag_latch, TriRlmregP545
  port :vdd => [:xhdl4_spec_map0_7_spec_map_itag_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_7_spec_map_itag_latch, :gd]
  port :clk => [:xhdl4_spec_map0_7_spec_map_itag_latch, :clk]
  port :rst => [:xhdl4_spec_map0_7_spec_map_itag_latch, :rst]
  port :spec_map_itag_act => [:xhdl4_spec_map0_7_spec_map_itag_latch, :act]
  port :force_t => [:xhdl4_spec_map0_7_spec_map_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_7_spec_map_itag_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_7_spec_map_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_7_spec_map_itag_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_7_spec_map_itag_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_7_spec_map_itag_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_7_spec_map_itag_latch, :mpw2_b]
  port :xhdl4_spec_map0_7_spec_map_itag_latch_scin => [:xhdl4_spec_map0_7_spec_map_itag_latch, :scin]
  port :xhdl4_spec_map0_7_spec_map_itag_latch_din => [:xhdl4_spec_map0_7_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_7_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_7_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_7_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_7_spec_map_itag_latch_dout

  instance :xhdl4_spec_map0_8_spec_map_arc_latch, TriRlmregP130
  port :vdd => [:xhdl4_spec_map0_8_spec_map_arc_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_8_spec_map_arc_latch, :gd]
  port :clk => [:xhdl4_spec_map0_8_spec_map_arc_latch, :clk]
  port :rst => [:xhdl4_spec_map0_8_spec_map_arc_latch, :rst]
  port :spec_map_arc_act => [:xhdl4_spec_map0_8_spec_map_arc_latch, :act]
  port :force_t => [:xhdl4_spec_map0_8_spec_map_arc_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_8_spec_map_arc_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_8_spec_map_arc_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_8_spec_map_arc_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_8_spec_map_arc_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_8_spec_map_arc_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_8_spec_map_arc_latch, :mpw2_b]
  port :xhdl4_spec_map0_8_spec_map_arc_latch_scin => [:xhdl4_spec_map0_8_spec_map_arc_latch, :scin]
  port :xhdl4_spec_map0_8_spec_map_arc_latch_din => [:xhdl4_spec_map0_8_spec_map_arc_latch, :din]
  port [:xhdl4_spec_map0_8_spec_map_arc_latch, :scout] => :xhdl4_spec_map0_8_spec_map_arc_latch_scout
  port [:xhdl4_spec_map0_8_spec_map_arc_latch, :dout] => :xhdl4_spec_map0_8_spec_map_arc_latch_dout

  instance :xhdl4_spec_map0_8_spec_map_itag_latch, TriRlmregP546
  port :vdd => [:xhdl4_spec_map0_8_spec_map_itag_latch, :vd]
  port :gnd => [:xhdl4_spec_map0_8_spec_map_itag_latch, :gd]
  port :clk => [:xhdl4_spec_map0_8_spec_map_itag_latch, :clk]
  port :rst => [:xhdl4_spec_map0_8_spec_map_itag_latch, :rst]
  port :spec_map_itag_act => [:xhdl4_spec_map0_8_spec_map_itag_latch, :act]
  port :force_t => [:xhdl4_spec_map0_8_spec_map_itag_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:xhdl4_spec_map0_8_spec_map_itag_latch, :thold_b]
  port :d_mode => [:xhdl4_spec_map0_8_spec_map_itag_latch, :d_mode]
  port :pc_iu_sg_0 => [:xhdl4_spec_map0_8_spec_map_itag_latch, :sg]
  port :delay_lclkr => [:xhdl4_spec_map0_8_spec_map_itag_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl4_spec_map0_8_spec_map_itag_latch, :mpw1_b]
  port :mpw2_b => [:xhdl4_spec_map0_8_spec_map_itag_latch, :mpw2_b]
  port :xhdl4_spec_map0_8_spec_map_itag_latch_scin => [:xhdl4_spec_map0_8_spec_map_itag_latch, :scin]
  port :xhdl4_spec_map0_8_spec_map_itag_latch_din => [:xhdl4_spec_map0_8_spec_map_itag_latch, :din]
  port [:xhdl4_spec_map0_8_spec_map_itag_latch, :scout] => :xhdl4_spec_map0_8_spec_map_itag_latch_scout
  port [:xhdl4_spec_map0_8_spec_map_itag_latch, :dout] => :xhdl4_spec_map0_8_spec_map_itag_latch_dout

  instance :xhdl5_buffer_pool_lat_0_buffer_pool_latch0, TriRlmregP606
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

  instance :xhdl5_buffer_pool_lat_1_buffer_pool_latch0, TriRlmregP126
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

  instance :xhdl5_buffer_pool_lat_2_buffer_pool_latch0, TriRlmregP607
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

  instance :xhdl5_buffer_pool_lat_3_buffer_pool_latch0, TriRlmregP131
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

  instance :xhdl5_buffer_pool_lat_4_buffer_pool_latch0, TriRlmregP608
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

  instance :xhdl5_buffer_pool_lat_5_buffer_pool_latch0, TriRlmregP127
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

  instance :xhdl5_buffer_pool_lat_6_buffer_pool_latch0, TriRlmregP609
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

  instance :xhdl5_buffer_pool_lat_7_buffer_pool_latch0, TriRlmregP132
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

  instance :xhdl5_buffer_pool_lat_8_buffer_pool_latch0, TriRlmregP610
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

  instance :xhdl5_buffer_pool_lat_9_buffer_pool_latch0, TriRlmregP611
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

  instance :xhdl5_buffer_pool_lat_10_buffer_pool_latch0, TriRlmregP612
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

  instance :xhdl5_buffer_pool_lat_11_buffer_pool_latch0, TriRlmregP613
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

  instance :xhdl5_buffer_pool_lat_12_buffer_pool_latch0, TriRlmregP614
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

  instance :xhdl5_buffer_pool_lat_13_buffer_pool_latch0, TriRlmregP615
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

  instance :xhdl5_buffer_pool_lat_14_buffer_pool_latch0, TriRlmregP616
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

  instance :free_cnt_latch, TriRlmregP609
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
    src1_p <= case_expr(src1_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_arc_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_arc_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_arc_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_arc_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_arc_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_arc_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_arc_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 5), width: 5)
    src2_p <= case_expr(src2_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_arc_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_arc_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_arc_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_arc_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_arc_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_arc_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_arc_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 5), width: 5)
    src3_p <= case_expr(src3_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_arc_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_arc_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_arc_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_arc_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_arc_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_arc_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_arc_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 5), width: 5)
    src4_temp_p <= case_expr(src4_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_arc_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_arc_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_arc_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_arc_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_arc_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_arc_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_arc_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 5), width: 5)
    src5_temp_p <= case_expr(src5_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_arc_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_arc_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_arc_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_arc_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_arc_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_arc_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_arc_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 5), width: 5)
    src6_temp_p <= case_expr(src6_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_arc_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_arc_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_arc_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_arc_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_arc_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_arc_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_arc_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 5), width: 5)
    src4_p <= mux(spec_1_dep_hit_s1, spec_0_wr_rename, src4_temp_p)
    src5_p <= mux(spec_1_dep_hit_s2, spec_0_wr_rename, src5_temp_p)
    src6_p <= mux(spec_1_dep_hit_s3, spec_0_wr_rename, src6_temp_p)
    src1_itag <= case_expr(src1_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_itag_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_itag_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_itag_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_itag_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_itag_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_itag_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_itag_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src2_itag <= case_expr(src2_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_itag_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_itag_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_itag_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_itag_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_itag_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_itag_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_itag_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src3_itag <= case_expr(src3_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_itag_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_itag_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_itag_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_itag_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_itag_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_itag_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_itag_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src4_temp_itag <= case_expr(src4_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_itag_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_itag_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_itag_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_itag_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_itag_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_itag_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_itag_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src5_temp_itag <= case_expr(src5_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_itag_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_itag_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_itag_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_itag_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_itag_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_itag_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_itag_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src6_temp_itag <= case_expr(src6_a.resize(32), {
      8 => xhdl4_spec_map0_8_spec_map_itag_latch_dout,
      7 => xhdl4_spec_map0_7_spec_map_itag_latch_dout,
      6 => xhdl4_spec_map0_6_spec_map_itag_latch_dout,
      5 => xhdl4_spec_map0_5_spec_map_itag_latch_dout,
      4 => xhdl4_spec_map0_4_spec_map_itag_latch_dout,
      3 => xhdl4_spec_map0_3_spec_map_itag_latch_dout,
      2 => xhdl4_spec_map0_2_spec_map_itag_latch_dout,
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src4_itag <= mux(spec_1_dep_hit_s1, spec_0_wr_itag, src4_temp_itag)
    src5_itag <= mux(spec_1_dep_hit_s2, spec_0_wr_itag, src5_temp_itag)
    src6_itag <= mux(spec_1_dep_hit_s3, spec_0_wr_itag, src6_temp_itag)
    comp_map_act <= (comp_0_wr_val | comp_1_wr_val)
    _pool_free_0_v_d_1 = (((comp_0_wr_val == lit(1, width: 1)) & (comp_1_wr_val == lit(1, width: 1))) & (comp_0_wr_arc == comp_1_wr_arc))
    _pool_free_0_v_d_2 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), lit(1, width: 1), ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(0, width: 32))))
    _pool_free_0_v_d_3 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), lit(1, width: 1), _pool_free_0_v_d_2)
    _pool_free_0_v_d_4 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), lit(1, width: 1), _pool_free_0_v_d_3)
    _pool_free_0_v_d_5 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(2, width: 32))), lit(1, width: 1), _pool_free_0_v_d_4)
    _pool_free_0_v_d_6 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(2, width: 32))), lit(1, width: 1), _pool_free_0_v_d_5)
    _pool_free_0_v_d_7 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(3, width: 32))), lit(1, width: 1), _pool_free_0_v_d_6)
    _pool_free_0_v_d_8 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(3, width: 32))), lit(1, width: 1), _pool_free_0_v_d_7)
    _pool_free_0_v_d_9 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(4, width: 32))), lit(1, width: 1), _pool_free_0_v_d_8)
    _pool_free_0_v_d_10 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(4, width: 32))), lit(1, width: 1), _pool_free_0_v_d_9)
    _pool_free_0_v_d_11 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(5, width: 32))), lit(1, width: 1), _pool_free_0_v_d_10)
    _pool_free_0_v_d_12 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(5, width: 32))), lit(1, width: 1), _pool_free_0_v_d_11)
    _pool_free_0_v_d_13 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(6, width: 32))), lit(1, width: 1), _pool_free_0_v_d_12)
    _pool_free_0_v_d_14 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(6, width: 32))), lit(1, width: 1), _pool_free_0_v_d_13)
    _pool_free_0_v_d_15 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(7, width: 32))), lit(1, width: 1), _pool_free_0_v_d_14)
    _pool_free_0_v_d_16 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(7, width: 32))), lit(1, width: 1), _pool_free_0_v_d_15)
    _pool_free_0_v_d_17 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(8, width: 32))), lit(1, width: 1), _pool_free_0_v_d_16)
    pool_free_0_v_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(8, width: 32))), lit(1, width: 1), _pool_free_0_v_d_17)
    _pool_free_0_d_18 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 5))
    _pool_free_0_d_19 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), xhdl3_comp_map0_0_comp_map_latch_dout, _pool_free_0_d_18)
    _pool_free_0_d_20 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), xhdl3_comp_map0_1_comp_map_latch_dout, _pool_free_0_d_19)
    _pool_free_0_d_21 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), xhdl3_comp_map0_1_comp_map_latch_dout, _pool_free_0_d_20)
    _pool_free_0_d_22 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(2, width: 32))), xhdl3_comp_map0_2_comp_map_latch_dout, _pool_free_0_d_21)
    _pool_free_0_d_23 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(2, width: 32))), xhdl3_comp_map0_2_comp_map_latch_dout, _pool_free_0_d_22)
    _pool_free_0_d_24 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(3, width: 32))), xhdl3_comp_map0_3_comp_map_latch_dout, _pool_free_0_d_23)
    _pool_free_0_d_25 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(3, width: 32))), xhdl3_comp_map0_3_comp_map_latch_dout, _pool_free_0_d_24)
    _pool_free_0_d_26 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(4, width: 32))), xhdl3_comp_map0_4_comp_map_latch_dout, _pool_free_0_d_25)
    _pool_free_0_d_27 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(4, width: 32))), xhdl3_comp_map0_4_comp_map_latch_dout, _pool_free_0_d_26)
    _pool_free_0_d_28 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(5, width: 32))), xhdl3_comp_map0_5_comp_map_latch_dout, _pool_free_0_d_27)
    _pool_free_0_d_29 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(5, width: 32))), xhdl3_comp_map0_5_comp_map_latch_dout, _pool_free_0_d_28)
    _pool_free_0_d_30 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(6, width: 32))), xhdl3_comp_map0_6_comp_map_latch_dout, _pool_free_0_d_29)
    _pool_free_0_d_31 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(6, width: 32))), xhdl3_comp_map0_6_comp_map_latch_dout, _pool_free_0_d_30)
    _pool_free_0_d_32 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(7, width: 32))), xhdl3_comp_map0_7_comp_map_latch_dout, _pool_free_0_d_31)
    _pool_free_0_d_33 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(7, width: 32))), xhdl3_comp_map0_7_comp_map_latch_dout, _pool_free_0_d_32)
    _pool_free_0_d_34 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(8, width: 32))), xhdl3_comp_map0_8_comp_map_latch_dout, _pool_free_0_d_33)
    pool_free_0_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(8, width: 32))), xhdl3_comp_map0_8_comp_map_latch_dout, _pool_free_0_d_34)
    _pool_free_1_v_d_35 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), lit(1, width: 1), ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(0, width: 32))))
    _pool_free_1_v_d_36 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(1, width: 32))), lit(1, width: 1), _pool_free_1_v_d_35)
    _pool_free_1_v_d_37 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), lit(1, width: 1), _pool_free_1_v_d_36)
    _pool_free_1_v_d_38 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(2, width: 32))), lit(1, width: 1), _pool_free_1_v_d_37)
    _pool_free_1_v_d_39 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(2, width: 32))), lit(1, width: 1), _pool_free_1_v_d_38)
    _pool_free_1_v_d_40 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(3, width: 32))), lit(1, width: 1), _pool_free_1_v_d_39)
    _pool_free_1_v_d_41 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(3, width: 32))), lit(1, width: 1), _pool_free_1_v_d_40)
    _pool_free_1_v_d_42 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(4, width: 32))), lit(1, width: 1), _pool_free_1_v_d_41)
    _pool_free_1_v_d_43 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(4, width: 32))), lit(1, width: 1), _pool_free_1_v_d_42)
    _pool_free_1_v_d_44 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(5, width: 32))), lit(1, width: 1), _pool_free_1_v_d_43)
    _pool_free_1_v_d_45 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(5, width: 32))), lit(1, width: 1), _pool_free_1_v_d_44)
    _pool_free_1_v_d_46 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(6, width: 32))), lit(1, width: 1), _pool_free_1_v_d_45)
    _pool_free_1_v_d_47 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(6, width: 32))), lit(1, width: 1), _pool_free_1_v_d_46)
    _pool_free_1_v_d_48 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(7, width: 32))), lit(1, width: 1), _pool_free_1_v_d_47)
    _pool_free_1_v_d_49 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(7, width: 32))), lit(1, width: 1), _pool_free_1_v_d_48)
    _pool_free_1_v_d_50 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(8, width: 32))), lit(1, width: 1), _pool_free_1_v_d_49)
    pool_free_1_v_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(8, width: 32))), lit(1, width: 1), _pool_free_1_v_d_50)
    _pool_free_1_d_51 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(0, width: 32))), xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 5))
    _pool_free_1_d_52 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), comp_0_wr_rename, _pool_free_1_d_51)
    _pool_free_1_d_53 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(1, width: 32))), xhdl3_comp_map0_1_comp_map_latch_dout, _pool_free_1_d_52)
    _pool_free_1_d_54 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), comp_0_wr_rename, _pool_free_1_d_53)
    _pool_free_1_d_55 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(2, width: 32))), xhdl3_comp_map0_2_comp_map_latch_dout, _pool_free_1_d_54)
    _pool_free_1_d_56 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(2, width: 32))), comp_0_wr_rename, _pool_free_1_d_55)
    _pool_free_1_d_57 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(3, width: 32))), xhdl3_comp_map0_3_comp_map_latch_dout, _pool_free_1_d_56)
    _pool_free_1_d_58 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(3, width: 32))), comp_0_wr_rename, _pool_free_1_d_57)
    _pool_free_1_d_59 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(4, width: 32))), xhdl3_comp_map0_4_comp_map_latch_dout, _pool_free_1_d_58)
    _pool_free_1_d_60 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(4, width: 32))), comp_0_wr_rename, _pool_free_1_d_59)
    _pool_free_1_d_61 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(5, width: 32))), xhdl3_comp_map0_5_comp_map_latch_dout, _pool_free_1_d_60)
    _pool_free_1_d_62 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(5, width: 32))), comp_0_wr_rename, _pool_free_1_d_61)
    _pool_free_1_d_63 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(6, width: 32))), xhdl3_comp_map0_6_comp_map_latch_dout, _pool_free_1_d_62)
    _pool_free_1_d_64 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(6, width: 32))), comp_0_wr_rename, _pool_free_1_d_63)
    _pool_free_1_d_65 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(7, width: 32))), xhdl3_comp_map0_7_comp_map_latch_dout, _pool_free_1_d_64)
    _pool_free_1_d_66 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(7, width: 32))), comp_0_wr_rename, _pool_free_1_d_65)
    _pool_free_1_d_67 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(8, width: 32))), xhdl3_comp_map0_8_comp_map_latch_dout, _pool_free_1_d_66)
    pool_free_1_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(8, width: 32))), comp_0_wr_rename, _pool_free_1_d_67)
    _comp_map_d_68 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), cat(comp_0_wr_rename, cat(xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 40))[39..0]), cat(xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 40)))
    _comp_map_d_69 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(0, width: 32))), cat(comp_1_wr_rename, _comp_map_d_68[39..0]), _comp_map_d_68)
    _comp_map_d_70 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), cat(comp_1_wr_rename, cat(xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 40))[39..0]), _comp_map_d_69)
    _comp_map_d_71 = cat(_comp_map_d_70[44..40], xhdl3_comp_map0_1_comp_map_latch_dout, _comp_map_d_70[34..0])[44..40]
    _comp_map_d_72 = cat(_comp_map_d_70[44..40], xhdl3_comp_map0_1_comp_map_latch_dout, _comp_map_d_70[34..0])[34..0]
    _comp_map_d_73 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), cat(_comp_map_d_71, comp_0_wr_rename, _comp_map_d_72), cat(_comp_map_d_70[44..40], xhdl3_comp_map0_1_comp_map_latch_dout, _comp_map_d_70[34..0]))
    _comp_map_d_74 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(1, width: 32))), cat(_comp_map_d_73[44..40], comp_1_wr_rename, _comp_map_d_73[34..0]), _comp_map_d_73)
    _comp_map_d_75 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), cat(_comp_map_d_71, comp_1_wr_rename, _comp_map_d_72), _comp_map_d_74)
    _comp_map_d_76 = cat(_comp_map_d_75[44..35], xhdl3_comp_map0_2_comp_map_latch_dout, _comp_map_d_75[29..0])[44..35]
    _comp_map_d_77 = cat(_comp_map_d_75[44..35], xhdl3_comp_map0_2_comp_map_latch_dout, _comp_map_d_75[29..0])[29..0]
    _comp_map_d_78 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(2, width: 32))), cat(_comp_map_d_76, comp_0_wr_rename, _comp_map_d_77), cat(_comp_map_d_75[44..35], xhdl3_comp_map0_2_comp_map_latch_dout, _comp_map_d_75[29..0]))
    _comp_map_d_79 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(2, width: 32))), cat(_comp_map_d_78[44..35], comp_1_wr_rename, _comp_map_d_78[29..0]), _comp_map_d_78)
    _comp_map_d_80 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(2, width: 32))), cat(_comp_map_d_76, comp_1_wr_rename, _comp_map_d_77), _comp_map_d_79)
    _comp_map_d_81 = cat(_comp_map_d_80[44..30], xhdl3_comp_map0_3_comp_map_latch_dout, _comp_map_d_80[24..0])[44..30]
    _comp_map_d_82 = cat(_comp_map_d_80[44..30], xhdl3_comp_map0_3_comp_map_latch_dout, _comp_map_d_80[24..0])[24..0]
    _comp_map_d_83 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(3, width: 32))), cat(_comp_map_d_81, comp_0_wr_rename, _comp_map_d_82), cat(_comp_map_d_80[44..30], xhdl3_comp_map0_3_comp_map_latch_dout, _comp_map_d_80[24..0]))
    _comp_map_d_84 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(3, width: 32))), cat(_comp_map_d_83[44..30], comp_1_wr_rename, _comp_map_d_83[24..0]), _comp_map_d_83)
    _comp_map_d_85 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(3, width: 32))), cat(_comp_map_d_81, comp_1_wr_rename, _comp_map_d_82), _comp_map_d_84)
    _comp_map_d_86 = cat(_comp_map_d_85[44..25], xhdl3_comp_map0_4_comp_map_latch_dout, _comp_map_d_85[19..0])[44..25]
    _comp_map_d_87 = cat(_comp_map_d_85[44..25], xhdl3_comp_map0_4_comp_map_latch_dout, _comp_map_d_85[19..0])[19..0]
    _comp_map_d_88 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(4, width: 32))), cat(_comp_map_d_86, comp_0_wr_rename, _comp_map_d_87), cat(_comp_map_d_85[44..25], xhdl3_comp_map0_4_comp_map_latch_dout, _comp_map_d_85[19..0]))
    _comp_map_d_89 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(4, width: 32))), cat(_comp_map_d_88[44..25], comp_1_wr_rename, _comp_map_d_88[19..0]), _comp_map_d_88)
    _comp_map_d_90 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(4, width: 32))), cat(_comp_map_d_86, comp_1_wr_rename, _comp_map_d_87), _comp_map_d_89)
    _comp_map_d_91 = cat(_comp_map_d_90[44..20], xhdl3_comp_map0_5_comp_map_latch_dout, _comp_map_d_90[14..0])[44..20]
    _comp_map_d_92 = cat(_comp_map_d_90[44..20], xhdl3_comp_map0_5_comp_map_latch_dout, _comp_map_d_90[14..0])[14..0]
    _comp_map_d_93 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(5, width: 32))), cat(_comp_map_d_91, comp_0_wr_rename, _comp_map_d_92), cat(_comp_map_d_90[44..20], xhdl3_comp_map0_5_comp_map_latch_dout, _comp_map_d_90[14..0]))
    _comp_map_d_94 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(5, width: 32))), cat(_comp_map_d_93[44..20], comp_1_wr_rename, _comp_map_d_93[14..0]), _comp_map_d_93)
    _comp_map_d_95 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(5, width: 32))), cat(_comp_map_d_91, comp_1_wr_rename, _comp_map_d_92), _comp_map_d_94)
    _comp_map_d_96 = cat(_comp_map_d_95[44..15], xhdl3_comp_map0_6_comp_map_latch_dout, _comp_map_d_95[9..0])[44..15]
    _comp_map_d_97 = cat(
      _comp_map_d_96, comp_1_wr_rename,
      cat(_comp_map_d_95[44..15], xhdl3_comp_map0_6_comp_map_latch_dout, _comp_map_d_95[9..0])[9..0]
    )
    _comp_map_d_98 = cat(
      _comp_map_d_96, comp_0_wr_rename,
      cat(_comp_map_d_95[44..15], xhdl3_comp_map0_6_comp_map_latch_dout, _comp_map_d_95[9..0])[9..0]
    )
    _comp_map_d_99 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(6, width: 32))), _comp_map_d_98, cat(_comp_map_d_95[44..15], xhdl3_comp_map0_6_comp_map_latch_dout, _comp_map_d_95[9..0]))
    _comp_map_d_100 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(6, width: 32))), cat(_comp_map_d_99[44..15], comp_1_wr_rename, _comp_map_d_99[9..0]), _comp_map_d_99)
    _comp_map_d_101 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(6, width: 32))), _comp_map_d_97, _comp_map_d_100)
    _comp_map_d_102 = cat(_comp_map_d_101[44..10], xhdl3_comp_map0_7_comp_map_latch_dout, _comp_map_d_101[4..0])[44..10]
    _comp_map_d_103 = cat(_comp_map_d_101[44..10], xhdl3_comp_map0_7_comp_map_latch_dout, _comp_map_d_101[4..0])[4..0]
    _comp_map_d_104 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(7, width: 32))), cat(_comp_map_d_102, comp_0_wr_rename, _comp_map_d_103), cat(_comp_map_d_101[44..10], xhdl3_comp_map0_7_comp_map_latch_dout, _comp_map_d_101[4..0]))
    _comp_map_d_105 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(7, width: 32))), cat(_comp_map_d_104[44..10], comp_1_wr_rename, _comp_map_d_104[4..0]), _comp_map_d_104)
    _comp_map_d_106 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(7, width: 32))), cat(_comp_map_d_102, comp_1_wr_rename, _comp_map_d_103), _comp_map_d_105)
    _comp_map_d_107 = cat(
      cat(_comp_map_d_106[44..5], xhdl3_comp_map0_8_comp_map_latch_dout)[44..5], comp_1_wr_rename
    )
    _comp_map_d_108 = cat(
      cat(_comp_map_d_106[44..5], xhdl3_comp_map0_8_comp_map_latch_dout)[44..5], comp_0_wr_rename
    )
    _comp_map_d_109 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(8, width: 32))), _comp_map_d_108, cat(_comp_map_d_106[44..5], xhdl3_comp_map0_8_comp_map_latch_dout))
    _comp_map_d_110 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(8, width: 32))), cat(_comp_map_d_109[44..5], comp_1_wr_rename), _comp_map_d_109)
    comp_map_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(8, width: 32))), _comp_map_d_107, _comp_map_d_110)
    spec_map_arc_act <= ((flush_map | spec_0_wr_val_fast) | spec_1_wr_val_fast)
    spec_map_itag_act <= lit(1, width: 1)
    _write_ptr_p1_111 = cat(
      write_ptr_14_14, write_ptr_13_13, write_ptr_12_12, write_ptr_11_11, write_ptr_10_10,
      write_ptr_9_9, write_ptr_8_8, write_ptr_7_7, write_ptr_6_6, write_ptr_5_5, write_ptr_4_4,
      write_ptr_3_3, write_ptr_2_2, write_ptr_1_1
    )
    write_ptr_p1 <= ((pool_free_0_v_l2 & pool_free_1_v_l2).replicate(15) & cat(write_ptr_0_0, _write_ptr_p1_111))
    write_ptr_value <= mux((cat(pool_free_0_v_l2, pool_free_1_v_l2) == lit(1, width: 2)), pool_free_1_l2, pool_free_0_l2)
    read_ptr_act <= ((take_a | take_b) | flush_map)
    read_ptr_d <= mux((flush_map == lit(0, width: 1)), read_ptr_inc, write_ptr_l2)
    write_ptr_act <= (pool_free_0_v_l2 | pool_free_1_v_l2)
    free_cnt_act <= ((((flush_map | take_a) | take_b) | pool_free_0_v_l2) | pool_free_1_v_l2)
    _free_cnt_d_112 = (((take_a == lit(1, width: 1)) & (take_b == lit(1, width: 1))) & (pool_free_0_v_l2 == lit(0, width: 1)))
    _free_cnt_d_113 = (((take_a == lit(1, width: 1)) & (take_b == lit(0, width: 1))) & (pool_free_0_v_l2 == lit(0, width: 1)))
    _free_cnt_d_114 = (((take_a == lit(1, width: 1)) & (take_b == lit(1, width: 1))) & ((pool_free_0_v_l2 == lit(1, width: 1)) ^ (pool_free_1_v_l2 == lit(1, width: 1))))
    _free_cnt_d_115 = (((take_a == lit(0, width: 1)) & (pool_free_0_v_l2 == lit(1, width: 1))) & (pool_free_1_v_l2 == lit(1, width: 1)))
    _free_cnt_d_116 = ((take_a == lit(0, width: 1)) & ((pool_free_0_v_l2 == lit(1, width: 1)) ^ (pool_free_1_v_l2 == lit(1, width: 1))))
    _free_cnt_d_117 = (((take_a == lit(1, width: 1)) & (take_b == lit(0, width: 1))) & (pool_free_0_v_l2 == lit(1, width: 1)))
    _free_cnt_d_118 = mux((_free_cnt_d_116 | (_free_cnt_d_117 & (pool_free_1_v_l2 == lit(1, width: 1)))), (free_cnt_l2 + lit(1, width: 5)).resize(5), free_cnt_l2)
    _free_cnt_d_119 = mux(((_free_cnt_d_113 & (pool_free_1_v_l2 == lit(0, width: 1))) | _free_cnt_d_114), (free_cnt_l2 - lit(1, width: 5)), mux(_free_cnt_d_115, (free_cnt_l2 + lit(2, width: 5)).resize(5), _free_cnt_d_118))
    _free_cnt_d_120 = mux((_free_cnt_d_112 & (pool_free_1_v_l2 == lit(0, width: 1))), (free_cnt_l2 - lit(2, width: 5)), _free_cnt_d_119)
    free_cnt_d <= mux((flush_map == lit(1, width: 1)), lit(15, width: 5), _free_cnt_d_120)
    _read_ptr_p1_121 = cat(
      read_ptr_14_14, read_ptr_13_13, read_ptr_12_12, read_ptr_11_11, read_ptr_10_10, read_ptr_9_9,
      read_ptr_8_8, read_ptr_7_7, read_ptr_6_6, read_ptr_5_5, read_ptr_4_4, read_ptr_3_3,
      read_ptr_2_2, read_ptr_1_1
    )
    read_ptr_p1 <= cat(read_ptr_0_0, _read_ptr_p1_121)
    next_reg_a_val <= (~(free_cnt_l2.resize(32) == lit(0, width: 32)))
    next_reg_b_val <= (~(free_cnt_l2.resize(32) == lit(1, width: 32)))
    _next_reg_a_122 = mux((read_ptr_14_14 == lit(1, width: 1)), xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout, lit(0, width: 5))
    _next_reg_a_123 = mux((read_ptr_13_13 == lit(1, width: 1)), xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout, _next_reg_a_122)
    _next_reg_a_124 = mux((read_ptr_12_12 == lit(1, width: 1)), xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout, _next_reg_a_123)
    _next_reg_a_125 = mux((read_ptr_11_11 == lit(1, width: 1)), xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout, _next_reg_a_124)
    _next_reg_a_126 = mux((read_ptr_10_10 == lit(1, width: 1)), xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout, _next_reg_a_125)
    _next_reg_a_127 = mux((read_ptr_9_9 == lit(1, width: 1)), xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout, _next_reg_a_126)
    _next_reg_a_128 = mux((read_ptr_8_8 == lit(1, width: 1)), xhdl5_buffer_pool_lat_6_buffer_pool_latch0_dout, _next_reg_a_127)
    _next_reg_a_129 = mux((read_ptr_7_7 == lit(1, width: 1)), xhdl5_buffer_pool_lat_7_buffer_pool_latch0_dout, _next_reg_a_128)
    _next_reg_a_130 = mux((read_ptr_6_6 == lit(1, width: 1)), xhdl5_buffer_pool_lat_8_buffer_pool_latch0_dout, _next_reg_a_129)
    _next_reg_a_131 = mux((read_ptr_5_5 == lit(1, width: 1)), xhdl5_buffer_pool_lat_9_buffer_pool_latch0_dout, _next_reg_a_130)
    _next_reg_a_132 = mux((read_ptr_4_4 == lit(1, width: 1)), xhdl5_buffer_pool_lat_10_buffer_pool_latch0_dout, _next_reg_a_131)
    _next_reg_a_133 = mux((read_ptr_3_3 == lit(1, width: 1)), xhdl5_buffer_pool_lat_11_buffer_pool_latch0_dout, _next_reg_a_132)
    _next_reg_a_134 = mux((read_ptr_2_2 == lit(1, width: 1)), xhdl5_buffer_pool_lat_12_buffer_pool_latch0_dout, _next_reg_a_133)
    _next_reg_a_135 = mux((read_ptr_1_1 == lit(1, width: 1)), xhdl5_buffer_pool_lat_13_buffer_pool_latch0_dout, _next_reg_a_134)
    next_reg_a <= mux((read_ptr_0_0 == lit(1, width: 1)), xhdl5_buffer_pool_lat_14_buffer_pool_latch0_dout, _next_reg_a_135)
    _next_reg_b_136 = mux((read_ptr_p1[14] == lit(1, width: 1)), xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout, lit(0, width: 5))
    _next_reg_b_137 = mux((read_ptr_p1[13] == lit(1, width: 1)), xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout, _next_reg_b_136)
    _next_reg_b_138 = mux((read_ptr_p1[12] == lit(1, width: 1)), xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout, _next_reg_b_137)
    _next_reg_b_139 = mux((read_ptr_p1[11] == lit(1, width: 1)), xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout, _next_reg_b_138)
    _next_reg_b_140 = mux((read_ptr_p1[10] == lit(1, width: 1)), xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout, _next_reg_b_139)
    _next_reg_b_141 = mux((read_ptr_p1[9] == lit(1, width: 1)), xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout, _next_reg_b_140)
    _next_reg_b_142 = mux((read_ptr_p1[8] == lit(1, width: 1)), xhdl5_buffer_pool_lat_6_buffer_pool_latch0_dout, _next_reg_b_141)
    _next_reg_b_143 = mux((read_ptr_p1[7] == lit(1, width: 1)), xhdl5_buffer_pool_lat_7_buffer_pool_latch0_dout, _next_reg_b_142)
    _next_reg_b_144 = mux((read_ptr_p1[6] == lit(1, width: 1)), xhdl5_buffer_pool_lat_8_buffer_pool_latch0_dout, _next_reg_b_143)
    _next_reg_b_145 = mux((read_ptr_p1[5] == lit(1, width: 1)), xhdl5_buffer_pool_lat_9_buffer_pool_latch0_dout, _next_reg_b_144)
    _next_reg_b_146 = mux((read_ptr_p1[4] == lit(1, width: 1)), xhdl5_buffer_pool_lat_10_buffer_pool_latch0_dout, _next_reg_b_145)
    _next_reg_b_147 = mux((read_ptr_p1[3] == lit(1, width: 1)), xhdl5_buffer_pool_lat_11_buffer_pool_latch0_dout, _next_reg_b_146)
    _next_reg_b_148 = mux((read_ptr_p1[2] == lit(1, width: 1)), xhdl5_buffer_pool_lat_12_buffer_pool_latch0_dout, _next_reg_b_147)
    _next_reg_b_149 = mux((read_ptr_p1[1] == lit(1, width: 1)), xhdl5_buffer_pool_lat_13_buffer_pool_latch0_dout, _next_reg_b_148)
    next_reg_b <= mux((read_ptr_p1[0] == lit(1, width: 1)), xhdl5_buffer_pool_lat_14_buffer_pool_latch0_dout, _next_reg_b_149)
    _siv_150 = cat(
      xhdl3_comp_map0_0_comp_map_latch_scout[3..0], xhdl3_comp_map0_1_comp_map_latch_scout,
      xhdl3_comp_map0_2_comp_map_latch_scout, xhdl3_comp_map0_3_comp_map_latch_scout,
      xhdl3_comp_map0_4_comp_map_latch_scout, xhdl3_comp_map0_5_comp_map_latch_scout,
      xhdl3_comp_map0_6_comp_map_latch_scout, xhdl3_comp_map0_7_comp_map_latch_scout,
      xhdl3_comp_map0_8_comp_map_latch_scout, xhdl4_spec_map0_0_spec_map_arc_latch_scout,
      xhdl4_spec_map0_1_spec_map_arc_latch_scout, xhdl4_spec_map0_2_spec_map_arc_latch_scout,
      xhdl4_spec_map0_3_spec_map_arc_latch_scout, xhdl4_spec_map0_4_spec_map_arc_latch_scout,
      xhdl4_spec_map0_5_spec_map_arc_latch_scout, xhdl4_spec_map0_6_spec_map_arc_latch_scout,
      xhdl4_spec_map0_7_spec_map_arc_latch_scout, xhdl4_spec_map0_8_spec_map_arc_latch_scout,
      xhdl4_spec_map0_0_spec_map_itag_latch_scout, xhdl4_spec_map0_1_spec_map_itag_latch_scout,
      xhdl4_spec_map0_2_spec_map_itag_latch_scout, xhdl4_spec_map0_3_spec_map_itag_latch_scout,
      xhdl4_spec_map0_4_spec_map_itag_latch_scout, xhdl4_spec_map0_5_spec_map_itag_latch_scout,
      xhdl4_spec_map0_6_spec_map_itag_latch_scout, xhdl4_spec_map0_7_spec_map_itag_latch_scout,
      xhdl4_spec_map0_8_spec_map_itag_latch_scout, xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout,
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
      xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout, read_ptr_latch_scout, write_ptr_latch_scout,
      free_cnt_latch_scout, pool_free_0_v_latch_scout, pool_free_0_latch_scout,
      pool_free_1_v_latch_scout, pool_free_1_latch_scout
    )
    siv <= cat(_siv_150, func_scan_in)
    func_scan_out <= xhdl3_comp_map0_0_comp_map_latch_scout[4]
    read_ptr_inc0_inc <= cat(take_a, take_b)
    write_ptr_inc0_inc <= cat(pool_free_0_v_l2, pool_free_1_v_l2)
    xhdl3_comp_map0_0_comp_map_latch_scin <= cat(xhdl3_comp_map0_0_comp_map_latch_scout[3..0], xhdl3_comp_map0_1_comp_map_latch_scout[4])
    xhdl3_comp_map0_0_comp_map_latch_din <= comp_map_d[44..40]
    xhdl3_comp_map0_1_comp_map_latch_scin <= cat(xhdl3_comp_map0_1_comp_map_latch_scout[3..0], xhdl3_comp_map0_2_comp_map_latch_scout[4])
    xhdl3_comp_map0_1_comp_map_latch_din <= comp_map_d[39..35]
    xhdl3_comp_map0_2_comp_map_latch_scin <= cat(xhdl3_comp_map0_2_comp_map_latch_scout[3..0], xhdl3_comp_map0_3_comp_map_latch_scout[4])
    xhdl3_comp_map0_2_comp_map_latch_din <= comp_map_d[34..30]
    xhdl3_comp_map0_3_comp_map_latch_scin <= cat(xhdl3_comp_map0_3_comp_map_latch_scout[3..0], xhdl3_comp_map0_4_comp_map_latch_scout[4])
    xhdl3_comp_map0_3_comp_map_latch_din <= comp_map_d[29..25]
    xhdl3_comp_map0_4_comp_map_latch_scin <= cat(xhdl3_comp_map0_4_comp_map_latch_scout[3..0], xhdl3_comp_map0_5_comp_map_latch_scout[4])
    xhdl3_comp_map0_4_comp_map_latch_din <= comp_map_d[24..20]
    xhdl3_comp_map0_5_comp_map_latch_scin <= cat(xhdl3_comp_map0_5_comp_map_latch_scout[3..0], xhdl3_comp_map0_6_comp_map_latch_scout[4])
    xhdl3_comp_map0_5_comp_map_latch_din <= comp_map_d[19..15]
    xhdl3_comp_map0_6_comp_map_latch_scin <= cat(xhdl3_comp_map0_6_comp_map_latch_scout[3..0], xhdl3_comp_map0_7_comp_map_latch_scout[4])
    xhdl3_comp_map0_6_comp_map_latch_din <= comp_map_d[14..10]
    xhdl3_comp_map0_7_comp_map_latch_scin <= cat(xhdl3_comp_map0_7_comp_map_latch_scout[3..0], xhdl3_comp_map0_8_comp_map_latch_scout[4])
    xhdl3_comp_map0_7_comp_map_latch_din <= comp_map_d[9..5]
    xhdl3_comp_map0_8_comp_map_latch_scin <= cat(
      xhdl3_comp_map0_8_comp_map_latch_scout[3..0], xhdl4_spec_map0_0_spec_map_arc_latch_scout[4]
    )
    xhdl3_comp_map0_8_comp_map_latch_din <= comp_map_d[4..0]
    xhdl4_spec_map0_0_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_0_spec_map_arc_latch_scout[3..0], xhdl4_spec_map0_1_spec_map_arc_latch_scout[4]
    )
    xhdl4_spec_map0_0_spec_map_arc_latch_din <= spec_map_arc_d_44_40
    xhdl4_spec_map0_0_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_0_spec_map_itag_latch_scout[5..0],
      xhdl4_spec_map0_1_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_0_spec_map_itag_latch_din <= spec_map_itag_d_62_56
    xhdl4_spec_map0_1_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_1_spec_map_arc_latch_scout[3..0], xhdl4_spec_map0_2_spec_map_arc_latch_scout[4]
    )
    xhdl4_spec_map0_1_spec_map_arc_latch_din <= spec_map_arc_d_39_35
    xhdl4_spec_map0_1_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_1_spec_map_itag_latch_scout[5..0],
      xhdl4_spec_map0_2_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_1_spec_map_itag_latch_din <= spec_map_itag_d_55_49
    xhdl4_spec_map0_2_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_2_spec_map_arc_latch_scout[3..0], xhdl4_spec_map0_3_spec_map_arc_latch_scout[4]
    )
    xhdl4_spec_map0_2_spec_map_arc_latch_din <= spec_map_arc_d_34_30
    xhdl4_spec_map0_2_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_2_spec_map_itag_latch_scout[5..0],
      xhdl4_spec_map0_3_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_2_spec_map_itag_latch_din <= spec_map_itag_d_48_42
    xhdl4_spec_map0_3_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_3_spec_map_arc_latch_scout[3..0], xhdl4_spec_map0_4_spec_map_arc_latch_scout[4]
    )
    xhdl4_spec_map0_3_spec_map_arc_latch_din <= spec_map_arc_d_29_25
    xhdl4_spec_map0_3_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_3_spec_map_itag_latch_scout[5..0],
      xhdl4_spec_map0_4_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_3_spec_map_itag_latch_din <= spec_map_itag_d_41_35
    xhdl4_spec_map0_4_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_4_spec_map_arc_latch_scout[3..0], xhdl4_spec_map0_5_spec_map_arc_latch_scout[4]
    )
    xhdl4_spec_map0_4_spec_map_arc_latch_din <= spec_map_arc_d_24_20
    xhdl4_spec_map0_4_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_4_spec_map_itag_latch_scout[5..0],
      xhdl4_spec_map0_5_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_4_spec_map_itag_latch_din <= spec_map_itag_d_34_28
    xhdl4_spec_map0_5_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_5_spec_map_arc_latch_scout[3..0], xhdl4_spec_map0_6_spec_map_arc_latch_scout[4]
    )
    xhdl4_spec_map0_5_spec_map_arc_latch_din <= spec_map_arc_d_19_15
    xhdl4_spec_map0_5_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_5_spec_map_itag_latch_scout[5..0],
      xhdl4_spec_map0_6_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_5_spec_map_itag_latch_din <= spec_map_itag_d_27_21
    xhdl4_spec_map0_6_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_6_spec_map_arc_latch_scout[3..0], xhdl4_spec_map0_7_spec_map_arc_latch_scout[4]
    )
    xhdl4_spec_map0_6_spec_map_arc_latch_din <= spec_map_arc_d_14_10
    xhdl4_spec_map0_6_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_6_spec_map_itag_latch_scout[5..0],
      xhdl4_spec_map0_7_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_6_spec_map_itag_latch_din <= spec_map_itag_d_20_14
    xhdl4_spec_map0_7_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_7_spec_map_arc_latch_scout[3..0], xhdl4_spec_map0_8_spec_map_arc_latch_scout[4]
    )
    xhdl4_spec_map0_7_spec_map_arc_latch_din <= spec_map_arc_d_9_5
    xhdl4_spec_map0_7_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_7_spec_map_itag_latch_scout[5..0],
      xhdl4_spec_map0_8_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_7_spec_map_itag_latch_din <= spec_map_itag_d_13_7
    xhdl4_spec_map0_8_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_8_spec_map_arc_latch_scout[3..0],
      xhdl4_spec_map0_0_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_8_spec_map_arc_latch_din <= spec_map_arc_d_4_0
    xhdl4_spec_map0_8_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_8_spec_map_itag_latch_scout[5..0],
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout[4]
    )
    xhdl4_spec_map0_8_spec_map_itag_latch_din <= spec_map_itag_d_6_0
    xhdl5_buffer_pool_lat_0_buffer_pool_latch0_act <= buffer_pool_act_14_14
    xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_0_buffer_pool_latch0_din <= buffer_pool_d_74_70
    xhdl5_buffer_pool_lat_1_buffer_pool_latch0_act <= buffer_pool_act_13_13
    xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_1_buffer_pool_latch0_din <= buffer_pool_d_69_65
    xhdl5_buffer_pool_lat_2_buffer_pool_latch0_act <= buffer_pool_act_12_12
    xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_2_buffer_pool_latch0_din <= buffer_pool_d_64_60
    xhdl5_buffer_pool_lat_3_buffer_pool_latch0_act <= buffer_pool_act_11_11
    xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_3_buffer_pool_latch0_din <= buffer_pool_d_59_55
    xhdl5_buffer_pool_lat_4_buffer_pool_latch0_act <= buffer_pool_act_10_10
    xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_4_buffer_pool_latch0_din <= buffer_pool_d_54_50
    xhdl5_buffer_pool_lat_5_buffer_pool_latch0_act <= buffer_pool_act_9_9
    xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_5_buffer_pool_latch0_din <= buffer_pool_d_49_45
    xhdl5_buffer_pool_lat_6_buffer_pool_latch0_act <= buffer_pool_act_8_8
    xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_6_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_6_buffer_pool_latch0_din <= buffer_pool_d_44_40
    xhdl5_buffer_pool_lat_7_buffer_pool_latch0_act <= buffer_pool_act_7_7
    xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_7_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_7_buffer_pool_latch0_din <= buffer_pool_d_39_35
    xhdl5_buffer_pool_lat_8_buffer_pool_latch0_act <= buffer_pool_act_6_6
    xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_8_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_8_buffer_pool_latch0_din <= buffer_pool_d_34_30
    xhdl5_buffer_pool_lat_9_buffer_pool_latch0_act <= buffer_pool_act_5_5
    xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_9_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_9_buffer_pool_latch0_din <= buffer_pool_d_29_25
    xhdl5_buffer_pool_lat_10_buffer_pool_latch0_act <= buffer_pool_act_4_4
    xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_10_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_10_buffer_pool_latch0_din <= buffer_pool_d_24_20
    xhdl5_buffer_pool_lat_11_buffer_pool_latch0_act <= buffer_pool_act_3_3
    xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_11_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_11_buffer_pool_latch0_din <= buffer_pool_d_19_15
    xhdl5_buffer_pool_lat_12_buffer_pool_latch0_act <= buffer_pool_act_2_2
    xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_12_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_12_buffer_pool_latch0_din <= buffer_pool_d_14_10
    xhdl5_buffer_pool_lat_13_buffer_pool_latch0_act <= buffer_pool_act_1_1
    xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_13_buffer_pool_latch0_scout[3..0],
      xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout[4]
    )
    xhdl5_buffer_pool_lat_13_buffer_pool_latch0_din <= buffer_pool_d_9_5
    xhdl5_buffer_pool_lat_14_buffer_pool_latch0_act <= buffer_pool_act_0_0
    xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scin <= cat(xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout[3..0], read_ptr_latch_scout[4])
    xhdl5_buffer_pool_lat_14_buffer_pool_latch0_din <= buffer_pool_d_4_0
    read_ptr_latch_scin <= cat(read_ptr_latch_scout[3..0], write_ptr_latch_scout[4])
    write_ptr_latch_scin <= cat(write_ptr_latch_scout[3..0], free_cnt_latch_scout[4])
    free_cnt_latch_scin <= cat(free_cnt_latch_scout[3..0], pool_free_0_v_latch_scout)
    pool_free_0_v_latch_scin <= pool_free_0_latch_scout[4]
    pool_free_0_latch_scin <= cat(pool_free_0_latch_scout[3..0], pool_free_1_v_latch_scout)
    pool_free_1_v_latch_scin <= pool_free_1_latch_scout[4]
    pool_free_1_latch_scin <= cat(pool_free_1_latch_scout[3..0], func_scan_in)
    _spec_map_arc_d_4_0_151 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(8, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_8_spec_map_arc_latch_dout)
    _spec_map_arc_d_4_0_152 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(8, width: 32))), spec_1_wr_rename, _spec_map_arc_d_4_0_151)
    spec_map_arc_d_4_0 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_8_comp_map_latch_dout, _spec_map_arc_d_4_0_152)
    _spec_map_arc_d_9_5_153 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(7, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_7_spec_map_arc_latch_dout)
    _spec_map_arc_d_9_5_154 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(7, width: 32))), spec_1_wr_rename, _spec_map_arc_d_9_5_153)
    spec_map_arc_d_9_5 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_7_comp_map_latch_dout, _spec_map_arc_d_9_5_154)
    _spec_map_arc_d_14_10_155 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(6, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_6_spec_map_arc_latch_dout)
    _spec_map_arc_d_14_10_156 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(6, width: 32))), spec_1_wr_rename, _spec_map_arc_d_14_10_155)
    spec_map_arc_d_14_10 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_6_comp_map_latch_dout, _spec_map_arc_d_14_10_156)
    _spec_map_arc_d_19_15_157 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(5, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_5_spec_map_arc_latch_dout)
    _spec_map_arc_d_19_15_158 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(5, width: 32))), spec_1_wr_rename, _spec_map_arc_d_19_15_157)
    spec_map_arc_d_19_15 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_5_comp_map_latch_dout, _spec_map_arc_d_19_15_158)
    _spec_map_arc_d_24_20_159 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(4, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_4_spec_map_arc_latch_dout)
    _spec_map_arc_d_24_20_160 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(4, width: 32))), spec_1_wr_rename, _spec_map_arc_d_24_20_159)
    spec_map_arc_d_24_20 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_4_comp_map_latch_dout, _spec_map_arc_d_24_20_160)
    _spec_map_arc_d_29_25_161 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(3, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_3_spec_map_arc_latch_dout)
    _spec_map_arc_d_29_25_162 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(3, width: 32))), spec_1_wr_rename, _spec_map_arc_d_29_25_161)
    spec_map_arc_d_29_25 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_3_comp_map_latch_dout, _spec_map_arc_d_29_25_162)
    _spec_map_arc_d_34_30_163 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(2, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_2_spec_map_arc_latch_dout)
    _spec_map_arc_d_34_30_164 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(2, width: 32))), spec_1_wr_rename, _spec_map_arc_d_34_30_163)
    spec_map_arc_d_34_30 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_2_comp_map_latch_dout, _spec_map_arc_d_34_30_164)
    _spec_map_arc_d_39_35_165 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(1, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_1_spec_map_arc_latch_dout)
    _spec_map_arc_d_39_35_166 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(1, width: 32))), spec_1_wr_rename, _spec_map_arc_d_39_35_165)
    spec_map_arc_d_39_35 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_1_comp_map_latch_dout, _spec_map_arc_d_39_35_166)
    _spec_map_arc_d_44_40_167 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(0, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_0_spec_map_arc_latch_dout)
    _spec_map_arc_d_44_40_168 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(0, width: 32))), spec_1_wr_rename, _spec_map_arc_d_44_40_167)
    spec_map_arc_d_44_40 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_0_comp_map_latch_dout, _spec_map_arc_d_44_40_168)
    spec_map_arc_d <= cat(
      spec_map_arc_d_44_40, spec_map_arc_d_39_35, spec_map_arc_d_34_30, spec_map_arc_d_29_25,
      spec_map_arc_d_24_20, spec_map_arc_d_19_15, spec_map_arc_d_14_10, spec_map_arc_d_9_5,
      spec_map_arc_d_4_0
    )
    _spec_map_itag_d_6_0_169 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_8_spec_map_itag_latch_dout))
    _spec_map_itag_d_6_0_170 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_8_spec_map_itag_latch_dout))
    _spec_map_itag_d_6_0_171 = mux(_spec_map_itag_d_6_0_169, lit(127, width: 7), mux(_spec_map_itag_d_6_0_170, lit(127, width: 7), xhdl4_spec_map0_8_spec_map_itag_latch_dout))
    _spec_map_itag_d_6_0_172 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(8, width: 32))), spec_0_wr_itag, _spec_map_itag_d_6_0_171)
    _spec_map_itag_d_6_0_173 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(8, width: 32))), spec_1_wr_itag, _spec_map_itag_d_6_0_172)
    spec_map_itag_d_6_0 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_6_0_173)
    _spec_map_itag_d_13_7_174 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_7_spec_map_itag_latch_dout))
    _spec_map_itag_d_13_7_175 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_7_spec_map_itag_latch_dout))
    _spec_map_itag_d_13_7_176 = mux(_spec_map_itag_d_13_7_174, lit(127, width: 7), mux(_spec_map_itag_d_13_7_175, lit(127, width: 7), xhdl4_spec_map0_7_spec_map_itag_latch_dout))
    _spec_map_itag_d_13_7_177 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(7, width: 32))), spec_0_wr_itag, _spec_map_itag_d_13_7_176)
    _spec_map_itag_d_13_7_178 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(7, width: 32))), spec_1_wr_itag, _spec_map_itag_d_13_7_177)
    spec_map_itag_d_13_7 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_13_7_178)
    _spec_map_itag_d_20_14_179 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_6_spec_map_itag_latch_dout))
    _spec_map_itag_d_20_14_180 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_6_spec_map_itag_latch_dout))
    _spec_map_itag_d_20_14_181 = mux(_spec_map_itag_d_20_14_179, lit(127, width: 7), mux(_spec_map_itag_d_20_14_180, lit(127, width: 7), xhdl4_spec_map0_6_spec_map_itag_latch_dout))
    _spec_map_itag_d_20_14_182 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(6, width: 32))), spec_0_wr_itag, _spec_map_itag_d_20_14_181)
    _spec_map_itag_d_20_14_183 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(6, width: 32))), spec_1_wr_itag, _spec_map_itag_d_20_14_182)
    spec_map_itag_d_20_14 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_20_14_183)
    _spec_map_itag_d_27_21_184 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_5_spec_map_itag_latch_dout))
    _spec_map_itag_d_27_21_185 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_5_spec_map_itag_latch_dout))
    _spec_map_itag_d_27_21_186 = mux(_spec_map_itag_d_27_21_184, lit(127, width: 7), mux(_spec_map_itag_d_27_21_185, lit(127, width: 7), xhdl4_spec_map0_5_spec_map_itag_latch_dout))
    _spec_map_itag_d_27_21_187 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(5, width: 32))), spec_0_wr_itag, _spec_map_itag_d_27_21_186)
    _spec_map_itag_d_27_21_188 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(5, width: 32))), spec_1_wr_itag, _spec_map_itag_d_27_21_187)
    spec_map_itag_d_27_21 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_27_21_188)
    _spec_map_itag_d_34_28_189 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_4_spec_map_itag_latch_dout))
    _spec_map_itag_d_34_28_190 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_4_spec_map_itag_latch_dout))
    _spec_map_itag_d_34_28_191 = mux(_spec_map_itag_d_34_28_189, lit(127, width: 7), mux(_spec_map_itag_d_34_28_190, lit(127, width: 7), xhdl4_spec_map0_4_spec_map_itag_latch_dout))
    _spec_map_itag_d_34_28_192 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(4, width: 32))), spec_0_wr_itag, _spec_map_itag_d_34_28_191)
    _spec_map_itag_d_34_28_193 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(4, width: 32))), spec_1_wr_itag, _spec_map_itag_d_34_28_192)
    spec_map_itag_d_34_28 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_34_28_193)
    _spec_map_itag_d_41_35_194 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_3_spec_map_itag_latch_dout))
    _spec_map_itag_d_41_35_195 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_3_spec_map_itag_latch_dout))
    _spec_map_itag_d_41_35_196 = mux(_spec_map_itag_d_41_35_194, lit(127, width: 7), mux(_spec_map_itag_d_41_35_195, lit(127, width: 7), xhdl4_spec_map0_3_spec_map_itag_latch_dout))
    _spec_map_itag_d_41_35_197 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(3, width: 32))), spec_0_wr_itag, _spec_map_itag_d_41_35_196)
    _spec_map_itag_d_41_35_198 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(3, width: 32))), spec_1_wr_itag, _spec_map_itag_d_41_35_197)
    spec_map_itag_d_41_35 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_41_35_198)
    _spec_map_itag_d_48_42_199 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_2_spec_map_itag_latch_dout))
    _spec_map_itag_d_48_42_200 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_2_spec_map_itag_latch_dout))
    _spec_map_itag_d_48_42_201 = mux(_spec_map_itag_d_48_42_199, lit(127, width: 7), mux(_spec_map_itag_d_48_42_200, lit(127, width: 7), xhdl4_spec_map0_2_spec_map_itag_latch_dout))
    _spec_map_itag_d_48_42_202 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(2, width: 32))), spec_0_wr_itag, _spec_map_itag_d_48_42_201)
    _spec_map_itag_d_48_42_203 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(2, width: 32))), spec_1_wr_itag, _spec_map_itag_d_48_42_202)
    spec_map_itag_d_48_42 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_48_42_203)
    _spec_map_itag_d_55_49_204 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_1_spec_map_itag_latch_dout))
    _spec_map_itag_d_55_49_205 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_1_spec_map_itag_latch_dout))
    _spec_map_itag_d_55_49_206 = mux(_spec_map_itag_d_55_49_204, lit(127, width: 7), mux(_spec_map_itag_d_55_49_205, lit(127, width: 7), xhdl4_spec_map0_1_spec_map_itag_latch_dout))
    _spec_map_itag_d_55_49_207 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(1, width: 32))), spec_0_wr_itag, _spec_map_itag_d_55_49_206)
    _spec_map_itag_d_55_49_208 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(1, width: 32))), spec_1_wr_itag, _spec_map_itag_d_55_49_207)
    spec_map_itag_d_55_49 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_55_49_208)
    _spec_map_itag_d_62_56_209 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_0_spec_map_itag_latch_dout))
    _spec_map_itag_d_62_56_210 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_0_spec_map_itag_latch_dout))
    _spec_map_itag_d_62_56_211 = mux(_spec_map_itag_d_62_56_209, lit(127, width: 7), mux(_spec_map_itag_d_62_56_210, lit(127, width: 7), xhdl4_spec_map0_0_spec_map_itag_latch_dout))
    _spec_map_itag_d_62_56_212 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(0, width: 32))), spec_0_wr_itag, _spec_map_itag_d_62_56_211)
    _spec_map_itag_d_62_56_213 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(0, width: 32))), spec_1_wr_itag, _spec_map_itag_d_62_56_212)
    spec_map_itag_d_62_56 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_62_56_213)
    spec_map_itag_d <= cat(
      spec_map_itag_d_62_56, spec_map_itag_d_55_49, spec_map_itag_d_48_42, spec_map_itag_d_41_35,
      spec_map_itag_d_34_28, spec_map_itag_d_27_21, spec_map_itag_d_20_14, spec_map_itag_d_13_7,
      spec_map_itag_d_6_0
    )
    write_ptr_0_0 <= mux((write_ptr_l2.resize(32) == lit(14, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_1_1 <= mux((write_ptr_l2.resize(32) == lit(13, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_2_2 <= mux((write_ptr_l2.resize(32) == lit(12, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_3_3 <= mux((write_ptr_l2.resize(32) == lit(11, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_4_4 <= mux((write_ptr_l2.resize(32) == lit(10, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_5_5 <= mux((write_ptr_l2.resize(32) == lit(9, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_6_6 <= mux((write_ptr_l2.resize(32) == lit(8, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_7_7 <= mux((write_ptr_l2.resize(32) == lit(7, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_8_8 <= mux((write_ptr_l2.resize(32) == lit(6, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_9_9 <= mux((write_ptr_l2.resize(32) == lit(5, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_10_10 <= mux((write_ptr_l2.resize(32) == lit(4, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_11_11 <= mux((write_ptr_l2.resize(32) == lit(3, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_12_12 <= mux((write_ptr_l2.resize(32) == lit(2, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_13_13 <= mux((write_ptr_l2.resize(32) == lit(1, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_14_14 <= mux((write_ptr_l2.resize(32) == lit(0, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr <= cat(
      write_ptr_14_14, write_ptr_13_13, write_ptr_12_12, write_ptr_11_11, write_ptr_10_10,
      write_ptr_9_9, write_ptr_8_8, write_ptr_7_7, write_ptr_6_6, write_ptr_5_5, write_ptr_4_4,
      write_ptr_3_3, write_ptr_2_2, write_ptr_1_1, write_ptr_0_0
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
    buffer_pool_act <= cat(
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
    buffer_pool_d <= cat(
      buffer_pool_d_74_70, buffer_pool_d_69_65, buffer_pool_d_64_60, buffer_pool_d_59_55,
      buffer_pool_d_54_50, buffer_pool_d_49_45, buffer_pool_d_44_40, buffer_pool_d_39_35,
      buffer_pool_d_34_30, buffer_pool_d_29_25, buffer_pool_d_24_20, buffer_pool_d_19_15,
      buffer_pool_d_14_10, buffer_pool_d_9_5, buffer_pool_d_4_0
    )
    read_ptr_0_0 <= (read_ptr_l2.resize(32) == lit(14, width: 32))
    read_ptr_1_1 <= (read_ptr_l2.resize(32) == lit(13, width: 32))
    read_ptr_2_2 <= (read_ptr_l2.resize(32) == lit(12, width: 32))
    read_ptr_3_3 <= (read_ptr_l2.resize(32) == lit(11, width: 32))
    read_ptr_4_4 <= (read_ptr_l2.resize(32) == lit(10, width: 32))
    read_ptr_5_5 <= (read_ptr_l2.resize(32) == lit(9, width: 32))
    read_ptr_6_6 <= (read_ptr_l2.resize(32) == lit(8, width: 32))
    read_ptr_7_7 <= (read_ptr_l2.resize(32) == lit(7, width: 32))
    read_ptr_8_8 <= (read_ptr_l2.resize(32) == lit(6, width: 32))
    read_ptr_9_9 <= (read_ptr_l2.resize(32) == lit(5, width: 32))
    read_ptr_10_10 <= (read_ptr_l2.resize(32) == lit(4, width: 32))
    read_ptr_11_11 <= (read_ptr_l2.resize(32) == lit(3, width: 32))
    read_ptr_12_12 <= (read_ptr_l2.resize(32) == lit(2, width: 32))
    read_ptr_13_13 <= (read_ptr_l2.resize(32) == lit(1, width: 32))
    read_ptr_14_14 <= (read_ptr_l2.resize(32) == lit(0, width: 32))
    read_ptr <= cat(
      read_ptr_14_14, read_ptr_13_13, read_ptr_12_12, read_ptr_11_11, read_ptr_10_10, read_ptr_9_9,
      read_ptr_8_8, read_ptr_7_7, read_ptr_6_6, read_ptr_5_5, read_ptr_4_4, read_ptr_3_3,
      read_ptr_2_2, read_ptr_1_1, read_ptr_0_0
    )
    sov <= cat(
      xhdl3_comp_map0_0_comp_map_latch_scout, xhdl3_comp_map0_1_comp_map_latch_scout,
      xhdl3_comp_map0_2_comp_map_latch_scout, xhdl3_comp_map0_3_comp_map_latch_scout,
      xhdl3_comp_map0_4_comp_map_latch_scout, xhdl3_comp_map0_5_comp_map_latch_scout,
      xhdl3_comp_map0_6_comp_map_latch_scout, xhdl3_comp_map0_7_comp_map_latch_scout,
      xhdl3_comp_map0_8_comp_map_latch_scout, xhdl4_spec_map0_0_spec_map_arc_latch_scout,
      xhdl4_spec_map0_1_spec_map_arc_latch_scout, xhdl4_spec_map0_2_spec_map_arc_latch_scout,
      xhdl4_spec_map0_3_spec_map_arc_latch_scout, xhdl4_spec_map0_4_spec_map_arc_latch_scout,
      xhdl4_spec_map0_5_spec_map_arc_latch_scout, xhdl4_spec_map0_6_spec_map_arc_latch_scout,
      xhdl4_spec_map0_7_spec_map_arc_latch_scout, xhdl4_spec_map0_8_spec_map_arc_latch_scout,
      xhdl4_spec_map0_0_spec_map_itag_latch_scout, xhdl4_spec_map0_1_spec_map_itag_latch_scout,
      xhdl4_spec_map0_2_spec_map_itag_latch_scout, xhdl4_spec_map0_3_spec_map_itag_latch_scout,
      xhdl4_spec_map0_4_spec_map_itag_latch_scout, xhdl4_spec_map0_5_spec_map_itag_latch_scout,
      xhdl4_spec_map0_6_spec_map_itag_latch_scout, xhdl4_spec_map0_7_spec_map_itag_latch_scout,
      xhdl4_spec_map0_8_spec_map_itag_latch_scout, xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout,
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
      xhdl5_buffer_pool_lat_14_buffer_pool_latch0_scout, read_ptr_latch_scout, write_ptr_latch_scout,
      free_cnt_latch_scout, pool_free_0_v_latch_scout, pool_free_0_latch_scout,
      pool_free_1_v_latch_scout, pool_free_1_latch_scout
    )
    comp_map_l2 <= cat(
      xhdl3_comp_map0_0_comp_map_latch_dout, xhdl3_comp_map0_1_comp_map_latch_dout,
      xhdl3_comp_map0_2_comp_map_latch_dout, xhdl3_comp_map0_3_comp_map_latch_dout,
      xhdl3_comp_map0_4_comp_map_latch_dout, xhdl3_comp_map0_5_comp_map_latch_dout,
      xhdl3_comp_map0_6_comp_map_latch_dout, xhdl3_comp_map0_7_comp_map_latch_dout,
      xhdl3_comp_map0_8_comp_map_latch_dout
    )
    spec_map_arc_l2 <= cat(
      xhdl4_spec_map0_0_spec_map_arc_latch_dout, xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      xhdl4_spec_map0_2_spec_map_arc_latch_dout, xhdl4_spec_map0_3_spec_map_arc_latch_dout,
      xhdl4_spec_map0_4_spec_map_arc_latch_dout, xhdl4_spec_map0_5_spec_map_arc_latch_dout,
      xhdl4_spec_map0_6_spec_map_arc_latch_dout, xhdl4_spec_map0_7_spec_map_arc_latch_dout,
      xhdl4_spec_map0_8_spec_map_arc_latch_dout
    )
    spec_map_itag_l2 <= cat(
      xhdl4_spec_map0_0_spec_map_itag_latch_dout, xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      xhdl4_spec_map0_2_spec_map_itag_latch_dout, xhdl4_spec_map0_3_spec_map_itag_latch_dout,
      xhdl4_spec_map0_4_spec_map_itag_latch_dout, xhdl4_spec_map0_5_spec_map_itag_latch_dout,
      xhdl4_spec_map0_6_spec_map_itag_latch_dout, xhdl4_spec_map0_7_spec_map_itag_latch_dout,
      xhdl4_spec_map0_8_spec_map_itag_latch_dout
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
      xhdl5_buffer_pool_lat_14_buffer_pool_latch0_dout
    )
  end
end

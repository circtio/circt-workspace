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
class IuqRnMap443 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_rn_map_443"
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
  output :next_reg_a, width: 3
  output :next_reg_b_val
  output :next_reg_b, width: 3
  input :src1_a, width: 3
  output :src1_p, width: 3
  output :src1_itag, width: 7
  input :src2_a, width: 3
  output :src2_p, width: 3
  output :src2_itag, width: 7
  input :src3_a, width: 3
  output :src3_p, width: 3
  output :src3_itag, width: 7
  input :src4_a, width: 3
  output :src4_p, width: 3
  output :src4_itag, width: 7
  input :src5_a, width: 3
  output :src5_p, width: 3
  output :src5_itag, width: 7
  input :src6_a, width: 3
  output :src6_p, width: 3
  output :src6_itag, width: 7
  input :comp_0_wr_val
  input :comp_0_wr_arc, width: 3
  input :comp_0_wr_rename, width: 3
  input :comp_0_wr_itag, width: 7
  input :comp_1_wr_val
  input :comp_1_wr_arc, width: 3
  input :comp_1_wr_rename, width: 3
  input :comp_1_wr_itag, width: 7
  input :spec_0_wr_val
  input :spec_0_wr_val_fast
  input :spec_0_wr_arc, width: 3
  input :spec_0_wr_rename, width: 3
  input :spec_0_wr_itag, width: 7
  input :spec_1_dep_hit_s1
  input :spec_1_dep_hit_s2
  input :spec_1_dep_hit_s3
  input :spec_1_wr_val
  input :spec_1_wr_val_fast
  input :spec_1_wr_arc, width: 3
  input :spec_1_wr_rename, width: 3
  input :spec_1_wr_itag, width: 7
  input :flush_map

  wire :siv, width: 61
  wire :sov, width: 61
  wire :tidn
  wire :tiup
  wire :comp_map_act
  wire :comp_map_d, width: 6
  wire :comp_map_l2, width: 6
  wire :spec_map_arc_act
  wire :spec_map_arc_d, width: 6
  wire :spec_map_arc_l2, width: 6
  wire :spec_map_itag_act
  wire :spec_map_itag_d, width: 14
  wire :spec_map_itag_l2, width: 14
  wire :buffer_pool_act, width: 6
  wire :buffer_pool_d, width: 18
  wire :buffer_pool_l2, width: 18
  wire :read_ptr_act
  wire :read_ptr_d, width: 3
  wire :read_ptr_l2, width: 3
  wire :read_ptr_inc, width: 3
  wire :read_ptr, width: 6
  wire :read_ptr_p1, width: 6
  wire :write_ptr_act
  wire :write_ptr_d, width: 3
  wire :write_ptr_l2, width: 3
  wire :write_ptr, width: 6
  wire :write_ptr_p1, width: 6
  wire :write_ptr_value, width: 3
  wire :free_cnt_act
  wire :free_cnt_d, width: 3
  wire :free_cnt_l2, width: 3
  wire :pool_free_0_v_d
  wire :pool_free_0_v_l2
  wire :pool_free_0_d, width: 3
  wire :pool_free_0_l2, width: 3
  wire :pool_free_1_v_d
  wire :pool_free_1_v_l2
  wire :pool_free_1_d, width: 3
  wire :pool_free_1_l2, width: 3
  wire :src4_temp_p, width: 3
  wire :src5_temp_p, width: 3
  wire :src6_temp_p, width: 3
  wire :src4_temp_itag, width: 7
  wire :src5_temp_itag, width: 7
  wire :src6_temp_itag, width: 7
  wire :read_ptr_inc0_inc, width: 2
  wire :write_ptr_inc0_inc, width: 2
  wire :xhdl3_comp_map0_0_comp_map_latch_scin, width: 3
  wire :xhdl3_comp_map0_0_comp_map_latch_din, width: 3
  wire :xhdl3_comp_map0_0_comp_map_latch_scout, width: 3
  wire :xhdl3_comp_map0_0_comp_map_latch_dout, width: 3
  wire :xhdl3_comp_map0_1_comp_map_latch_scin, width: 3
  wire :xhdl3_comp_map0_1_comp_map_latch_din, width: 3
  wire :xhdl3_comp_map0_1_comp_map_latch_scout, width: 3
  wire :xhdl3_comp_map0_1_comp_map_latch_dout, width: 3
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_scin, width: 3
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_din, width: 3
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_scout, width: 3
  wire :xhdl4_spec_map0_0_spec_map_arc_latch_dout, width: 3
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_0_spec_map_itag_latch_dout, width: 7
  wire :xhdl4_spec_map0_1_spec_map_arc_latch_scin, width: 3
  wire :xhdl4_spec_map0_1_spec_map_arc_latch_din, width: 3
  wire :xhdl4_spec_map0_1_spec_map_arc_latch_scout, width: 3
  wire :xhdl4_spec_map0_1_spec_map_arc_latch_dout, width: 3
  wire :xhdl4_spec_map0_1_spec_map_itag_latch_scin, width: 7
  wire :xhdl4_spec_map0_1_spec_map_itag_latch_din, width: 7
  wire :xhdl4_spec_map0_1_spec_map_itag_latch_scout, width: 7
  wire :xhdl4_spec_map0_1_spec_map_itag_latch_dout, width: 7
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scin, width: 3
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_din, width: 3
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout, width: 3
  wire :xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout, width: 3
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scin, width: 3
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_din, width: 3
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout, width: 3
  wire :xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout, width: 3
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scin, width: 3
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_din, width: 3
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout, width: 3
  wire :xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout, width: 3
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scin, width: 3
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_din, width: 3
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout, width: 3
  wire :xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout, width: 3
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scin, width: 3
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_din, width: 3
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout, width: 3
  wire :xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout, width: 3
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_act
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scin, width: 3
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_din, width: 3
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout, width: 3
  wire :xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout, width: 3
  wire :read_ptr_latch_scin, width: 3
  wire :read_ptr_latch_scout, width: 3
  wire :write_ptr_latch_scin, width: 3
  wire :write_ptr_latch_scout, width: 3
  wire :free_cnt_latch_scin, width: 3
  wire :free_cnt_latch_scout, width: 3
  wire :pool_free_0_v_latch_scin
  wire :pool_free_0_v_latch_scout
  wire :pool_free_0_latch_scin, width: 3
  wire :pool_free_0_latch_scout, width: 3
  wire :pool_free_1_v_latch_scin
  wire :pool_free_1_v_latch_scout
  wire :pool_free_1_latch_scin, width: 3
  wire :pool_free_1_latch_scout, width: 3
  wire :spec_map_arc_d_2_0, width: 3
  wire :spec_map_arc_d_5_3, width: 3
  wire :spec_map_itag_d_6_0, width: 7
  wire :spec_map_itag_d_13_7, width: 7
  wire :write_ptr_0_0
  wire :write_ptr_1_1
  wire :write_ptr_2_2
  wire :write_ptr_3_3
  wire :write_ptr_4_4
  wire :write_ptr_5_5
  wire :buffer_pool_act_0_0
  wire :buffer_pool_act_1_1
  wire :buffer_pool_act_2_2
  wire :buffer_pool_act_3_3
  wire :buffer_pool_act_4_4
  wire :buffer_pool_act_5_5
  wire :buffer_pool_d_2_0, width: 3
  wire :buffer_pool_d_5_3, width: 3
  wire :buffer_pool_d_8_6, width: 3
  wire :buffer_pool_d_11_9, width: 3
  wire :buffer_pool_d_14_12, width: 3
  wire :buffer_pool_d_17_15, width: 3
  wire :read_ptr_0_0
  wire :read_ptr_1_1
  wire :read_ptr_2_2
  wire :read_ptr_3_3
  wire :read_ptr_4_4
  wire :read_ptr_5_5

  instance :read_ptr_inc0, IuqRnMapInc617
  port :read_ptr_inc0_inc => [:read_ptr_inc0, :inc]
  port :read_ptr_l2 => [:read_ptr_inc0, :i]
  port [:read_ptr_inc0, :o] => :read_ptr_inc

  instance :write_ptr_inc0, IuqRnMapInc617
  port :write_ptr_inc0_inc => [:write_ptr_inc0, :inc]
  port :write_ptr_l2 => [:write_ptr_inc0, :i]
  port [:write_ptr_inc0, :o] => :write_ptr_d

  instance :xhdl3_comp_map0_0_comp_map_latch, TriRlmregP22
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

  instance :xhdl3_comp_map0_1_comp_map_latch, TriRlmregP618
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

  instance :xhdl4_spec_map0_0_spec_map_arc_latch, TriRlmregP22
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

  instance :xhdl4_spec_map0_1_spec_map_arc_latch, TriRlmregP618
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

  instance :xhdl5_buffer_pool_lat_0_buffer_pool_latch0, TriRlmregP619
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

  instance :xhdl5_buffer_pool_lat_1_buffer_pool_latch0, TriRlmregP102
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

  instance :xhdl5_buffer_pool_lat_2_buffer_pool_latch0, TriRlmregP440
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

  instance :xhdl5_buffer_pool_lat_3_buffer_pool_latch0, TriRlmregP620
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

  instance :xhdl5_buffer_pool_lat_4_buffer_pool_latch0, TriRlmregP249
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

  instance :xhdl5_buffer_pool_lat_5_buffer_pool_latch0, TriRlmregP75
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

  instance :read_ptr_latch, TriRlmregP22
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

  instance :write_ptr_latch, TriRlmregP22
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

  instance :free_cnt_latch, TriRlmregP249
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

  instance :pool_free_0_latch, TriRlmregP22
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

  instance :pool_free_1_latch, TriRlmregP22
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
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 3), width: 3)
    src2_p <= case_expr(src2_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 3), width: 3)
    src3_p <= case_expr(src3_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 3), width: 3)
    src4_temp_p <= case_expr(src4_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 3), width: 3)
    src5_temp_p <= case_expr(src5_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 3), width: 3)
    src6_temp_p <= case_expr(src6_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_arc_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_arc_latch_dout
    }, default: lit(0, width: 3), width: 3)
    src4_p <= mux(spec_1_dep_hit_s1, spec_0_wr_rename, src4_temp_p)
    src5_p <= mux(spec_1_dep_hit_s2, spec_0_wr_rename, src5_temp_p)
    src6_p <= mux(spec_1_dep_hit_s3, spec_0_wr_rename, src6_temp_p)
    src1_itag <= case_expr(src1_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src2_itag <= case_expr(src2_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src3_itag <= case_expr(src3_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src4_temp_itag <= case_expr(src4_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src5_temp_itag <= case_expr(src5_a.resize(32), {
      1 => xhdl4_spec_map0_1_spec_map_itag_latch_dout,
      0 => xhdl4_spec_map0_0_spec_map_itag_latch_dout
    }, default: lit(0, width: 7), width: 7)
    src6_temp_itag <= case_expr(src6_a.resize(32), {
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
    pool_free_0_v_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), lit(1, width: 1), _pool_free_0_v_d_3)
    _pool_free_0_d_4 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 3))
    _pool_free_0_d_5 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), xhdl3_comp_map0_0_comp_map_latch_dout, _pool_free_0_d_4)
    _pool_free_0_d_6 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), xhdl3_comp_map0_1_comp_map_latch_dout, _pool_free_0_d_5)
    pool_free_0_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), xhdl3_comp_map0_1_comp_map_latch_dout, _pool_free_0_d_6)
    _pool_free_1_v_d_7 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), lit(1, width: 1), ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(0, width: 32))))
    _pool_free_1_v_d_8 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(1, width: 32))), lit(1, width: 1), _pool_free_1_v_d_7)
    pool_free_1_v_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), lit(1, width: 1), _pool_free_1_v_d_8)
    _pool_free_1_d_9 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(0, width: 32))), xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 3))
    _pool_free_1_d_10 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), comp_0_wr_rename, _pool_free_1_d_9)
    _pool_free_1_d_11 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(1, width: 32))), xhdl3_comp_map0_1_comp_map_latch_dout, _pool_free_1_d_10)
    pool_free_1_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), comp_0_wr_rename, _pool_free_1_d_11)
    _comp_map_d_12 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), cat(comp_0_wr_rename, cat(xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 3))[2..0]), cat(xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 3)))
    _comp_map_d_13 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(0, width: 32))), cat(comp_1_wr_rename, _comp_map_d_12[2..0]), _comp_map_d_12)
    _comp_map_d_14 = mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(0, width: 32))), cat(comp_1_wr_rename, cat(xhdl3_comp_map0_0_comp_map_latch_dout, lit(0, width: 3))[2..0]), _comp_map_d_13)
    _comp_map_d_15 = mux(((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), cat(cat(_comp_map_d_14[5..3], xhdl3_comp_map0_1_comp_map_latch_dout)[5..3], comp_0_wr_rename), cat(_comp_map_d_14[5..3], xhdl3_comp_map0_1_comp_map_latch_dout))
    _comp_map_d_16 = mux(((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_arc.resize(32) == lit(1, width: 32))), cat(_comp_map_d_15[5..3], comp_1_wr_rename), _comp_map_d_15)
    comp_map_d <= mux((_pool_free_0_v_d_1 & (comp_0_wr_arc.resize(32) == lit(1, width: 32))), cat(cat(_comp_map_d_14[5..3], xhdl3_comp_map0_1_comp_map_latch_dout)[5..3], comp_1_wr_rename), _comp_map_d_16)
    spec_map_arc_act <= ((flush_map | spec_0_wr_val_fast) | spec_1_wr_val_fast)
    spec_map_itag_act <= lit(1, width: 1)
    _write_ptr_p1_17 = cat(
      write_ptr_0_0, cat(write_ptr_5_5, write_ptr_4_4, write_ptr_3_3, write_ptr_2_2, write_ptr_1_1)
    )
    write_ptr_p1 <= ((pool_free_0_v_l2 & pool_free_1_v_l2).replicate(6) & _write_ptr_p1_17)
    write_ptr_value <= mux((cat(pool_free_0_v_l2, pool_free_1_v_l2) == lit(1, width: 2)), pool_free_1_l2, pool_free_0_l2)
    read_ptr_act <= ((take_a | take_b) | flush_map)
    read_ptr_d <= mux((flush_map == lit(0, width: 1)), read_ptr_inc, write_ptr_l2)
    write_ptr_act <= (pool_free_0_v_l2 | pool_free_1_v_l2)
    free_cnt_act <= ((((flush_map | take_a) | take_b) | pool_free_0_v_l2) | pool_free_1_v_l2)
    _free_cnt_d_18 = (((take_a == lit(1, width: 1)) & (take_b == lit(1, width: 1))) & (pool_free_0_v_l2 == lit(0, width: 1)))
    _free_cnt_d_19 = (((take_a == lit(1, width: 1)) & (take_b == lit(0, width: 1))) & (pool_free_0_v_l2 == lit(0, width: 1)))
    _free_cnt_d_20 = (((take_a == lit(1, width: 1)) & (take_b == lit(1, width: 1))) & ((pool_free_0_v_l2 == lit(1, width: 1)) ^ (pool_free_1_v_l2 == lit(1, width: 1))))
    _free_cnt_d_21 = (((take_a == lit(0, width: 1)) & (pool_free_0_v_l2 == lit(1, width: 1))) & (pool_free_1_v_l2 == lit(1, width: 1)))
    _free_cnt_d_22 = ((take_a == lit(0, width: 1)) & ((pool_free_0_v_l2 == lit(1, width: 1)) ^ (pool_free_1_v_l2 == lit(1, width: 1))))
    _free_cnt_d_23 = (((take_a == lit(1, width: 1)) & (take_b == lit(0, width: 1))) & (pool_free_0_v_l2 == lit(1, width: 1)))
    _free_cnt_d_24 = mux((_free_cnt_d_22 | (_free_cnt_d_23 & (pool_free_1_v_l2 == lit(1, width: 1)))), (free_cnt_l2 + lit(1, width: 3)).resize(3), free_cnt_l2)
    _free_cnt_d_25 = mux(((_free_cnt_d_19 & (pool_free_1_v_l2 == lit(0, width: 1))) | _free_cnt_d_20), (free_cnt_l2 - lit(1, width: 3)), mux(_free_cnt_d_21, (free_cnt_l2 + lit(2, width: 3)).resize(3), _free_cnt_d_24))
    _free_cnt_d_26 = mux((_free_cnt_d_18 & (pool_free_1_v_l2 == lit(0, width: 1))), (free_cnt_l2 - lit(2, width: 3)), _free_cnt_d_25)
    free_cnt_d <= mux((flush_map == lit(1, width: 1)), lit(6, width: 3), _free_cnt_d_26)
    read_ptr_p1 <= cat(read_ptr_0_0, cat(read_ptr_5_5, read_ptr_4_4, read_ptr_3_3, read_ptr_2_2, read_ptr_1_1))
    next_reg_a_val <= (~(free_cnt_l2.resize(32) == lit(0, width: 32)))
    next_reg_b_val <= (~(free_cnt_l2.resize(32) == lit(1, width: 32)))
    _next_reg_a_27 = mux((read_ptr_5_5 == lit(1, width: 1)), xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout, lit(0, width: 3))
    _next_reg_a_28 = mux((read_ptr_4_4 == lit(1, width: 1)), xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout, _next_reg_a_27)
    _next_reg_a_29 = mux((read_ptr_3_3 == lit(1, width: 1)), xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout, _next_reg_a_28)
    _next_reg_a_30 = mux((read_ptr_2_2 == lit(1, width: 1)), xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout, _next_reg_a_29)
    _next_reg_a_31 = mux((read_ptr_1_1 == lit(1, width: 1)), xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout, _next_reg_a_30)
    next_reg_a <= mux((read_ptr_0_0 == lit(1, width: 1)), xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout, _next_reg_a_31)
    _next_reg_b_32 = mux((read_ptr_p1[5] == lit(1, width: 1)), xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout, lit(0, width: 3))
    _next_reg_b_33 = mux((read_ptr_p1[4] == lit(1, width: 1)), xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout, _next_reg_b_32)
    _next_reg_b_34 = mux((read_ptr_p1[3] == lit(1, width: 1)), xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout, _next_reg_b_33)
    _next_reg_b_35 = mux((read_ptr_p1[2] == lit(1, width: 1)), xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout, _next_reg_b_34)
    _next_reg_b_36 = mux((read_ptr_p1[1] == lit(1, width: 1)), xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout, _next_reg_b_35)
    next_reg_b <= mux((read_ptr_p1[0] == lit(1, width: 1)), xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout, _next_reg_b_36)
    _siv_37 = cat(
      xhdl3_comp_map0_0_comp_map_latch_scout[1..0], xhdl3_comp_map0_1_comp_map_latch_scout,
      xhdl4_spec_map0_0_spec_map_arc_latch_scout, xhdl4_spec_map0_1_spec_map_arc_latch_scout,
      xhdl4_spec_map0_0_spec_map_itag_latch_scout, xhdl4_spec_map0_1_spec_map_itag_latch_scout,
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout, read_ptr_latch_scout, write_ptr_latch_scout,
      free_cnt_latch_scout, pool_free_0_v_latch_scout, pool_free_0_latch_scout,
      pool_free_1_v_latch_scout, pool_free_1_latch_scout
    )
    siv <= cat(_siv_37, func_scan_in)
    func_scan_out <= xhdl3_comp_map0_0_comp_map_latch_scout[2]
    read_ptr_inc0_inc <= cat(take_a, take_b)
    write_ptr_inc0_inc <= cat(pool_free_0_v_l2, pool_free_1_v_l2)
    xhdl3_comp_map0_0_comp_map_latch_scin <= cat(xhdl3_comp_map0_0_comp_map_latch_scout[1..0], xhdl3_comp_map0_1_comp_map_latch_scout[2])
    xhdl3_comp_map0_0_comp_map_latch_din <= comp_map_d[5..3]
    xhdl3_comp_map0_1_comp_map_latch_scin <= cat(
      xhdl3_comp_map0_1_comp_map_latch_scout[1..0], xhdl4_spec_map0_0_spec_map_arc_latch_scout[2]
    )
    xhdl3_comp_map0_1_comp_map_latch_din <= comp_map_d[2..0]
    xhdl4_spec_map0_0_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_0_spec_map_arc_latch_scout[1..0], xhdl4_spec_map0_1_spec_map_arc_latch_scout[2]
    )
    xhdl4_spec_map0_0_spec_map_arc_latch_din <= spec_map_arc_d_5_3
    xhdl4_spec_map0_0_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_0_spec_map_itag_latch_scout[5..0],
      xhdl4_spec_map0_1_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_0_spec_map_itag_latch_din <= spec_map_itag_d_13_7
    xhdl4_spec_map0_1_spec_map_arc_latch_scin <= cat(
      xhdl4_spec_map0_1_spec_map_arc_latch_scout[1..0],
      xhdl4_spec_map0_0_spec_map_itag_latch_scout[6]
    )
    xhdl4_spec_map0_1_spec_map_arc_latch_din <= spec_map_arc_d_2_0
    xhdl4_spec_map0_1_spec_map_itag_latch_scin <= cat(
      xhdl4_spec_map0_1_spec_map_itag_latch_scout[5..0],
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout[2]
    )
    xhdl4_spec_map0_1_spec_map_itag_latch_din <= spec_map_itag_d_6_0
    xhdl5_buffer_pool_lat_0_buffer_pool_latch0_act <= buffer_pool_act_5_5
    xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout[1..0],
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout[2]
    )
    xhdl5_buffer_pool_lat_0_buffer_pool_latch0_din <= buffer_pool_d_17_15
    xhdl5_buffer_pool_lat_1_buffer_pool_latch0_act <= buffer_pool_act_4_4
    xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout[1..0],
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout[2]
    )
    xhdl5_buffer_pool_lat_1_buffer_pool_latch0_din <= buffer_pool_d_14_12
    xhdl5_buffer_pool_lat_2_buffer_pool_latch0_act <= buffer_pool_act_3_3
    xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout[1..0],
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout[2]
    )
    xhdl5_buffer_pool_lat_2_buffer_pool_latch0_din <= buffer_pool_d_11_9
    xhdl5_buffer_pool_lat_3_buffer_pool_latch0_act <= buffer_pool_act_2_2
    xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout[1..0],
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout[2]
    )
    xhdl5_buffer_pool_lat_3_buffer_pool_latch0_din <= buffer_pool_d_8_6
    xhdl5_buffer_pool_lat_4_buffer_pool_latch0_act <= buffer_pool_act_1_1
    xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scin <= cat(
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout[1..0],
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout[2]
    )
    xhdl5_buffer_pool_lat_4_buffer_pool_latch0_din <= buffer_pool_d_5_3
    xhdl5_buffer_pool_lat_5_buffer_pool_latch0_act <= buffer_pool_act_0_0
    xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scin <= cat(xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout[1..0], read_ptr_latch_scout[2])
    xhdl5_buffer_pool_lat_5_buffer_pool_latch0_din <= buffer_pool_d_2_0
    read_ptr_latch_scin <= cat(read_ptr_latch_scout[1..0], write_ptr_latch_scout[2])
    write_ptr_latch_scin <= cat(write_ptr_latch_scout[1..0], free_cnt_latch_scout[2])
    free_cnt_latch_scin <= cat(free_cnt_latch_scout[1..0], pool_free_0_v_latch_scout)
    pool_free_0_v_latch_scin <= pool_free_0_latch_scout[2]
    pool_free_0_latch_scin <= cat(pool_free_0_latch_scout[1..0], pool_free_1_v_latch_scout)
    pool_free_1_v_latch_scin <= pool_free_1_latch_scout[2]
    pool_free_1_latch_scin <= cat(pool_free_1_latch_scout[1..0], func_scan_in)
    _spec_map_arc_d_2_0_38 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(1, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_1_spec_map_arc_latch_dout)
    _spec_map_arc_d_2_0_39 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(1, width: 32))), spec_1_wr_rename, _spec_map_arc_d_2_0_38)
    spec_map_arc_d_2_0 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_1_comp_map_latch_dout, _spec_map_arc_d_2_0_39)
    _spec_map_arc_d_5_3_40 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(0, width: 32))), spec_0_wr_rename, xhdl4_spec_map0_0_spec_map_arc_latch_dout)
    _spec_map_arc_d_5_3_41 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(0, width: 32))), spec_1_wr_rename, _spec_map_arc_d_5_3_40)
    spec_map_arc_d_5_3 <= mux((flush_map == lit(1, width: 1)), xhdl3_comp_map0_0_comp_map_latch_dout, _spec_map_arc_d_5_3_41)
    spec_map_arc_d <= cat(spec_map_arc_d_5_3, spec_map_arc_d_2_0)
    _spec_map_itag_d_6_0_42 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_1_spec_map_itag_latch_dout))
    _spec_map_itag_d_6_0_43 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_1_spec_map_itag_latch_dout))
    _spec_map_itag_d_6_0_44 = mux(_spec_map_itag_d_6_0_42, lit(127, width: 7), mux(_spec_map_itag_d_6_0_43, lit(127, width: 7), xhdl4_spec_map0_1_spec_map_itag_latch_dout))
    _spec_map_itag_d_6_0_45 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(1, width: 32))), spec_0_wr_itag, _spec_map_itag_d_6_0_44)
    _spec_map_itag_d_6_0_46 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(1, width: 32))), spec_1_wr_itag, _spec_map_itag_d_6_0_45)
    spec_map_itag_d_6_0 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_6_0_46)
    _spec_map_itag_d_13_7_47 = ((comp_1_wr_val == lit(1, width: 1)) & (comp_1_wr_itag == xhdl4_spec_map0_0_spec_map_itag_latch_dout))
    _spec_map_itag_d_13_7_48 = ((comp_0_wr_val == lit(1, width: 1)) & (comp_0_wr_itag == xhdl4_spec_map0_0_spec_map_itag_latch_dout))
    _spec_map_itag_d_13_7_49 = mux(_spec_map_itag_d_13_7_47, lit(127, width: 7), mux(_spec_map_itag_d_13_7_48, lit(127, width: 7), xhdl4_spec_map0_0_spec_map_itag_latch_dout))
    _spec_map_itag_d_13_7_50 = mux(((spec_0_wr_val == lit(1, width: 1)) & (spec_0_wr_arc.resize(32) == lit(0, width: 32))), spec_0_wr_itag, _spec_map_itag_d_13_7_49)
    _spec_map_itag_d_13_7_51 = mux(((spec_1_wr_val == lit(1, width: 1)) & (spec_1_wr_arc.resize(32) == lit(0, width: 32))), spec_1_wr_itag, _spec_map_itag_d_13_7_50)
    spec_map_itag_d_13_7 <= mux((flush_map == lit(1, width: 1)), lit(127, width: 7), _spec_map_itag_d_13_7_51)
    spec_map_itag_d <= cat(spec_map_itag_d_13_7, spec_map_itag_d_6_0)
    write_ptr_0_0 <= mux((write_ptr_l2.resize(32) == lit(5, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_1_1 <= mux((write_ptr_l2.resize(32) == lit(4, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_2_2 <= mux((write_ptr_l2.resize(32) == lit(3, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_3_3 <= mux((write_ptr_l2.resize(32) == lit(2, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_4_4 <= mux((write_ptr_l2.resize(32) == lit(1, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr_5_5 <= mux((write_ptr_l2.resize(32) == lit(0, width: 32)), (pool_free_0_v_l2 | pool_free_1_v_l2), lit(0, width: 1))
    write_ptr <= cat(write_ptr_5_5, write_ptr_4_4, write_ptr_3_3, write_ptr_2_2, write_ptr_1_1, write_ptr_0_0)
    buffer_pool_act_0_0 <= (write_ptr_0_0 | write_ptr_p1[0])
    buffer_pool_act_1_1 <= (write_ptr_1_1 | write_ptr_p1[1])
    buffer_pool_act_2_2 <= (write_ptr_2_2 | write_ptr_p1[2])
    buffer_pool_act_3_3 <= (write_ptr_3_3 | write_ptr_p1[3])
    buffer_pool_act_4_4 <= (write_ptr_4_4 | write_ptr_p1[4])
    buffer_pool_act_5_5 <= (write_ptr_5_5 | write_ptr_p1[5])
    buffer_pool_act <= cat(
      buffer_pool_act_5_5, buffer_pool_act_4_4, buffer_pool_act_3_3, buffer_pool_act_2_2,
      buffer_pool_act_1_1, buffer_pool_act_0_0
    )
    buffer_pool_d_2_0 <= ((write_ptr_0_0.replicate(3) & write_ptr_value) | (write_ptr_p1[0].replicate(3) & pool_free_1_l2))
    buffer_pool_d_5_3 <= ((write_ptr_1_1.replicate(3) & write_ptr_value) | (write_ptr_p1[1].replicate(3) & pool_free_1_l2))
    buffer_pool_d_8_6 <= ((write_ptr_2_2.replicate(3) & write_ptr_value) | (write_ptr_p1[2].replicate(3) & pool_free_1_l2))
    buffer_pool_d_11_9 <= ((write_ptr_3_3.replicate(3) & write_ptr_value) | (write_ptr_p1[3].replicate(3) & pool_free_1_l2))
    buffer_pool_d_14_12 <= ((write_ptr_4_4.replicate(3) & write_ptr_value) | (write_ptr_p1[4].replicate(3) & pool_free_1_l2))
    buffer_pool_d_17_15 <= ((write_ptr_5_5.replicate(3) & write_ptr_value) | (write_ptr_p1[5].replicate(3) & pool_free_1_l2))
    buffer_pool_d <= cat(
      buffer_pool_d_17_15, buffer_pool_d_14_12, buffer_pool_d_11_9, buffer_pool_d_8_6,
      buffer_pool_d_5_3, buffer_pool_d_2_0
    )
    read_ptr_0_0 <= (read_ptr_l2.resize(32) == lit(5, width: 32))
    read_ptr_1_1 <= (read_ptr_l2.resize(32) == lit(4, width: 32))
    read_ptr_2_2 <= (read_ptr_l2.resize(32) == lit(3, width: 32))
    read_ptr_3_3 <= (read_ptr_l2.resize(32) == lit(2, width: 32))
    read_ptr_4_4 <= (read_ptr_l2.resize(32) == lit(1, width: 32))
    read_ptr_5_5 <= (read_ptr_l2.resize(32) == lit(0, width: 32))
    read_ptr <= cat(read_ptr_5_5, read_ptr_4_4, read_ptr_3_3, read_ptr_2_2, read_ptr_1_1, read_ptr_0_0)
    sov <= cat(
      xhdl3_comp_map0_0_comp_map_latch_scout, xhdl3_comp_map0_1_comp_map_latch_scout,
      xhdl4_spec_map0_0_spec_map_arc_latch_scout, xhdl4_spec_map0_1_spec_map_arc_latch_scout,
      xhdl4_spec_map0_0_spec_map_itag_latch_scout, xhdl4_spec_map0_1_spec_map_itag_latch_scout,
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_scout,
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_scout, read_ptr_latch_scout, write_ptr_latch_scout,
      free_cnt_latch_scout, pool_free_0_v_latch_scout, pool_free_0_latch_scout,
      pool_free_1_v_latch_scout, pool_free_1_latch_scout
    )
    comp_map_l2 <= cat(xhdl3_comp_map0_0_comp_map_latch_dout, xhdl3_comp_map0_1_comp_map_latch_dout)
    spec_map_arc_l2 <= cat(xhdl4_spec_map0_0_spec_map_arc_latch_dout, xhdl4_spec_map0_1_spec_map_arc_latch_dout)
    spec_map_itag_l2 <= cat(xhdl4_spec_map0_0_spec_map_itag_latch_dout, xhdl4_spec_map0_1_spec_map_itag_latch_dout)
    buffer_pool_l2 <= cat(
      xhdl5_buffer_pool_lat_0_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_1_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_2_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_3_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_4_buffer_pool_latch0_dout,
      xhdl5_buffer_pool_lat_5_buffer_pool_latch0_dout
    )
  end
end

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
# //  Description:  XU LSU Load Data Rotator
# //
# //*****************************************************************************
#
# // ##########################################################################################
# // Contents
# // 1) 16 bit Unaligned Rotate to the Right Rotator
# // 2) Little/Big Endian Support
# // ##########################################################################################

# dev/verilog/trilib/tri_lq_rmw.v:44 (fixed configuration)
class TriLqRmw < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_lq_rmw"
  end

  input :ex2_stq4_rd_stg_act
  input :ex2_stq4_rd_addr, width: 8
  input :stq6_rd_data_wa, width: 144
  input :stq6_rd_data_wb, width: 144
  input :stq6_rd_data_wc, width: 144
  input :stq6_rd_data_wd, width: 144
  input :stq6_rd_data_we, width: 144
  input :stq6_rd_data_wf, width: 144
  input :stq6_rd_data_wg, width: 144
  input :stq6_rd_data_wh, width: 144
  input :stq5_stg_act
  input :stq5_arr_wren
  input :stq5_arr_wr_way, width: 8
  input :stq5_arr_wr_addr, width: 8
  input :stq5_arr_wr_bytew, width: 16
  input :stq5_arr_wr_data, width: 144
  output :stq7_byp_val_wabcd, width: 4
  output :stq7_byp_val_wefgh, width: 4
  output :stq7_byp_data_wabcd, width: 144
  output :stq7_byp_data_wefgh, width: 144
  output :stq8_byp_data_wabcd, width: 144
  output :stq8_byp_data_wefgh, width: 144
  output :stq_byp_val_wabcd, width: 4
  output :stq_byp_val_wefgh, width: 4
  output :dcarr_rd_stg_act, width: 8
  output :dcarr_wr_stg_act, width: 8
  output :dcarr_wr_way, width: 8
  output :dcarr_wr_addr, width: 8
  output :dcarr_wr_data_wabcd, width: 144
  output :dcarr_wr_data_wefgh, width: 144
  input :clk
  input :rst
  input :vdd
  input :gnd
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out

  wire :ex3_stq5_rd_addr_d, width: 8
  wire :ex3_stq5_rd_addr_q, width: 8
  wire :stq6_stg_act_d
  wire :stq6_stg_act_q
  wire :stq7_stg_act_d
  wire :stq7_stg_act_q
  wire :stq6_wren_d
  wire :stq6_wren_q
  wire :stq7_wren_d
  wire :stq7_wren_q
  wire :stq6_way_en_d, width: 8
  wire :stq6_way_en_q, width: 8
  wire :stq7_way_en_d, width: 8
  wire :stq7_way_en_q, width: 8
  wire :stq6_wr_way, width: 8
  wire :stq6_addr_d, width: 8
  wire :stq6_addr_q, width: 8
  wire :stq7_addr_d, width: 8
  wire :stq7_addr_q, width: 8
  wire :stq6_gate_rd_data_wa, width: 144
  wire :stq6_gate_rd_data_wb, width: 144
  wire :stq6_gate_rd_data_wc, width: 144
  wire :stq6_gate_rd_data_wd, width: 144
  wire :stq6_gate_rd_data_we, width: 144
  wire :stq6_gate_rd_data_wf, width: 144
  wire :stq6_gate_rd_data_wg, width: 144
  wire :stq6_gate_rd_data_wh, width: 144
  wire :stq6_rd_data_wabcd, width: 144
  wire :stq6_wr_data_wabcd, width: 144
  wire :stq7_wr_data_wabcd_d, width: 144
  wire :stq7_wr_data_wabcd_q, width: 144
  wire :stq8_wr_data_wabcd_d, width: 144
  wire :stq8_wr_data_wabcd_q, width: 144
  wire :stq6_rd_data_wefgh, width: 144
  wire :stq6_wr_data_wefgh, width: 144
  wire :stq7_wr_data_wefgh_d, width: 144
  wire :stq7_wr_data_wefgh_q, width: 144
  wire :stq8_wr_data_wefgh_d, width: 144
  wire :stq8_wr_data_wefgh_q, width: 144
  wire :ex2_stq4_addr_coll
  wire :ex2_stq4_way_coll, width: 8
  wire :stq6_rd_byp_val
  wire :stq7_rd_byp_val
  wire :stq6_wr_byp_val
  wire :stq7_wr_byp_val
  wire :stq5_byp_val
  wire :stq5_wr_bit, width: 144
  wire :stq5_msk_bit, width: 144
  wire :stq5_byte_en, width: 16
  wire :stq6_byte_en_wabcd_d, width: 16
  wire :stq6_byte_en_wabcd_q, width: 16
  wire :stq6_wr_bit_wabcd, width: 144
  wire :stq6_msk_bit_wabcd, width: 144
  wire :stq6_byte_en_wefgh_d, width: 16
  wire :stq6_byte_en_wefgh_q, width: 16
  wire :stq6_wr_bit_wefgh, width: 144
  wire :stq6_msk_bit_wefgh, width: 144
  wire :stq6_stq7_byp_data_wabcd, width: 144
  wire :stq5_byp_wr_data_wabcd, width: 144
  wire :stq6_byp_wr_data_wabcd_d, width: 144
  wire :stq6_byp_wr_data_wabcd_q, width: 144
  wire :stq6_stq7_byp_data_wefgh, width: 144
  wire :stq5_byp_wr_data_wefgh, width: 144
  wire :stq6_byp_wr_data_wefgh_d, width: 144
  wire :stq6_byp_wr_data_wefgh_q, width: 144
  wire :stq7_byp_val_wabcd_d, width: 4
  wire :stq7_byp_val_wabcd_q, width: 4
  wire :stq7_byp_val_wefgh_d, width: 4
  wire :stq7_byp_val_wefgh_q, width: 4
  wire :stq_byp_val_wabcd_d, width: 4
  wire :stq_byp_val_wabcd_q, width: 4
  wire :stq_byp_val_wefgh_d, width: 4
  wire :stq_byp_val_wefgh_q, width: 4
  wire :tiup
  wire :siv, width: 956
  wire :sov, width: 956
  wire :stq6_stg_act_latch_scin
  wire :stq6_stg_act_latch_scout
  wire :stq7_stg_act_latch_scin
  wire :stq7_stg_act_latch_scout
  wire :ex3_stq5_rd_addr_reg_scin, width: 8
  wire :ex3_stq5_rd_addr_reg_scout, width: 8
  wire :stq6_arr_wren_reg_scin
  wire :stq6_arr_wren_reg_scout
  wire :stq7_arr_wren_reg_scin
  wire :stq7_arr_wren_reg_scout
  wire :stq6_way_en_reg_scin, width: 8
  wire :stq6_way_en_reg_scout, width: 8
  wire :stq7_way_en_reg_scin, width: 8
  wire :stq7_way_en_reg_scout, width: 8
  wire :stq6_addr_reg_scin, width: 8
  wire :stq6_addr_reg_scout, width: 8
  wire :stq7_addr_reg_scin, width: 8
  wire :stq7_addr_reg_scout, width: 8
  wire :stq7_wr_data_wabcd_reg_scin, width: 144
  wire :stq7_wr_data_wabcd_reg_scout, width: 144
  wire :stq7_wr_data_wefgh_reg_scin, width: 144
  wire :stq7_wr_data_wefgh_reg_scout, width: 144
  wire :stq8_wr_data_wabcd_reg_scin, width: 144
  wire :stq8_wr_data_wabcd_reg_scout, width: 144
  wire :stq8_wr_data_wefgh_reg_scin, width: 144
  wire :stq8_wr_data_wefgh_reg_scout, width: 144
  wire :stq6_byte_en_wabcd_reg_scin, width: 16
  wire :stq6_byte_en_wabcd_reg_scout, width: 16
  wire :stq6_byte_en_wefgh_reg_scin, width: 16
  wire :stq6_byte_en_wefgh_reg_scout, width: 16
  wire :stq6_byp_wr_data_wabcd_reg_scin, width: 144
  wire :stq6_byp_wr_data_wabcd_reg_scout, width: 144
  wire :stq6_byp_wr_data_wefgh_reg_scin, width: 144
  wire :stq6_byp_wr_data_wefgh_reg_scout, width: 144
  wire :stq7_byp_val_wabcd_reg_scin, width: 4
  wire :stq7_byp_val_wabcd_reg_scout, width: 4
  wire :stq7_byp_val_wefgh_reg_scin, width: 4
  wire :stq7_byp_val_wefgh_reg_scout, width: 4
  wire :stq_byp_val_wabcd_reg_scin, width: 4
  wire :stq_byp_val_wabcd_reg_scout, width: 4
  wire :stq_byp_val_wefgh_reg_scin, width: 4
  wire :stq_byp_val_wefgh_reg_scout, width: 4

  instance :stq6_stg_act_latch, TriRlmlatchP
  port :vdd => [:stq6_stg_act_latch, :vd]
  port :gnd => [:stq6_stg_act_latch, :gd]
  port :clk => [:stq6_stg_act_latch, :clk]
  port :rst => [:stq6_stg_act_latch, :rst]
  port :tiup => [:stq6_stg_act_latch, :act]
  port :func_sl_force => [:stq6_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:stq6_stg_act_latch, :thold_b]
  port :d_mode_dc => [:stq6_stg_act_latch, :d_mode]
  port :sg_0 => [:stq6_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:stq6_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq6_stg_act_latch, :mpw2_b]
  port :stq6_stg_act_latch_scin => [:stq6_stg_act_latch, :scin]
  port :stq6_stg_act_d => [:stq6_stg_act_latch, :din]
  port [:stq6_stg_act_latch, :scout] => :stq6_stg_act_latch_scout
  port [:stq6_stg_act_latch, :dout] => :stq6_stg_act_q

  instance :stq7_stg_act_latch, TriRlmlatchP
  port :vdd => [:stq7_stg_act_latch, :vd]
  port :gnd => [:stq7_stg_act_latch, :gd]
  port :clk => [:stq7_stg_act_latch, :clk]
  port :rst => [:stq7_stg_act_latch, :rst]
  port :tiup => [:stq7_stg_act_latch, :act]
  port :func_sl_force => [:stq7_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:stq7_stg_act_latch, :thold_b]
  port :d_mode_dc => [:stq7_stg_act_latch, :d_mode]
  port :sg_0 => [:stq7_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:stq7_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq7_stg_act_latch, :mpw2_b]
  port :stq7_stg_act_latch_scin => [:stq7_stg_act_latch, :scin]
  port :stq7_stg_act_d => [:stq7_stg_act_latch, :din]
  port [:stq7_stg_act_latch, :scout] => :stq7_stg_act_latch_scout
  port [:stq7_stg_act_latch, :dout] => :stq7_stg_act_q

  instance :ex3_stq5_rd_addr_reg, TriRlmregP16
  port :vdd => [:ex3_stq5_rd_addr_reg, :vd]
  port :gnd => [:ex3_stq5_rd_addr_reg, :gd]
  port :clk => [:ex3_stq5_rd_addr_reg, :clk]
  port :rst => [:ex3_stq5_rd_addr_reg, :rst]
  port :tiup => [:ex3_stq5_rd_addr_reg, :act]
  port :func_sl_force => [:ex3_stq5_rd_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_stq5_rd_addr_reg, :thold_b]
  port :d_mode_dc => [:ex3_stq5_rd_addr_reg, :d_mode]
  port :sg_0 => [:ex3_stq5_rd_addr_reg, :sg]
  port :delay_lclkr_dc => [:ex3_stq5_rd_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_stq5_rd_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_stq5_rd_addr_reg, :mpw2_b]
  port :ex3_stq5_rd_addr_reg_scin => [:ex3_stq5_rd_addr_reg, :scin]
  port :ex3_stq5_rd_addr_d => [:ex3_stq5_rd_addr_reg, :din]
  port [:ex3_stq5_rd_addr_reg, :scout] => :ex3_stq5_rd_addr_reg_scout
  port [:ex3_stq5_rd_addr_reg, :dout] => :ex3_stq5_rd_addr_q

  instance :stq6_arr_wren_reg, TriRlmlatchP
  port :vdd => [:stq6_arr_wren_reg, :vd]
  port :gnd => [:stq6_arr_wren_reg, :gd]
  port :clk => [:stq6_arr_wren_reg, :clk]
  port :rst => [:stq6_arr_wren_reg, :rst]
  port :tiup => [:stq6_arr_wren_reg, :act]
  port :func_sl_force => [:stq6_arr_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_arr_wren_reg, :thold_b]
  port :d_mode_dc => [:stq6_arr_wren_reg, :d_mode]
  port :sg_0 => [:stq6_arr_wren_reg, :sg]
  port :delay_lclkr_dc => [:stq6_arr_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_arr_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_arr_wren_reg, :mpw2_b]
  port :stq6_arr_wren_reg_scin => [:stq6_arr_wren_reg, :scin]
  port :stq6_wren_d => [:stq6_arr_wren_reg, :din]
  port [:stq6_arr_wren_reg, :scout] => :stq6_arr_wren_reg_scout
  port [:stq6_arr_wren_reg, :dout] => :stq6_wren_q

  instance :stq7_arr_wren_reg, TriRlmlatchP
  port :vdd => [:stq7_arr_wren_reg, :vd]
  port :gnd => [:stq7_arr_wren_reg, :gd]
  port :clk => [:stq7_arr_wren_reg, :clk]
  port :rst => [:stq7_arr_wren_reg, :rst]
  port :tiup => [:stq7_arr_wren_reg, :act]
  port :func_sl_force => [:stq7_arr_wren_reg, :force_t]
  port :func_sl_thold_0_b => [:stq7_arr_wren_reg, :thold_b]
  port :d_mode_dc => [:stq7_arr_wren_reg, :d_mode]
  port :sg_0 => [:stq7_arr_wren_reg, :sg]
  port :delay_lclkr_dc => [:stq7_arr_wren_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_arr_wren_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq7_arr_wren_reg, :mpw2_b]
  port :stq7_arr_wren_reg_scin => [:stq7_arr_wren_reg, :scin]
  port :stq7_wren_d => [:stq7_arr_wren_reg, :din]
  port [:stq7_arr_wren_reg, :scout] => :stq7_arr_wren_reg_scout
  port [:stq7_arr_wren_reg, :dout] => :stq7_wren_q

  instance :stq6_way_en_reg, TriRlmregP16
  port :vdd => [:stq6_way_en_reg, :vd]
  port :gnd => [:stq6_way_en_reg, :gd]
  port :clk => [:stq6_way_en_reg, :clk]
  port :rst => [:stq6_way_en_reg, :rst]
  port :stq5_stg_act => [:stq6_way_en_reg, :act]
  port :func_sl_force => [:stq6_way_en_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_way_en_reg, :thold_b]
  port :d_mode_dc => [:stq6_way_en_reg, :d_mode]
  port :sg_0 => [:stq6_way_en_reg, :sg]
  port :delay_lclkr_dc => [:stq6_way_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_way_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_way_en_reg, :mpw2_b]
  port :stq6_way_en_reg_scin => [:stq6_way_en_reg, :scin]
  port :stq6_way_en_d => [:stq6_way_en_reg, :din]
  port [:stq6_way_en_reg, :scout] => :stq6_way_en_reg_scout
  port [:stq6_way_en_reg, :dout] => :stq6_way_en_q

  instance :stq7_way_en_reg, TriRlmregP16
  port :vdd => [:stq7_way_en_reg, :vd]
  port :gnd => [:stq7_way_en_reg, :gd]
  port :clk => [:stq7_way_en_reg, :clk]
  port :rst => [:stq7_way_en_reg, :rst]
  port :stq6_stg_act_q => [:stq7_way_en_reg, :act]
  port :func_sl_force => [:stq7_way_en_reg, :force_t]
  port :func_sl_thold_0_b => [:stq7_way_en_reg, :thold_b]
  port :d_mode_dc => [:stq7_way_en_reg, :d_mode]
  port :sg_0 => [:stq7_way_en_reg, :sg]
  port :delay_lclkr_dc => [:stq7_way_en_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_way_en_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq7_way_en_reg, :mpw2_b]
  port :stq7_way_en_reg_scin => [:stq7_way_en_reg, :scin]
  port :stq7_way_en_d => [:stq7_way_en_reg, :din]
  port [:stq7_way_en_reg, :scout] => :stq7_way_en_reg_scout
  port [:stq7_way_en_reg, :dout] => :stq7_way_en_q

  instance :stq6_addr_reg, TriRlmregP16
  port :vdd => [:stq6_addr_reg, :vd]
  port :gnd => [:stq6_addr_reg, :gd]
  port :clk => [:stq6_addr_reg, :clk]
  port :rst => [:stq6_addr_reg, :rst]
  port :stq5_stg_act => [:stq6_addr_reg, :act]
  port :func_sl_force => [:stq6_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_addr_reg, :thold_b]
  port :d_mode_dc => [:stq6_addr_reg, :d_mode]
  port :sg_0 => [:stq6_addr_reg, :sg]
  port :delay_lclkr_dc => [:stq6_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_addr_reg, :mpw2_b]
  port :stq6_addr_reg_scin => [:stq6_addr_reg, :scin]
  port :stq6_addr_d => [:stq6_addr_reg, :din]
  port [:stq6_addr_reg, :scout] => :stq6_addr_reg_scout
  port [:stq6_addr_reg, :dout] => :stq6_addr_q

  instance :stq7_addr_reg, TriRlmregP16
  port :vdd => [:stq7_addr_reg, :vd]
  port :gnd => [:stq7_addr_reg, :gd]
  port :clk => [:stq7_addr_reg, :clk]
  port :rst => [:stq7_addr_reg, :rst]
  port :stq6_stg_act_q => [:stq7_addr_reg, :act]
  port :func_sl_force => [:stq7_addr_reg, :force_t]
  port :func_sl_thold_0_b => [:stq7_addr_reg, :thold_b]
  port :d_mode_dc => [:stq7_addr_reg, :d_mode]
  port :sg_0 => [:stq7_addr_reg, :sg]
  port :delay_lclkr_dc => [:stq7_addr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_addr_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq7_addr_reg, :mpw2_b]
  port :stq7_addr_reg_scin => [:stq7_addr_reg, :scin]
  port :stq7_addr_d => [:stq7_addr_reg, :din]
  port [:stq7_addr_reg, :scout] => :stq7_addr_reg_scout
  port [:stq7_addr_reg, :dout] => :stq7_addr_q

  instance :stq7_wr_data_wabcd_reg, TriRlmregP318
  port :vdd => [:stq7_wr_data_wabcd_reg, :vd]
  port :gnd => [:stq7_wr_data_wabcd_reg, :gd]
  port :clk => [:stq7_wr_data_wabcd_reg, :clk]
  port :rst => [:stq7_wr_data_wabcd_reg, :rst]
  port :stq6_stg_act_q => [:stq7_wr_data_wabcd_reg, :act]
  port :func_sl_force => [:stq7_wr_data_wabcd_reg, :force_t]
  port :func_sl_thold_0_b => [:stq7_wr_data_wabcd_reg, :thold_b]
  port :d_mode_dc => [:stq7_wr_data_wabcd_reg, :d_mode]
  port :sg_0 => [:stq7_wr_data_wabcd_reg, :sg]
  port :delay_lclkr_dc => [:stq7_wr_data_wabcd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_wr_data_wabcd_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq7_wr_data_wabcd_reg, :mpw2_b]
  port :stq7_wr_data_wabcd_reg_scin => [:stq7_wr_data_wabcd_reg, :scin]
  port :stq7_wr_data_wabcd_d => [:stq7_wr_data_wabcd_reg, :din]
  port [:stq7_wr_data_wabcd_reg, :scout] => :stq7_wr_data_wabcd_reg_scout
  port [:stq7_wr_data_wabcd_reg, :dout] => :stq7_wr_data_wabcd_q

  instance :stq7_wr_data_wefgh_reg, TriRlmregP318
  port :vdd => [:stq7_wr_data_wefgh_reg, :vd]
  port :gnd => [:stq7_wr_data_wefgh_reg, :gd]
  port :clk => [:stq7_wr_data_wefgh_reg, :clk]
  port :rst => [:stq7_wr_data_wefgh_reg, :rst]
  port :stq6_stg_act_q => [:stq7_wr_data_wefgh_reg, :act]
  port :func_sl_force => [:stq7_wr_data_wefgh_reg, :force_t]
  port :func_sl_thold_0_b => [:stq7_wr_data_wefgh_reg, :thold_b]
  port :d_mode_dc => [:stq7_wr_data_wefgh_reg, :d_mode]
  port :sg_0 => [:stq7_wr_data_wefgh_reg, :sg]
  port :delay_lclkr_dc => [:stq7_wr_data_wefgh_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_wr_data_wefgh_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq7_wr_data_wefgh_reg, :mpw2_b]
  port :stq7_wr_data_wefgh_reg_scin => [:stq7_wr_data_wefgh_reg, :scin]
  port :stq7_wr_data_wefgh_d => [:stq7_wr_data_wefgh_reg, :din]
  port [:stq7_wr_data_wefgh_reg, :scout] => :stq7_wr_data_wefgh_reg_scout
  port [:stq7_wr_data_wefgh_reg, :dout] => :stq7_wr_data_wefgh_q

  instance :stq8_wr_data_wabcd_reg, TriRlmregP318
  port :vdd => [:stq8_wr_data_wabcd_reg, :vd]
  port :gnd => [:stq8_wr_data_wabcd_reg, :gd]
  port :clk => [:stq8_wr_data_wabcd_reg, :clk]
  port :rst => [:stq8_wr_data_wabcd_reg, :rst]
  port :stq7_stg_act_q => [:stq8_wr_data_wabcd_reg, :act]
  port :func_sl_force => [:stq8_wr_data_wabcd_reg, :force_t]
  port :func_sl_thold_0_b => [:stq8_wr_data_wabcd_reg, :thold_b]
  port :d_mode_dc => [:stq8_wr_data_wabcd_reg, :d_mode]
  port :sg_0 => [:stq8_wr_data_wabcd_reg, :sg]
  port :delay_lclkr_dc => [:stq8_wr_data_wabcd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq8_wr_data_wabcd_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq8_wr_data_wabcd_reg, :mpw2_b]
  port :stq8_wr_data_wabcd_reg_scin => [:stq8_wr_data_wabcd_reg, :scin]
  port :stq8_wr_data_wabcd_d => [:stq8_wr_data_wabcd_reg, :din]
  port [:stq8_wr_data_wabcd_reg, :scout] => :stq8_wr_data_wabcd_reg_scout
  port [:stq8_wr_data_wabcd_reg, :dout] => :stq8_wr_data_wabcd_q

  instance :stq8_wr_data_wefgh_reg, TriRlmregP318
  port :vdd => [:stq8_wr_data_wefgh_reg, :vd]
  port :gnd => [:stq8_wr_data_wefgh_reg, :gd]
  port :clk => [:stq8_wr_data_wefgh_reg, :clk]
  port :rst => [:stq8_wr_data_wefgh_reg, :rst]
  port :stq7_stg_act_q => [:stq8_wr_data_wefgh_reg, :act]
  port :func_sl_force => [:stq8_wr_data_wefgh_reg, :force_t]
  port :func_sl_thold_0_b => [:stq8_wr_data_wefgh_reg, :thold_b]
  port :d_mode_dc => [:stq8_wr_data_wefgh_reg, :d_mode]
  port :sg_0 => [:stq8_wr_data_wefgh_reg, :sg]
  port :delay_lclkr_dc => [:stq8_wr_data_wefgh_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq8_wr_data_wefgh_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq8_wr_data_wefgh_reg, :mpw2_b]
  port :stq8_wr_data_wefgh_reg_scin => [:stq8_wr_data_wefgh_reg, :scin]
  port :stq8_wr_data_wefgh_d => [:stq8_wr_data_wefgh_reg, :din]
  port [:stq8_wr_data_wefgh_reg, :scout] => :stq8_wr_data_wefgh_reg_scout
  port [:stq8_wr_data_wefgh_reg, :dout] => :stq8_wr_data_wefgh_q

  instance :stq6_byte_en_wabcd_reg, TriRlmregP47
  port :vdd => [:stq6_byte_en_wabcd_reg, :vd]
  port :gnd => [:stq6_byte_en_wabcd_reg, :gd]
  port :clk => [:stq6_byte_en_wabcd_reg, :clk]
  port :rst => [:stq6_byte_en_wabcd_reg, :rst]
  port :stq5_stg_act => [:stq6_byte_en_wabcd_reg, :act]
  port :func_sl_force => [:stq6_byte_en_wabcd_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_byte_en_wabcd_reg, :thold_b]
  port :d_mode_dc => [:stq6_byte_en_wabcd_reg, :d_mode]
  port :sg_0 => [:stq6_byte_en_wabcd_reg, :sg]
  port :delay_lclkr_dc => [:stq6_byte_en_wabcd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_byte_en_wabcd_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_byte_en_wabcd_reg, :mpw2_b]
  port :stq6_byte_en_wabcd_reg_scin => [:stq6_byte_en_wabcd_reg, :scin]
  port :stq6_byte_en_wabcd_d => [:stq6_byte_en_wabcd_reg, :din]
  port [:stq6_byte_en_wabcd_reg, :scout] => :stq6_byte_en_wabcd_reg_scout
  port [:stq6_byte_en_wabcd_reg, :dout] => :stq6_byte_en_wabcd_q

  instance :stq6_byte_en_wefgh_reg, TriRlmregP47
  port :vdd => [:stq6_byte_en_wefgh_reg, :vd]
  port :gnd => [:stq6_byte_en_wefgh_reg, :gd]
  port :clk => [:stq6_byte_en_wefgh_reg, :clk]
  port :rst => [:stq6_byte_en_wefgh_reg, :rst]
  port :stq5_stg_act => [:stq6_byte_en_wefgh_reg, :act]
  port :func_sl_force => [:stq6_byte_en_wefgh_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_byte_en_wefgh_reg, :thold_b]
  port :d_mode_dc => [:stq6_byte_en_wefgh_reg, :d_mode]
  port :sg_0 => [:stq6_byte_en_wefgh_reg, :sg]
  port :delay_lclkr_dc => [:stq6_byte_en_wefgh_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_byte_en_wefgh_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_byte_en_wefgh_reg, :mpw2_b]
  port :stq6_byte_en_wefgh_reg_scin => [:stq6_byte_en_wefgh_reg, :scin]
  port :stq6_byte_en_wefgh_d => [:stq6_byte_en_wefgh_reg, :din]
  port [:stq6_byte_en_wefgh_reg, :scout] => :stq6_byte_en_wefgh_reg_scout
  port [:stq6_byte_en_wefgh_reg, :dout] => :stq6_byte_en_wefgh_q

  instance :stq6_byp_wr_data_wabcd_reg, TriRlmregP318
  port :vdd => [:stq6_byp_wr_data_wabcd_reg, :vd]
  port :gnd => [:stq6_byp_wr_data_wabcd_reg, :gd]
  port :clk => [:stq6_byp_wr_data_wabcd_reg, :clk]
  port :rst => [:stq6_byp_wr_data_wabcd_reg, :rst]
  port :stq5_stg_act => [:stq6_byp_wr_data_wabcd_reg, :act]
  port :func_sl_force => [:stq6_byp_wr_data_wabcd_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_byp_wr_data_wabcd_reg, :thold_b]
  port :d_mode_dc => [:stq6_byp_wr_data_wabcd_reg, :d_mode]
  port :sg_0 => [:stq6_byp_wr_data_wabcd_reg, :sg]
  port :delay_lclkr_dc => [:stq6_byp_wr_data_wabcd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_byp_wr_data_wabcd_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_byp_wr_data_wabcd_reg, :mpw2_b]
  port :stq6_byp_wr_data_wabcd_reg_scin => [:stq6_byp_wr_data_wabcd_reg, :scin]
  port :stq6_byp_wr_data_wabcd_d => [:stq6_byp_wr_data_wabcd_reg, :din]
  port [:stq6_byp_wr_data_wabcd_reg, :scout] => :stq6_byp_wr_data_wabcd_reg_scout
  port [:stq6_byp_wr_data_wabcd_reg, :dout] => :stq6_byp_wr_data_wabcd_q

  instance :stq6_byp_wr_data_wefgh_reg, TriRlmregP318
  port :vdd => [:stq6_byp_wr_data_wefgh_reg, :vd]
  port :gnd => [:stq6_byp_wr_data_wefgh_reg, :gd]
  port :clk => [:stq6_byp_wr_data_wefgh_reg, :clk]
  port :rst => [:stq6_byp_wr_data_wefgh_reg, :rst]
  port :stq5_stg_act => [:stq6_byp_wr_data_wefgh_reg, :act]
  port :func_sl_force => [:stq6_byp_wr_data_wefgh_reg, :force_t]
  port :func_sl_thold_0_b => [:stq6_byp_wr_data_wefgh_reg, :thold_b]
  port :d_mode_dc => [:stq6_byp_wr_data_wefgh_reg, :d_mode]
  port :sg_0 => [:stq6_byp_wr_data_wefgh_reg, :sg]
  port :delay_lclkr_dc => [:stq6_byp_wr_data_wefgh_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_byp_wr_data_wefgh_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq6_byp_wr_data_wefgh_reg, :mpw2_b]
  port :stq6_byp_wr_data_wefgh_reg_scin => [:stq6_byp_wr_data_wefgh_reg, :scin]
  port :stq6_byp_wr_data_wefgh_d => [:stq6_byp_wr_data_wefgh_reg, :din]
  port [:stq6_byp_wr_data_wefgh_reg, :scout] => :stq6_byp_wr_data_wefgh_reg_scout
  port [:stq6_byp_wr_data_wefgh_reg, :dout] => :stq6_byp_wr_data_wefgh_q

  instance :stq7_byp_val_wabcd_reg, TriRlmregP14
  port :vdd => [:stq7_byp_val_wabcd_reg, :vd]
  port :gnd => [:stq7_byp_val_wabcd_reg, :gd]
  port :clk => [:stq7_byp_val_wabcd_reg, :clk]
  port :rst => [:stq7_byp_val_wabcd_reg, :rst]
  port :tiup => [:stq7_byp_val_wabcd_reg, :act]
  port :func_sl_force => [:stq7_byp_val_wabcd_reg, :force_t]
  port :func_sl_thold_0_b => [:stq7_byp_val_wabcd_reg, :thold_b]
  port :d_mode_dc => [:stq7_byp_val_wabcd_reg, :d_mode]
  port :sg_0 => [:stq7_byp_val_wabcd_reg, :sg]
  port :delay_lclkr_dc => [:stq7_byp_val_wabcd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_byp_val_wabcd_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq7_byp_val_wabcd_reg, :mpw2_b]
  port :stq7_byp_val_wabcd_reg_scin => [:stq7_byp_val_wabcd_reg, :scin]
  port :stq7_byp_val_wabcd_d => [:stq7_byp_val_wabcd_reg, :din]
  port [:stq7_byp_val_wabcd_reg, :scout] => :stq7_byp_val_wabcd_reg_scout
  port [:stq7_byp_val_wabcd_reg, :dout] => :stq7_byp_val_wabcd_q

  instance :stq7_byp_val_wefgh_reg, TriRlmregP14
  port :vdd => [:stq7_byp_val_wefgh_reg, :vd]
  port :gnd => [:stq7_byp_val_wefgh_reg, :gd]
  port :clk => [:stq7_byp_val_wefgh_reg, :clk]
  port :rst => [:stq7_byp_val_wefgh_reg, :rst]
  port :tiup => [:stq7_byp_val_wefgh_reg, :act]
  port :func_sl_force => [:stq7_byp_val_wefgh_reg, :force_t]
  port :func_sl_thold_0_b => [:stq7_byp_val_wefgh_reg, :thold_b]
  port :d_mode_dc => [:stq7_byp_val_wefgh_reg, :d_mode]
  port :sg_0 => [:stq7_byp_val_wefgh_reg, :sg]
  port :delay_lclkr_dc => [:stq7_byp_val_wefgh_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_byp_val_wefgh_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq7_byp_val_wefgh_reg, :mpw2_b]
  port :stq7_byp_val_wefgh_reg_scin => [:stq7_byp_val_wefgh_reg, :scin]
  port :stq7_byp_val_wefgh_d => [:stq7_byp_val_wefgh_reg, :din]
  port [:stq7_byp_val_wefgh_reg, :scout] => :stq7_byp_val_wefgh_reg_scout
  port [:stq7_byp_val_wefgh_reg, :dout] => :stq7_byp_val_wefgh_q

  instance :stq_byp_val_wabcd_reg, TriRlmregP14
  port :vdd => [:stq_byp_val_wabcd_reg, :vd]
  port :gnd => [:stq_byp_val_wabcd_reg, :gd]
  port :clk => [:stq_byp_val_wabcd_reg, :clk]
  port :rst => [:stq_byp_val_wabcd_reg, :rst]
  port :tiup => [:stq_byp_val_wabcd_reg, :act]
  port :func_sl_force => [:stq_byp_val_wabcd_reg, :force_t]
  port :func_sl_thold_0_b => [:stq_byp_val_wabcd_reg, :thold_b]
  port :d_mode_dc => [:stq_byp_val_wabcd_reg, :d_mode]
  port :sg_0 => [:stq_byp_val_wabcd_reg, :sg]
  port :delay_lclkr_dc => [:stq_byp_val_wabcd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq_byp_val_wabcd_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq_byp_val_wabcd_reg, :mpw2_b]
  port :stq_byp_val_wabcd_reg_scin => [:stq_byp_val_wabcd_reg, :scin]
  port :stq_byp_val_wabcd_d => [:stq_byp_val_wabcd_reg, :din]
  port [:stq_byp_val_wabcd_reg, :scout] => :stq_byp_val_wabcd_reg_scout
  port [:stq_byp_val_wabcd_reg, :dout] => :stq_byp_val_wabcd_q

  instance :stq_byp_val_wefgh_reg, TriRlmregP14
  port :vdd => [:stq_byp_val_wefgh_reg, :vd]
  port :gnd => [:stq_byp_val_wefgh_reg, :gd]
  port :clk => [:stq_byp_val_wefgh_reg, :clk]
  port :rst => [:stq_byp_val_wefgh_reg, :rst]
  port :tiup => [:stq_byp_val_wefgh_reg, :act]
  port :func_sl_force => [:stq_byp_val_wefgh_reg, :force_t]
  port :func_sl_thold_0_b => [:stq_byp_val_wefgh_reg, :thold_b]
  port :d_mode_dc => [:stq_byp_val_wefgh_reg, :d_mode]
  port :sg_0 => [:stq_byp_val_wefgh_reg, :sg]
  port :delay_lclkr_dc => [:stq_byp_val_wefgh_reg, :delay_lclkr]
  port :mpw1_dc_b => [:stq_byp_val_wefgh_reg, :mpw1_b]
  port :mpw2_dc_b => [:stq_byp_val_wefgh_reg, :mpw2_b]
  port :stq_byp_val_wefgh_reg_scin => [:stq_byp_val_wefgh_reg, :scin]
  port :stq_byp_val_wefgh_d => [:stq_byp_val_wefgh_reg, :din]
  port [:stq_byp_val_wefgh_reg, :scout] => :stq_byp_val_wefgh_reg_scout
  port [:stq_byp_val_wefgh_reg, :dout] => :stq_byp_val_wefgh_q

  behavior do
    tiup <= lit(1, width: 1)
    ex3_stq5_rd_addr_d <= ex2_stq4_rd_addr
    stq6_stg_act_d <= stq5_stg_act
    stq7_stg_act_d <= stq6_stg_act_q
    stq6_wren_d <= stq5_arr_wren
    stq7_wren_d <= stq6_wren_q
    stq6_way_en_d <= stq5_arr_wr_way
    stq7_way_en_d <= stq6_way_en_q
    stq6_wr_way <= (stq6_wren_q.replicate(8) & stq6_way_en_q)
    stq6_addr_d <= stq5_arr_wr_addr
    stq7_addr_d <= stq6_addr_q
    stq6_gate_rd_data_wa <= (stq6_way_en_q[7].replicate(144) & stq6_rd_data_wa)
    stq6_gate_rd_data_wb <= (stq6_way_en_q[6].replicate(144) & stq6_rd_data_wb)
    stq6_gate_rd_data_wc <= (stq6_way_en_q[5].replicate(144) & stq6_rd_data_wc)
    stq6_gate_rd_data_wd <= (stq6_way_en_q[4].replicate(144) & stq6_rd_data_wd)
    stq6_gate_rd_data_we <= (stq6_way_en_q[3].replicate(144) & stq6_rd_data_we)
    stq6_gate_rd_data_wf <= (stq6_way_en_q[2].replicate(144) & stq6_rd_data_wf)
    stq6_gate_rd_data_wg <= (stq6_way_en_q[1].replicate(144) & stq6_rd_data_wg)
    stq6_gate_rd_data_wh <= (stq6_way_en_q[0].replicate(144) & stq6_rd_data_wh)
    stq6_rd_data_wabcd <= (((stq6_gate_rd_data_wa | stq6_gate_rd_data_wb) | stq6_gate_rd_data_wc) | stq6_gate_rd_data_wd)
    stq6_wr_data_wabcd <= ((stq6_wr_bit_wabcd & stq6_byp_wr_data_wabcd_q) | (stq6_msk_bit_wabcd & stq6_rd_data_wabcd))
    stq7_wr_data_wabcd_d <= stq6_wr_data_wabcd
    stq8_wr_data_wabcd_d <= stq7_wr_data_wabcd_q
    stq6_rd_data_wefgh <= (((stq6_gate_rd_data_we | stq6_gate_rd_data_wf) | stq6_gate_rd_data_wg) | stq6_gate_rd_data_wh)
    stq6_wr_data_wefgh <= ((stq6_wr_bit_wefgh & stq6_byp_wr_data_wefgh_q) | (stq6_msk_bit_wefgh & stq6_rd_data_wefgh))
    stq7_wr_data_wefgh_d <= stq6_wr_data_wefgh
    stq8_wr_data_wefgh_d <= stq7_wr_data_wefgh_q
    ex2_stq4_addr_coll <= (ex2_stq4_rd_addr == stq6_addr_q)
    ex2_stq4_way_coll <= (ex2_stq4_addr_coll.replicate(8) & stq6_wr_way)
    stq6_rd_byp_val <= ((ex3_stq5_rd_addr_q == stq6_addr_q) & stq6_wren_q)
    stq7_rd_byp_val <= ((ex3_stq5_rd_addr_q == stq7_addr_q) & stq7_wren_q)
    stq6_wr_byp_val <= (stq6_rd_byp_val & reduce_or((stq5_arr_wr_way & stq6_way_en_q)))
    stq7_wr_byp_val <= (stq7_rd_byp_val & reduce_or((stq5_arr_wr_way & stq7_way_en_q)))
    stq5_byp_val <= (stq6_wr_byp_val | stq7_wr_byp_val)
    stq5_wr_bit <= stq5_arr_wr_bytew.replicate(9)
    stq5_msk_bit <= (~stq5_arr_wr_bytew).replicate(9)
    stq5_byte_en <= (stq5_arr_wr_bytew | stq5_byp_val.replicate(16))
    stq6_byte_en_wabcd_d <= stq5_byte_en
    stq6_wr_bit_wabcd <= stq6_byte_en_wabcd_q.replicate(9)
    stq6_msk_bit_wabcd <= (~stq6_byte_en_wabcd_q).replicate(9)
    stq6_byte_en_wefgh_d <= stq5_byte_en
    stq6_wr_bit_wefgh <= stq6_byte_en_wefgh_q.replicate(9)
    stq6_msk_bit_wefgh <= (~stq6_byte_en_wefgh_q).replicate(9)
    stq6_stq7_byp_data_wabcd <= (((~stq6_wr_byp_val).replicate(144) & stq7_wr_data_wabcd_q) | (stq6_wr_byp_val.replicate(144) & stq6_wr_data_wabcd))
    stq5_byp_wr_data_wabcd <= ((stq5_wr_bit & stq5_arr_wr_data) | (stq5_msk_bit & stq6_stq7_byp_data_wabcd))
    stq6_byp_wr_data_wabcd_d <= stq5_byp_wr_data_wabcd
    stq6_stq7_byp_data_wefgh <= (((~stq6_wr_byp_val).replicate(144) & stq7_wr_data_wefgh_q) | (stq6_wr_byp_val.replicate(144) & stq6_wr_data_wefgh))
    stq5_byp_wr_data_wefgh <= ((stq5_wr_bit & stq5_arr_wr_data) | (stq5_msk_bit & stq6_stq7_byp_data_wefgh))
    stq6_byp_wr_data_wefgh_d <= stq5_byp_wr_data_wefgh
    stq7_byp_val_wabcd_d <= (stq6_rd_byp_val.replicate(4) & stq6_way_en_q[7..4])
    stq7_byp_val_wefgh_d <= (stq6_rd_byp_val.replicate(4) & stq6_way_en_q[3..0])
    stq_byp_val_wabcd_d <= ((stq7_rd_byp_val.replicate(4) & stq7_way_en_q[7..4]) | (stq6_rd_byp_val.replicate(4) & stq6_way_en_q[7..4]))
    stq_byp_val_wefgh_d <= ((stq7_rd_byp_val.replicate(4) & stq7_way_en_q[3..0]) | (stq6_rd_byp_val.replicate(4) & stq6_way_en_q[3..0]))
    dcarr_rd_stg_act <= (ex2_stq4_rd_stg_act.replicate(8) & (~ex2_stq4_way_coll))
    dcarr_wr_stg_act <= stq6_wr_way
    dcarr_wr_way <= stq6_wr_way
    dcarr_wr_addr <= stq6_addr_q
    dcarr_wr_data_wabcd <= stq6_wr_data_wabcd
    dcarr_wr_data_wefgh <= stq6_wr_data_wefgh
    stq7_byp_val_wabcd <= stq7_byp_val_wabcd_q
    stq7_byp_val_wefgh <= stq7_byp_val_wefgh_q
    stq7_byp_data_wabcd <= stq7_wr_data_wabcd_q
    stq7_byp_data_wefgh <= stq7_wr_data_wefgh_q
    stq8_byp_data_wabcd <= stq8_wr_data_wabcd_q
    stq8_byp_data_wefgh <= stq8_wr_data_wefgh_q
    stq_byp_val_wabcd <= stq_byp_val_wabcd_q
    stq_byp_val_wefgh <= stq_byp_val_wefgh_q
    _siv_1 = cat(
      stq7_stg_act_latch_scout, ex3_stq5_rd_addr_reg_scout, stq6_arr_wren_reg_scout,
      stq7_arr_wren_reg_scout, stq6_way_en_reg_scout, stq7_way_en_reg_scout, stq6_addr_reg_scout,
      stq7_addr_reg_scout, stq7_wr_data_wabcd_reg_scout, stq7_wr_data_wefgh_reg_scout,
      stq8_wr_data_wabcd_reg_scout, stq8_wr_data_wefgh_reg_scout, stq6_byte_en_wabcd_reg_scout,
      stq6_byte_en_wefgh_reg_scout, stq6_byp_wr_data_wabcd_reg_scout,
      stq6_byp_wr_data_wefgh_reg_scout, stq7_byp_val_wabcd_reg_scout, stq7_byp_val_wefgh_reg_scout,
      stq_byp_val_wabcd_reg_scout, stq_byp_val_wefgh_reg_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= stq6_stg_act_latch_scout
    stq6_stg_act_latch_scin <= stq7_stg_act_latch_scout
    stq7_stg_act_latch_scin <= ex3_stq5_rd_addr_reg_scout[7]
    ex3_stq5_rd_addr_reg_scin <= cat(ex3_stq5_rd_addr_reg_scout[6..0], stq6_arr_wren_reg_scout)
    stq6_arr_wren_reg_scin <= stq7_arr_wren_reg_scout
    stq7_arr_wren_reg_scin <= stq6_way_en_reg_scout[7]
    stq6_way_en_reg_scin <= cat(stq6_way_en_reg_scout[6..0], stq7_way_en_reg_scout[7])
    stq7_way_en_reg_scin <= cat(stq7_way_en_reg_scout[6..0], stq6_addr_reg_scout[7])
    stq6_addr_reg_scin <= cat(stq6_addr_reg_scout[6..0], stq7_addr_reg_scout[7])
    stq7_addr_reg_scin <= cat(stq7_addr_reg_scout[6..0], stq7_wr_data_wabcd_reg_scout[143])
    stq7_wr_data_wabcd_reg_scin <= cat(stq7_wr_data_wabcd_reg_scout[142..0], stq7_wr_data_wefgh_reg_scout[143])
    stq7_wr_data_wefgh_reg_scin <= cat(stq7_wr_data_wefgh_reg_scout[142..0], stq8_wr_data_wabcd_reg_scout[143])
    stq8_wr_data_wabcd_reg_scin <= cat(stq8_wr_data_wabcd_reg_scout[142..0], stq8_wr_data_wefgh_reg_scout[143])
    stq8_wr_data_wefgh_reg_scin <= cat(stq8_wr_data_wefgh_reg_scout[142..0], stq6_byte_en_wabcd_reg_scout[15])
    stq6_byte_en_wabcd_reg_scin <= cat(stq6_byte_en_wabcd_reg_scout[14..0], stq6_byte_en_wefgh_reg_scout[15])
    stq6_byte_en_wefgh_reg_scin <= cat(stq6_byte_en_wefgh_reg_scout[14..0], stq6_byp_wr_data_wabcd_reg_scout[143])
    stq6_byp_wr_data_wabcd_reg_scin <= cat(stq6_byp_wr_data_wabcd_reg_scout[142..0], stq6_byp_wr_data_wefgh_reg_scout[143])
    stq6_byp_wr_data_wefgh_reg_scin <= cat(stq6_byp_wr_data_wefgh_reg_scout[142..0], stq7_byp_val_wabcd_reg_scout[3])
    stq7_byp_val_wabcd_reg_scin <= cat(stq7_byp_val_wabcd_reg_scout[2..0], stq7_byp_val_wefgh_reg_scout[3])
    stq7_byp_val_wefgh_reg_scin <= cat(stq7_byp_val_wefgh_reg_scout[2..0], stq_byp_val_wabcd_reg_scout[3])
    stq_byp_val_wabcd_reg_scin <= cat(stq_byp_val_wabcd_reg_scout[2..0], stq_byp_val_wefgh_reg_scout[3])
    stq_byp_val_wefgh_reg_scin <= cat(stq_byp_val_wefgh_reg_scout[2..0], scan_in)
    sov <= cat(
      stq6_stg_act_latch_scout, stq7_stg_act_latch_scout, ex3_stq5_rd_addr_reg_scout,
      stq6_arr_wren_reg_scout, stq7_arr_wren_reg_scout, stq6_way_en_reg_scout, stq7_way_en_reg_scout,
      stq6_addr_reg_scout, stq7_addr_reg_scout, stq7_wr_data_wabcd_reg_scout,
      stq7_wr_data_wefgh_reg_scout, stq8_wr_data_wabcd_reg_scout, stq8_wr_data_wefgh_reg_scout,
      stq6_byte_en_wabcd_reg_scout, stq6_byte_en_wefgh_reg_scout, stq6_byp_wr_data_wabcd_reg_scout,
      stq6_byp_wr_data_wefgh_reg_scout, stq7_byp_val_wabcd_reg_scout, stq7_byp_val_wefgh_reg_scout,
      stq_byp_val_wabcd_reg_scout, stq_byp_val_wefgh_reg_scout
    )
  end
end

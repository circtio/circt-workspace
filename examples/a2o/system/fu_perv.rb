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
# // *********************************************************************
# //
# // This is the ENTITY for fu_perv
# //
# // *********************************************************************

# dev/verilog/work/fu_perv.v:39 (fixed configuration)
class FuPerv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_perv"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_fu_sg_3, width: 2
  input :pc_fu_abst_sl_thold_3
  input :pc_fu_func_sl_thold_3, width: 2
  input :pc_fu_func_slp_sl_thold_3, width: 2
  input :pc_fu_gptr_sl_thold_3
  input :pc_fu_time_sl_thold_3
  input :pc_fu_ary_nsl_thold_3
  input :pc_fu_cfg_sl_thold_3
  input :pc_fu_repr_sl_thold_3
  input :pc_fu_fce_3
  input :tc_ac_ccflush_dc
  input :tc_ac_scan_diag_dc
  output :abst_sl_thold_1
  output :func_sl_thold_1, width: 2
  output :time_sl_thold_1
  output :ary_nsl_thold_1
  output :cfg_sl_thold_1
  output :gptr_sl_thold_0
  output :func_slp_sl_thold_1
  output :fce_1
  output :sg_1, width: 2
  output :clkoff_dc_b
  output :act_dis
  output :delay_lclkr_dc, width: 10
  output :mpw1_dc_b, width: 10
  output :mpw2_dc_b, width: 2
  input :repr_scan_in
  output :repr_scan_out
  input :gptr_scan_in
  output :gptr_scan_out

  wire :abst_sl_thold_2
  wire :time_sl_thold_2
  wire :func_sl_thold_2, width: 2
  wire :func_slp_sl_thold_2
  wire :gptr_sl_thold_0_int
  wire :gptr_sl_thold_2
  wire :ary_nsl_thold_2
  wire :cfg_sl_thold_2
  wire :repr_sl_thold_2
  wire :sg_2, width: 2
  wire :fce_2
  wire :gptr_sl_thold_1
  wire :repr_sl_thold_1
  wire :sg_1_int, width: 2
  wire :repr_sl_thold_0
  wire :repr_sl_force
  wire :repr_sl_thold_0_b
  wire :repr_in
  wire :repr_UNUSED
  wire :spare_unused
  wire :sg_0
  wire :gptr_sio
  wire :prv_delay_lclkr_dc, width: 10
  wire :prv_mpw1_dc_b, width: 10
  wire :prv_mpw2_dc_b, width: 2
  wire :prv_act_dis
  wire :prv_clkoff_dc_b
  wire :tihi
  wire :tiup
  wire :perv_3to2_reg_din, width: 12
  wire :perv_3to2_reg_q, width: 12
  wire :perv_2to1_reg_din, width: 12
  wire :perv_2to1_reg_q, width: 12
  wire :perv_1to0_reg_din, width: 3
  wire :perv_1to0_reg_q, width: 3
  wire :perv_lcbctrl0_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl0_mpw1_dc_b, width: 5
  wire :perv_lcbctrl0_mpw2_dc_b
  wire :perv_lcbctrl1_delay_lclkr_dc, width: 5
  wire :perv_lcbctrl1_mpw1_dc_b, width: 5
  wire :perv_lcbctrl1_mpw2_dc_b
  wire :repr_rpwr_lat_delay_lclkr
  wire :repr_rpwr_lat_mpw1_b
  wire :repr_rpwr_lat_mpw2_b

  instance :perv_3to2_reg, TriPlat258
  port :vdd => [:perv_3to2_reg, :vd]
  port :gnd => [:perv_3to2_reg, :gd]
  port :clk => [:perv_3to2_reg, :clk]
  port :rst => [:perv_3to2_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_3to2_reg, :flush]
  port :perv_3to2_reg_din => [:perv_3to2_reg, :din]
  port [:perv_3to2_reg, :q] => :perv_3to2_reg_q

  instance :perv_2to1_reg, TriPlat258
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat12
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbctrl0, TriLcbcntlMac
  port :vdd => [:perv_lcbctrl0, :vdd]
  port :gnd => [:perv_lcbctrl0, :gnd]
  port :sg_0 => [:perv_lcbctrl0, :sg]
  port :clk => [:perv_lcbctrl0, :clk]
  port :rst => [:perv_lcbctrl0, :rst]
  port :gptr_scan_in => [:perv_lcbctrl0, :scan_in]
  port :tc_ac_scan_diag_dc => [:perv_lcbctrl0, :scan_diag_dc]
  port :gptr_sl_thold_0_int => [:perv_lcbctrl0, :thold]
  port [:perv_lcbctrl0, :clkoff_dc_b] => :prv_clkoff_dc_b
  port [:perv_lcbctrl0, :delay_lclkr_dc] => :perv_lcbctrl0_delay_lclkr_dc
  port [:perv_lcbctrl0, :mpw1_dc_b] => :perv_lcbctrl0_mpw1_dc_b
  port [:perv_lcbctrl0, :mpw2_dc_b] => :perv_lcbctrl0_mpw2_dc_b
  port [:perv_lcbctrl0, :scan_out] => :gptr_sio

  instance :perv_lcbctrl1, TriLcbcntlMac
  port :vdd => [:perv_lcbctrl1, :vdd]
  port :gnd => [:perv_lcbctrl1, :gnd]
  port :sg_0 => [:perv_lcbctrl1, :sg]
  port :clk => [:perv_lcbctrl1, :clk]
  port :rst => [:perv_lcbctrl1, :rst]
  port :gptr_sio => [:perv_lcbctrl1, :scan_in]
  port :tc_ac_scan_diag_dc => [:perv_lcbctrl1, :scan_diag_dc]
  port :gptr_sl_thold_0_int => [:perv_lcbctrl1, :thold]
  port [:perv_lcbctrl1, :delay_lclkr_dc] => :perv_lcbctrl1_delay_lclkr_dc
  port [:perv_lcbctrl1, :mpw1_dc_b] => :perv_lcbctrl1_mpw1_dc_b
  port [:perv_lcbctrl1, :mpw2_dc_b] => :perv_lcbctrl1_mpw2_dc_b
  port [:perv_lcbctrl1, :scan_out] => :gptr_scan_out

  instance :repr_sl_lcbor_0, TriLcbor
  port :prv_clkoff_dc_b => [:repr_sl_lcbor_0, :clkoff_b]
  port :repr_sl_thold_0 => [:repr_sl_lcbor_0, :thold]
  port :sg_0 => [:repr_sl_lcbor_0, :sg]
  port :prv_act_dis => [:repr_sl_lcbor_0, :act_dis]
  port [:repr_sl_lcbor_0, :force_t] => :repr_sl_force
  port [:repr_sl_lcbor_0, :thold_b] => :repr_sl_thold_0_b

  instance :repr_rpwr_lat, TriRlmregP29
  port :vdd => [:repr_rpwr_lat, :vd]
  port :gnd => [:repr_rpwr_lat, :gd]
  port :clk => [:repr_rpwr_lat, :clk]
  port :rst => [:repr_rpwr_lat, :rst]
  port :tihi => [:repr_rpwr_lat, :act]
  port :repr_sl_force => [:repr_rpwr_lat, :force_t]
  port :repr_sl_thold_0_b => [:repr_rpwr_lat, :thold_b]
  port :tiup => [:repr_rpwr_lat, :d_mode]
  port :sg_0 => [:repr_rpwr_lat, :sg]
  port :repr_rpwr_lat_delay_lclkr => [:repr_rpwr_lat, :delay_lclkr]
  port :repr_rpwr_lat_mpw1_b => [:repr_rpwr_lat, :mpw1_b]
  port :repr_rpwr_lat_mpw2_b => [:repr_rpwr_lat, :mpw2_b]
  port :repr_scan_in => [:repr_rpwr_lat, :scin]
  port :repr_in => [:repr_rpwr_lat, :din]
  port [:repr_rpwr_lat, :scout] => :repr_scan_out
  port [:repr_rpwr_lat, :dout] => :repr_UNUSED

  behavior do
    tihi <= lit(1, width: 1)
    tiup <= lit(1, width: 1)
    sg_1 <= sg_1_int
    gptr_sl_thold_0 <= gptr_sl_thold_0_int
    delay_lclkr_dc <= prv_delay_lclkr_dc
    mpw1_dc_b <= prv_mpw1_dc_b
    mpw2_dc_b <= prv_mpw2_dc_b
    prv_act_dis <= lit(0, width: 1)
    act_dis <= prv_act_dis
    clkoff_dc_b <= prv_clkoff_dc_b
    repr_in <= lit(0, width: 1)
    spare_unused <= pc_fu_func_slp_sl_thold_3[0]
    perv_3to2_reg_din <= cat(
      pc_fu_func_sl_thold_3, pc_fu_gptr_sl_thold_3, pc_fu_abst_sl_thold_3, pc_fu_sg_3,
      pc_fu_time_sl_thold_3, pc_fu_fce_3, pc_fu_ary_nsl_thold_3, pc_fu_cfg_sl_thold_3,
      pc_fu_repr_sl_thold_3, pc_fu_func_slp_sl_thold_3[1]
    )
    func_slp_sl_thold_2 <= perv_3to2_reg_q[0]
    repr_sl_thold_2 <= perv_3to2_reg_q[1]
    cfg_sl_thold_2 <= perv_3to2_reg_q[2]
    ary_nsl_thold_2 <= perv_3to2_reg_q[3]
    fce_2 <= perv_3to2_reg_q[4]
    time_sl_thold_2 <= perv_3to2_reg_q[5]
    sg_2 <= perv_3to2_reg_q[7..6]
    abst_sl_thold_2 <= perv_3to2_reg_q[8]
    gptr_sl_thold_2 <= perv_3to2_reg_q[9]
    func_sl_thold_2 <= perv_3to2_reg_q[11..10]
    perv_2to1_reg_din <= cat(
      func_sl_thold_2, gptr_sl_thold_2, abst_sl_thold_2, sg_2, time_sl_thold_2, fce_2,
      ary_nsl_thold_2, cfg_sl_thold_2, repr_sl_thold_2, func_slp_sl_thold_2
    )
    func_slp_sl_thold_1 <= perv_2to1_reg_q[0]
    repr_sl_thold_1 <= perv_2to1_reg_q[1]
    cfg_sl_thold_1 <= perv_2to1_reg_q[2]
    ary_nsl_thold_1 <= perv_2to1_reg_q[3]
    fce_1 <= perv_2to1_reg_q[4]
    time_sl_thold_1 <= perv_2to1_reg_q[5]
    sg_1_int <= perv_2to1_reg_q[7..6]
    abst_sl_thold_1 <= perv_2to1_reg_q[8]
    gptr_sl_thold_1 <= perv_2to1_reg_q[9]
    func_sl_thold_1 <= perv_2to1_reg_q[11..10]
    perv_1to0_reg_din <= cat(gptr_sl_thold_1, sg_1_int[1], repr_sl_thold_1)
    repr_sl_thold_0 <= perv_1to0_reg_q[0]
    sg_0 <= perv_1to0_reg_q[1]
    gptr_sl_thold_0_int <= perv_1to0_reg_q[2]
    repr_rpwr_lat_delay_lclkr <= perv_lcbctrl1_delay_lclkr_dc[0]
    repr_rpwr_lat_mpw1_b <= perv_lcbctrl1_mpw1_dc_b[0]
    repr_rpwr_lat_mpw2_b <= perv_lcbctrl1_mpw2_dc_b
    prv_delay_lclkr_dc <= cat(perv_lcbctrl0_delay_lclkr_dc, perv_lcbctrl1_delay_lclkr_dc)
    prv_mpw1_dc_b <= cat(perv_lcbctrl0_mpw1_dc_b, perv_lcbctrl1_mpw1_dc_b)
    prv_mpw2_dc_b <= cat(perv_lcbctrl0_mpw2_dc_b, perv_lcbctrl1_mpw2_dc_b)
  end
end

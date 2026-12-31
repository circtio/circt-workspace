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
# //
# //  Description: Pervasive Core LCB Staging
# //
# //*****************************************************************************

# dev/verilog/work/pcq_clks_stg.v:38 (fixed configuration)
class PcqClksStg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq_clks_stg"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :ccflush_out_dc
  input :gptr_sl_thold_5
  input :time_sl_thold_5
  input :repr_sl_thold_5
  input :cfg_sl_thold_5
  input :cfg_slp_sl_thold_5
  input :abst_sl_thold_5
  input :abst_slp_sl_thold_5
  input :regf_sl_thold_5
  input :regf_slp_sl_thold_5
  input :func_sl_thold_5
  input :func_slp_sl_thold_5
  input :func_nsl_thold_5
  input :func_slp_nsl_thold_5
  input :ary_nsl_thold_5
  input :ary_slp_nsl_thold_5
  input :rtim_sl_thold_5
  input :sg_5
  input :fce_5
  output :pc_pc_ccflush_out_dc
  output :pc_pc_gptr_sl_thold_4
  output :pc_pc_time_sl_thold_4
  output :pc_pc_repr_sl_thold_4
  output :pc_pc_abst_sl_thold_4
  output :pc_pc_abst_slp_sl_thold_4
  output :pc_pc_regf_sl_thold_4
  output :pc_pc_regf_slp_sl_thold_4
  output :pc_pc_func_sl_thold_4
  output :pc_pc_func_slp_sl_thold_4
  output :pc_pc_cfg_sl_thold_4
  output :pc_pc_cfg_slp_sl_thold_4
  output :pc_pc_func_nsl_thold_4
  output :pc_pc_func_slp_nsl_thold_4
  output :pc_pc_ary_nsl_thold_4
  output :pc_pc_ary_slp_nsl_thold_4
  output :pc_pc_rtim_sl_thold_4
  output :pc_pc_sg_4
  output :pc_pc_fce_4
  output :pc_fu_ccflush_dc
  output :pc_fu_gptr_sl_thold_3
  output :pc_fu_time_sl_thold_3
  output :pc_fu_repr_sl_thold_3
  output :pc_fu_abst_sl_thold_3
  output :pc_fu_abst_slp_sl_thold_3
  output :pc_fu_func_sl_thold_3, width: 2
  output :pc_fu_func_slp_sl_thold_3, width: 2
  output :pc_fu_cfg_sl_thold_3
  output :pc_fu_cfg_slp_sl_thold_3
  output :pc_fu_func_nsl_thold_3
  output :pc_fu_func_slp_nsl_thold_3
  output :pc_fu_ary_nsl_thold_3
  output :pc_fu_ary_slp_nsl_thold_3
  output :pc_fu_sg_3, width: 2
  output :pc_fu_fce_3
  output :pc_pc_ccflush_dc
  output :pc_pc_gptr_sl_thold_0
  output :pc_pc_func_sl_thold_0
  output :pc_pc_func_slp_sl_thold_0
  output :pc_pc_cfg_sl_thold_0
  output :pc_pc_cfg_slp_sl_thold_0
  output :pc_pc_sg_0

  wire :pc_pc_gptr_sl_thold_4_int
  wire :pc_pc_time_sl_thold_4_int
  wire :pc_pc_repr_sl_thold_4_int
  wire :pc_pc_abst_sl_thold_4_int
  wire :pc_pc_abst_slp_sl_thold_4_int
  wire :pc_pc_regf_sl_thold_4_int
  wire :pc_pc_regf_slp_sl_thold_4_int
  wire :pc_pc_func_sl_thold_4_int
  wire :pc_pc_func_slp_sl_thold_4_int
  wire :pc_pc_cfg_sl_thold_4_int
  wire :pc_pc_cfg_slp_sl_thold_4_int
  wire :pc_pc_func_nsl_thold_4_int
  wire :pc_pc_func_slp_nsl_thold_4_int
  wire :pc_pc_ary_nsl_thold_4_int
  wire :pc_pc_ary_slp_nsl_thold_4_int
  wire :pc_pc_rtim_sl_thold_4_int
  wire :pc_pc_sg_4_int
  wire :pc_pc_fce_4_int
  wire :pc_pc_gptr_sl_thold_3
  wire :pc_pc_abst_sl_thold_3
  wire :pc_pc_func_sl_thold_3
  wire :pc_pc_func_slp_sl_thold_3
  wire :pc_pc_cfg_slp_sl_thold_3
  wire :pc_pc_cfg_sl_thold_3
  wire :pc_pc_sg_3
  wire :pc_pc_gptr_sl_thold_2
  wire :pc_pc_abst_sl_thold_2
  wire :pc_pc_func_sl_thold_2
  wire :pc_pc_func_slp_sl_thold_2
  wire :pc_pc_cfg_slp_sl_thold_2
  wire :pc_pc_cfg_sl_thold_2
  wire :pc_pc_sg_2
  wire :pc_pc_gptr_sl_thold_1
  wire :pc_pc_abst_sl_thold_1
  wire :pc_pc_func_sl_thold_1
  wire :pc_pc_func_slp_sl_thold_1
  wire :pc_pc_cfg_slp_sl_thold_1
  wire :pc_pc_cfg_sl_thold_1
  wire :pc_pc_sg_1
  wire :lvl5to4_plat_din, width: 18
  wire :lvl5to4_plat_q, width: 18
  wire :fu_clkstg_4to3_din, width: 18
  wire :fu_clkstg_4to3_q, width: 18
  wire :pc_lvl4to3_din, width: 6
  wire :pc_lvl4to3_q, width: 6
  wire :pc_fu_sg_3_0_0
  wire :pc_fu_sg_3_1_1
  wire :pc_fu_func_slp_sl_thold_3_0_0
  wire :pc_fu_func_slp_sl_thold_3_1_1
  wire :pc_fu_func_sl_thold_3_0_0
  wire :pc_fu_func_sl_thold_3_1_1

  instance :lvl5to4_plat, TriPlat53
  port :vdd => [:lvl5to4_plat, :vd]
  port :gnd => [:lvl5to4_plat, :gd]
  port :clk => [:lvl5to4_plat, :clk]
  port :rst => [:lvl5to4_plat, :rst]
  port :ccflush_out_dc => [:lvl5to4_plat, :flush]
  port :lvl5to4_plat_din => [:lvl5to4_plat, :din]
  port [:lvl5to4_plat, :q] => :lvl5to4_plat_q

  instance :fu_clkstg_4to3, TriPlat53
  port :vdd => [:fu_clkstg_4to3, :vd]
  port :gnd => [:fu_clkstg_4to3, :gd]
  port :clk => [:fu_clkstg_4to3, :clk]
  port :rst => [:fu_clkstg_4to3, :rst]
  port :ccflush_out_dc => [:fu_clkstg_4to3, :flush]
  port :fu_clkstg_4to3_din => [:fu_clkstg_4to3, :din]
  port [:fu_clkstg_4to3, :q] => :fu_clkstg_4to3_q

  instance :pc_lvl4to3, TriPlat4
  port :vdd => [:pc_lvl4to3, :vd]
  port :gnd => [:pc_lvl4to3, :gd]
  port :clk => [:pc_lvl4to3, :clk]
  port :rst => [:pc_lvl4to3, :rst]
  port :ccflush_out_dc => [:pc_lvl4to3, :flush]
  port :pc_lvl4to3_din => [:pc_lvl4to3, :din]
  port [:pc_lvl4to3, :q] => :pc_lvl4to3_q

  instance :func_3_2, TriPlat28
  port :vdd => [:func_3_2, :vd]
  port :gnd => [:func_3_2, :gd]
  port :clk => [:func_3_2, :clk]
  port :rst => [:func_3_2, :rst]
  port :ccflush_out_dc => [:func_3_2, :flush]
  port :pc_pc_func_sl_thold_3 => [:func_3_2, :din]
  port [:func_3_2, :q] => :pc_pc_func_sl_thold_2

  instance :func_2_1, TriPlat28
  port :vdd => [:func_2_1, :vd]
  port :gnd => [:func_2_1, :gd]
  port :clk => [:func_2_1, :clk]
  port :rst => [:func_2_1, :rst]
  port :ccflush_out_dc => [:func_2_1, :flush]
  port :pc_pc_func_sl_thold_2 => [:func_2_1, :din]
  port [:func_2_1, :q] => :pc_pc_func_sl_thold_1

  instance :func_1_0, TriPlat28
  port :vdd => [:func_1_0, :vd]
  port :gnd => [:func_1_0, :gd]
  port :clk => [:func_1_0, :clk]
  port :rst => [:func_1_0, :rst]
  port :ccflush_out_dc => [:func_1_0, :flush]
  port :pc_pc_func_sl_thold_1 => [:func_1_0, :din]
  port [:func_1_0, :q] => :pc_pc_func_sl_thold_0

  instance :func_slp_3_2, TriPlat28
  port :vdd => [:func_slp_3_2, :vd]
  port :gnd => [:func_slp_3_2, :gd]
  port :clk => [:func_slp_3_2, :clk]
  port :rst => [:func_slp_3_2, :rst]
  port :ccflush_out_dc => [:func_slp_3_2, :flush]
  port :pc_pc_func_slp_sl_thold_3 => [:func_slp_3_2, :din]
  port [:func_slp_3_2, :q] => :pc_pc_func_slp_sl_thold_2

  instance :func_slp_2_1, TriPlat28
  port :vdd => [:func_slp_2_1, :vd]
  port :gnd => [:func_slp_2_1, :gd]
  port :clk => [:func_slp_2_1, :clk]
  port :rst => [:func_slp_2_1, :rst]
  port :ccflush_out_dc => [:func_slp_2_1, :flush]
  port :pc_pc_func_slp_sl_thold_2 => [:func_slp_2_1, :din]
  port [:func_slp_2_1, :q] => :pc_pc_func_slp_sl_thold_1

  instance :func_slp_1_0, TriPlat28
  port :vdd => [:func_slp_1_0, :vd]
  port :gnd => [:func_slp_1_0, :gd]
  port :clk => [:func_slp_1_0, :clk]
  port :rst => [:func_slp_1_0, :rst]
  port :ccflush_out_dc => [:func_slp_1_0, :flush]
  port :pc_pc_func_slp_sl_thold_1 => [:func_slp_1_0, :din]
  port [:func_slp_1_0, :q] => :pc_pc_func_slp_sl_thold_0

  instance :cfg_3_2, TriPlat28
  port :vdd => [:cfg_3_2, :vd]
  port :gnd => [:cfg_3_2, :gd]
  port :clk => [:cfg_3_2, :clk]
  port :rst => [:cfg_3_2, :rst]
  port :ccflush_out_dc => [:cfg_3_2, :flush]
  port :pc_pc_cfg_sl_thold_3 => [:cfg_3_2, :din]
  port [:cfg_3_2, :q] => :pc_pc_cfg_sl_thold_2

  instance :cfg_2_1, TriPlat28
  port :vdd => [:cfg_2_1, :vd]
  port :gnd => [:cfg_2_1, :gd]
  port :clk => [:cfg_2_1, :clk]
  port :rst => [:cfg_2_1, :rst]
  port :ccflush_out_dc => [:cfg_2_1, :flush]
  port :pc_pc_cfg_sl_thold_2 => [:cfg_2_1, :din]
  port [:cfg_2_1, :q] => :pc_pc_cfg_sl_thold_1

  instance :cfg_1_0, TriPlat28
  port :vdd => [:cfg_1_0, :vd]
  port :gnd => [:cfg_1_0, :gd]
  port :clk => [:cfg_1_0, :clk]
  port :rst => [:cfg_1_0, :rst]
  port :ccflush_out_dc => [:cfg_1_0, :flush]
  port :pc_pc_cfg_sl_thold_1 => [:cfg_1_0, :din]
  port [:cfg_1_0, :q] => :pc_pc_cfg_sl_thold_0

  instance :cfg_slp_3_2, TriPlat28
  port :vdd => [:cfg_slp_3_2, :vd]
  port :gnd => [:cfg_slp_3_2, :gd]
  port :clk => [:cfg_slp_3_2, :clk]
  port :rst => [:cfg_slp_3_2, :rst]
  port :ccflush_out_dc => [:cfg_slp_3_2, :flush]
  port :pc_pc_cfg_slp_sl_thold_3 => [:cfg_slp_3_2, :din]
  port [:cfg_slp_3_2, :q] => :pc_pc_cfg_slp_sl_thold_2

  instance :cfg_slp_2_1, TriPlat28
  port :vdd => [:cfg_slp_2_1, :vd]
  port :gnd => [:cfg_slp_2_1, :gd]
  port :clk => [:cfg_slp_2_1, :clk]
  port :rst => [:cfg_slp_2_1, :rst]
  port :ccflush_out_dc => [:cfg_slp_2_1, :flush]
  port :pc_pc_cfg_slp_sl_thold_2 => [:cfg_slp_2_1, :din]
  port [:cfg_slp_2_1, :q] => :pc_pc_cfg_slp_sl_thold_1

  instance :cfg_slp_1_0, TriPlat28
  port :vdd => [:cfg_slp_1_0, :vd]
  port :gnd => [:cfg_slp_1_0, :gd]
  port :clk => [:cfg_slp_1_0, :clk]
  port :rst => [:cfg_slp_1_0, :rst]
  port :ccflush_out_dc => [:cfg_slp_1_0, :flush]
  port :pc_pc_cfg_slp_sl_thold_1 => [:cfg_slp_1_0, :din]
  port [:cfg_slp_1_0, :q] => :pc_pc_cfg_slp_sl_thold_0

  instance :gptr_3_2, TriPlat28
  port :vdd => [:gptr_3_2, :vd]
  port :gnd => [:gptr_3_2, :gd]
  port :clk => [:gptr_3_2, :clk]
  port :rst => [:gptr_3_2, :rst]
  port :ccflush_out_dc => [:gptr_3_2, :flush]
  port :pc_pc_gptr_sl_thold_3 => [:gptr_3_2, :din]
  port [:gptr_3_2, :q] => :pc_pc_gptr_sl_thold_2

  instance :gptr_2_1, TriPlat28
  port :vdd => [:gptr_2_1, :vd]
  port :gnd => [:gptr_2_1, :gd]
  port :clk => [:gptr_2_1, :clk]
  port :rst => [:gptr_2_1, :rst]
  port :ccflush_out_dc => [:gptr_2_1, :flush]
  port :pc_pc_gptr_sl_thold_2 => [:gptr_2_1, :din]
  port [:gptr_2_1, :q] => :pc_pc_gptr_sl_thold_1

  instance :gptr_1_0, TriPlat28
  port :vdd => [:gptr_1_0, :vd]
  port :gnd => [:gptr_1_0, :gd]
  port :clk => [:gptr_1_0, :clk]
  port :rst => [:gptr_1_0, :rst]
  port :ccflush_out_dc => [:gptr_1_0, :flush]
  port :pc_pc_gptr_sl_thold_1 => [:gptr_1_0, :din]
  port [:gptr_1_0, :q] => :pc_pc_gptr_sl_thold_0

  instance :sg_3_2, TriPlat28
  port :vdd => [:sg_3_2, :vd]
  port :gnd => [:sg_3_2, :gd]
  port :clk => [:sg_3_2, :clk]
  port :rst => [:sg_3_2, :rst]
  port :ccflush_out_dc => [:sg_3_2, :flush]
  port :pc_pc_sg_3 => [:sg_3_2, :din]
  port [:sg_3_2, :q] => :pc_pc_sg_2

  instance :sg_2_1, TriPlat28
  port :vdd => [:sg_2_1, :vd]
  port :gnd => [:sg_2_1, :gd]
  port :clk => [:sg_2_1, :clk]
  port :rst => [:sg_2_1, :rst]
  port :ccflush_out_dc => [:sg_2_1, :flush]
  port :pc_pc_sg_2 => [:sg_2_1, :din]
  port [:sg_2_1, :q] => :pc_pc_sg_1

  instance :sg_1_0, TriPlat28
  port :vdd => [:sg_1_0, :vd]
  port :gnd => [:sg_1_0, :gd]
  port :clk => [:sg_1_0, :clk]
  port :rst => [:sg_1_0, :rst]
  port :ccflush_out_dc => [:sg_1_0, :flush]
  port :pc_pc_sg_1 => [:sg_1_0, :din]
  port [:sg_1_0, :q] => :pc_pc_sg_0

  behavior do
    pc_pc_ccflush_out_dc <= ccflush_out_dc
    pc_pc_ccflush_dc <= ccflush_out_dc
    pc_fu_ccflush_dc <= ccflush_out_dc
    pc_pc_gptr_sl_thold_4 <= pc_pc_gptr_sl_thold_4_int
    pc_pc_time_sl_thold_4 <= pc_pc_time_sl_thold_4_int
    pc_pc_repr_sl_thold_4 <= pc_pc_repr_sl_thold_4_int
    pc_pc_abst_sl_thold_4 <= pc_pc_abst_sl_thold_4_int
    pc_pc_abst_slp_sl_thold_4 <= pc_pc_abst_slp_sl_thold_4_int
    pc_pc_regf_sl_thold_4 <= pc_pc_regf_sl_thold_4_int
    pc_pc_regf_slp_sl_thold_4 <= pc_pc_regf_slp_sl_thold_4_int
    pc_pc_func_sl_thold_4 <= pc_pc_func_sl_thold_4_int
    pc_pc_func_slp_sl_thold_4 <= pc_pc_func_slp_sl_thold_4_int
    pc_pc_cfg_sl_thold_4 <= pc_pc_cfg_sl_thold_4_int
    pc_pc_cfg_slp_sl_thold_4 <= pc_pc_cfg_slp_sl_thold_4_int
    pc_pc_func_nsl_thold_4 <= pc_pc_func_nsl_thold_4_int
    pc_pc_func_slp_nsl_thold_4 <= pc_pc_func_slp_nsl_thold_4_int
    pc_pc_ary_nsl_thold_4 <= pc_pc_ary_nsl_thold_4_int
    pc_pc_ary_slp_nsl_thold_4 <= pc_pc_ary_slp_nsl_thold_4_int
    pc_pc_rtim_sl_thold_4 <= pc_pc_rtim_sl_thold_4_int
    pc_pc_sg_4 <= pc_pc_sg_4_int
    pc_pc_fce_4 <= pc_pc_fce_4_int
    lvl5to4_plat_din <= cat(
      gptr_sl_thold_5, time_sl_thold_5, repr_sl_thold_5, rtim_sl_thold_5, abst_sl_thold_5,
      abst_slp_sl_thold_5, regf_sl_thold_5, regf_slp_sl_thold_5, func_sl_thold_5, func_slp_sl_thold_5,
      cfg_sl_thold_5, cfg_slp_sl_thold_5, func_nsl_thold_5, func_slp_nsl_thold_5, ary_nsl_thold_5,
      ary_slp_nsl_thold_5, sg_5, fce_5
    )
    pc_pc_fce_4_int <= lvl5to4_plat_q[0]
    pc_pc_sg_4_int <= lvl5to4_plat_q[1]
    pc_pc_ary_slp_nsl_thold_4_int <= lvl5to4_plat_q[2]
    pc_pc_ary_nsl_thold_4_int <= lvl5to4_plat_q[3]
    pc_pc_func_slp_nsl_thold_4_int <= lvl5to4_plat_q[4]
    pc_pc_func_nsl_thold_4_int <= lvl5to4_plat_q[5]
    pc_pc_cfg_slp_sl_thold_4_int <= lvl5to4_plat_q[6]
    pc_pc_cfg_sl_thold_4_int <= lvl5to4_plat_q[7]
    pc_pc_func_slp_sl_thold_4_int <= lvl5to4_plat_q[8]
    pc_pc_func_sl_thold_4_int <= lvl5to4_plat_q[9]
    pc_pc_regf_slp_sl_thold_4_int <= lvl5to4_plat_q[10]
    pc_pc_regf_sl_thold_4_int <= lvl5to4_plat_q[11]
    pc_pc_abst_slp_sl_thold_4_int <= lvl5to4_plat_q[12]
    pc_pc_abst_sl_thold_4_int <= lvl5to4_plat_q[13]
    pc_pc_rtim_sl_thold_4_int <= lvl5to4_plat_q[14]
    pc_pc_repr_sl_thold_4_int <= lvl5to4_plat_q[15]
    pc_pc_time_sl_thold_4_int <= lvl5to4_plat_q[16]
    pc_pc_gptr_sl_thold_4_int <= lvl5to4_plat_q[17]
    fu_clkstg_4to3_din <= cat(
      pc_pc_gptr_sl_thold_4_int, pc_pc_time_sl_thold_4_int, pc_pc_repr_sl_thold_4_int,
      pc_pc_abst_sl_thold_4_int, pc_pc_abst_slp_sl_thold_4_int, pc_pc_func_sl_thold_4_int,
      pc_pc_func_sl_thold_4_int, pc_pc_func_slp_sl_thold_4_int, pc_pc_func_slp_sl_thold_4_int,
      pc_pc_cfg_sl_thold_4_int, pc_pc_cfg_slp_sl_thold_4_int, pc_pc_func_nsl_thold_4_int,
      pc_pc_func_slp_nsl_thold_4_int, pc_pc_ary_nsl_thold_4_int, pc_pc_ary_slp_nsl_thold_4_int,
      pc_pc_sg_4_int, pc_pc_sg_4_int, pc_pc_fce_4_int
    )
    pc_fu_fce_3 <= fu_clkstg_4to3_q[0]
    pc_fu_ary_slp_nsl_thold_3 <= fu_clkstg_4to3_q[3]
    pc_fu_ary_nsl_thold_3 <= fu_clkstg_4to3_q[4]
    pc_fu_func_slp_nsl_thold_3 <= fu_clkstg_4to3_q[5]
    pc_fu_func_nsl_thold_3 <= fu_clkstg_4to3_q[6]
    pc_fu_cfg_slp_sl_thold_3 <= fu_clkstg_4to3_q[7]
    pc_fu_cfg_sl_thold_3 <= fu_clkstg_4to3_q[8]
    pc_fu_abst_slp_sl_thold_3 <= fu_clkstg_4to3_q[13]
    pc_fu_abst_sl_thold_3 <= fu_clkstg_4to3_q[14]
    pc_fu_repr_sl_thold_3 <= fu_clkstg_4to3_q[15]
    pc_fu_time_sl_thold_3 <= fu_clkstg_4to3_q[16]
    pc_fu_gptr_sl_thold_3 <= fu_clkstg_4to3_q[17]
    pc_lvl4to3_din <= cat(
      pc_pc_func_sl_thold_4_int, pc_pc_func_slp_sl_thold_4_int, pc_pc_cfg_sl_thold_4_int,
      pc_pc_cfg_slp_sl_thold_4_int, pc_pc_gptr_sl_thold_4_int, pc_pc_sg_4_int
    )
    pc_pc_sg_3 <= pc_lvl4to3_q[0]
    pc_pc_gptr_sl_thold_3 <= pc_lvl4to3_q[1]
    pc_pc_cfg_slp_sl_thold_3 <= pc_lvl4to3_q[2]
    pc_pc_cfg_sl_thold_3 <= pc_lvl4to3_q[3]
    pc_pc_func_slp_sl_thold_3 <= pc_lvl4to3_q[4]
    pc_pc_func_sl_thold_3 <= pc_lvl4to3_q[5]
    pc_fu_sg_3_0_0 <= fu_clkstg_4to3_q[1]
    pc_fu_sg_3_1_1 <= fu_clkstg_4to3_q[2]
    pc_fu_sg_3 <= cat(pc_fu_sg_3_1_1, pc_fu_sg_3_0_0)
    pc_fu_func_slp_sl_thold_3_0_0 <= fu_clkstg_4to3_q[9]
    pc_fu_func_slp_sl_thold_3_1_1 <= fu_clkstg_4to3_q[10]
    pc_fu_func_slp_sl_thold_3 <= cat(pc_fu_func_slp_sl_thold_3_1_1, pc_fu_func_slp_sl_thold_3_0_0)
    pc_fu_func_sl_thold_3_0_0 <= fu_clkstg_4to3_q[11]
    pc_fu_func_sl_thold_3_1_1 <= fu_clkstg_4to3_q[12]
    pc_fu_func_sl_thold_3 <= cat(pc_fu_func_sl_thold_3_1_1, pc_fu_func_sl_thold_3_0_0)
  end
end

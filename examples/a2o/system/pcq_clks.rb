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
# //  Description: Pervasive Core LCB Controls
# //
# //*****************************************************************************

# dev/verilog/work/pcq_clks.v:38 (fixed configuration)
class PcqClks < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq_clks"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :rtim_sl_thold_7
  input :func_sl_thold_7
  input :func_nsl_thold_7
  input :ary_nsl_thold_7
  input :sg_7
  input :fce_7
  input :gsd_test_enable_dc
  input :gsd_test_acmode_dc
  input :ccflush_dc
  input :ccenable_dc
  input :lbist_en_dc
  input :lbist_ip_dc
  input :rg_ck_fast_xstop
  input :ct_ck_pm_ccflush_disable
  input :ct_ck_pm_raise_tholds
  input :scan_type_dc, width: 9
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

  wire :rtim_sl_thold_6
  wire :func_sl_thold_6
  wire :func_nsl_thold_6
  wire :ary_nsl_thold_6
  wire :sg_6
  wire :fce_6
  wire :ccflush_out_dc
  wire :gptr_sl_thold_5
  wire :time_sl_thold_5
  wire :repr_sl_thold_5
  wire :abst_sl_thold_5
  wire :abst_slp_sl_thold_5
  wire :regf_sl_thold_5
  wire :regf_slp_sl_thold_5
  wire :func_sl_thold_5
  wire :func_slp_sl_thold_5
  wire :cfg_sl_thold_5
  wire :cfg_slp_sl_thold_5
  wire :func_nsl_thold_5
  wire :func_slp_nsl_thold_5
  wire :ary_nsl_thold_5
  wire :ary_slp_nsl_thold_5
  wire :rtim_sl_thold_5
  wire :sg_5
  wire :fce_5
  wire :lvl7to6_plat_din, width: 6
  wire :lvl7to6_plat_q, width: 6

  instance :clkctrl, PcqClksCtrl
  port :vdd => [:clkctrl, :vdd]
  port :gnd => [:clkctrl, :gnd]
  port :clk => [:clkctrl, :clk]
  port :rst => [:clkctrl, :rst]
  port :rtim_sl_thold_6 => [:clkctrl, :rtim_sl_thold_6]
  port :func_sl_thold_6 => [:clkctrl, :func_sl_thold_6]
  port :func_nsl_thold_6 => [:clkctrl, :func_nsl_thold_6]
  port :ary_nsl_thold_6 => [:clkctrl, :ary_nsl_thold_6]
  port :sg_6 => [:clkctrl, :sg_6]
  port :fce_6 => [:clkctrl, :fce_6]
  port :gsd_test_enable_dc => [:clkctrl, :gsd_test_enable_dc]
  port :gsd_test_acmode_dc => [:clkctrl, :gsd_test_acmode_dc]
  port :ccflush_dc => [:clkctrl, :ccflush_dc]
  port :ccenable_dc => [:clkctrl, :ccenable_dc]
  port :lbist_en_dc => [:clkctrl, :lbist_en_dc]
  port :lbist_ip_dc => [:clkctrl, :lbist_ip_dc]
  port :rg_ck_fast_xstop => [:clkctrl, :rg_ck_fast_xstop]
  port :ct_ck_pm_ccflush_disable => [:clkctrl, :ct_ck_pm_ccflush_disable]
  port :ct_ck_pm_raise_tholds => [:clkctrl, :ct_ck_pm_raise_tholds]
  port :scan_type_dc => [:clkctrl, :scan_type_dc]
  port [:clkctrl, :ccflush_out_dc] => :ccflush_out_dc
  port [:clkctrl, :gptr_sl_thold_5] => :gptr_sl_thold_5
  port [:clkctrl, :time_sl_thold_5] => :time_sl_thold_5
  port [:clkctrl, :repr_sl_thold_5] => :repr_sl_thold_5
  port [:clkctrl, :cfg_sl_thold_5] => :cfg_sl_thold_5
  port [:clkctrl, :cfg_slp_sl_thold_5] => :cfg_slp_sl_thold_5
  port [:clkctrl, :abst_sl_thold_5] => :abst_sl_thold_5
  port [:clkctrl, :abst_slp_sl_thold_5] => :abst_slp_sl_thold_5
  port [:clkctrl, :regf_sl_thold_5] => :regf_sl_thold_5
  port [:clkctrl, :regf_slp_sl_thold_5] => :regf_slp_sl_thold_5
  port [:clkctrl, :func_sl_thold_5] => :func_sl_thold_5
  port [:clkctrl, :func_slp_sl_thold_5] => :func_slp_sl_thold_5
  port [:clkctrl, :func_nsl_thold_5] => :func_nsl_thold_5
  port [:clkctrl, :func_slp_nsl_thold_5] => :func_slp_nsl_thold_5
  port [:clkctrl, :ary_nsl_thold_5] => :ary_nsl_thold_5
  port [:clkctrl, :ary_slp_nsl_thold_5] => :ary_slp_nsl_thold_5
  port [:clkctrl, :rtim_sl_thold_5] => :rtim_sl_thold_5
  port [:clkctrl, :sg_5] => :sg_5
  port [:clkctrl, :fce_5] => :fce_5

  instance :clkstg, PcqClksStg
  port :vdd => [:clkstg, :vdd]
  port :gnd => [:clkstg, :gnd]
  port :clk => [:clkstg, :clk]
  port :rst => [:clkstg, :rst]
  port :ccflush_out_dc => [:clkstg, :ccflush_out_dc]
  port :gptr_sl_thold_5 => [:clkstg, :gptr_sl_thold_5]
  port :time_sl_thold_5 => [:clkstg, :time_sl_thold_5]
  port :repr_sl_thold_5 => [:clkstg, :repr_sl_thold_5]
  port :cfg_sl_thold_5 => [:clkstg, :cfg_sl_thold_5]
  port :cfg_slp_sl_thold_5 => [:clkstg, :cfg_slp_sl_thold_5]
  port :abst_sl_thold_5 => [:clkstg, :abst_sl_thold_5]
  port :abst_slp_sl_thold_5 => [:clkstg, :abst_slp_sl_thold_5]
  port :regf_sl_thold_5 => [:clkstg, :regf_sl_thold_5]
  port :regf_slp_sl_thold_5 => [:clkstg, :regf_slp_sl_thold_5]
  port :func_sl_thold_5 => [:clkstg, :func_sl_thold_5]
  port :func_slp_sl_thold_5 => [:clkstg, :func_slp_sl_thold_5]
  port :func_nsl_thold_5 => [:clkstg, :func_nsl_thold_5]
  port :func_slp_nsl_thold_5 => [:clkstg, :func_slp_nsl_thold_5]
  port :ary_nsl_thold_5 => [:clkstg, :ary_nsl_thold_5]
  port :ary_slp_nsl_thold_5 => [:clkstg, :ary_slp_nsl_thold_5]
  port :rtim_sl_thold_5 => [:clkstg, :rtim_sl_thold_5]
  port :sg_5 => [:clkstg, :sg_5]
  port :fce_5 => [:clkstg, :fce_5]
  port [:clkstg, :pc_pc_ccflush_out_dc] => :pc_pc_ccflush_out_dc
  port [:clkstg, :pc_pc_gptr_sl_thold_4] => :pc_pc_gptr_sl_thold_4
  port [:clkstg, :pc_pc_time_sl_thold_4] => :pc_pc_time_sl_thold_4
  port [:clkstg, :pc_pc_repr_sl_thold_4] => :pc_pc_repr_sl_thold_4
  port [:clkstg, :pc_pc_abst_sl_thold_4] => :pc_pc_abst_sl_thold_4
  port [:clkstg, :pc_pc_abst_slp_sl_thold_4] => :pc_pc_abst_slp_sl_thold_4
  port [:clkstg, :pc_pc_regf_sl_thold_4] => :pc_pc_regf_sl_thold_4
  port [:clkstg, :pc_pc_regf_slp_sl_thold_4] => :pc_pc_regf_slp_sl_thold_4
  port [:clkstg, :pc_pc_func_sl_thold_4] => :pc_pc_func_sl_thold_4
  port [:clkstg, :pc_pc_func_slp_sl_thold_4] => :pc_pc_func_slp_sl_thold_4
  port [:clkstg, :pc_pc_cfg_sl_thold_4] => :pc_pc_cfg_sl_thold_4
  port [:clkstg, :pc_pc_cfg_slp_sl_thold_4] => :pc_pc_cfg_slp_sl_thold_4
  port [:clkstg, :pc_pc_func_nsl_thold_4] => :pc_pc_func_nsl_thold_4
  port [:clkstg, :pc_pc_func_slp_nsl_thold_4] => :pc_pc_func_slp_nsl_thold_4
  port [:clkstg, :pc_pc_ary_nsl_thold_4] => :pc_pc_ary_nsl_thold_4
  port [:clkstg, :pc_pc_ary_slp_nsl_thold_4] => :pc_pc_ary_slp_nsl_thold_4
  port [:clkstg, :pc_pc_rtim_sl_thold_4] => :pc_pc_rtim_sl_thold_4
  port [:clkstg, :pc_pc_sg_4] => :pc_pc_sg_4
  port [:clkstg, :pc_pc_fce_4] => :pc_pc_fce_4
  port [:clkstg, :pc_fu_ccflush_dc] => :pc_fu_ccflush_dc
  port [:clkstg, :pc_fu_gptr_sl_thold_3] => :pc_fu_gptr_sl_thold_3
  port [:clkstg, :pc_fu_time_sl_thold_3] => :pc_fu_time_sl_thold_3
  port [:clkstg, :pc_fu_repr_sl_thold_3] => :pc_fu_repr_sl_thold_3
  port [:clkstg, :pc_fu_abst_sl_thold_3] => :pc_fu_abst_sl_thold_3
  port [:clkstg, :pc_fu_abst_slp_sl_thold_3] => :pc_fu_abst_slp_sl_thold_3
  port [:clkstg, :pc_fu_func_sl_thold_3] => :pc_fu_func_sl_thold_3
  port [:clkstg, :pc_fu_func_slp_sl_thold_3] => :pc_fu_func_slp_sl_thold_3
  port [:clkstg, :pc_fu_cfg_sl_thold_3] => :pc_fu_cfg_sl_thold_3
  port [:clkstg, :pc_fu_cfg_slp_sl_thold_3] => :pc_fu_cfg_slp_sl_thold_3
  port [:clkstg, :pc_fu_func_nsl_thold_3] => :pc_fu_func_nsl_thold_3
  port [:clkstg, :pc_fu_func_slp_nsl_thold_3] => :pc_fu_func_slp_nsl_thold_3
  port [:clkstg, :pc_fu_ary_nsl_thold_3] => :pc_fu_ary_nsl_thold_3
  port [:clkstg, :pc_fu_ary_slp_nsl_thold_3] => :pc_fu_ary_slp_nsl_thold_3
  port [:clkstg, :pc_fu_sg_3] => :pc_fu_sg_3
  port [:clkstg, :pc_fu_fce_3] => :pc_fu_fce_3
  port [:clkstg, :pc_pc_ccflush_dc] => :pc_pc_ccflush_dc
  port [:clkstg, :pc_pc_gptr_sl_thold_0] => :pc_pc_gptr_sl_thold_0
  port [:clkstg, :pc_pc_func_sl_thold_0] => :pc_pc_func_sl_thold_0
  port [:clkstg, :pc_pc_func_slp_sl_thold_0] => :pc_pc_func_slp_sl_thold_0
  port [:clkstg, :pc_pc_cfg_sl_thold_0] => :pc_pc_cfg_sl_thold_0
  port [:clkstg, :pc_pc_cfg_slp_sl_thold_0] => :pc_pc_cfg_slp_sl_thold_0
  port [:clkstg, :pc_pc_sg_0] => :pc_pc_sg_0

  instance :lvl7to6_plat, TriPlat4
  port :vdd => [:lvl7to6_plat, :vd]
  port :gnd => [:lvl7to6_plat, :gd]
  port :clk => [:lvl7to6_plat, :clk]
  port :rst => [:lvl7to6_plat, :rst]
  port :ccflush_dc => [:lvl7to6_plat, :flush]
  port :lvl7to6_plat_din => [:lvl7to6_plat, :din]
  port [:lvl7to6_plat, :q] => :lvl7to6_plat_q

  behavior do
    lvl7to6_plat_din <= cat(rtim_sl_thold_7, func_sl_thold_7, func_nsl_thold_7, ary_nsl_thold_7, sg_7, fce_7)
    fce_6 <= lvl7to6_plat_q[0]
    sg_6 <= lvl7to6_plat_q[1]
    ary_nsl_thold_6 <= lvl7to6_plat_q[2]
    func_nsl_thold_6 <= lvl7to6_plat_q[3]
    func_sl_thold_6 <= lvl7to6_plat_q[4]
    rtim_sl_thold_6 <= lvl7to6_plat_q[5]
  end
end

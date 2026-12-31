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
# //  Description: Pervasive Core LCB Control Component
# //
# //*****************************************************************************

# dev/verilog/work/pcq_clks_ctrl.v:38 (fixed configuration)
class PcqClksCtrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq_clks_ctrl"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :rtim_sl_thold_6
  input :func_sl_thold_6
  input :func_nsl_thold_6
  input :ary_nsl_thold_6
  input :sg_6
  input :fce_6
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
  output :ccflush_out_dc
  output :gptr_sl_thold_5
  output :time_sl_thold_5
  output :repr_sl_thold_5
  output :cfg_sl_thold_5
  output :cfg_slp_sl_thold_5
  output :abst_sl_thold_5
  output :abst_slp_sl_thold_5
  output :regf_sl_thold_5
  output :regf_slp_sl_thold_5
  output :func_sl_thold_5
  output :func_slp_sl_thold_5
  output :func_nsl_thold_5
  output :func_slp_nsl_thold_5
  output :ary_nsl_thold_5
  output :ary_slp_nsl_thold_5
  output :rtim_sl_thold_5
  output :sg_5
  output :fce_5

  wire :fast_xstop_gated_staged
  wire :fce_in
  wire :sg_in
  wire :ary_nsl_thold
  wire :func_nsl_thold
  wire :rtim_sl_thold
  wire :func_sl_thold
  wire :gptr_sl_thold_in
  wire :time_sl_thold_in
  wire :repr_sl_thold_in
  wire :rtim_sl_thold_in
  wire :cfg_run_sl_thold_in
  wire :cfg_slp_sl_thold_in
  wire :abst_run_sl_thold_in
  wire :abst_slp_sl_thold_in
  wire :regf_run_sl_thold_in
  wire :regf_slp_sl_thold_in
  wire :func_run_sl_thold_in
  wire :func_slp_sl_thold_in
  wire :func_run_nsl_thold_in
  wire :func_slp_nsl_thold_in
  wire :ary_run_nsl_thold_in
  wire :ary_slp_nsl_thold_in
  wire :pm_ccflush_disable_dc
  wire :ccflush_out_dc_int
  wire :testdc
  wire :thold_overide_ctrl
  wire :scan_type_b, width: 9
  wire :unused_signals
  wire :sg_fce_plat_din, width: 2
  wire :sg_fce_plat_q, width: 2
  wire :thold_plat_din, width: 16
  wire :thold_plat_q, width: 16

  instance :fast_stop_staging, TriPlat28
  port :vdd => [:fast_stop_staging, :vd]
  port :gnd => [:fast_stop_staging, :gd]
  port :clk => [:fast_stop_staging, :clk]
  port :rst => [:fast_stop_staging, :rst]
  port :ccflush_out_dc_int => [:fast_stop_staging, :flush]
  port :rg_ck_fast_xstop => [:fast_stop_staging, :din]
  port [:fast_stop_staging, :q] => :fast_xstop_gated_staged

  instance :sg_fce_plat, TriPlat33
  port :vdd => [:sg_fce_plat, :vd]
  port :gnd => [:sg_fce_plat, :gd]
  port :clk => [:sg_fce_plat, :clk]
  port :rst => [:sg_fce_plat, :rst]
  port :ccflush_out_dc_int => [:sg_fce_plat, :flush]
  port :sg_fce_plat_din => [:sg_fce_plat, :din]
  port [:sg_fce_plat, :q] => :sg_fce_plat_q

  instance :thold_plat, TriPlat5
  port :vdd => [:thold_plat, :vd]
  port :gnd => [:thold_plat, :gd]
  port :clk => [:thold_plat, :clk]
  port :rst => [:thold_plat, :rst]
  port :ccflush_out_dc_int => [:thold_plat, :flush]
  port :thold_plat_din => [:thold_plat, :din]
  port [:thold_plat, :q] => :thold_plat_q

  behavior do
    unused_signals <= (((scan_type_b[6] | scan_type_b[4]) | reduce_or(scan_type_b[2..0])) | lbist_ip_dc)
    testdc <= (gsd_test_enable_dc & (~gsd_test_acmode_dc))
    sg_in <= (sg_6 & ccenable_dc)
    fce_in <= (fce_6 & ccenable_dc)
    scan_type_b <= (sg_in.replicate(9) & (~scan_type_dc))
    thold_overide_ctrl <= (((fast_xstop_gated_staged & (~sg_in)) & (~lbist_en_dc)) & (~gsd_test_enable_dc))
    rtim_sl_thold <= rtim_sl_thold_6
    func_sl_thold <= (func_sl_thold_6 | thold_overide_ctrl)
    func_nsl_thold <= (func_nsl_thold_6 | thold_overide_ctrl)
    ary_nsl_thold <= (ary_nsl_thold_6 | thold_overide_ctrl)
    pm_ccflush_disable_dc <= ct_ck_pm_ccflush_disable
    ccflush_out_dc_int <= (ccflush_dc & (((~pm_ccflush_disable_dc) | lbist_en_dc) | testdc))
    ccflush_out_dc <= ccflush_out_dc_int
    gptr_sl_thold_in <= ((func_sl_thold | (~scan_type_dc[6])) | (~ccenable_dc))
    time_sl_thold_in <= ((func_sl_thold | (~scan_type_dc[1])) | (~ccenable_dc))
    repr_sl_thold_in <= ((func_sl_thold | (~scan_type_dc[2])) | (~ccenable_dc))
    cfg_run_sl_thold_in <= ((func_sl_thold | scan_type_b[7]) | (((ct_ck_pm_raise_tholds & (~sg_in)) & (~lbist_en_dc)) & (~gsd_test_enable_dc)))
    cfg_slp_sl_thold_in <= (func_sl_thold | scan_type_b[7])
    abst_run_sl_thold_in <= ((func_sl_thold | scan_type_b[3]) | (((ct_ck_pm_raise_tholds & (~sg_in)) & (~lbist_en_dc)) & (~gsd_test_enable_dc)))
    abst_slp_sl_thold_in <= (func_sl_thold | scan_type_b[3])
    regf_run_sl_thold_in <= ((func_sl_thold | scan_type_b[5]) | (((ct_ck_pm_raise_tholds & (~sg_in)) & (~lbist_en_dc)) & (~gsd_test_enable_dc)))
    regf_slp_sl_thold_in <= (func_sl_thold | scan_type_b[5])
    func_run_sl_thold_in <= ((func_sl_thold | scan_type_b[8]) | (((ct_ck_pm_raise_tholds & (~sg_in)) & (~lbist_en_dc)) & (~gsd_test_enable_dc)))
    func_slp_sl_thold_in <= (func_sl_thold | scan_type_b[8])
    func_run_nsl_thold_in <= (func_nsl_thold | (((ct_ck_pm_raise_tholds & (~fce_in)) & (~lbist_en_dc)) & (~gsd_test_enable_dc)))
    func_slp_nsl_thold_in <= func_nsl_thold
    ary_run_nsl_thold_in <= (ary_nsl_thold | (((ct_ck_pm_raise_tholds & (~fce_in)) & (~lbist_en_dc)) & (~gsd_test_enable_dc)))
    ary_slp_nsl_thold_in <= ary_nsl_thold
    rtim_sl_thold_in <= rtim_sl_thold
    sg_fce_plat_din <= cat(sg_in, fce_in)
    fce_5 <= sg_fce_plat_q[0]
    sg_5 <= sg_fce_plat_q[1]
    thold_plat_din <= cat(
      gptr_sl_thold_in, time_sl_thold_in, repr_sl_thold_in, cfg_run_sl_thold_in, cfg_slp_sl_thold_in,
      abst_run_sl_thold_in, abst_slp_sl_thold_in, regf_run_sl_thold_in, regf_slp_sl_thold_in,
      func_run_sl_thold_in, func_slp_sl_thold_in, func_run_nsl_thold_in, func_slp_nsl_thold_in,
      ary_run_nsl_thold_in, ary_slp_nsl_thold_in, rtim_sl_thold_in
    )
    rtim_sl_thold_5 <= thold_plat_q[0]
    ary_slp_nsl_thold_5 <= thold_plat_q[1]
    ary_nsl_thold_5 <= thold_plat_q[2]
    func_slp_nsl_thold_5 <= thold_plat_q[3]
    func_nsl_thold_5 <= thold_plat_q[4]
    func_slp_sl_thold_5 <= thold_plat_q[5]
    func_sl_thold_5 <= thold_plat_q[6]
    regf_slp_sl_thold_5 <= thold_plat_q[7]
    regf_sl_thold_5 <= thold_plat_q[8]
    abst_slp_sl_thold_5 <= thold_plat_q[9]
    abst_sl_thold_5 <= thold_plat_q[10]
    cfg_slp_sl_thold_5 <= thold_plat_q[11]
    cfg_sl_thold_5 <= thold_plat_q[12]
    repr_sl_thold_5 <= thold_plat_q[13]
    time_sl_thold_5 <= thold_plat_q[14]
    gptr_sl_thold_5 <= thold_plat_q[15]
  end
end

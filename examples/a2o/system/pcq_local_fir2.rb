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
# //  Description: Generic Local FIR Component
# //
# //*****************************************************************************

# dev/verilog/work/pcq_local_fir2.v:38 (fixed configuration)
class PcqLocalFir2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq_local_fir2"
  end

  input :clk
  input :rst
  input :vdd
  input :gnd
  input :lcb_clkoff_dc_b
  input :lcb_mpw1_dc_b
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc
  input :lcb_act_dis_dc
  input :lcb_sg_0
  input :lcb_func_slp_sl_thold_0
  input :lcb_cfg_slp_sl_thold_0
  input :mode_scan_siv, width: 115
  output :mode_scan_sov, width: 115
  input :func_scan_siv, width: 5
  output :func_scan_sov, width: 5
  input :sys_xstop_in
  input :error_in, width: 28
  output :xstop_err
  output :recov_err
  output :lxstop_mchk
  output :trace_error
  input :recov_reset
  output :fir_out, width: 28
  output :act0_out, width: 28
  output :act1_out, width: 28
  output :mask_out, width: 28
  input :sc_parity_error_inject
  input :sc_active
  input :sc_wr_q
  input :sc_addr_v, width: 9
  input :sc_wdata, width: 28
  output :sc_rdata, width: 28
  output :fir_parity_check, width: 3

  wire :func_d1clk
  wire :func_d2clk
  wire :func_lclk
  wire :mode_d1clk
  wire :mode_d2clk
  wire :scom_mode_d1clk
  wire :scom_mode_d2clk
  wire :func_thold_b
  wire :func_force
  wire :mode_thold_b
  wire :mode_force
  wire :data_ones, width: 28
  wire :or_fir, width: 28
  wire :and_fir, width: 28
  wire :or_mask, width: 28
  wire :and_mask, width: 28
  wire :fir_mask_in, width: 28
  wire :fir_mask_lt, width: 28
  wire :masked, width: 28
  wire :fir_mask_par_in
  wire :fir_mask_par_lt
  wire :fir_mask_par_err
  wire :fir_action0_in, width: 28
  wire :fir_action0_lt, width: 28
  wire :fir_action0_par_in
  wire :fir_action0_par_lt
  wire :fir_action0_par_err
  wire :fir_action1_in, width: 28
  wire :fir_action1_lt, width: 28
  wire :fir_action1_par_in
  wire :fir_action1_par_lt
  wire :fir_action1_par_err
  wire :fir_reset, width: 28
  wire :error_input, width: 28
  wire :fir_error_in_reef, width: 28
  wire :fir_in, width: 28
  wire :fir_lt, width: 28
  wire :fir_act
  wire :block_fir
  wire :or_fir_load
  wire :and_fir_ones
  wire :and_fir_load
  wire :or_mask_load
  wire :and_mask_ones
  wire :and_mask_load
  wire :sys_xstop_lt
  wire :recov_in
  wire :recov_lt
  wire :xstop_in
  wire :xstop_lt
  wire :trace_error_in
  wire :trace_error_lt
  wire :tieup
  wire :mode_si, width: 115
  wire :mode_so, width: 115
  wire :func_si, width: 5
  wire :func_so, width: 5
  wire :unused_signals
  wire :mchkgen_lxstop_mchk_in
  wire :mchkgen_lxstop_mchk_lt
  wire :fir_action0_scan_in, width: 28
  wire :fir_action0_scan_out, width: 28
  wire :fir_action0_par_scan_in
  wire :fir_action0_par_scan_out
  wire :fir_action1_scan_in, width: 28
  wire :fir_action1_scan_out, width: 28
  wire :fir_action1_par_scan_in
  wire :fir_action1_par_scan_out
  wire :fir_mask_scan_in, width: 28
  wire :fir_mask_scan_out, width: 28
  wire :fir_mask_par_scan_in
  wire :fir_mask_par_scan_out
  wire :fir_scan_in, width: 28
  wire :fir_scan_out, width: 28
  wire :sys_xstop_scan_in
  wire :sys_xstop_scan_out
  wire :recov_scan_in
  wire :recov_scan_out
  wire :xstop_scan_in
  wire :xstop_scan_out
  wire :trace_err_scan_in
  wire :trace_err_scan_out
  wire :mchkgen_mchk_scan_in
  wire :mchkgen_mchk_scan_out

  instance :func_lcbor, TriLcbor
  port :lcb_clkoff_dc_b => [:func_lcbor, :clkoff_b]
  port :lcb_func_slp_sl_thold_0 => [:func_lcbor, :thold]
  port :lcb_sg_0 => [:func_lcbor, :sg]
  port :lcb_act_dis_dc => [:func_lcbor, :act_dis]
  port [:func_lcbor, :force_t] => :func_force
  port [:func_lcbor, :thold_b] => :func_thold_b

  instance :func_lcb, TriLcbnd
  port :vdd => [:func_lcb, :vd]
  port :gnd => [:func_lcb, :gd]
  port :tieup => [:func_lcb, :act]
  port :lcb_delay_lclkr_dc => [:func_lcb, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:func_lcb, :mpw1_b]
  port :lcb_mpw2_dc_b => [:func_lcb, :mpw2_b]
  port :clk => [:func_lcb, :clk]
  port :rst => [:func_lcb, :rst]
  port :func_force => [:func_lcb, :force_t]
  port :lcb_sg_0 => [:func_lcb, :sg]
  port :func_thold_b => [:func_lcb, :thold_b]
  port [:func_lcb, :d1clk] => :func_d1clk
  port [:func_lcb, :d2clk] => :func_d2clk
  port [:func_lcb, :lclk] => :func_lclk

  instance :mode_lcbor, TriLcbor
  port :lcb_clkoff_dc_b => [:mode_lcbor, :clkoff_b]
  port :lcb_cfg_slp_sl_thold_0 => [:mode_lcbor, :thold]
  port :lcb_sg_0 => [:mode_lcbor, :sg]
  port :lcb_act_dis_dc => [:mode_lcbor, :act_dis]
  port [:mode_lcbor, :force_t] => :mode_force
  port [:mode_lcbor, :thold_b] => :mode_thold_b

  instance :fir_action0, TriNlatScan477
  port :vdd => [:fir_action0, :vd]
  port :gnd => [:fir_action0, :gd]
  port :scom_mode_d1clk => [:fir_action0, :d1clk]
  port :scom_mode_d2clk => [:fir_action0, :d2clk]
  port :clk => [:fir_action0, :clk]
  port :rst => [:fir_action0, :rst]
  port :fir_action0_in => [:fir_action0, :din]
  port :fir_action0_scan_in => [:fir_action0, :scan_in]
  port [:fir_action0, :q] => :fir_action0_lt
  port [:fir_action0, :scan_out] => :fir_action0_scan_out

  instance :fir_action0_par, TriNlatScan389
  port :vdd => [:fir_action0_par, :vd]
  port :gnd => [:fir_action0_par, :gd]
  port :scom_mode_d1clk => [:fir_action0_par, :d1clk]
  port :scom_mode_d2clk => [:fir_action0_par, :d2clk]
  port :clk => [:fir_action0_par, :clk]
  port :rst => [:fir_action0_par, :rst]
  port :fir_action0_par_in => [:fir_action0_par, :din]
  port :fir_action0_par_scan_in => [:fir_action0_par, :scan_in]
  port [:fir_action0_par, :q] => :fir_action0_par_lt
  port [:fir_action0_par, :scan_out] => :fir_action0_par_scan_out

  instance :fir_action1, TriNlatScan478
  port :vdd => [:fir_action1, :vd]
  port :gnd => [:fir_action1, :gd]
  port :scom_mode_d1clk => [:fir_action1, :d1clk]
  port :scom_mode_d2clk => [:fir_action1, :d2clk]
  port :clk => [:fir_action1, :clk]
  port :rst => [:fir_action1, :rst]
  port :fir_action1_in => [:fir_action1, :din]
  port :fir_action1_scan_in => [:fir_action1, :scan_in]
  port [:fir_action1, :q] => :fir_action1_lt
  port [:fir_action1, :scan_out] => :fir_action1_scan_out

  instance :fir_action1_par, TriNlatScan479
  port :vdd => [:fir_action1_par, :vd]
  port :gnd => [:fir_action1_par, :gd]
  port :scom_mode_d1clk => [:fir_action1_par, :d1clk]
  port :scom_mode_d2clk => [:fir_action1_par, :d2clk]
  port :clk => [:fir_action1_par, :clk]
  port :rst => [:fir_action1_par, :rst]
  port :fir_action1_par_in => [:fir_action1_par, :din]
  port :fir_action1_par_scan_in => [:fir_action1_par, :scan_in]
  port [:fir_action1_par, :q] => :fir_action1_par_lt
  port [:fir_action1_par, :scan_out] => :fir_action1_par_scan_out

  instance :fir_mask, TriNlatScan480
  port :vdd => [:fir_mask, :vd]
  port :gnd => [:fir_mask, :gd]
  port :scom_mode_d1clk => [:fir_mask, :d1clk]
  port :scom_mode_d2clk => [:fir_mask, :d2clk]
  port :clk => [:fir_mask, :clk]
  port :rst => [:fir_mask, :rst]
  port :fir_mask_in => [:fir_mask, :din]
  port :fir_mask_scan_in => [:fir_mask, :scan_in]
  port [:fir_mask, :q] => :fir_mask_lt
  port [:fir_mask, :scan_out] => :fir_mask_scan_out

  instance :fir_mask_par, TriNlatScan389
  port :vdd => [:fir_mask_par, :vd]
  port :gnd => [:fir_mask_par, :gd]
  port :scom_mode_d1clk => [:fir_mask_par, :d1clk]
  port :scom_mode_d2clk => [:fir_mask_par, :d2clk]
  port :clk => [:fir_mask_par, :clk]
  port :rst => [:fir_mask_par, :rst]
  port :fir_mask_par_in => [:fir_mask_par, :din]
  port :fir_mask_par_scan_in => [:fir_mask_par, :scan_in]
  port [:fir_mask_par, :q] => :fir_mask_par_lt
  port [:fir_mask_par, :scan_out] => :fir_mask_par_scan_out

  instance :fir, TriNlatScan387
  port :vdd => [:fir, :vd]
  port :gnd => [:fir, :gd]
  port :mode_d1clk => [:fir, :d1clk]
  port :mode_d2clk => [:fir, :d2clk]
  port :clk => [:fir, :clk]
  port :rst => [:fir, :rst]
  port :fir_in => [:fir, :din]
  port :fir_scan_in => [:fir, :scan_in]
  port [:fir, :q] => :fir_lt
  port [:fir, :scan_out] => :fir_scan_out

  instance :sys_xstop, TriNlat
  port :vdd => [:sys_xstop, :vd]
  port :gnd => [:sys_xstop, :gd]
  port :func_d1clk => [:sys_xstop, :d1clk]
  port :func_d2clk => [:sys_xstop, :d2clk]
  port :clk => [:sys_xstop, :clk]
  port :rst => [:sys_xstop, :rst]
  port :sys_xstop_scan_in => [:sys_xstop, :scan_in]
  port :sys_xstop_in => [:sys_xstop, :din]
  port [:sys_xstop, :q] => :sys_xstop_lt
  port [:sys_xstop, :scan_out] => :sys_xstop_scan_out

  instance :recov, TriNlat
  port :vdd => [:recov, :vd]
  port :gnd => [:recov, :gd]
  port :func_d1clk => [:recov, :d1clk]
  port :func_d2clk => [:recov, :d2clk]
  port :clk => [:recov, :clk]
  port :rst => [:recov, :rst]
  port :recov_scan_in => [:recov, :scan_in]
  port :recov_in => [:recov, :din]
  port [:recov, :q] => :recov_lt
  port [:recov, :scan_out] => :recov_scan_out

  instance :xstop, TriNlat
  port :vdd => [:xstop, :vd]
  port :gnd => [:xstop, :gd]
  port :func_d1clk => [:xstop, :d1clk]
  port :func_d2clk => [:xstop, :d2clk]
  port :clk => [:xstop, :clk]
  port :rst => [:xstop, :rst]
  port :xstop_scan_in => [:xstop, :scan_in]
  port :xstop_in => [:xstop, :din]
  port [:xstop, :q] => :xstop_lt
  port [:xstop, :scan_out] => :xstop_scan_out

  instance :trace_err, TriNlat
  port :vdd => [:trace_err, :vd]
  port :gnd => [:trace_err, :gd]
  port :func_d1clk => [:trace_err, :d1clk]
  port :func_d2clk => [:trace_err, :d2clk]
  port :clk => [:trace_err, :clk]
  port :rst => [:trace_err, :rst]
  port :trace_err_scan_in => [:trace_err, :scan_in]
  port :trace_error_in => [:trace_err, :din]
  port [:trace_err, :q] => :trace_error_lt
  port [:trace_err, :scan_out] => :trace_err_scan_out

  instance :mchkgen_mchk, TriNlat
  port :vdd => [:mchkgen_mchk, :vd]
  port :gnd => [:mchkgen_mchk, :gd]
  port :func_d1clk => [:mchkgen_mchk, :d1clk]
  port :func_d2clk => [:mchkgen_mchk, :d2clk]
  port :clk => [:mchkgen_mchk, :clk]
  port :rst => [:mchkgen_mchk, :rst]
  port :mchkgen_mchk_scan_in => [:mchkgen_mchk, :scan_in]
  port :mchkgen_lxstop_mchk_in => [:mchkgen_mchk, :din]
  port [:mchkgen_mchk, :q] => :mchkgen_lxstop_mchk_lt
  port [:mchkgen_mchk, :scan_out] => :mchkgen_mchk_scan_out

  behavior do
    unused_signals <= (recov_reset | sc_addr_v[3])
    tieup <= lit(1, width: 1)
    data_ones <= lit(0xfffffff, width: 28)
    fir_act <= (sc_active | reduce_or(error_in))
    fir_reset <= lit(0xfffffff, width: 28)
    or_fir_load <= ((sc_addr_v[8] | sc_addr_v[6]) & sc_wr_q)
    and_fir_ones <= (~((sc_addr_v[8] | sc_addr_v[7]) & sc_wr_q))
    and_fir_load <= (sc_addr_v[7] & sc_wr_q)
    or_fir <= (or_fir_load.replicate(28) & sc_wdata)
    and_fir <= ((and_fir_load.replicate(28) & sc_wdata) | (and_fir_ones.replicate(28) & data_ones))
    fir_in <= ((((~block_fir).replicate(28) & error_input) | or_fir) | ((fir_lt & and_fir) & fir_reset))
    fir_error_in_reef <= error_in
    error_input <= fir_error_in_reef
    or_mask_load <= ((sc_addr_v[2] | sc_addr_v[0]) & sc_wr_q)
    and_mask_ones <= (~((sc_addr_v[2] | sc_addr_v[1]) & sc_wr_q))
    and_mask_load <= (sc_addr_v[1] & sc_wr_q)
    or_mask <= (or_mask_load.replicate(28) & sc_wdata)
    and_mask <= ((and_mask_load.replicate(28) & sc_wdata) | (and_mask_ones.replicate(28) & data_ones))
    fir_mask_in <= (or_mask | (fir_mask_lt & and_mask))
    fir_mask_par_in <= mux(((sc_wr_q & reduce_or(sc_addr_v[2..0])) == lit(1, width: 1)), reduce_xor(fir_mask_in), fir_mask_par_lt)
    fir_mask_par_err <= ((reduce_xor(fir_mask_lt) ^ fir_mask_par_lt) | ((sc_wr_q & reduce_or(sc_addr_v[2..0])) & sc_parity_error_inject))
    masked <= fir_mask_lt
    fir_action0_in <= mux(((sc_wr_q & sc_addr_v[5]) == lit(1, width: 1)), sc_wdata, fir_action0_lt)
    fir_action0_par_in <= mux(((sc_wr_q & sc_addr_v[5]) == lit(1, width: 1)), reduce_xor(fir_action0_in), fir_action0_par_lt)
    fir_action0_par_err <= ((reduce_xor(fir_action0_lt) ^ fir_action0_par_lt) | ((sc_wr_q & sc_addr_v[5]) & sc_parity_error_inject))
    fir_action1_in <= mux(((sc_wr_q & sc_addr_v[4]) == lit(1, width: 1)), sc_wdata, fir_action1_lt)
    fir_action1_par_in <= mux(((sc_wr_q & sc_addr_v[4]) == lit(1, width: 1)), reduce_xor(fir_action1_in), fir_action1_par_lt)
    fir_action1_par_err <= ((reduce_xor(fir_action1_lt) ^ fir_action1_par_lt) | ((sc_wr_q & sc_addr_v[4]) & sc_parity_error_inject))
    xstop_in <= reduce_or((((fir_lt & fir_action0_lt) & (~fir_action1_lt)) & (~masked)))
    recov_in <= reduce_or((((fir_lt & (~fir_action0_lt)) & fir_action1_lt) & (~masked)))
    block_fir <= (xstop_lt | sys_xstop_lt)
    xstop_err <= xstop_lt
    recov_err <= recov_lt
    trace_error <= trace_error_lt
    fir_out <= fir_lt
    act0_out <= fir_action0_lt
    act1_out <= fir_action1_lt
    mask_out <= fir_mask_lt
    fir_parity_check <= cat(fir_action0_par_err, fir_action1_par_err, fir_mask_par_err)
    _sc_rdata_1 = (((sc_addr_v[8].replicate(28) & fir_lt) | (sc_addr_v[5].replicate(28) & fir_action0_lt)) | (sc_addr_v[4].replicate(28) & fir_action1_lt))
    sc_rdata <= (_sc_rdata_1 | (sc_addr_v[2].replicate(28) & fir_mask_lt))
    mchkgen_lxstop_mchk_in <= reduce_or((((fir_lt & fir_action0_lt) & fir_action1_lt) & (~masked)))
    lxstop_mchk <= mchkgen_lxstop_mchk_lt
    trace_error_in <= ((xstop_in | recov_in) | mchkgen_lxstop_mchk_in)
    mode_si <= mode_scan_siv
    mode_scan_sov <= mode_so
    func_si <= func_scan_siv
    func_scan_sov <= func_so
    fir_action0_scan_in <= mode_si[114..87]
    fir_action0_par_scan_in <= mode_si[86]
    fir_action1_scan_in <= mode_si[85..58]
    fir_action1_par_scan_in <= mode_si[57]
    fir_mask_scan_in <= mode_si[56..29]
    fir_mask_par_scan_in <= mode_si[28]
    fir_scan_in <= mode_si[27..0]
    sys_xstop_scan_in <= func_si[3]
    recov_scan_in <= func_si[2]
    xstop_scan_in <= func_si[1]
    trace_err_scan_in <= func_si[0]
    mchkgen_mchk_scan_in <= func_si[4]
    mode_so <= cat(
      fir_action0_scan_out, fir_action0_par_scan_out, fir_action1_scan_out, fir_action1_par_scan_out,
      fir_mask_scan_out, fir_mask_par_scan_out, fir_scan_out
    )
    func_so <= cat(
      mchkgen_mchk_scan_out, sys_xstop_scan_out, recov_scan_out, xstop_scan_out, trace_err_scan_out
    )
    mode_d1clk <= lit(0, width: 1)
    mode_d2clk <= lit(0, width: 1)
    scom_mode_d1clk <= lit(0, width: 1)
    scom_mode_d2clk <= lit(0, width: 1)
  end
end

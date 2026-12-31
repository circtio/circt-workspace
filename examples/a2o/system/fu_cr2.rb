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
# // FPSCR BIT DEFINITIONS
# // -------------- control
# // [24] ve
# // [25] oe
# // [26] ue
# // [27] ze
# // [28] xe
# // [29] non-ieee
# // [30:31] rnd_mode 00:nr 01:zr 02:pi 03:ni
# //
# // the rnd_mode must be read in ex3 of the using op
# // the rnd_mode is set in ex4 of the sending op (to_integer only)
# // there must be a 2 cycle bubble after update op
# //
# //  set   1  2  3
# // read   x  x  1  2

# dev/verilog/work/fu_cr2.v:50 (fixed configuration)
class FuCr2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_cr2"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 7
  input :mpw1_b, width: 7
  input :mpw2_b, width: 2
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_cr2_si
  output :f_cr2_so
  input :ex1_act
  input :ex2_act
  input :ex1_thread_b, width: 4
  input :f_dcd_ex7_cancel
  input :f_fmt_ex2_bop_byt, width: 8
  input :f_dcd_ex1_fpscr_bit_data_b, width: 4
  input :f_dcd_ex1_fpscr_bit_mask_b, width: 4
  input :f_dcd_ex1_fpscr_nib_mask_b, width: 9
  input :f_dcd_ex1_mtfsbx_b
  input :f_dcd_ex1_mcrfs_b
  input :f_dcd_ex1_mtfsf_b
  input :f_dcd_ex1_mtfsfi_b
  output :f_cr2_ex4_thread_b, width: 4
  output :f_cr2_ex4_fpscr_bit_data_b, width: 4
  output :f_cr2_ex4_fpscr_bit_mask_b, width: 4
  output :f_cr2_ex4_fpscr_nib_mask_b, width: 9
  output :f_cr2_ex4_mtfsbx_b
  output :f_cr2_ex4_mcrfs_b
  output :f_cr2_ex4_mtfsf_b
  output :f_cr2_ex4_mtfsfi_b
  output :f_cr2_ex6_fpscr_rd_dat, width: 8
  output :f_cr2_ex7_fpscr_rd_dat, width: 8
  output :f_cr2_ex2_fpscr_shadow, width: 8

  wire :sg_0
  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :ex7_th0_act
  wire :ex7_th1_act
  wire :ex7_th2_act
  wire :ex7_th3_act
  wire :ex3_act
  wire :ex4_act
  wire :ex5_act
  wire :ex6_act
  wire :ex7_act
  wire :ex5_mv_to_op
  wire :ex6_mv_to_op
  wire :ex7_mv_to_op
  wire :ex2_thread, width: 4
  wire :ex3_thread, width: 4
  wire :ex4_thread, width: 4
  wire :ex5_thread, width: 4
  wire :ex6_thread, width: 4
  wire :ex7_thread, width: 4
  wire :act_spare_unused, width: 3
  wire :act_so, width: 7
  wire :act_si, width: 7
  wire :ex2_ctl_so, width: 34
  wire :ex2_ctl_si, width: 34
  wire :ex3_ctl_so, width: 25
  wire :ex3_ctl_si, width: 25
  wire :ex4_ctl_so, width: 25
  wire :ex4_ctl_si, width: 25
  wire :ex5_ctl_so, width: 5
  wire :ex5_ctl_si, width: 5
  wire :ex6_ctl_so, width: 5
  wire :ex6_ctl_si, width: 5
  wire :ex7_ctl_so, width: 5
  wire :ex7_ctl_si, width: 5
  wire :shadow0_so, width: 8
  wire :shadow0_si, width: 8
  wire :shadow1_so, width: 8
  wire :shadow1_si, width: 8
  wire :shadow2_so, width: 8
  wire :shadow2_si, width: 8
  wire :shadow3_so, width: 8
  wire :shadow3_si, width: 8
  wire :shadow_byp2_so, width: 8
  wire :shadow_byp2_si, width: 8
  wire :shadow_byp3_so, width: 8
  wire :shadow_byp3_si, width: 8
  wire :shadow_byp4_so, width: 8
  wire :shadow_byp4_si, width: 8
  wire :shadow_byp5_so, width: 8
  wire :shadow_byp5_si, width: 8
  wire :shadow_byp6_so, width: 8
  wire :shadow_byp6_si, width: 8
  wire :shadow0, width: 8
  wire :shadow1, width: 8
  wire :shadow2, width: 8
  wire :shadow3, width: 8
  wire :shadow_byp2, width: 8
  wire :shadow_byp3, width: 8
  wire :shadow_byp4, width: 8
  wire :shadow_byp5, width: 8
  wire :shadow_byp6, width: 8
  wire :shadow_byp2_din, width: 8
  wire :ex2_bit_sel, width: 8
  wire :ex2_fpscr_bit_data, width: 4
  wire :ex2_fpscr_bit_mask, width: 4
  wire :ex2_fpscr_nib_mask, width: 9
  wire :ex2_mtfsbx
  wire :ex2_mcrfs
  wire :ex2_mtfsf
  wire :ex2_mtfsfi
  wire :ex3_fpscr_bit_data, width: 4
  wire :ex3_fpscr_bit_mask, width: 4
  wire :ex3_fpscr_nib_mask, width: 9
  wire :ex3_mtfsbx
  wire :ex3_mcrfs
  wire :ex3_mtfsf
  wire :ex3_mtfsfi
  wire :ex4_fpscr_bit_data, width: 4
  wire :ex4_fpscr_bit_mask, width: 4
  wire :ex4_fpscr_nib_mask, width: 9
  wire :ex4_mtfsbx
  wire :ex4_mcrfs
  wire :ex4_mtfsf
  wire :ex4_mtfsfi
  wire :ex2_mv_to_op
  wire :ex3_mv_to_op
  wire :ex4_mv_to_op
  wire :ex2_fpscr_data, width: 8
  wire :ex1_thread, width: 4
  wire :ex1_rd_sel_0
  wire :ex2_rd_sel_0
  wire :ex1_rd_sel_1
  wire :ex2_rd_sel_1
  wire :ex1_rd_sel_2
  wire :ex2_rd_sel_2
  wire :ex1_rd_sel_3
  wire :ex2_rd_sel_3
  wire :ex1_rd_sel_byp2
  wire :ex2_rd_sel_byp2
  wire :ex1_rd_sel_byp3
  wire :ex2_rd_sel_byp3
  wire :ex1_rd_sel_byp4
  wire :ex2_rd_sel_byp4
  wire :ex1_rd_sel_byp5
  wire :ex2_rd_sel_byp5
  wire :ex1_rd_sel_byp6
  wire :ex2_rd_sel_byp6
  wire :ex1_rd_sel_byp2_pri
  wire :ex1_rd_sel_byp3_pri
  wire :ex1_rd_sel_byp4_pri
  wire :ex1_rd_sel_byp5_pri
  wire :ex1_rd_sel_byp6_pri
  wire :ex2_fpscr_shadow_mux, width: 8
  wire :ex1_thread_match_1
  wire :ex1_thread_match_2
  wire :ex1_thread_match_3
  wire :ex1_thread_match_4
  wire :ex1_thread_match_5
  wire :ex1_fpscr_bit_data, width: 4
  wire :ex1_fpscr_bit_mask, width: 4
  wire :ex1_fpscr_nib_mask, width: 9
  wire :ex1_mtfsbx
  wire :ex1_mcrfs
  wire :ex1_mtfsf
  wire :ex1_mtfsfi
  wire :ex7_cancel
  wire :ex7_fpscr_rd_dat_no_byp, width: 8
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_mpw2_b
  wire :act_lat_din, width: 7
  wire :act_lat_dout, width: 7
  wire :ex2_ctl_lat_d_mode
  wire :ex2_ctl_lat_delay_lclkr
  wire :ex2_ctl_lat_mpw1_b
  wire :ex2_ctl_lat_mpw2_b
  wire :ex2_ctl_lat_din, width: 34
  wire :ex2_ctl_lat_dout, width: 34
  wire :ex3_ctl_lat_d_mode
  wire :ex3_ctl_lat_delay_lclkr
  wire :ex3_ctl_lat_mpw1_b
  wire :ex3_ctl_lat_mpw2_b
  wire :ex3_ctl_lat_din, width: 25
  wire :ex3_ctl_lat_dout, width: 25
  wire :ex4_ctl_lat_d_mode
  wire :ex4_ctl_lat_delay_lclkr
  wire :ex4_ctl_lat_mpw1_b
  wire :ex4_ctl_lat_mpw2_b
  wire :ex4_ctl_lat_din, width: 25
  wire :ex4_ctl_lat_dout, width: 25
  wire :ex5_ctl_lat_d_mode
  wire :ex5_ctl_lat_delay_lclkr
  wire :ex5_ctl_lat_mpw1_b
  wire :ex5_ctl_lat_mpw2_b
  wire :ex5_ctl_lat_din, width: 5
  wire :ex5_ctl_lat_dout, width: 5
  wire :ex6_ctl_lat_d_mode
  wire :ex6_ctl_lat_delay_lclkr
  wire :ex6_ctl_lat_mpw1_b
  wire :ex6_ctl_lat_mpw2_b
  wire :ex6_ctl_lat_din, width: 5
  wire :ex6_ctl_lat_dout, width: 5
  wire :ex7_ctl_lat_d_mode
  wire :ex7_ctl_lat_delay_lclkr
  wire :ex7_ctl_lat_mpw1_b
  wire :ex7_ctl_lat_mpw2_b
  wire :ex7_ctl_lat_din, width: 5
  wire :ex7_ctl_lat_dout, width: 5
  wire :shadow_byp2_lat_d_mode
  wire :shadow_byp2_lat_delay_lclkr
  wire :shadow_byp2_lat_mpw1_b
  wire :shadow_byp2_lat_mpw2_b
  wire :shadow_byp2_lat_dout, width: 8
  wire :shadow_byp3_lat_d_mode
  wire :shadow_byp3_lat_delay_lclkr
  wire :shadow_byp3_lat_mpw1_b
  wire :shadow_byp3_lat_mpw2_b
  wire :shadow_byp3_lat_dout, width: 8
  wire :shadow_byp4_lat_d_mode
  wire :shadow_byp4_lat_delay_lclkr
  wire :shadow_byp4_lat_mpw1_b
  wire :shadow_byp4_lat_mpw2_b
  wire :shadow_byp4_lat_dout, width: 8
  wire :shadow_byp5_lat_d_mode
  wire :shadow_byp5_lat_delay_lclkr
  wire :shadow_byp5_lat_mpw1_b
  wire :shadow_byp5_lat_mpw2_b
  wire :shadow_byp5_lat_dout, width: 8
  wire :shadow_byp6_lat_d_mode
  wire :shadow_byp6_lat_delay_lclkr
  wire :shadow_byp6_lat_mpw1_b
  wire :shadow_byp6_lat_mpw2_b
  wire :shadow_byp6_lat_dout, width: 8
  wire :shadow0_lat_d_mode
  wire :shadow0_lat_delay_lclkr
  wire :shadow0_lat_mpw1_b
  wire :shadow0_lat_mpw2_b
  wire :shadow0_lat_dout, width: 8
  wire :shadow1_lat_d_mode
  wire :shadow1_lat_delay_lclkr
  wire :shadow1_lat_mpw1_b
  wire :shadow1_lat_mpw2_b
  wire :shadow1_lat_dout, width: 8
  wire :shadow2_lat_d_mode
  wire :shadow2_lat_delay_lclkr
  wire :shadow2_lat_mpw1_b
  wire :shadow2_lat_mpw2_b
  wire :shadow2_lat_dout, width: 8
  wire :shadow3_lat_d_mode
  wire :shadow3_lat_delay_lclkr
  wire :shadow3_lat_mpw1_b
  wire :shadow3_lat_mpw2_b
  wire :shadow3_lat_dout, width: 8
  wire :act_spare_unused_1_1
  wire :act_spare_unused_2_2
  wire :ex2_bit_sel_3_0, width: 4
  wire :ex2_bit_sel_7_4, width: 4
  wire :ex2_fpscr_data_3_0, width: 4
  wire :ex2_fpscr_data_7_4, width: 4

  instance :thold_reg_0, TriPlat28
  port :vdd => [:thold_reg_0, :vd]
  port :gnd => [:thold_reg_0, :gd]
  port :clk => [:thold_reg_0, :clk]
  port :rst => [:thold_reg_0, :rst]
  port :flush => [:thold_reg_0, :flush]
  port :thold_1 => [:thold_reg_0, :din]
  port [:thold_reg_0, :q] => :thold_0

  instance :sg_reg_0, TriPlat28
  port :vdd => [:sg_reg_0, :vd]
  port :gnd => [:sg_reg_0, :gd]
  port :clk => [:sg_reg_0, :clk]
  port :rst => [:sg_reg_0, :rst]
  port :flush => [:sg_reg_0, :flush]
  port :sg_1 => [:sg_reg_0, :din]
  port [:sg_reg_0, :q] => :sg_0

  instance :lcbor_0, TriLcbor
  port :clkoff_b => [:lcbor_0, :clkoff_b]
  port :thold_0 => [:lcbor_0, :thold]
  port :sg_0 => [:lcbor_0, :sg]
  port :act_dis => [:lcbor_0, :act_dis]
  port [:lcbor_0, :force_t] => :force_t
  port [:lcbor_0, :thold_b] => :thold_0_b

  instance :act_lat, TriRlmregP276
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :fpu_enable => [:act_lat, :act]
  port :force_t => [:act_lat, :force_t]
  port :thold_0_b => [:act_lat, :thold_b]
  port :act_lat_d_mode => [:act_lat, :d_mode]
  port :sg_0 => [:act_lat, :sg]
  port :act_lat_delay_lclkr => [:act_lat, :delay_lclkr]
  port :act_lat_mpw1_b => [:act_lat, :mpw1_b]
  port :act_lat_mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :ex2_ctl_lat, TriRlmregP88
  port :vdd => [:ex2_ctl_lat, :vd]
  port :gnd => [:ex2_ctl_lat, :gd]
  port :clk => [:ex2_ctl_lat, :clk]
  port :rst => [:ex2_ctl_lat, :rst]
  port :fpu_enable => [:ex2_ctl_lat, :act]
  port :force_t => [:ex2_ctl_lat, :force_t]
  port :thold_0_b => [:ex2_ctl_lat, :thold_b]
  port :ex2_ctl_lat_d_mode => [:ex2_ctl_lat, :d_mode]
  port :sg_0 => [:ex2_ctl_lat, :sg]
  port :ex2_ctl_lat_delay_lclkr => [:ex2_ctl_lat, :delay_lclkr]
  port :ex2_ctl_lat_mpw1_b => [:ex2_ctl_lat, :mpw1_b]
  port :ex2_ctl_lat_mpw2_b => [:ex2_ctl_lat, :mpw2_b]
  port :ex2_ctl_si => [:ex2_ctl_lat, :scin]
  port :ex2_ctl_lat_din => [:ex2_ctl_lat, :din]
  port [:ex2_ctl_lat, :scout] => :ex2_ctl_so
  port [:ex2_ctl_lat, :dout] => :ex2_ctl_lat_dout

  instance :ex3_ctl_lat, TriRlmregP41
  port :vdd => [:ex3_ctl_lat, :vd]
  port :gnd => [:ex3_ctl_lat, :gd]
  port :clk => [:ex3_ctl_lat, :clk]
  port :rst => [:ex3_ctl_lat, :rst]
  port :fpu_enable => [:ex3_ctl_lat, :act]
  port :force_t => [:ex3_ctl_lat, :force_t]
  port :thold_0_b => [:ex3_ctl_lat, :thold_b]
  port :ex3_ctl_lat_d_mode => [:ex3_ctl_lat, :d_mode]
  port :sg_0 => [:ex3_ctl_lat, :sg]
  port :ex3_ctl_lat_delay_lclkr => [:ex3_ctl_lat, :delay_lclkr]
  port :ex3_ctl_lat_mpw1_b => [:ex3_ctl_lat, :mpw1_b]
  port :ex3_ctl_lat_mpw2_b => [:ex3_ctl_lat, :mpw2_b]
  port :ex3_ctl_si => [:ex3_ctl_lat, :scin]
  port :ex3_ctl_lat_din => [:ex3_ctl_lat, :din]
  port [:ex3_ctl_lat, :scout] => :ex3_ctl_so
  port [:ex3_ctl_lat, :dout] => :ex3_ctl_lat_dout

  instance :ex4_ctl_lat, TriRlmregP41
  port :vdd => [:ex4_ctl_lat, :vd]
  port :gnd => [:ex4_ctl_lat, :gd]
  port :clk => [:ex4_ctl_lat, :clk]
  port :rst => [:ex4_ctl_lat, :rst]
  port :fpu_enable => [:ex4_ctl_lat, :act]
  port :force_t => [:ex4_ctl_lat, :force_t]
  port :thold_0_b => [:ex4_ctl_lat, :thold_b]
  port :ex4_ctl_lat_d_mode => [:ex4_ctl_lat, :d_mode]
  port :sg_0 => [:ex4_ctl_lat, :sg]
  port :ex4_ctl_lat_delay_lclkr => [:ex4_ctl_lat, :delay_lclkr]
  port :ex4_ctl_lat_mpw1_b => [:ex4_ctl_lat, :mpw1_b]
  port :ex4_ctl_lat_mpw2_b => [:ex4_ctl_lat, :mpw2_b]
  port :ex4_ctl_si => [:ex4_ctl_lat, :scin]
  port :ex4_ctl_lat_din => [:ex4_ctl_lat, :din]
  port [:ex4_ctl_lat, :scout] => :ex4_ctl_so
  port [:ex4_ctl_lat, :dout] => :ex4_ctl_lat_dout

  instance :ex5_ctl_lat, TriRlmregP19
  port :vdd => [:ex5_ctl_lat, :vd]
  port :gnd => [:ex5_ctl_lat, :gd]
  port :clk => [:ex5_ctl_lat, :clk]
  port :rst => [:ex5_ctl_lat, :rst]
  port :fpu_enable => [:ex5_ctl_lat, :act]
  port :force_t => [:ex5_ctl_lat, :force_t]
  port :thold_0_b => [:ex5_ctl_lat, :thold_b]
  port :ex5_ctl_lat_d_mode => [:ex5_ctl_lat, :d_mode]
  port :sg_0 => [:ex5_ctl_lat, :sg]
  port :ex5_ctl_lat_delay_lclkr => [:ex5_ctl_lat, :delay_lclkr]
  port :ex5_ctl_lat_mpw1_b => [:ex5_ctl_lat, :mpw1_b]
  port :ex5_ctl_lat_mpw2_b => [:ex5_ctl_lat, :mpw2_b]
  port :ex5_ctl_si => [:ex5_ctl_lat, :scin]
  port :ex5_ctl_lat_din => [:ex5_ctl_lat, :din]
  port [:ex5_ctl_lat, :scout] => :ex5_ctl_so
  port [:ex5_ctl_lat, :dout] => :ex5_ctl_lat_dout

  instance :ex6_ctl_lat, TriRlmregP19
  port :vdd => [:ex6_ctl_lat, :vd]
  port :gnd => [:ex6_ctl_lat, :gd]
  port :clk => [:ex6_ctl_lat, :clk]
  port :rst => [:ex6_ctl_lat, :rst]
  port :fpu_enable => [:ex6_ctl_lat, :act]
  port :force_t => [:ex6_ctl_lat, :force_t]
  port :thold_0_b => [:ex6_ctl_lat, :thold_b]
  port :ex6_ctl_lat_d_mode => [:ex6_ctl_lat, :d_mode]
  port :sg_0 => [:ex6_ctl_lat, :sg]
  port :ex6_ctl_lat_delay_lclkr => [:ex6_ctl_lat, :delay_lclkr]
  port :ex6_ctl_lat_mpw1_b => [:ex6_ctl_lat, :mpw1_b]
  port :ex6_ctl_lat_mpw2_b => [:ex6_ctl_lat, :mpw2_b]
  port :ex6_ctl_si => [:ex6_ctl_lat, :scin]
  port :ex6_ctl_lat_din => [:ex6_ctl_lat, :din]
  port [:ex6_ctl_lat, :scout] => :ex6_ctl_so
  port [:ex6_ctl_lat, :dout] => :ex6_ctl_lat_dout

  instance :ex7_ctl_lat, TriRlmregP19
  port :vdd => [:ex7_ctl_lat, :vd]
  port :gnd => [:ex7_ctl_lat, :gd]
  port :clk => [:ex7_ctl_lat, :clk]
  port :rst => [:ex7_ctl_lat, :rst]
  port :fpu_enable => [:ex7_ctl_lat, :act]
  port :force_t => [:ex7_ctl_lat, :force_t]
  port :thold_0_b => [:ex7_ctl_lat, :thold_b]
  port :ex7_ctl_lat_d_mode => [:ex7_ctl_lat, :d_mode]
  port :sg_0 => [:ex7_ctl_lat, :sg]
  port :ex7_ctl_lat_delay_lclkr => [:ex7_ctl_lat, :delay_lclkr]
  port :ex7_ctl_lat_mpw1_b => [:ex7_ctl_lat, :mpw1_b]
  port :ex7_ctl_lat_mpw2_b => [:ex7_ctl_lat, :mpw2_b]
  port :ex7_ctl_si => [:ex7_ctl_lat, :scin]
  port :ex7_ctl_lat_din => [:ex7_ctl_lat, :din]
  port [:ex7_ctl_lat, :scout] => :ex7_ctl_so
  port [:ex7_ctl_lat, :dout] => :ex7_ctl_lat_dout

  instance :shadow_byp2_lat, TriRlmregP16
  port :vdd => [:shadow_byp2_lat, :vd]
  port :gnd => [:shadow_byp2_lat, :gd]
  port :clk => [:shadow_byp2_lat, :clk]
  port :rst => [:shadow_byp2_lat, :rst]
  port :ex2_act => [:shadow_byp2_lat, :act]
  port :force_t => [:shadow_byp2_lat, :force_t]
  port :thold_0_b => [:shadow_byp2_lat, :thold_b]
  port :shadow_byp2_lat_d_mode => [:shadow_byp2_lat, :d_mode]
  port :sg_0 => [:shadow_byp2_lat, :sg]
  port :shadow_byp2_lat_delay_lclkr => [:shadow_byp2_lat, :delay_lclkr]
  port :shadow_byp2_lat_mpw1_b => [:shadow_byp2_lat, :mpw1_b]
  port :shadow_byp2_lat_mpw2_b => [:shadow_byp2_lat, :mpw2_b]
  port :shadow_byp2_si => [:shadow_byp2_lat, :scin]
  port :shadow_byp2_din => [:shadow_byp2_lat, :din]
  port [:shadow_byp2_lat, :scout] => :shadow_byp2_so
  port [:shadow_byp2_lat, :dout] => :shadow_byp2_lat_dout

  instance :shadow_byp3_lat, TriRlmregP16
  port :vdd => [:shadow_byp3_lat, :vd]
  port :gnd => [:shadow_byp3_lat, :gd]
  port :clk => [:shadow_byp3_lat, :clk]
  port :rst => [:shadow_byp3_lat, :rst]
  port :ex3_act => [:shadow_byp3_lat, :act]
  port :force_t => [:shadow_byp3_lat, :force_t]
  port :thold_0_b => [:shadow_byp3_lat, :thold_b]
  port :shadow_byp3_lat_d_mode => [:shadow_byp3_lat, :d_mode]
  port :sg_0 => [:shadow_byp3_lat, :sg]
  port :shadow_byp3_lat_delay_lclkr => [:shadow_byp3_lat, :delay_lclkr]
  port :shadow_byp3_lat_mpw1_b => [:shadow_byp3_lat, :mpw1_b]
  port :shadow_byp3_lat_mpw2_b => [:shadow_byp3_lat, :mpw2_b]
  port :shadow_byp3_si => [:shadow_byp3_lat, :scin]
  port :shadow_byp2 => [:shadow_byp3_lat, :din]
  port [:shadow_byp3_lat, :scout] => :shadow_byp3_so
  port [:shadow_byp3_lat, :dout] => :shadow_byp3_lat_dout

  instance :shadow_byp4_lat, TriRlmregP16
  port :vdd => [:shadow_byp4_lat, :vd]
  port :gnd => [:shadow_byp4_lat, :gd]
  port :clk => [:shadow_byp4_lat, :clk]
  port :rst => [:shadow_byp4_lat, :rst]
  port :ex4_act => [:shadow_byp4_lat, :act]
  port :force_t => [:shadow_byp4_lat, :force_t]
  port :thold_0_b => [:shadow_byp4_lat, :thold_b]
  port :shadow_byp4_lat_d_mode => [:shadow_byp4_lat, :d_mode]
  port :sg_0 => [:shadow_byp4_lat, :sg]
  port :shadow_byp4_lat_delay_lclkr => [:shadow_byp4_lat, :delay_lclkr]
  port :shadow_byp4_lat_mpw1_b => [:shadow_byp4_lat, :mpw1_b]
  port :shadow_byp4_lat_mpw2_b => [:shadow_byp4_lat, :mpw2_b]
  port :shadow_byp4_si => [:shadow_byp4_lat, :scin]
  port :shadow_byp3 => [:shadow_byp4_lat, :din]
  port [:shadow_byp4_lat, :scout] => :shadow_byp4_so
  port [:shadow_byp4_lat, :dout] => :shadow_byp4_lat_dout

  instance :shadow_byp5_lat, TriRlmregP16
  port :vdd => [:shadow_byp5_lat, :vd]
  port :gnd => [:shadow_byp5_lat, :gd]
  port :clk => [:shadow_byp5_lat, :clk]
  port :rst => [:shadow_byp5_lat, :rst]
  port :ex5_act => [:shadow_byp5_lat, :act]
  port :force_t => [:shadow_byp5_lat, :force_t]
  port :thold_0_b => [:shadow_byp5_lat, :thold_b]
  port :shadow_byp5_lat_d_mode => [:shadow_byp5_lat, :d_mode]
  port :sg_0 => [:shadow_byp5_lat, :sg]
  port :shadow_byp5_lat_delay_lclkr => [:shadow_byp5_lat, :delay_lclkr]
  port :shadow_byp5_lat_mpw1_b => [:shadow_byp5_lat, :mpw1_b]
  port :shadow_byp5_lat_mpw2_b => [:shadow_byp5_lat, :mpw2_b]
  port :shadow_byp5_si => [:shadow_byp5_lat, :scin]
  port :shadow_byp4 => [:shadow_byp5_lat, :din]
  port [:shadow_byp5_lat, :scout] => :shadow_byp5_so
  port [:shadow_byp5_lat, :dout] => :shadow_byp5_lat_dout

  instance :shadow_byp6_lat, TriRlmregP16
  port :vdd => [:shadow_byp6_lat, :vd]
  port :gnd => [:shadow_byp6_lat, :gd]
  port :clk => [:shadow_byp6_lat, :clk]
  port :rst => [:shadow_byp6_lat, :rst]
  port :ex6_act => [:shadow_byp6_lat, :act]
  port :force_t => [:shadow_byp6_lat, :force_t]
  port :thold_0_b => [:shadow_byp6_lat, :thold_b]
  port :shadow_byp6_lat_d_mode => [:shadow_byp6_lat, :d_mode]
  port :sg_0 => [:shadow_byp6_lat, :sg]
  port :shadow_byp6_lat_delay_lclkr => [:shadow_byp6_lat, :delay_lclkr]
  port :shadow_byp6_lat_mpw1_b => [:shadow_byp6_lat, :mpw1_b]
  port :shadow_byp6_lat_mpw2_b => [:shadow_byp6_lat, :mpw2_b]
  port :shadow_byp6_si => [:shadow_byp6_lat, :scin]
  port :shadow_byp5 => [:shadow_byp6_lat, :din]
  port [:shadow_byp6_lat, :scout] => :shadow_byp6_so
  port [:shadow_byp6_lat, :dout] => :shadow_byp6_lat_dout

  instance :shadow0_lat, TriRlmregP16
  port :vdd => [:shadow0_lat, :vd]
  port :gnd => [:shadow0_lat, :gd]
  port :clk => [:shadow0_lat, :clk]
  port :rst => [:shadow0_lat, :rst]
  port :ex7_th0_act => [:shadow0_lat, :act]
  port :force_t => [:shadow0_lat, :force_t]
  port :thold_0_b => [:shadow0_lat, :thold_b]
  port :shadow0_lat_d_mode => [:shadow0_lat, :d_mode]
  port :sg_0 => [:shadow0_lat, :sg]
  port :shadow0_lat_delay_lclkr => [:shadow0_lat, :delay_lclkr]
  port :shadow0_lat_mpw1_b => [:shadow0_lat, :mpw1_b]
  port :shadow0_lat_mpw2_b => [:shadow0_lat, :mpw2_b]
  port :shadow0_si => [:shadow0_lat, :scin]
  port :shadow_byp6 => [:shadow0_lat, :din]
  port [:shadow0_lat, :scout] => :shadow0_so
  port [:shadow0_lat, :dout] => :shadow0_lat_dout

  instance :shadow1_lat, TriRlmregP16
  port :vdd => [:shadow1_lat, :vd]
  port :gnd => [:shadow1_lat, :gd]
  port :clk => [:shadow1_lat, :clk]
  port :rst => [:shadow1_lat, :rst]
  port :ex7_th1_act => [:shadow1_lat, :act]
  port :force_t => [:shadow1_lat, :force_t]
  port :thold_0_b => [:shadow1_lat, :thold_b]
  port :shadow1_lat_d_mode => [:shadow1_lat, :d_mode]
  port :sg_0 => [:shadow1_lat, :sg]
  port :shadow1_lat_delay_lclkr => [:shadow1_lat, :delay_lclkr]
  port :shadow1_lat_mpw1_b => [:shadow1_lat, :mpw1_b]
  port :shadow1_lat_mpw2_b => [:shadow1_lat, :mpw2_b]
  port :shadow1_si => [:shadow1_lat, :scin]
  port :shadow_byp6 => [:shadow1_lat, :din]
  port [:shadow1_lat, :scout] => :shadow1_so
  port [:shadow1_lat, :dout] => :shadow1_lat_dout

  instance :shadow2_lat, TriRlmregP16
  port :vdd => [:shadow2_lat, :vd]
  port :gnd => [:shadow2_lat, :gd]
  port :clk => [:shadow2_lat, :clk]
  port :rst => [:shadow2_lat, :rst]
  port :ex7_th2_act => [:shadow2_lat, :act]
  port :force_t => [:shadow2_lat, :force_t]
  port :thold_0_b => [:shadow2_lat, :thold_b]
  port :shadow2_lat_d_mode => [:shadow2_lat, :d_mode]
  port :sg_0 => [:shadow2_lat, :sg]
  port :shadow2_lat_delay_lclkr => [:shadow2_lat, :delay_lclkr]
  port :shadow2_lat_mpw1_b => [:shadow2_lat, :mpw1_b]
  port :shadow2_lat_mpw2_b => [:shadow2_lat, :mpw2_b]
  port :shadow2_si => [:shadow2_lat, :scin]
  port :shadow_byp6 => [:shadow2_lat, :din]
  port [:shadow2_lat, :scout] => :shadow2_so
  port [:shadow2_lat, :dout] => :shadow2_lat_dout

  instance :shadow3_lat, TriRlmregP16
  port :vdd => [:shadow3_lat, :vd]
  port :gnd => [:shadow3_lat, :gd]
  port :clk => [:shadow3_lat, :clk]
  port :rst => [:shadow3_lat, :rst]
  port :ex7_th3_act => [:shadow3_lat, :act]
  port :force_t => [:shadow3_lat, :force_t]
  port :thold_0_b => [:shadow3_lat, :thold_b]
  port :shadow3_lat_d_mode => [:shadow3_lat, :d_mode]
  port :sg_0 => [:shadow3_lat, :sg]
  port :shadow3_lat_delay_lclkr => [:shadow3_lat, :delay_lclkr]
  port :shadow3_lat_mpw1_b => [:shadow3_lat, :mpw1_b]
  port :shadow3_lat_mpw2_b => [:shadow3_lat, :mpw2_b]
  port :shadow3_si => [:shadow3_lat, :scin]
  port :shadow_byp6 => [:shadow3_lat, :din]
  port [:shadow3_lat, :scout] => :shadow3_so
  port [:shadow3_lat, :dout] => :shadow3_lat_dout

  behavior do
    ex1_thread <= (~ex1_thread_b)
    ex1_fpscr_bit_data <= (~f_dcd_ex1_fpscr_bit_data_b)
    ex1_fpscr_bit_mask <= (~f_dcd_ex1_fpscr_bit_mask_b)
    ex1_fpscr_nib_mask <= (~f_dcd_ex1_fpscr_nib_mask_b)
    ex1_mtfsbx <= (~f_dcd_ex1_mtfsbx_b)
    ex1_mcrfs <= (~f_dcd_ex1_mcrfs_b)
    ex1_mtfsf <= (~f_dcd_ex1_mtfsf_b)
    ex1_mtfsfi <= (~f_dcd_ex1_mtfsfi_b)
    f_cr2_ex4_thread_b <= (~ex4_thread)
    f_cr2_ex4_fpscr_bit_data_b <= (~ex4_fpscr_bit_data)
    f_cr2_ex4_fpscr_bit_mask_b <= (~ex4_fpscr_bit_mask)
    f_cr2_ex4_fpscr_nib_mask_b <= (~ex4_fpscr_nib_mask)
    f_cr2_ex4_mtfsbx_b <= (~ex4_mtfsbx)
    f_cr2_ex4_mcrfs_b <= (~ex4_mcrfs)
    f_cr2_ex4_mtfsf_b <= (~ex4_mtfsf)
    f_cr2_ex4_mtfsfi_b <= (~ex4_mtfsfi)
    ex7_cancel <= f_dcd_ex7_cancel
    _f_cr2_ex6_fpscr_rd_dat_1 = (((ex6_thread[3].replicate(8) & shadow0) | (ex6_thread[2].replicate(8) & shadow1)) | (ex6_thread[1].replicate(8) & shadow2))
    f_cr2_ex6_fpscr_rd_dat <= (_f_cr2_ex6_fpscr_rd_dat_1 | (ex6_thread[0].replicate(8) & shadow3))
    _ex7_fpscr_rd_dat_no_byp_2 = (((ex7_thread[3].replicate(8) & shadow0) | (ex7_thread[2].replicate(8) & shadow1)) | (ex7_thread[1].replicate(8) & shadow2))
    ex7_fpscr_rd_dat_no_byp <= (_ex7_fpscr_rd_dat_no_byp_2 | (ex7_thread[0].replicate(8) & shadow3))
    f_cr2_ex7_fpscr_rd_dat <= ((ex7_mv_to_op.replicate(8) & shadow_byp6) | ((~ex7_mv_to_op).replicate(8) & ex7_fpscr_rd_dat_no_byp))
    shadow_byp2_din <= ((ex2_fpscr_shadow_mux & (~ex2_bit_sel)) | (ex2_fpscr_data & ex2_bit_sel))
    ex2_mv_to_op <= ((ex2_mtfsbx | ex2_mtfsf) | ex2_mtfsfi)
    ex3_mv_to_op <= ((ex3_mtfsbx | ex3_mtfsf) | ex3_mtfsfi)
    ex4_mv_to_op <= ((ex4_mtfsbx | ex4_mtfsf) | ex4_mtfsfi)
    _ex1_thread_match_1_3 = (((ex1_thread[3] & ex2_thread[3]) | (ex1_thread[2] & ex2_thread[2])) | (ex1_thread[1] & ex2_thread[1]))
    ex1_thread_match_1 <= (_ex1_thread_match_1_3 | (ex1_thread[0] & ex2_thread[0]))
    _ex1_thread_match_2_4 = (((ex1_thread[3] & ex3_thread[3]) | (ex1_thread[2] & ex3_thread[2])) | (ex1_thread[1] & ex3_thread[1]))
    ex1_thread_match_2 <= (_ex1_thread_match_2_4 | (ex1_thread[0] & ex3_thread[0]))
    _ex1_thread_match_3_5 = (((ex1_thread[3] & ex4_thread[3]) | (ex1_thread[2] & ex4_thread[2])) | (ex1_thread[1] & ex4_thread[1]))
    ex1_thread_match_3 <= (_ex1_thread_match_3_5 | (ex1_thread[0] & ex4_thread[0]))
    _ex1_thread_match_4_6 = (((ex1_thread[3] & ex5_thread[3]) | (ex1_thread[2] & ex5_thread[2])) | (ex1_thread[1] & ex5_thread[1]))
    ex1_thread_match_4 <= (_ex1_thread_match_4_6 | (ex1_thread[0] & ex5_thread[0]))
    _ex1_thread_match_5_7 = (((ex1_thread[3] & ex6_thread[3]) | (ex1_thread[2] & ex6_thread[2])) | (ex1_thread[1] & ex6_thread[1]))
    ex1_thread_match_5 <= (_ex1_thread_match_5_7 | (ex1_thread[0] & ex6_thread[0]))
    ex1_rd_sel_byp2 <= (ex1_thread_match_1 & ex2_mv_to_op)
    ex1_rd_sel_byp3 <= (ex1_thread_match_2 & ex3_mv_to_op)
    ex1_rd_sel_byp4 <= (ex1_thread_match_3 & ex4_mv_to_op)
    ex1_rd_sel_byp5 <= (ex1_thread_match_4 & ex5_mv_to_op)
    ex1_rd_sel_byp6 <= (ex1_thread_match_5 & ex6_mv_to_op)
    _ex1_rd_sel_0_8 = ((((ex1_thread[3] & (~ex1_rd_sel_byp2)) & (~ex1_rd_sel_byp3)) & (~ex1_rd_sel_byp4)) & (~ex1_rd_sel_byp5))
    ex1_rd_sel_0 <= (_ex1_rd_sel_0_8 & (~ex1_rd_sel_byp6))
    _ex1_rd_sel_1_9 = ((((ex1_thread[2] & (~ex1_rd_sel_byp2)) & (~ex1_rd_sel_byp3)) & (~ex1_rd_sel_byp4)) & (~ex1_rd_sel_byp5))
    ex1_rd_sel_1 <= (_ex1_rd_sel_1_9 & (~ex1_rd_sel_byp6))
    _ex1_rd_sel_2_10 = ((((ex1_thread[1] & (~ex1_rd_sel_byp2)) & (~ex1_rd_sel_byp3)) & (~ex1_rd_sel_byp4)) & (~ex1_rd_sel_byp5))
    ex1_rd_sel_2 <= (_ex1_rd_sel_2_10 & (~ex1_rd_sel_byp6))
    _ex1_rd_sel_3_11 = ((((ex1_thread[0] & (~ex1_rd_sel_byp2)) & (~ex1_rd_sel_byp3)) & (~ex1_rd_sel_byp4)) & (~ex1_rd_sel_byp5))
    ex1_rd_sel_3 <= (_ex1_rd_sel_3_11 & (~ex1_rd_sel_byp6))
    ex1_rd_sel_byp2_pri <= ex1_rd_sel_byp2
    ex1_rd_sel_byp3_pri <= ((~ex1_rd_sel_byp2) & ex1_rd_sel_byp3)
    ex1_rd_sel_byp4_pri <= (((~ex1_rd_sel_byp2) & (~ex1_rd_sel_byp3)) & ex1_rd_sel_byp4)
    ex1_rd_sel_byp5_pri <= ((((~ex1_rd_sel_byp2) & (~ex1_rd_sel_byp3)) & (~ex1_rd_sel_byp4)) & ex1_rd_sel_byp5)
    ex1_rd_sel_byp6_pri <= (((((~ex1_rd_sel_byp2) & (~ex1_rd_sel_byp3)) & (~ex1_rd_sel_byp4)) & (~ex1_rd_sel_byp5)) & ex1_rd_sel_byp6)
    _ex2_fpscr_shadow_mux_12 = (((ex2_rd_sel_0.replicate(8) & shadow0) | (ex2_rd_sel_1.replicate(8) & shadow1)) | (ex2_rd_sel_2.replicate(8) & shadow2))
    _ex2_fpscr_shadow_mux_13 = ((_ex2_fpscr_shadow_mux_12 | (ex2_rd_sel_3.replicate(8) & shadow3)) | (ex2_rd_sel_byp2.replicate(8) & shadow_byp2))
    _ex2_fpscr_shadow_mux_14 = ((_ex2_fpscr_shadow_mux_13 | (ex2_rd_sel_byp3.replicate(8) & shadow_byp3)) | (ex2_rd_sel_byp4.replicate(8) & shadow_byp4))
    ex2_fpscr_shadow_mux <= ((_ex2_fpscr_shadow_mux_14 | (ex2_rd_sel_byp5.replicate(8) & shadow_byp5)) | (ex2_rd_sel_byp6.replicate(8) & shadow_byp6))
    f_cr2_ex2_fpscr_shadow <= ex2_fpscr_shadow_mux
    ex7_th0_act <= (((ex7_act & ex7_thread[3]) & (~ex7_cancel)) & ex7_mv_to_op)
    ex7_th1_act <= (((ex7_act & ex7_thread[2]) & (~ex7_cancel)) & ex7_mv_to_op)
    ex7_th2_act <= (((ex7_act & ex7_thread[1]) & (~ex7_cancel)) & ex7_mv_to_op)
    ex7_th3_act <= (((ex7_act & ex7_thread[0]) & (~ex7_cancel)) & ex7_mv_to_op)
    ex2_ctl_si <= cat(ex2_ctl_so[32..0], f_cr2_si)
    ex3_ctl_si <= cat(ex3_ctl_so[23..0], ex2_ctl_so[33])
    ex4_ctl_si <= cat(ex4_ctl_so[23..0], ex3_ctl_so[24])
    ex5_ctl_si <= cat(ex5_ctl_so[3..0], ex4_ctl_so[24])
    ex6_ctl_si <= cat(ex6_ctl_so[3..0], ex5_ctl_so[4])
    ex7_ctl_si <= cat(ex7_ctl_so[3..0], ex6_ctl_so[4])
    shadow0_si <= cat(shadow0_so[6..0], ex7_ctl_so[4])
    shadow1_si <= cat(shadow1_so[6..0], shadow0_so[7])
    shadow2_si <= cat(shadow2_so[6..0], shadow1_so[7])
    shadow3_si <= cat(shadow3_so[6..0], shadow2_so[7])
    shadow_byp2_si <= cat(shadow_byp2_so[6..0], shadow3_so[7])
    shadow_byp3_si <= cat(shadow_byp3_so[6..0], shadow_byp2_so[7])
    shadow_byp4_si <= cat(shadow_byp4_so[6..0], shadow_byp3_so[7])
    shadow_byp5_si <= cat(shadow_byp5_so[6..0], shadow_byp4_so[7])
    shadow_byp6_si <= cat(shadow_byp6_so[6..0], shadow_byp5_so[7])
    act_si <= cat(act_so[5..0], shadow_byp6_so[7])
    f_cr2_so <= act_so[6]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_mpw2_b <= mpw2_b[0]
    act_lat_din <= cat(act_spare_unused_2_2, act_spare_unused_1_1, ex2_act, ex3_act, ex4_act, ex5_act, ex6_act)
    ex7_act <= act_lat_dout[0]
    ex6_act <= act_lat_dout[1]
    ex5_act <= act_lat_dout[2]
    ex4_act <= act_lat_dout[3]
    ex3_act <= act_lat_dout[4]
    ex2_ctl_lat_d_mode <= lit(1, width: 1)
    ex2_ctl_lat_delay_lclkr <= delay_lclkr[6]
    ex2_ctl_lat_mpw1_b <= mpw1_b[6]
    ex2_ctl_lat_mpw2_b <= mpw2_b[1]
    ex2_ctl_lat_din <= cat(
      ex1_thread, ex1_fpscr_bit_data, ex1_fpscr_bit_mask, ex1_fpscr_nib_mask, ex1_mtfsbx, ex1_mcrfs,
      ex1_mtfsf, ex1_mtfsfi, ex1_rd_sel_0, ex1_rd_sel_1, ex1_rd_sel_2, ex1_rd_sel_3,
      ex1_rd_sel_byp2_pri, ex1_rd_sel_byp3_pri, ex1_rd_sel_byp4_pri, ex1_rd_sel_byp5_pri,
      ex1_rd_sel_byp6_pri
    )
    ex2_rd_sel_byp6 <= ex2_ctl_lat_dout[0]
    ex2_rd_sel_byp5 <= ex2_ctl_lat_dout[1]
    ex2_rd_sel_byp4 <= ex2_ctl_lat_dout[2]
    ex2_rd_sel_byp3 <= ex2_ctl_lat_dout[3]
    ex2_rd_sel_byp2 <= ex2_ctl_lat_dout[4]
    ex2_rd_sel_3 <= ex2_ctl_lat_dout[5]
    ex2_rd_sel_2 <= ex2_ctl_lat_dout[6]
    ex2_rd_sel_1 <= ex2_ctl_lat_dout[7]
    ex2_rd_sel_0 <= ex2_ctl_lat_dout[8]
    ex2_mtfsfi <= ex2_ctl_lat_dout[9]
    ex2_mtfsf <= ex2_ctl_lat_dout[10]
    ex2_mcrfs <= ex2_ctl_lat_dout[11]
    ex2_mtfsbx <= ex2_ctl_lat_dout[12]
    ex2_fpscr_nib_mask <= ex2_ctl_lat_dout[21..13]
    ex2_fpscr_bit_mask <= ex2_ctl_lat_dout[25..22]
    ex2_fpscr_bit_data <= ex2_ctl_lat_dout[29..26]
    ex2_thread <= ex2_ctl_lat_dout[33..30]
    ex3_ctl_lat_d_mode <= lit(1, width: 1)
    ex3_ctl_lat_delay_lclkr <= delay_lclkr[5]
    ex3_ctl_lat_mpw1_b <= mpw1_b[5]
    ex3_ctl_lat_mpw2_b <= mpw2_b[1]
    ex3_ctl_lat_din <= cat(
      ex2_thread, ex2_fpscr_bit_data, ex2_fpscr_bit_mask, ex2_fpscr_nib_mask, ex2_mtfsbx, ex2_mcrfs,
      ex2_mtfsf, ex2_mtfsfi
    )
    ex3_mtfsfi <= ex3_ctl_lat_dout[0]
    ex3_mtfsf <= ex3_ctl_lat_dout[1]
    ex3_mcrfs <= ex3_ctl_lat_dout[2]
    ex3_mtfsbx <= ex3_ctl_lat_dout[3]
    ex3_fpscr_nib_mask <= ex3_ctl_lat_dout[12..4]
    ex3_fpscr_bit_mask <= ex3_ctl_lat_dout[16..13]
    ex3_fpscr_bit_data <= ex3_ctl_lat_dout[20..17]
    ex3_thread <= ex3_ctl_lat_dout[24..21]
    ex4_ctl_lat_d_mode <= lit(1, width: 1)
    ex4_ctl_lat_delay_lclkr <= delay_lclkr[4]
    ex4_ctl_lat_mpw1_b <= mpw1_b[4]
    ex4_ctl_lat_mpw2_b <= mpw2_b[1]
    ex4_ctl_lat_din <= cat(
      ex3_thread, ex3_fpscr_bit_data, ex3_fpscr_bit_mask, ex3_fpscr_nib_mask, ex3_mtfsbx, ex3_mcrfs,
      ex3_mtfsf, ex3_mtfsfi
    )
    ex4_mtfsfi <= ex4_ctl_lat_dout[0]
    ex4_mtfsf <= ex4_ctl_lat_dout[1]
    ex4_mcrfs <= ex4_ctl_lat_dout[2]
    ex4_mtfsbx <= ex4_ctl_lat_dout[3]
    ex4_fpscr_nib_mask <= ex4_ctl_lat_dout[12..4]
    ex4_fpscr_bit_mask <= ex4_ctl_lat_dout[16..13]
    ex4_fpscr_bit_data <= ex4_ctl_lat_dout[20..17]
    ex4_thread <= ex4_ctl_lat_dout[24..21]
    ex5_ctl_lat_d_mode <= lit(1, width: 1)
    ex5_ctl_lat_delay_lclkr <= delay_lclkr[3]
    ex5_ctl_lat_mpw1_b <= mpw1_b[3]
    ex5_ctl_lat_mpw2_b <= mpw2_b[1]
    ex5_ctl_lat_din <= cat(ex4_thread, ex4_mv_to_op)
    ex5_mv_to_op <= ex5_ctl_lat_dout[0]
    ex5_thread <= ex5_ctl_lat_dout[4..1]
    ex6_ctl_lat_d_mode <= lit(1, width: 1)
    ex6_ctl_lat_delay_lclkr <= delay_lclkr[2]
    ex6_ctl_lat_mpw1_b <= mpw1_b[2]
    ex6_ctl_lat_mpw2_b <= mpw2_b[0]
    ex6_ctl_lat_din <= cat(ex5_thread, ex5_mv_to_op)
    ex6_mv_to_op <= ex6_ctl_lat_dout[0]
    ex6_thread <= ex6_ctl_lat_dout[4..1]
    ex7_ctl_lat_d_mode <= lit(1, width: 1)
    ex7_ctl_lat_delay_lclkr <= delay_lclkr[1]
    ex7_ctl_lat_mpw1_b <= mpw1_b[1]
    ex7_ctl_lat_mpw2_b <= mpw2_b[0]
    ex7_ctl_lat_din <= cat(ex6_thread, ex6_mv_to_op)
    ex7_mv_to_op <= ex7_ctl_lat_dout[0]
    ex7_thread <= ex7_ctl_lat_dout[4..1]
    shadow_byp2_lat_d_mode <= lit(1, width: 1)
    shadow_byp2_lat_delay_lclkr <= delay_lclkr[5]
    shadow_byp2_lat_mpw1_b <= mpw1_b[5]
    shadow_byp2_lat_mpw2_b <= mpw2_b[1]
    shadow_byp2 <= shadow_byp2_lat_dout
    shadow_byp3_lat_d_mode <= lit(1, width: 1)
    shadow_byp3_lat_delay_lclkr <= delay_lclkr[4]
    shadow_byp3_lat_mpw1_b <= mpw1_b[4]
    shadow_byp3_lat_mpw2_b <= mpw2_b[1]
    shadow_byp3 <= shadow_byp3_lat_dout
    shadow_byp4_lat_d_mode <= lit(1, width: 1)
    shadow_byp4_lat_delay_lclkr <= delay_lclkr[3]
    shadow_byp4_lat_mpw1_b <= mpw1_b[3]
    shadow_byp4_lat_mpw2_b <= mpw2_b[1]
    shadow_byp4 <= shadow_byp4_lat_dout
    shadow_byp5_lat_d_mode <= lit(1, width: 1)
    shadow_byp5_lat_delay_lclkr <= delay_lclkr[2]
    shadow_byp5_lat_mpw1_b <= mpw1_b[2]
    shadow_byp5_lat_mpw2_b <= mpw2_b[0]
    shadow_byp5 <= shadow_byp5_lat_dout
    shadow_byp6_lat_d_mode <= lit(1, width: 1)
    shadow_byp6_lat_delay_lclkr <= delay_lclkr[1]
    shadow_byp6_lat_mpw1_b <= mpw1_b[1]
    shadow_byp6_lat_mpw2_b <= mpw2_b[0]
    shadow_byp6 <= shadow_byp6_lat_dout
    shadow0_lat_d_mode <= lit(1, width: 1)
    shadow0_lat_delay_lclkr <= delay_lclkr[0]
    shadow0_lat_mpw1_b <= mpw1_b[0]
    shadow0_lat_mpw2_b <= mpw2_b[0]
    shadow0 <= shadow0_lat_dout
    shadow1_lat_d_mode <= lit(1, width: 1)
    shadow1_lat_delay_lclkr <= delay_lclkr[0]
    shadow1_lat_mpw1_b <= mpw1_b[0]
    shadow1_lat_mpw2_b <= mpw2_b[0]
    shadow1 <= shadow1_lat_dout
    shadow2_lat_d_mode <= lit(1, width: 1)
    shadow2_lat_delay_lclkr <= delay_lclkr[0]
    shadow2_lat_mpw1_b <= mpw1_b[0]
    shadow2_lat_mpw2_b <= mpw2_b[0]
    shadow2 <= shadow2_lat_dout
    shadow3_lat_d_mode <= lit(1, width: 1)
    shadow3_lat_delay_lclkr <= delay_lclkr[0]
    shadow3_lat_mpw1_b <= mpw1_b[0]
    shadow3_lat_mpw2_b <= mpw2_b[0]
    shadow3 <= shadow3_lat_dout
    act_spare_unused_1_1 <= act_lat_dout[5]
    act_spare_unused_2_2 <= act_lat_dout[6]
    act_spare_unused <= cat(act_spare_unused_2_2, act_spare_unused_1_1, ex1_act)
    ex2_bit_sel_3_0 <= (ex2_fpscr_bit_mask & (ex2_mv_to_op & ex2_fpscr_nib_mask[1]).replicate(4))
    ex2_bit_sel_7_4 <= (ex2_fpscr_bit_mask & (ex2_mv_to_op & ex2_fpscr_nib_mask[2]).replicate(4))
    ex2_bit_sel <= cat(ex2_bit_sel_7_4, ex2_bit_sel_3_0)
    ex2_fpscr_data_3_0 <= ((f_fmt_ex2_bop_byt[3..0] & ex2_mtfsf.replicate(4)) | (ex2_fpscr_bit_data & (~ex2_mtfsf).replicate(4)))
    ex2_fpscr_data_7_4 <= ((f_fmt_ex2_bop_byt[7..4] & ex2_mtfsf.replicate(4)) | (ex2_fpscr_bit_data & (~ex2_mtfsf).replicate(4)))
    ex2_fpscr_data <= cat(ex2_fpscr_data_7_4, ex2_fpscr_data_3_0)
  end
end

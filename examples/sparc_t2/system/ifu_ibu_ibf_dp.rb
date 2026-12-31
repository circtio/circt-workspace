# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ibu_ibf_dp.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/ifu/rtl/ifu_ibu_ibf_dp.v:35 (fixed configuration)
class IfuIbuIbfDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ibu_ibf_dp"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :pku_pick_p
  input :ftu_instr_0_c, width: 33
  input :ftu_instr_1_c, width: 33
  input :ftu_instr_2_c, width: 33
  input :ftu_instr_3_c, width: 33
  input :ftu_instr_0_exceptions_c, width: 5
  input :ftu_instr_1_exceptions_c, width: 5
  input :ftu_instr_2_exceptions_c, width: 5
  input :ftu_instr_3_exceptions_c, width: 5
  input :ftu_ic_no_err_c
  input :ibq_buff_clken
  input :ibq_ctl_clken
  input :ibq_buf0_sel_inst0_pick
  input :ibq_buf0_sel_inst1_pick
  input :ibq_buf0_sel_inst2_pick
  input :ibq_buf0_sel_inst3_pick
  input :ibq_buf0_sel_inst0_pick_
  input :ibq_buf0_sel_inst1_pick_
  input :ibq_buf0_sel_inst2_pick_
  input :ibq_buf0_sel_inst3_pick_
  input :ibq_buf0_sel_buf1
  input :ibq_buf0_sel_buf2
  input :ibq_buf0_sel_buf3
  input :ibq_buf0_sel_buf4
  input :ibq_buf0_sel_buf5
  input :ibq_buf0_sel_buf6
  input :ibq_buf0_sel_buf7
  input :ibq_buf0_sel_hold_pick
  input :ibq_buf0_sel_hold_pick_
  input :ibq_buf0_sel_buf1to7_pick
  input :ibq_buf0_sel_buf1to7_pick_
  input :ibq_buf1_sel_inst0
  input :ibq_buf1_sel_inst1
  input :ibq_buf1_sel_inst2
  input :ibq_buf1_sel_inst3
  input :ibq_buf1_sel_hold
  input :ibq_buf2_sel_inst0
  input :ibq_buf2_sel_inst1
  input :ibq_buf2_sel_inst2
  input :ibq_buf2_sel_inst3
  input :ibq_buf2_sel_hold
  input :ibq_buf3_sel_inst0
  input :ibq_buf3_sel_inst1
  input :ibq_buf3_sel_inst2
  input :ibq_buf3_sel_inst3
  input :ibq_buf3_sel_hold
  input :ibq_buf4_sel_inst0
  input :ibq_buf4_sel_inst1
  input :ibq_buf4_sel_inst2
  input :ibq_buf4_sel_inst3
  input :ibq_buf4_sel_hold
  input :ibq_buf5_sel_inst0
  input :ibq_buf5_sel_inst1
  input :ibq_buf5_sel_inst2
  input :ibq_buf5_sel_inst3
  input :ibq_buf5_sel_hold
  input :ibq_buf6_sel_inst0
  input :ibq_buf6_sel_inst1
  input :ibq_buf6_sel_inst2
  input :ibq_buf6_sel_inst3
  input :ibq_buf6_sel_hold
  input :ibq_buf7_sel_inst0
  input :ibq_buf7_sel_inst1
  input :ibq_buf7_sel_inst2
  input :ibq_buf7_sel_inst3
  input :ibq_buf7_sel_hold
  output :ifu_buf0_inst, width: 33
  output :ifu_buf0_excp, width: 5
  output :scan_out

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :buf1_inst, width: 38
  wire :buf2_inst, width: 38
  wire :buf3_inst, width: 38
  wire :buf4_inst, width: 38
  wire :buf5_inst, width: 38
  wire :buf6_inst, width: 38
  wire :buf7_inst, width: 38
  wire :buf0_in7to1, width: 38
  wire :pick0_
  wire :pick1_
  wire :pick2_
  wire :buf0_sel_inst0_int0
  wire :buf0_sel_inst1_int0
  wire :buf0_sel_inst2_int0
  wire :buf0_sel_inst3_int0
  wire :buf0_sel_buf1to7_int0
  wire :buf0_sel_hold_int0
  wire :buf0_sel_inst0_int1
  wire :buf0_sel_inst1_int1
  wire :buf0_sel_inst2_int1
  wire :buf0_sel_inst3_int1
  wire :buf0_sel_buf1to7_int1
  wire :buf0_sel_hold_int1
  wire :buf0_sel_inst0
  wire :buf0_sel_inst1
  wire :buf0_sel_inst2
  wire :buf0_sel_inst3
  wire :buf0_sel_buf1to7
  wire :buf0_sel_hold
  wire :ic_no_err_c_buf
  wire :instr_1_exceptions_c_mod, width: 5
  wire :instr_2_exceptions_c_mod, width: 5
  wire :instr_3_exceptions_c_mod, width: 5
  wire :buf0_in, width: 38
  wire :buf1_in, width: 38
  wire :buf2_in, width: 38
  wire :buf3_in, width: 38
  wire :buf4_in, width: 38
  wire :buf5_in, width: 38
  wire :buf6_in, width: 38
  wire :buf7_in, width: 38
  wire :buf0_ff_scanin
  wire :buf0_ff_scanout
  wire :buf1_ff_scanin
  wire :buf1_ff_scanout
  wire :buf2_ff_scanin
  wire :buf2_ff_scanout
  wire :buf3_ff_scanin
  wire :buf3_ff_scanout
  wire :buf4_ff_scanin
  wire :buf4_ff_scanout
  wire :buf5_ff_scanin
  wire :buf5_ff_scanout
  wire :buf6_ff_scanin
  wire :buf6_ff_scanout
  wire :buf7_ff_scanin
  wire :buf7_ff_scanout
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :buf0_muxa_dout, width: 38
  wire :pick_inv_din, width: 3
  wire :pick_inv_dout, width: 3
  wire :ibuf0_sel0_n0_din0, width: 6
  wire :ibuf0_sel0_n0_din1, width: 6
  wire :ibuf0_sel0_n0_dout, width: 6
  wire :ibuf0_sel0_n1_din0, width: 6
  wire :ibuf0_sel0_n1_din1, width: 6
  wire :ibuf0_sel0_n1_dout, width: 6
  wire :ibuf0_sel0_n2_din0, width: 6
  wire :ibuf0_sel0_n2_din1, width: 6
  wire :ibuf0_sel0_n2_dout, width: 6
  wire :except_1_and_din1, width: 5
  wire :except_1_and_dout, width: 5
  wire :except_2_and_din1, width: 5
  wire :except_2_and_dout, width: 5
  wire :except_3_and_din1, width: 5
  wire :except_3_and_dout, width: 5
  wire :buf0_muxb_din0, width: 38
  wire :buf0_muxb_din1, width: 38
  wire :buf0_muxb_din2, width: 38
  wire :buf0_muxb_din3, width: 38
  wire :buf0_muxb_din5, width: 38
  wire :buf0_muxb_dout, width: 38
  wire :buf1_mux_din0, width: 38
  wire :buf1_mux_din1, width: 38
  wire :buf1_mux_din2, width: 38
  wire :buf1_mux_din3, width: 38
  wire :buf1_mux_dout, width: 38
  wire :buf2_mux_din0, width: 38
  wire :buf2_mux_din1, width: 38
  wire :buf2_mux_din2, width: 38
  wire :buf2_mux_din3, width: 38
  wire :buf2_mux_dout, width: 38
  wire :buf3_mux_din0, width: 38
  wire :buf3_mux_din1, width: 38
  wire :buf3_mux_din2, width: 38
  wire :buf3_mux_din3, width: 38
  wire :buf3_mux_dout, width: 38
  wire :buf4_mux_din0, width: 38
  wire :buf4_mux_din1, width: 38
  wire :buf4_mux_din2, width: 38
  wire :buf4_mux_din3, width: 38
  wire :buf4_mux_dout, width: 38
  wire :buf5_mux_din0, width: 38
  wire :buf5_mux_din1, width: 38
  wire :buf5_mux_din2, width: 38
  wire :buf5_mux_din3, width: 38
  wire :buf5_mux_dout, width: 38
  wire :buf6_mux_din0, width: 38
  wire :buf6_mux_din1, width: 38
  wire :buf6_mux_din2, width: 38
  wire :buf6_mux_din3, width: 38
  wire :buf6_mux_dout, width: 38
  wire :buf7_mux_din0, width: 38
  wire :buf7_mux_din1, width: 38
  wire :buf7_mux_din2, width: 38
  wire :buf7_mux_din3, width: 38
  wire :buf7_mux_dout, width: 38
  wire :buf0_ff_dout, width: 38
  wire :buf1_ff_dout, width: 38
  wire :buf2_ff_dout, width: 38
  wire :buf3_ff_dout, width: 38
  wire :buf4_ff_dout, width: 38
  wire :buf5_ff_dout, width: 38
  wire :buf6_ff_dout, width: 38
  wire :buf7_ff_dout, width: 38

  instance :test_rep0, IfuIbuIbfDpBuffMacroDbuff32xStackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :buf0_muxa, IfuIbuIbfDpMuxMacroMuxAonpePorts7Stack38cWidth38
  port :buf1_inst => [:buf0_muxa, :din0]
  port :ibq_buf0_sel_buf1 => [:buf0_muxa, :sel0]
  port :buf2_inst => [:buf0_muxa, :din1]
  port :ibq_buf0_sel_buf2 => [:buf0_muxa, :sel1]
  port :buf3_inst => [:buf0_muxa, :din2]
  port :ibq_buf0_sel_buf3 => [:buf0_muxa, :sel2]
  port :buf4_inst => [:buf0_muxa, :din3]
  port :ibq_buf0_sel_buf4 => [:buf0_muxa, :sel3]
  port :buf5_inst => [:buf0_muxa, :din4]
  port :ibq_buf0_sel_buf5 => [:buf0_muxa, :sel4]
  port :buf6_inst => [:buf0_muxa, :din5]
  port :ibq_buf0_sel_buf6 => [:buf0_muxa, :sel5]
  port :buf7_inst => [:buf0_muxa, :din6]
  port :ibq_buf0_sel_buf7 => [:buf0_muxa, :sel6]
  port [:buf0_muxa, :dout] => :buf0_muxa_dout

  instance :pick_inv, IfuIbuIbfDpInvMacroDinv12xWidth3
  port :pick_inv_din => [:pick_inv, :din]
  port [:pick_inv, :dout] => :pick_inv_dout

  instance :ibuf0_sel0_n0, IfuIbuIbfDpNandMacroDnand20xWidth6
  port :ibuf0_sel0_n0_din0 => [:ibuf0_sel0_n0, :din0]
  port :ibuf0_sel0_n0_din1 => [:ibuf0_sel0_n0, :din1]
  port [:ibuf0_sel0_n0, :dout] => :ibuf0_sel0_n0_dout

  instance :ibuf0_sel0_n1, IfuIbuIbfDpNandMacroDnand20xWidth6
  port :ibuf0_sel0_n1_din0 => [:ibuf0_sel0_n1, :din0]
  port :ibuf0_sel0_n1_din1 => [:ibuf0_sel0_n1, :din1]
  port [:ibuf0_sel0_n1, :dout] => :ibuf0_sel0_n1_dout

  instance :ibuf0_sel0_n2, IfuIbuIbfDpNandMacroDnand32xWidth6
  port :ibuf0_sel0_n2_din0 => [:ibuf0_sel0_n2, :din0]
  port :ibuf0_sel0_n2_din1 => [:ibuf0_sel0_n2, :din1]
  port [:ibuf0_sel0_n2, :dout] => :ibuf0_sel0_n2_dout

  instance :ic_no_err_buff, IfuIbuIbfDpBuffMacroDbuff32xStackNoneWidth1
  port :ftu_ic_no_err_c => [:ic_no_err_buff, :din]
  port [:ic_no_err_buff, :dout] => :ic_no_err_c_buf

  instance :except_1_and, IfuIbuIbfDpAndMacroDnand32xWidth5
  port :ftu_instr_1_exceptions_c => [:except_1_and, :din0]
  port :except_1_and_din1 => [:except_1_and, :din1]
  port [:except_1_and, :dout] => :except_1_and_dout

  instance :except_2_and, IfuIbuIbfDpAndMacroDnand32xWidth5
  port :ftu_instr_2_exceptions_c => [:except_2_and, :din0]
  port :except_2_and_din1 => [:except_2_and, :din1]
  port [:except_2_and, :dout] => :except_2_and_dout

  instance :except_3_and, IfuIbuIbfDpAndMacroDnand32xWidth5
  port :ftu_instr_3_exceptions_c => [:except_3_and, :din0]
  port :except_3_and_din1 => [:except_3_and, :din1]
  port [:except_3_and, :dout] => :except_3_and_dout

  instance :buf0_muxb, IfuIbuIbfDpMuxMacroBuffselNoneMuxAonpePorts6Stack38cWidth38
  port :buf0_muxb_din0 => [:buf0_muxb, :din0]
  port :buf0_sel_inst0 => [:buf0_muxb, :sel0]
  port :buf0_muxb_din1 => [:buf0_muxb, :din1]
  port :buf0_sel_inst1 => [:buf0_muxb, :sel1]
  port :buf0_muxb_din2 => [:buf0_muxb, :din2]
  port :buf0_sel_inst2 => [:buf0_muxb, :sel2]
  port :buf0_muxb_din3 => [:buf0_muxb, :din3]
  port :buf0_sel_inst3 => [:buf0_muxb, :sel3]
  port :buf0_in7to1 => [:buf0_muxb, :din4]
  port :buf0_sel_buf1to7 => [:buf0_muxb, :sel4]
  port :buf0_muxb_din5 => [:buf0_muxb, :din5]
  port :buf0_sel_hold => [:buf0_muxb, :sel5]
  port [:buf0_muxb, :dout] => :buf0_muxb_dout

  instance :buf1_mux, IfuIbuIbfDpMuxMacroMuxAonpePorts5Stack38cWidth38
  port :buf1_mux_din0 => [:buf1_mux, :din0]
  port :ibq_buf1_sel_inst0 => [:buf1_mux, :sel0]
  port :buf1_mux_din1 => [:buf1_mux, :din1]
  port :ibq_buf1_sel_inst1 => [:buf1_mux, :sel1]
  port :buf1_mux_din2 => [:buf1_mux, :din2]
  port :ibq_buf1_sel_inst2 => [:buf1_mux, :sel2]
  port :buf1_mux_din3 => [:buf1_mux, :din3]
  port :ibq_buf1_sel_inst3 => [:buf1_mux, :sel3]
  port :buf1_inst => [:buf1_mux, :din4]
  port :ibq_buf1_sel_hold => [:buf1_mux, :sel4]
  port [:buf1_mux, :dout] => :buf1_mux_dout

  instance :buf2_mux, IfuIbuIbfDpMuxMacroMuxAonpePorts5Stack38cWidth38
  port :buf2_mux_din0 => [:buf2_mux, :din0]
  port :ibq_buf2_sel_inst0 => [:buf2_mux, :sel0]
  port :buf2_mux_din1 => [:buf2_mux, :din1]
  port :ibq_buf2_sel_inst1 => [:buf2_mux, :sel1]
  port :buf2_mux_din2 => [:buf2_mux, :din2]
  port :ibq_buf2_sel_inst2 => [:buf2_mux, :sel2]
  port :buf2_mux_din3 => [:buf2_mux, :din3]
  port :ibq_buf2_sel_inst3 => [:buf2_mux, :sel3]
  port :buf2_inst => [:buf2_mux, :din4]
  port :ibq_buf2_sel_hold => [:buf2_mux, :sel4]
  port [:buf2_mux, :dout] => :buf2_mux_dout

  instance :buf3_mux, IfuIbuIbfDpMuxMacroMuxAonpePorts5Stack38cWidth38
  port :buf3_mux_din0 => [:buf3_mux, :din0]
  port :ibq_buf3_sel_inst0 => [:buf3_mux, :sel0]
  port :buf3_mux_din1 => [:buf3_mux, :din1]
  port :ibq_buf3_sel_inst1 => [:buf3_mux, :sel1]
  port :buf3_mux_din2 => [:buf3_mux, :din2]
  port :ibq_buf3_sel_inst2 => [:buf3_mux, :sel2]
  port :buf3_mux_din3 => [:buf3_mux, :din3]
  port :ibq_buf3_sel_inst3 => [:buf3_mux, :sel3]
  port :buf3_inst => [:buf3_mux, :din4]
  port :ibq_buf3_sel_hold => [:buf3_mux, :sel4]
  port [:buf3_mux, :dout] => :buf3_mux_dout

  instance :buf4_mux, IfuIbuIbfDpMuxMacroMuxAonpePorts5Stack38cWidth38
  port :buf4_mux_din0 => [:buf4_mux, :din0]
  port :ibq_buf4_sel_inst0 => [:buf4_mux, :sel0]
  port :buf4_mux_din1 => [:buf4_mux, :din1]
  port :ibq_buf4_sel_inst1 => [:buf4_mux, :sel1]
  port :buf4_mux_din2 => [:buf4_mux, :din2]
  port :ibq_buf4_sel_inst2 => [:buf4_mux, :sel2]
  port :buf4_mux_din3 => [:buf4_mux, :din3]
  port :ibq_buf4_sel_inst3 => [:buf4_mux, :sel3]
  port :buf4_inst => [:buf4_mux, :din4]
  port :ibq_buf4_sel_hold => [:buf4_mux, :sel4]
  port [:buf4_mux, :dout] => :buf4_mux_dout

  instance :buf5_mux, IfuIbuIbfDpMuxMacroMuxAonpePorts5Stack38cWidth38
  port :buf5_mux_din0 => [:buf5_mux, :din0]
  port :ibq_buf5_sel_inst0 => [:buf5_mux, :sel0]
  port :buf5_mux_din1 => [:buf5_mux, :din1]
  port :ibq_buf5_sel_inst1 => [:buf5_mux, :sel1]
  port :buf5_mux_din2 => [:buf5_mux, :din2]
  port :ibq_buf5_sel_inst2 => [:buf5_mux, :sel2]
  port :buf5_mux_din3 => [:buf5_mux, :din3]
  port :ibq_buf5_sel_inst3 => [:buf5_mux, :sel3]
  port :buf5_inst => [:buf5_mux, :din4]
  port :ibq_buf5_sel_hold => [:buf5_mux, :sel4]
  port [:buf5_mux, :dout] => :buf5_mux_dout

  instance :buf6_mux, IfuIbuIbfDpMuxMacroMuxAonpePorts5Stack38cWidth38
  port :buf6_mux_din0 => [:buf6_mux, :din0]
  port :ibq_buf6_sel_inst0 => [:buf6_mux, :sel0]
  port :buf6_mux_din1 => [:buf6_mux, :din1]
  port :ibq_buf6_sel_inst1 => [:buf6_mux, :sel1]
  port :buf6_mux_din2 => [:buf6_mux, :din2]
  port :ibq_buf6_sel_inst2 => [:buf6_mux, :sel2]
  port :buf6_mux_din3 => [:buf6_mux, :din3]
  port :ibq_buf6_sel_inst3 => [:buf6_mux, :sel3]
  port :buf6_inst => [:buf6_mux, :din4]
  port :ibq_buf6_sel_hold => [:buf6_mux, :sel4]
  port [:buf6_mux, :dout] => :buf6_mux_dout

  instance :buf7_mux, IfuIbuIbfDpMuxMacroMuxAonpePorts5Stack38cWidth38
  port :buf7_mux_din0 => [:buf7_mux, :din0]
  port :ibq_buf7_sel_inst0 => [:buf7_mux, :sel0]
  port :buf7_mux_din1 => [:buf7_mux, :din1]
  port :ibq_buf7_sel_inst1 => [:buf7_mux, :sel1]
  port :buf7_mux_din2 => [:buf7_mux, :din2]
  port :ibq_buf7_sel_inst2 => [:buf7_mux, :sel2]
  port :buf7_mux_din3 => [:buf7_mux, :din3]
  port :ibq_buf7_sel_inst3 => [:buf7_mux, :sel3]
  port :buf7_inst => [:buf7_mux, :din4]
  port :ibq_buf7_sel_hold => [:buf7_mux, :sel4]
  port [:buf7_mux, :dout] => :buf7_mux_dout

  instance :buf0_ff, IfuIbuIbfDpMsffMacroDmsff32xStack38cWidth38
  port :buf0_in => [:buf0_ff, :din]
  port :l2clk => [:buf0_ff, :clk]
  port :ibq_ctl_clken => [:buf0_ff, :en]
  port :se => [:buf0_ff, :se]
  port :buf0_ff_scanin => [:buf0_ff, :scan_in]
  port :siclk => [:buf0_ff, :siclk]
  port :soclk => [:buf0_ff, :soclk]
  port :pce_ov => [:buf0_ff, :pce_ov]
  port :stop => [:buf0_ff, :stop]
  port [:buf0_ff, :dout] => :buf0_ff_dout
  port [:buf0_ff, :scan_out] => :buf0_ff_scanout

  instance :buf1_ff, IfuIbuIbfDpMsffMacroStack38cWidth38
  port :buf1_in => [:buf1_ff, :din]
  port :l2clk => [:buf1_ff, :clk]
  port :ibq_buff_clken => [:buf1_ff, :en]
  port :se => [:buf1_ff, :se]
  port :buf1_ff_scanin => [:buf1_ff, :scan_in]
  port :siclk => [:buf1_ff, :siclk]
  port :soclk => [:buf1_ff, :soclk]
  port :pce_ov => [:buf1_ff, :pce_ov]
  port :stop => [:buf1_ff, :stop]
  port [:buf1_ff, :dout] => :buf1_ff_dout
  port [:buf1_ff, :scan_out] => :buf1_ff_scanout

  instance :buf2_ff, IfuIbuIbfDpMsffMacroStack38cWidth38
  port :buf2_in => [:buf2_ff, :din]
  port :l2clk => [:buf2_ff, :clk]
  port :ibq_buff_clken => [:buf2_ff, :en]
  port :se => [:buf2_ff, :se]
  port :buf2_ff_scanin => [:buf2_ff, :scan_in]
  port :siclk => [:buf2_ff, :siclk]
  port :soclk => [:buf2_ff, :soclk]
  port :pce_ov => [:buf2_ff, :pce_ov]
  port :stop => [:buf2_ff, :stop]
  port [:buf2_ff, :dout] => :buf2_ff_dout
  port [:buf2_ff, :scan_out] => :buf2_ff_scanout

  instance :buf3_ff, IfuIbuIbfDpMsffMacroStack38cWidth38
  port :buf3_in => [:buf3_ff, :din]
  port :l2clk => [:buf3_ff, :clk]
  port :ibq_buff_clken => [:buf3_ff, :en]
  port :se => [:buf3_ff, :se]
  port :buf3_ff_scanin => [:buf3_ff, :scan_in]
  port :siclk => [:buf3_ff, :siclk]
  port :soclk => [:buf3_ff, :soclk]
  port :pce_ov => [:buf3_ff, :pce_ov]
  port :stop => [:buf3_ff, :stop]
  port [:buf3_ff, :dout] => :buf3_ff_dout
  port [:buf3_ff, :scan_out] => :buf3_ff_scanout

  instance :buf4_ff, IfuIbuIbfDpMsffMacroStack38cWidth38
  port :buf4_in => [:buf4_ff, :din]
  port :l2clk => [:buf4_ff, :clk]
  port :ibq_buff_clken => [:buf4_ff, :en]
  port :se => [:buf4_ff, :se]
  port :buf4_ff_scanin => [:buf4_ff, :scan_in]
  port :siclk => [:buf4_ff, :siclk]
  port :soclk => [:buf4_ff, :soclk]
  port :pce_ov => [:buf4_ff, :pce_ov]
  port :stop => [:buf4_ff, :stop]
  port [:buf4_ff, :dout] => :buf4_ff_dout
  port [:buf4_ff, :scan_out] => :buf4_ff_scanout

  instance :buf5_ff, IfuIbuIbfDpMsffMacroStack38cWidth38
  port :buf5_in => [:buf5_ff, :din]
  port :l2clk => [:buf5_ff, :clk]
  port :ibq_buff_clken => [:buf5_ff, :en]
  port :se => [:buf5_ff, :se]
  port :buf5_ff_scanin => [:buf5_ff, :scan_in]
  port :siclk => [:buf5_ff, :siclk]
  port :soclk => [:buf5_ff, :soclk]
  port :pce_ov => [:buf5_ff, :pce_ov]
  port :stop => [:buf5_ff, :stop]
  port [:buf5_ff, :dout] => :buf5_ff_dout
  port [:buf5_ff, :scan_out] => :buf5_ff_scanout

  instance :buf6_ff, IfuIbuIbfDpMsffMacroStack38cWidth38
  port :buf6_in => [:buf6_ff, :din]
  port :l2clk => [:buf6_ff, :clk]
  port :ibq_buff_clken => [:buf6_ff, :en]
  port :se => [:buf6_ff, :se]
  port :buf6_ff_scanin => [:buf6_ff, :scan_in]
  port :siclk => [:buf6_ff, :siclk]
  port :soclk => [:buf6_ff, :soclk]
  port :pce_ov => [:buf6_ff, :pce_ov]
  port :stop => [:buf6_ff, :stop]
  port [:buf6_ff, :dout] => :buf6_ff_dout
  port [:buf6_ff, :scan_out] => :buf6_ff_scanout

  instance :buf7_ff, IfuIbuIbfDpMsffMacroStack38cWidth38
  port :buf7_in => [:buf7_ff, :din]
  port :l2clk => [:buf7_ff, :clk]
  port :ibq_buff_clken => [:buf7_ff, :en]
  port :se => [:buf7_ff, :se]
  port :buf7_ff_scanin => [:buf7_ff, :scan_in]
  port :siclk => [:buf7_ff, :siclk]
  port :soclk => [:buf7_ff, :soclk]
  port :pce_ov => [:buf7_ff, :pce_ov]
  port :stop => [:buf7_ff, :stop]
  port [:buf7_ff, :dout] => :buf7_ff_dout
  port [:buf7_ff, :scan_out] => :buf7_ff_scanout

  behavior do
    stop <= lit(0, width: 1)
    buf0_ff_scanin <= scan_in
    buf1_ff_scanin <= buf0_ff_scanout
    buf2_ff_scanin <= buf1_ff_scanout
    buf3_ff_scanin <= buf2_ff_scanout
    buf4_ff_scanin <= buf3_ff_scanout
    buf5_ff_scanin <= buf4_ff_scanout
    buf6_ff_scanin <= buf5_ff_scanout
    buf7_ff_scanin <= buf6_ff_scanout
    scan_out <= buf7_ff_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    buf0_in7to1 <= buf0_muxa_dout
    pick_inv_din <= pku_pick_p.replicate(3)
    pick2_ <= pick_inv_dout[0]
    pick1_ <= pick_inv_dout[1]
    pick0_ <= pick_inv_dout[2]
    ibuf0_sel0_n0_din0 <= pku_pick_p.replicate(6)
    ibuf0_sel0_n0_din1 <= cat(
      ibq_buf0_sel_inst0_pick, ibq_buf0_sel_inst1_pick, ibq_buf0_sel_inst2_pick,
      ibq_buf0_sel_inst3_pick, ibq_buf0_sel_buf1to7_pick, ibq_buf0_sel_hold_pick
    )
    buf0_sel_hold_int0 <= ibuf0_sel0_n0_dout[0]
    buf0_sel_buf1to7_int0 <= ibuf0_sel0_n0_dout[1]
    buf0_sel_inst3_int0 <= ibuf0_sel0_n0_dout[2]
    buf0_sel_inst2_int0 <= ibuf0_sel0_n0_dout[3]
    buf0_sel_inst1_int0 <= ibuf0_sel0_n0_dout[4]
    buf0_sel_inst0_int0 <= ibuf0_sel0_n0_dout[5]
    ibuf0_sel0_n1_din0 <= cat(pick0_, pick1_, pick2_).replicate(2)
    ibuf0_sel0_n1_din1 <= cat(
      ibq_buf0_sel_inst0_pick_, ibq_buf0_sel_inst1_pick_, ibq_buf0_sel_inst2_pick_,
      ibq_buf0_sel_inst3_pick_, ibq_buf0_sel_buf1to7_pick_, ibq_buf0_sel_hold_pick_
    )
    buf0_sel_hold_int1 <= ibuf0_sel0_n1_dout[0]
    buf0_sel_buf1to7_int1 <= ibuf0_sel0_n1_dout[1]
    buf0_sel_inst3_int1 <= ibuf0_sel0_n1_dout[2]
    buf0_sel_inst2_int1 <= ibuf0_sel0_n1_dout[3]
    buf0_sel_inst1_int1 <= ibuf0_sel0_n1_dout[4]
    buf0_sel_inst0_int1 <= ibuf0_sel0_n1_dout[5]
    ibuf0_sel0_n2_din0 <= cat(
      buf0_sel_inst0_int1, buf0_sel_inst1_int1, buf0_sel_inst2_int1, buf0_sel_inst3_int1,
      buf0_sel_buf1to7_int1, buf0_sel_hold_int1
    )
    ibuf0_sel0_n2_din1 <= cat(
      buf0_sel_inst0_int0, buf0_sel_inst1_int0, buf0_sel_inst2_int0, buf0_sel_inst3_int0,
      buf0_sel_buf1to7_int0, buf0_sel_hold_int0
    )
    buf0_sel_hold <= ibuf0_sel0_n2_dout[0]
    buf0_sel_buf1to7 <= ibuf0_sel0_n2_dout[1]
    buf0_sel_inst3 <= ibuf0_sel0_n2_dout[2]
    buf0_sel_inst2 <= ibuf0_sel0_n2_dout[3]
    buf0_sel_inst1 <= ibuf0_sel0_n2_dout[4]
    buf0_sel_inst0 <= ibuf0_sel0_n2_dout[5]
    except_1_and_din1 <= ic_no_err_c_buf.replicate(5)
    instr_1_exceptions_c_mod <= except_1_and_dout
    except_2_and_din1 <= ic_no_err_c_buf.replicate(5)
    instr_2_exceptions_c_mod <= except_2_and_dout
    except_3_and_din1 <= ic_no_err_c_buf.replicate(5)
    instr_3_exceptions_c_mod <= except_3_and_dout
    buf0_muxb_din0 <= cat(ftu_instr_0_exceptions_c, ftu_instr_0_c)
    buf0_muxb_din1 <= cat(instr_1_exceptions_c_mod, ftu_instr_1_c)
    buf0_muxb_din2 <= cat(instr_2_exceptions_c_mod, ftu_instr_2_c)
    buf0_muxb_din3 <= cat(instr_3_exceptions_c_mod, ftu_instr_3_c)
    buf0_muxb_din5 <= cat(ifu_buf0_excp, ifu_buf0_inst)
    buf0_in <= buf0_muxb_dout
    buf1_mux_din0 <= cat(ftu_instr_0_exceptions_c, ftu_instr_0_c)
    buf1_mux_din1 <= cat(instr_1_exceptions_c_mod, ftu_instr_1_c)
    buf1_mux_din2 <= cat(instr_2_exceptions_c_mod, ftu_instr_2_c)
    buf1_mux_din3 <= cat(instr_3_exceptions_c_mod, ftu_instr_3_c)
    buf1_in <= buf1_mux_dout
    buf2_mux_din0 <= cat(ftu_instr_0_exceptions_c, ftu_instr_0_c)
    buf2_mux_din1 <= cat(instr_1_exceptions_c_mod, ftu_instr_1_c)
    buf2_mux_din2 <= cat(instr_2_exceptions_c_mod, ftu_instr_2_c)
    buf2_mux_din3 <= cat(instr_3_exceptions_c_mod, ftu_instr_3_c)
    buf2_in <= buf2_mux_dout
    buf3_mux_din0 <= cat(ftu_instr_0_exceptions_c, ftu_instr_0_c)
    buf3_mux_din1 <= cat(instr_1_exceptions_c_mod, ftu_instr_1_c)
    buf3_mux_din2 <= cat(instr_2_exceptions_c_mod, ftu_instr_2_c)
    buf3_mux_din3 <= cat(instr_3_exceptions_c_mod, ftu_instr_3_c)
    buf3_in <= buf3_mux_dout
    buf4_mux_din0 <= cat(ftu_instr_0_exceptions_c, ftu_instr_0_c)
    buf4_mux_din1 <= cat(instr_1_exceptions_c_mod, ftu_instr_1_c)
    buf4_mux_din2 <= cat(instr_2_exceptions_c_mod, ftu_instr_2_c)
    buf4_mux_din3 <= cat(instr_3_exceptions_c_mod, ftu_instr_3_c)
    buf4_in <= buf4_mux_dout
    buf5_mux_din0 <= cat(ftu_instr_0_exceptions_c, ftu_instr_0_c)
    buf5_mux_din1 <= cat(instr_1_exceptions_c_mod, ftu_instr_1_c)
    buf5_mux_din2 <= cat(instr_2_exceptions_c_mod, ftu_instr_2_c)
    buf5_mux_din3 <= cat(instr_3_exceptions_c_mod, ftu_instr_3_c)
    buf5_in <= buf5_mux_dout
    buf6_mux_din0 <= cat(ftu_instr_0_exceptions_c, ftu_instr_0_c)
    buf6_mux_din1 <= cat(instr_1_exceptions_c_mod, ftu_instr_1_c)
    buf6_mux_din2 <= cat(instr_2_exceptions_c_mod, ftu_instr_2_c)
    buf6_mux_din3 <= cat(instr_3_exceptions_c_mod, ftu_instr_3_c)
    buf6_in <= buf6_mux_dout
    buf7_mux_din0 <= cat(ftu_instr_0_exceptions_c, ftu_instr_0_c)
    buf7_mux_din1 <= cat(instr_1_exceptions_c_mod, ftu_instr_1_c)
    buf7_mux_din2 <= cat(instr_2_exceptions_c_mod, ftu_instr_2_c)
    buf7_mux_din3 <= cat(instr_3_exceptions_c_mod, ftu_instr_3_c)
    buf7_in <= buf7_mux_dout
    ifu_buf0_inst <= buf0_ff_dout[32..0]
    ifu_buf0_excp <= buf0_ff_dout[37..33]
    buf1_inst <= buf1_ff_dout
    buf2_inst <= buf2_ff_dout
    buf3_inst <= buf3_ff_dout
    buf4_inst <= buf4_ff_dout
    buf5_inst <= buf5_ff_dout
    buf6_inst <= buf6_ff_dout
    buf7_inst <= buf7_ff_dout
  end
end

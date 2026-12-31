# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ibu.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ibu.v:35 (fixed configuration)
class IfuIbu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ibu"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  input :pku_flush_buffer0, width: 8
  input :pku_flush_upper_buffer, width: 8
  input :ftu_fetch_thr_c, width: 8
  input :pku_pick_p, width: 8
  input :ftu_exception_valid_c
  input :ftu_instr_sf_valid_c
  input :ftu_ibu_redirect_bf, width: 8
  input :ftu_ic_no_err_c
  input :ftu_bus_0_is_first
  input :ftu_bus_1_is_first
  input :ftu_bus_2_is_first
  input :ftu_bus_3_is_first
  input :ftu_instr_valid_c, width: 4
  input :ftu_instr_0_c_rep0, width: 33
  input :ftu_instr_0_c_rep1, width: 33
  input :ftu_instr_0_c_rep2, width: 33
  input :ftu_instr_0_c_rep3, width: 33
  input :ftu_instr_1_c_rep0, width: 33
  input :ftu_instr_1_c_rep1, width: 33
  input :ftu_instr_1_c_rep2, width: 33
  input :ftu_instr_1_c_rep3, width: 33
  input :ftu_instr_2_c_rep0, width: 33
  input :ftu_instr_2_c_rep1, width: 33
  input :ftu_instr_2_c_rep2, width: 33
  input :ftu_instr_2_c_rep3, width: 33
  input :ftu_instr_3_c_rep0, width: 33
  input :ftu_instr_3_c_rep1, width: 33
  input :ftu_instr_3_c_rep2, width: 33
  input :ftu_instr_3_c_rep3, width: 33
  input :ftu_instr_0_exceptions_c_rep0, width: 5
  input :ftu_instr_0_exceptions_c_rep1, width: 5
  input :ftu_instr_0_exceptions_c_rep2, width: 5
  input :ftu_instr_0_exceptions_c_rep3, width: 5
  input :ftu_instr_1_exceptions_c_rep0, width: 5
  input :ftu_instr_1_exceptions_c_rep1, width: 5
  input :ftu_instr_1_exceptions_c_rep2, width: 5
  input :ftu_instr_1_exceptions_c_rep3, width: 5
  input :ftu_instr_2_exceptions_c_rep0, width: 5
  input :ftu_instr_2_exceptions_c_rep1, width: 5
  input :ftu_instr_2_exceptions_c_rep2, width: 5
  input :ftu_instr_2_exceptions_c_rep3, width: 5
  input :ftu_instr_3_exceptions_c_rep0, width: 5
  input :ftu_instr_3_exceptions_c_rep1, width: 5
  input :ftu_instr_3_exceptions_c_rep2, width: 5
  input :ftu_instr_3_exceptions_c_rep3, width: 5
  input :lsu_ifu_ibu_pmen
  input :ftu_buffer_wr_en_f, width: 8
  input :l15_ifu_valid
  output :ifu_buf0_valid_p, width: 8
  output :ifu_upper_buffer_valid_p, width: 8
  output :ibu_empty, width: 8
  output :ibu_room_4ormore, width: 8
  output :ifu_buf0_inst0, width: 33
  output :ifu_buf0_inst1, width: 33
  output :ifu_buf0_inst2, width: 33
  output :ifu_buf0_inst3, width: 33
  output :ifu_buf0_inst4, width: 33
  output :ifu_buf0_inst5, width: 33
  output :ifu_buf0_inst6, width: 33
  output :ifu_buf0_inst7, width: 33
  output :ifu_buf0_excp0, width: 5
  output :ifu_buf0_excp1, width: 5
  output :ifu_buf0_excp2, width: 5
  output :ifu_buf0_excp3, width: 5
  output :ifu_buf0_excp4, width: 5
  output :ifu_buf0_excp5, width: 5
  output :ifu_buf0_excp6, width: 5
  output :ifu_buf0_excp7, width: 5
  output :scan_out

  wire :ibf0_scanin
  wire :ibf0_scanout
  wire :ibq_buff_clken, width: 8
  wire :ibq_ctl_clken, width: 8
  wire :ibq_buf0_sel_inst0_pick, width: 8
  wire :ibq_buf0_sel_inst1_pick, width: 8
  wire :ibq_buf0_sel_inst2_pick, width: 8
  wire :ibq_buf0_sel_inst3_pick, width: 8
  wire :ibq_buf0_sel_inst0_pick_, width: 8
  wire :ibq_buf0_sel_inst1_pick_, width: 8
  wire :ibq_buf0_sel_inst2_pick_, width: 8
  wire :ibq_buf0_sel_inst3_pick_, width: 8
  wire :ibq_buf0_sel_buf1, width: 8
  wire :ibq_buf0_sel_buf2, width: 8
  wire :ibq_buf0_sel_buf3, width: 8
  wire :ibq_buf0_sel_buf4, width: 8
  wire :ibq_buf0_sel_buf5, width: 8
  wire :ibq_buf0_sel_buf6, width: 8
  wire :ibq_buf0_sel_buf7, width: 8
  wire :ibq_buf0_sel_hold_pick, width: 8
  wire :ibq_buf0_sel_hold_pick_, width: 8
  wire :ibq_buf0_sel_buf1to7_pick, width: 8
  wire :ibq_buf0_sel_buf1to7_pick_, width: 8
  wire :ibq_buf1_sel_inst0, width: 8
  wire :ibq_buf1_sel_inst1, width: 8
  wire :ibq_buf1_sel_inst2, width: 8
  wire :ibq_buf1_sel_inst3, width: 8
  wire :ibq_buf1_sel_hold, width: 8
  wire :ibq_buf2_sel_inst0, width: 8
  wire :ibq_buf2_sel_inst1, width: 8
  wire :ibq_buf2_sel_inst2, width: 8
  wire :ibq_buf2_sel_inst3, width: 8
  wire :ibq_buf2_sel_hold, width: 8
  wire :ibq_buf3_sel_inst0, width: 8
  wire :ibq_buf3_sel_inst1, width: 8
  wire :ibq_buf3_sel_inst2, width: 8
  wire :ibq_buf3_sel_inst3, width: 8
  wire :ibq_buf3_sel_hold, width: 8
  wire :ibq_buf4_sel_inst0, width: 8
  wire :ibq_buf4_sel_inst1, width: 8
  wire :ibq_buf4_sel_inst2, width: 8
  wire :ibq_buf4_sel_inst3, width: 8
  wire :ibq_buf4_sel_hold, width: 8
  wire :ibq_buf5_sel_inst0, width: 8
  wire :ibq_buf5_sel_inst1, width: 8
  wire :ibq_buf5_sel_inst2, width: 8
  wire :ibq_buf5_sel_inst3, width: 8
  wire :ibq_buf5_sel_hold, width: 8
  wire :ibq_buf6_sel_inst0, width: 8
  wire :ibq_buf6_sel_inst1, width: 8
  wire :ibq_buf6_sel_inst2, width: 8
  wire :ibq_buf6_sel_inst3, width: 8
  wire :ibq_buf6_sel_hold, width: 8
  wire :ibq_buf7_sel_inst0, width: 8
  wire :ibq_buf7_sel_inst1, width: 8
  wire :ibq_buf7_sel_inst2, width: 8
  wire :ibq_buf7_sel_inst3, width: 8
  wire :ibq_buf7_sel_hold, width: 8
  wire :ibf1_scanin
  wire :ibf1_scanout
  wire :ibf2_scanin
  wire :ibf2_scanout
  wire :ibf3_scanin
  wire :ibf3_scanout
  wire :ibf4_scanin
  wire :ibf4_scanout
  wire :ibf5_scanin
  wire :ibf5_scanout
  wire :ibf6_scanin
  wire :ibf6_scanout
  wire :ibf7_scanin
  wire :ibf7_scanout
  wire :ibq0_scanin
  wire :ibq0_scanout
  wire :ibq1_scanin
  wire :ibq1_scanout
  wire :ibq2_scanin
  wire :ibq2_scanout
  wire :ibq3_scanin
  wire :ibq3_scanout
  wire :ibq4_scanin
  wire :ibq4_scanout
  wire :ibq5_scanin
  wire :ibq5_scanout
  wire :ibq6_scanin
  wire :ibq6_scanout
  wire :ibq7_scanin
  wire :ibq7_scanout
  wire :ibf0_pku_pick_p
  wire :ibf0_ibq_buff_clken
  wire :ibf0_ibq_ctl_clken
  wire :ibf0_ibq_buf0_sel_inst0_pick
  wire :ibf0_ibq_buf0_sel_inst1_pick
  wire :ibf0_ibq_buf0_sel_inst2_pick
  wire :ibf0_ibq_buf0_sel_inst3_pick
  wire :ibf0_ibq_buf0_sel_inst0_pick_
  wire :ibf0_ibq_buf0_sel_inst1_pick_
  wire :ibf0_ibq_buf0_sel_inst2_pick_
  wire :ibf0_ibq_buf0_sel_inst3_pick_
  wire :ibf0_ibq_buf0_sel_buf1
  wire :ibf0_ibq_buf0_sel_buf2
  wire :ibf0_ibq_buf0_sel_buf3
  wire :ibf0_ibq_buf0_sel_buf4
  wire :ibf0_ibq_buf0_sel_buf5
  wire :ibf0_ibq_buf0_sel_buf6
  wire :ibf0_ibq_buf0_sel_buf7
  wire :ibf0_ibq_buf0_sel_hold_pick
  wire :ibf0_ibq_buf0_sel_hold_pick_
  wire :ibf0_ibq_buf0_sel_buf1to7_pick
  wire :ibf0_ibq_buf0_sel_buf1to7_pick_
  wire :ibf0_ibq_buf1_sel_inst0
  wire :ibf0_ibq_buf1_sel_inst1
  wire :ibf0_ibq_buf1_sel_inst2
  wire :ibf0_ibq_buf1_sel_inst3
  wire :ibf0_ibq_buf1_sel_hold
  wire :ibf0_ibq_buf2_sel_inst0
  wire :ibf0_ibq_buf2_sel_inst1
  wire :ibf0_ibq_buf2_sel_inst2
  wire :ibf0_ibq_buf2_sel_inst3
  wire :ibf0_ibq_buf2_sel_hold
  wire :ibf0_ibq_buf3_sel_inst0
  wire :ibf0_ibq_buf3_sel_inst1
  wire :ibf0_ibq_buf3_sel_inst2
  wire :ibf0_ibq_buf3_sel_inst3
  wire :ibf0_ibq_buf3_sel_hold
  wire :ibf0_ibq_buf4_sel_inst0
  wire :ibf0_ibq_buf4_sel_inst1
  wire :ibf0_ibq_buf4_sel_inst2
  wire :ibf0_ibq_buf4_sel_inst3
  wire :ibf0_ibq_buf4_sel_hold
  wire :ibf0_ibq_buf5_sel_inst0
  wire :ibf0_ibq_buf5_sel_inst1
  wire :ibf0_ibq_buf5_sel_inst2
  wire :ibf0_ibq_buf5_sel_inst3
  wire :ibf0_ibq_buf5_sel_hold
  wire :ibf0_ibq_buf6_sel_inst0
  wire :ibf0_ibq_buf6_sel_inst1
  wire :ibf0_ibq_buf6_sel_inst2
  wire :ibf0_ibq_buf6_sel_inst3
  wire :ibf0_ibq_buf6_sel_hold
  wire :ibf0_ibq_buf7_sel_inst0
  wire :ibf0_ibq_buf7_sel_inst1
  wire :ibf0_ibq_buf7_sel_inst2
  wire :ibf0_ibq_buf7_sel_inst3
  wire :ibf0_ibq_buf7_sel_hold
  wire :ibf0_ifu_buf0_inst, width: 33
  wire :ibf1_pku_pick_p
  wire :ibf1_ibq_buff_clken
  wire :ibf1_ibq_ctl_clken
  wire :ibf1_ibq_buf0_sel_inst0_pick
  wire :ibf1_ibq_buf0_sel_inst1_pick
  wire :ibf1_ibq_buf0_sel_inst2_pick
  wire :ibf1_ibq_buf0_sel_inst3_pick
  wire :ibf1_ibq_buf0_sel_inst0_pick_
  wire :ibf1_ibq_buf0_sel_inst1_pick_
  wire :ibf1_ibq_buf0_sel_inst2_pick_
  wire :ibf1_ibq_buf0_sel_inst3_pick_
  wire :ibf1_ibq_buf0_sel_buf1
  wire :ibf1_ibq_buf0_sel_buf2
  wire :ibf1_ibq_buf0_sel_buf3
  wire :ibf1_ibq_buf0_sel_buf4
  wire :ibf1_ibq_buf0_sel_buf5
  wire :ibf1_ibq_buf0_sel_buf6
  wire :ibf1_ibq_buf0_sel_buf7
  wire :ibf1_ibq_buf0_sel_hold_pick
  wire :ibf1_ibq_buf0_sel_hold_pick_
  wire :ibf1_ibq_buf0_sel_buf1to7_pick
  wire :ibf1_ibq_buf0_sel_buf1to7_pick_
  wire :ibf1_ibq_buf1_sel_inst0
  wire :ibf1_ibq_buf1_sel_inst1
  wire :ibf1_ibq_buf1_sel_inst2
  wire :ibf1_ibq_buf1_sel_inst3
  wire :ibf1_ibq_buf1_sel_hold
  wire :ibf1_ibq_buf2_sel_inst0
  wire :ibf1_ibq_buf2_sel_inst1
  wire :ibf1_ibq_buf2_sel_inst2
  wire :ibf1_ibq_buf2_sel_inst3
  wire :ibf1_ibq_buf2_sel_hold
  wire :ibf1_ibq_buf3_sel_inst0
  wire :ibf1_ibq_buf3_sel_inst1
  wire :ibf1_ibq_buf3_sel_inst2
  wire :ibf1_ibq_buf3_sel_inst3
  wire :ibf1_ibq_buf3_sel_hold
  wire :ibf1_ibq_buf4_sel_inst0
  wire :ibf1_ibq_buf4_sel_inst1
  wire :ibf1_ibq_buf4_sel_inst2
  wire :ibf1_ibq_buf4_sel_inst3
  wire :ibf1_ibq_buf4_sel_hold
  wire :ibf1_ibq_buf5_sel_inst0
  wire :ibf1_ibq_buf5_sel_inst1
  wire :ibf1_ibq_buf5_sel_inst2
  wire :ibf1_ibq_buf5_sel_inst3
  wire :ibf1_ibq_buf5_sel_hold
  wire :ibf1_ibq_buf6_sel_inst0
  wire :ibf1_ibq_buf6_sel_inst1
  wire :ibf1_ibq_buf6_sel_inst2
  wire :ibf1_ibq_buf6_sel_inst3
  wire :ibf1_ibq_buf6_sel_hold
  wire :ibf1_ibq_buf7_sel_inst0
  wire :ibf1_ibq_buf7_sel_inst1
  wire :ibf1_ibq_buf7_sel_inst2
  wire :ibf1_ibq_buf7_sel_inst3
  wire :ibf1_ibq_buf7_sel_hold
  wire :ibf1_ifu_buf0_inst, width: 33
  wire :ibf2_pku_pick_p
  wire :ibf2_ibq_buff_clken
  wire :ibf2_ibq_ctl_clken
  wire :ibf2_ibq_buf0_sel_inst0_pick
  wire :ibf2_ibq_buf0_sel_inst1_pick
  wire :ibf2_ibq_buf0_sel_inst2_pick
  wire :ibf2_ibq_buf0_sel_inst3_pick
  wire :ibf2_ibq_buf0_sel_inst0_pick_
  wire :ibf2_ibq_buf0_sel_inst1_pick_
  wire :ibf2_ibq_buf0_sel_inst2_pick_
  wire :ibf2_ibq_buf0_sel_inst3_pick_
  wire :ibf2_ibq_buf0_sel_buf1
  wire :ibf2_ibq_buf0_sel_buf2
  wire :ibf2_ibq_buf0_sel_buf3
  wire :ibf2_ibq_buf0_sel_buf4
  wire :ibf2_ibq_buf0_sel_buf5
  wire :ibf2_ibq_buf0_sel_buf6
  wire :ibf2_ibq_buf0_sel_buf7
  wire :ibf2_ibq_buf0_sel_hold_pick
  wire :ibf2_ibq_buf0_sel_hold_pick_
  wire :ibf2_ibq_buf0_sel_buf1to7_pick
  wire :ibf2_ibq_buf0_sel_buf1to7_pick_
  wire :ibf2_ibq_buf1_sel_inst0
  wire :ibf2_ibq_buf1_sel_inst1
  wire :ibf2_ibq_buf1_sel_inst2
  wire :ibf2_ibq_buf1_sel_inst3
  wire :ibf2_ibq_buf1_sel_hold
  wire :ibf2_ibq_buf2_sel_inst0
  wire :ibf2_ibq_buf2_sel_inst1
  wire :ibf2_ibq_buf2_sel_inst2
  wire :ibf2_ibq_buf2_sel_inst3
  wire :ibf2_ibq_buf2_sel_hold
  wire :ibf2_ibq_buf3_sel_inst0
  wire :ibf2_ibq_buf3_sel_inst1
  wire :ibf2_ibq_buf3_sel_inst2
  wire :ibf2_ibq_buf3_sel_inst3
  wire :ibf2_ibq_buf3_sel_hold
  wire :ibf2_ibq_buf4_sel_inst0
  wire :ibf2_ibq_buf4_sel_inst1
  wire :ibf2_ibq_buf4_sel_inst2
  wire :ibf2_ibq_buf4_sel_inst3
  wire :ibf2_ibq_buf4_sel_hold
  wire :ibf2_ibq_buf5_sel_inst0
  wire :ibf2_ibq_buf5_sel_inst1
  wire :ibf2_ibq_buf5_sel_inst2
  wire :ibf2_ibq_buf5_sel_inst3
  wire :ibf2_ibq_buf5_sel_hold
  wire :ibf2_ibq_buf6_sel_inst0
  wire :ibf2_ibq_buf6_sel_inst1
  wire :ibf2_ibq_buf6_sel_inst2
  wire :ibf2_ibq_buf6_sel_inst3
  wire :ibf2_ibq_buf6_sel_hold
  wire :ibf2_ibq_buf7_sel_inst0
  wire :ibf2_ibq_buf7_sel_inst1
  wire :ibf2_ibq_buf7_sel_inst2
  wire :ibf2_ibq_buf7_sel_inst3
  wire :ibf2_ibq_buf7_sel_hold
  wire :ibf2_ifu_buf0_inst, width: 33
  wire :ibf3_pku_pick_p
  wire :ibf3_ibq_buff_clken
  wire :ibf3_ibq_ctl_clken
  wire :ibf3_ibq_buf0_sel_inst0_pick
  wire :ibf3_ibq_buf0_sel_inst1_pick
  wire :ibf3_ibq_buf0_sel_inst2_pick
  wire :ibf3_ibq_buf0_sel_inst3_pick
  wire :ibf3_ibq_buf0_sel_inst0_pick_
  wire :ibf3_ibq_buf0_sel_inst1_pick_
  wire :ibf3_ibq_buf0_sel_inst2_pick_
  wire :ibf3_ibq_buf0_sel_inst3_pick_
  wire :ibf3_ibq_buf0_sel_buf1
  wire :ibf3_ibq_buf0_sel_buf2
  wire :ibf3_ibq_buf0_sel_buf3
  wire :ibf3_ibq_buf0_sel_buf4
  wire :ibf3_ibq_buf0_sel_buf5
  wire :ibf3_ibq_buf0_sel_buf6
  wire :ibf3_ibq_buf0_sel_buf7
  wire :ibf3_ibq_buf0_sel_hold_pick
  wire :ibf3_ibq_buf0_sel_hold_pick_
  wire :ibf3_ibq_buf0_sel_buf1to7_pick
  wire :ibf3_ibq_buf0_sel_buf1to7_pick_
  wire :ibf3_ibq_buf1_sel_inst0
  wire :ibf3_ibq_buf1_sel_inst1
  wire :ibf3_ibq_buf1_sel_inst2
  wire :ibf3_ibq_buf1_sel_inst3
  wire :ibf3_ibq_buf1_sel_hold
  wire :ibf3_ibq_buf2_sel_inst0
  wire :ibf3_ibq_buf2_sel_inst1
  wire :ibf3_ibq_buf2_sel_inst2
  wire :ibf3_ibq_buf2_sel_inst3
  wire :ibf3_ibq_buf2_sel_hold
  wire :ibf3_ibq_buf3_sel_inst0
  wire :ibf3_ibq_buf3_sel_inst1
  wire :ibf3_ibq_buf3_sel_inst2
  wire :ibf3_ibq_buf3_sel_inst3
  wire :ibf3_ibq_buf3_sel_hold
  wire :ibf3_ibq_buf4_sel_inst0
  wire :ibf3_ibq_buf4_sel_inst1
  wire :ibf3_ibq_buf4_sel_inst2
  wire :ibf3_ibq_buf4_sel_inst3
  wire :ibf3_ibq_buf4_sel_hold
  wire :ibf3_ibq_buf5_sel_inst0
  wire :ibf3_ibq_buf5_sel_inst1
  wire :ibf3_ibq_buf5_sel_inst2
  wire :ibf3_ibq_buf5_sel_inst3
  wire :ibf3_ibq_buf5_sel_hold
  wire :ibf3_ibq_buf6_sel_inst0
  wire :ibf3_ibq_buf6_sel_inst1
  wire :ibf3_ibq_buf6_sel_inst2
  wire :ibf3_ibq_buf6_sel_inst3
  wire :ibf3_ibq_buf6_sel_hold
  wire :ibf3_ibq_buf7_sel_inst0
  wire :ibf3_ibq_buf7_sel_inst1
  wire :ibf3_ibq_buf7_sel_inst2
  wire :ibf3_ibq_buf7_sel_inst3
  wire :ibf3_ibq_buf7_sel_hold
  wire :ibf3_ifu_buf0_inst, width: 33
  wire :ibf4_pku_pick_p
  wire :ibf4_ibq_buff_clken
  wire :ibf4_ibq_ctl_clken
  wire :ibf4_ibq_buf0_sel_inst0_pick
  wire :ibf4_ibq_buf0_sel_inst1_pick
  wire :ibf4_ibq_buf0_sel_inst2_pick
  wire :ibf4_ibq_buf0_sel_inst3_pick
  wire :ibf4_ibq_buf0_sel_inst0_pick_
  wire :ibf4_ibq_buf0_sel_inst1_pick_
  wire :ibf4_ibq_buf0_sel_inst2_pick_
  wire :ibf4_ibq_buf0_sel_inst3_pick_
  wire :ibf4_ibq_buf0_sel_buf1
  wire :ibf4_ibq_buf0_sel_buf2
  wire :ibf4_ibq_buf0_sel_buf3
  wire :ibf4_ibq_buf0_sel_buf4
  wire :ibf4_ibq_buf0_sel_buf5
  wire :ibf4_ibq_buf0_sel_buf6
  wire :ibf4_ibq_buf0_sel_buf7
  wire :ibf4_ibq_buf0_sel_hold_pick
  wire :ibf4_ibq_buf0_sel_hold_pick_
  wire :ibf4_ibq_buf0_sel_buf1to7_pick
  wire :ibf4_ibq_buf0_sel_buf1to7_pick_
  wire :ibf4_ibq_buf1_sel_inst0
  wire :ibf4_ibq_buf1_sel_inst1
  wire :ibf4_ibq_buf1_sel_inst2
  wire :ibf4_ibq_buf1_sel_inst3
  wire :ibf4_ibq_buf1_sel_hold
  wire :ibf4_ibq_buf2_sel_inst0
  wire :ibf4_ibq_buf2_sel_inst1
  wire :ibf4_ibq_buf2_sel_inst2
  wire :ibf4_ibq_buf2_sel_inst3
  wire :ibf4_ibq_buf2_sel_hold
  wire :ibf4_ibq_buf3_sel_inst0
  wire :ibf4_ibq_buf3_sel_inst1
  wire :ibf4_ibq_buf3_sel_inst2
  wire :ibf4_ibq_buf3_sel_inst3
  wire :ibf4_ibq_buf3_sel_hold
  wire :ibf4_ibq_buf4_sel_inst0
  wire :ibf4_ibq_buf4_sel_inst1
  wire :ibf4_ibq_buf4_sel_inst2
  wire :ibf4_ibq_buf4_sel_inst3
  wire :ibf4_ibq_buf4_sel_hold
  wire :ibf4_ibq_buf5_sel_inst0
  wire :ibf4_ibq_buf5_sel_inst1
  wire :ibf4_ibq_buf5_sel_inst2
  wire :ibf4_ibq_buf5_sel_inst3
  wire :ibf4_ibq_buf5_sel_hold
  wire :ibf4_ibq_buf6_sel_inst0
  wire :ibf4_ibq_buf6_sel_inst1
  wire :ibf4_ibq_buf6_sel_inst2
  wire :ibf4_ibq_buf6_sel_inst3
  wire :ibf4_ibq_buf6_sel_hold
  wire :ibf4_ibq_buf7_sel_inst0
  wire :ibf4_ibq_buf7_sel_inst1
  wire :ibf4_ibq_buf7_sel_inst2
  wire :ibf4_ibq_buf7_sel_inst3
  wire :ibf4_ibq_buf7_sel_hold
  wire :ibf4_ifu_buf0_inst, width: 33
  wire :ibf5_pku_pick_p
  wire :ibf5_ibq_buff_clken
  wire :ibf5_ibq_ctl_clken
  wire :ibf5_ibq_buf0_sel_inst0_pick
  wire :ibf5_ibq_buf0_sel_inst1_pick
  wire :ibf5_ibq_buf0_sel_inst2_pick
  wire :ibf5_ibq_buf0_sel_inst3_pick
  wire :ibf5_ibq_buf0_sel_inst0_pick_
  wire :ibf5_ibq_buf0_sel_inst1_pick_
  wire :ibf5_ibq_buf0_sel_inst2_pick_
  wire :ibf5_ibq_buf0_sel_inst3_pick_
  wire :ibf5_ibq_buf0_sel_buf1
  wire :ibf5_ibq_buf0_sel_buf2
  wire :ibf5_ibq_buf0_sel_buf3
  wire :ibf5_ibq_buf0_sel_buf4
  wire :ibf5_ibq_buf0_sel_buf5
  wire :ibf5_ibq_buf0_sel_buf6
  wire :ibf5_ibq_buf0_sel_buf7
  wire :ibf5_ibq_buf0_sel_hold_pick
  wire :ibf5_ibq_buf0_sel_hold_pick_
  wire :ibf5_ibq_buf0_sel_buf1to7_pick
  wire :ibf5_ibq_buf0_sel_buf1to7_pick_
  wire :ibf5_ibq_buf1_sel_inst0
  wire :ibf5_ibq_buf1_sel_inst1
  wire :ibf5_ibq_buf1_sel_inst2
  wire :ibf5_ibq_buf1_sel_inst3
  wire :ibf5_ibq_buf1_sel_hold
  wire :ibf5_ibq_buf2_sel_inst0
  wire :ibf5_ibq_buf2_sel_inst1
  wire :ibf5_ibq_buf2_sel_inst2
  wire :ibf5_ibq_buf2_sel_inst3
  wire :ibf5_ibq_buf2_sel_hold
  wire :ibf5_ibq_buf3_sel_inst0
  wire :ibf5_ibq_buf3_sel_inst1
  wire :ibf5_ibq_buf3_sel_inst2
  wire :ibf5_ibq_buf3_sel_inst3
  wire :ibf5_ibq_buf3_sel_hold
  wire :ibf5_ibq_buf4_sel_inst0
  wire :ibf5_ibq_buf4_sel_inst1
  wire :ibf5_ibq_buf4_sel_inst2
  wire :ibf5_ibq_buf4_sel_inst3
  wire :ibf5_ibq_buf4_sel_hold
  wire :ibf5_ibq_buf5_sel_inst0
  wire :ibf5_ibq_buf5_sel_inst1
  wire :ibf5_ibq_buf5_sel_inst2
  wire :ibf5_ibq_buf5_sel_inst3
  wire :ibf5_ibq_buf5_sel_hold
  wire :ibf5_ibq_buf6_sel_inst0
  wire :ibf5_ibq_buf6_sel_inst1
  wire :ibf5_ibq_buf6_sel_inst2
  wire :ibf5_ibq_buf6_sel_inst3
  wire :ibf5_ibq_buf6_sel_hold
  wire :ibf5_ibq_buf7_sel_inst0
  wire :ibf5_ibq_buf7_sel_inst1
  wire :ibf5_ibq_buf7_sel_inst2
  wire :ibf5_ibq_buf7_sel_inst3
  wire :ibf5_ibq_buf7_sel_hold
  wire :ibf5_ifu_buf0_inst, width: 33
  wire :ibf6_pku_pick_p
  wire :ibf6_ibq_buff_clken
  wire :ibf6_ibq_ctl_clken
  wire :ibf6_ibq_buf0_sel_inst0_pick
  wire :ibf6_ibq_buf0_sel_inst1_pick
  wire :ibf6_ibq_buf0_sel_inst2_pick
  wire :ibf6_ibq_buf0_sel_inst3_pick
  wire :ibf6_ibq_buf0_sel_inst0_pick_
  wire :ibf6_ibq_buf0_sel_inst1_pick_
  wire :ibf6_ibq_buf0_sel_inst2_pick_
  wire :ibf6_ibq_buf0_sel_inst3_pick_
  wire :ibf6_ibq_buf0_sel_buf1
  wire :ibf6_ibq_buf0_sel_buf2
  wire :ibf6_ibq_buf0_sel_buf3
  wire :ibf6_ibq_buf0_sel_buf4
  wire :ibf6_ibq_buf0_sel_buf5
  wire :ibf6_ibq_buf0_sel_buf6
  wire :ibf6_ibq_buf0_sel_buf7
  wire :ibf6_ibq_buf0_sel_hold_pick
  wire :ibf6_ibq_buf0_sel_hold_pick_
  wire :ibf6_ibq_buf0_sel_buf1to7_pick
  wire :ibf6_ibq_buf0_sel_buf1to7_pick_
  wire :ibf6_ibq_buf1_sel_inst0
  wire :ibf6_ibq_buf1_sel_inst1
  wire :ibf6_ibq_buf1_sel_inst2
  wire :ibf6_ibq_buf1_sel_inst3
  wire :ibf6_ibq_buf1_sel_hold
  wire :ibf6_ibq_buf2_sel_inst0
  wire :ibf6_ibq_buf2_sel_inst1
  wire :ibf6_ibq_buf2_sel_inst2
  wire :ibf6_ibq_buf2_sel_inst3
  wire :ibf6_ibq_buf2_sel_hold
  wire :ibf6_ibq_buf3_sel_inst0
  wire :ibf6_ibq_buf3_sel_inst1
  wire :ibf6_ibq_buf3_sel_inst2
  wire :ibf6_ibq_buf3_sel_inst3
  wire :ibf6_ibq_buf3_sel_hold
  wire :ibf6_ibq_buf4_sel_inst0
  wire :ibf6_ibq_buf4_sel_inst1
  wire :ibf6_ibq_buf4_sel_inst2
  wire :ibf6_ibq_buf4_sel_inst3
  wire :ibf6_ibq_buf4_sel_hold
  wire :ibf6_ibq_buf5_sel_inst0
  wire :ibf6_ibq_buf5_sel_inst1
  wire :ibf6_ibq_buf5_sel_inst2
  wire :ibf6_ibq_buf5_sel_inst3
  wire :ibf6_ibq_buf5_sel_hold
  wire :ibf6_ibq_buf6_sel_inst0
  wire :ibf6_ibq_buf6_sel_inst1
  wire :ibf6_ibq_buf6_sel_inst2
  wire :ibf6_ibq_buf6_sel_inst3
  wire :ibf6_ibq_buf6_sel_hold
  wire :ibf6_ibq_buf7_sel_inst0
  wire :ibf6_ibq_buf7_sel_inst1
  wire :ibf6_ibq_buf7_sel_inst2
  wire :ibf6_ibq_buf7_sel_inst3
  wire :ibf6_ibq_buf7_sel_hold
  wire :ibf6_ifu_buf0_inst, width: 33
  wire :ibf7_pku_pick_p
  wire :ibf7_ibq_buff_clken
  wire :ibf7_ibq_ctl_clken
  wire :ibf7_ibq_buf0_sel_inst0_pick
  wire :ibf7_ibq_buf0_sel_inst1_pick
  wire :ibf7_ibq_buf0_sel_inst2_pick
  wire :ibf7_ibq_buf0_sel_inst3_pick
  wire :ibf7_ibq_buf0_sel_inst0_pick_
  wire :ibf7_ibq_buf0_sel_inst1_pick_
  wire :ibf7_ibq_buf0_sel_inst2_pick_
  wire :ibf7_ibq_buf0_sel_inst3_pick_
  wire :ibf7_ibq_buf0_sel_buf1
  wire :ibf7_ibq_buf0_sel_buf2
  wire :ibf7_ibq_buf0_sel_buf3
  wire :ibf7_ibq_buf0_sel_buf4
  wire :ibf7_ibq_buf0_sel_buf5
  wire :ibf7_ibq_buf0_sel_buf6
  wire :ibf7_ibq_buf0_sel_buf7
  wire :ibf7_ibq_buf0_sel_hold_pick
  wire :ibf7_ibq_buf0_sel_hold_pick_
  wire :ibf7_ibq_buf0_sel_buf1to7_pick
  wire :ibf7_ibq_buf0_sel_buf1to7_pick_
  wire :ibf7_ibq_buf1_sel_inst0
  wire :ibf7_ibq_buf1_sel_inst1
  wire :ibf7_ibq_buf1_sel_inst2
  wire :ibf7_ibq_buf1_sel_inst3
  wire :ibf7_ibq_buf1_sel_hold
  wire :ibf7_ibq_buf2_sel_inst0
  wire :ibf7_ibq_buf2_sel_inst1
  wire :ibf7_ibq_buf2_sel_inst2
  wire :ibf7_ibq_buf2_sel_inst3
  wire :ibf7_ibq_buf2_sel_hold
  wire :ibf7_ibq_buf3_sel_inst0
  wire :ibf7_ibq_buf3_sel_inst1
  wire :ibf7_ibq_buf3_sel_inst2
  wire :ibf7_ibq_buf3_sel_inst3
  wire :ibf7_ibq_buf3_sel_hold
  wire :ibf7_ibq_buf4_sel_inst0
  wire :ibf7_ibq_buf4_sel_inst1
  wire :ibf7_ibq_buf4_sel_inst2
  wire :ibf7_ibq_buf4_sel_inst3
  wire :ibf7_ibq_buf4_sel_hold
  wire :ibf7_ibq_buf5_sel_inst0
  wire :ibf7_ibq_buf5_sel_inst1
  wire :ibf7_ibq_buf5_sel_inst2
  wire :ibf7_ibq_buf5_sel_inst3
  wire :ibf7_ibq_buf5_sel_hold
  wire :ibf7_ibq_buf6_sel_inst0
  wire :ibf7_ibq_buf6_sel_inst1
  wire :ibf7_ibq_buf6_sel_inst2
  wire :ibf7_ibq_buf6_sel_inst3
  wire :ibf7_ibq_buf6_sel_hold
  wire :ibf7_ibq_buf7_sel_inst0
  wire :ibf7_ibq_buf7_sel_inst1
  wire :ibf7_ibq_buf7_sel_inst2
  wire :ibf7_ibq_buf7_sel_inst3
  wire :ibf7_ibq_buf7_sel_hold
  wire :ibf7_ifu_buf0_inst, width: 33
  wire :ibq0_pku_flush_buffer0
  wire :ibq0_pku_flush_upper_buffer
  wire :ibq0_ftu_fetch_thr_c
  wire :ibq0_pku_pick_p
  wire :ibq0_ftu_buffer_wr_en_f
  wire :ibq0_ftu_redirect_bf
  wire :ibq0_ifu_buf0_valid_p
  wire :ibq0_ifu_upper_buffer_valid_p
  wire :ibq0_ibu_empty
  wire :ibq0_ibu_room_4ormore
  wire :ibq0_ibq_buff_clken
  wire :ibq0_ibq_ctl_clken
  wire :ibq0_ibq_buf0_sel_inst0_pick
  wire :ibq0_ibq_buf0_sel_inst0_pick_
  wire :ibq0_ibq_buf0_sel_inst1_pick
  wire :ibq0_ibq_buf0_sel_inst1_pick_
  wire :ibq0_ibq_buf0_sel_inst2_pick
  wire :ibq0_ibq_buf0_sel_inst2_pick_
  wire :ibq0_ibq_buf0_sel_inst3_pick
  wire :ibq0_ibq_buf0_sel_inst3_pick_
  wire :ibq0_ibq_buf0_sel_buf1
  wire :ibq0_ibq_buf0_sel_buf2
  wire :ibq0_ibq_buf0_sel_buf3
  wire :ibq0_ibq_buf0_sel_buf4
  wire :ibq0_ibq_buf0_sel_buf5
  wire :ibq0_ibq_buf0_sel_buf6
  wire :ibq0_ibq_buf0_sel_buf7
  wire :ibq0_ibq_buf0_sel_hold_pick
  wire :ibq0_ibq_buf0_sel_hold_pick_
  wire :ibq0_ibq_buf0_sel_buf1to7_pick
  wire :ibq0_ibq_buf0_sel_buf1to7_pick_
  wire :ibq0_ibq_buf1_sel_inst0
  wire :ibq0_ibq_buf1_sel_inst1
  wire :ibq0_ibq_buf1_sel_inst2
  wire :ibq0_ibq_buf1_sel_inst3
  wire :ibq0_ibq_buf1_sel_hold
  wire :ibq0_ibq_buf2_sel_inst0
  wire :ibq0_ibq_buf2_sel_inst1
  wire :ibq0_ibq_buf2_sel_inst2
  wire :ibq0_ibq_buf2_sel_inst3
  wire :ibq0_ibq_buf2_sel_hold
  wire :ibq0_ibq_buf3_sel_inst0
  wire :ibq0_ibq_buf3_sel_inst1
  wire :ibq0_ibq_buf3_sel_inst2
  wire :ibq0_ibq_buf3_sel_inst3
  wire :ibq0_ibq_buf3_sel_hold
  wire :ibq0_ibq_buf4_sel_inst0
  wire :ibq0_ibq_buf4_sel_inst1
  wire :ibq0_ibq_buf4_sel_inst2
  wire :ibq0_ibq_buf4_sel_inst3
  wire :ibq0_ibq_buf4_sel_hold
  wire :ibq0_ibq_buf5_sel_inst0
  wire :ibq0_ibq_buf5_sel_inst1
  wire :ibq0_ibq_buf5_sel_inst2
  wire :ibq0_ibq_buf5_sel_inst3
  wire :ibq0_ibq_buf5_sel_hold
  wire :ibq0_ibq_buf6_sel_inst0
  wire :ibq0_ibq_buf6_sel_inst1
  wire :ibq0_ibq_buf6_sel_inst2
  wire :ibq0_ibq_buf6_sel_inst3
  wire :ibq0_ibq_buf6_sel_hold
  wire :ibq0_ibq_buf7_sel_inst0
  wire :ibq0_ibq_buf7_sel_inst1
  wire :ibq0_ibq_buf7_sel_inst2
  wire :ibq0_ibq_buf7_sel_inst3
  wire :ibq0_ibq_buf7_sel_hold
  wire :ibq1_pku_flush_buffer0
  wire :ibq1_pku_flush_upper_buffer
  wire :ibq1_ftu_fetch_thr_c
  wire :ibq1_pku_pick_p
  wire :ibq1_ftu_buffer_wr_en_f
  wire :ibq1_ftu_redirect_bf
  wire :ibq1_ifu_buf0_valid_p
  wire :ibq1_ifu_upper_buffer_valid_p
  wire :ibq1_ibu_empty
  wire :ibq1_ibu_room_4ormore
  wire :ibq1_ibq_buff_clken
  wire :ibq1_ibq_ctl_clken
  wire :ibq1_ibq_buf0_sel_inst0_pick
  wire :ibq1_ibq_buf0_sel_inst0_pick_
  wire :ibq1_ibq_buf0_sel_inst1_pick
  wire :ibq1_ibq_buf0_sel_inst1_pick_
  wire :ibq1_ibq_buf0_sel_inst2_pick
  wire :ibq1_ibq_buf0_sel_inst2_pick_
  wire :ibq1_ibq_buf0_sel_inst3_pick
  wire :ibq1_ibq_buf0_sel_inst3_pick_
  wire :ibq1_ibq_buf0_sel_buf1
  wire :ibq1_ibq_buf0_sel_buf2
  wire :ibq1_ibq_buf0_sel_buf3
  wire :ibq1_ibq_buf0_sel_buf4
  wire :ibq1_ibq_buf0_sel_buf5
  wire :ibq1_ibq_buf0_sel_buf6
  wire :ibq1_ibq_buf0_sel_buf7
  wire :ibq1_ibq_buf0_sel_hold_pick
  wire :ibq1_ibq_buf0_sel_hold_pick_
  wire :ibq1_ibq_buf0_sel_buf1to7_pick
  wire :ibq1_ibq_buf0_sel_buf1to7_pick_
  wire :ibq1_ibq_buf1_sel_inst0
  wire :ibq1_ibq_buf1_sel_inst1
  wire :ibq1_ibq_buf1_sel_inst2
  wire :ibq1_ibq_buf1_sel_inst3
  wire :ibq1_ibq_buf1_sel_hold
  wire :ibq1_ibq_buf2_sel_inst0
  wire :ibq1_ibq_buf2_sel_inst1
  wire :ibq1_ibq_buf2_sel_inst2
  wire :ibq1_ibq_buf2_sel_inst3
  wire :ibq1_ibq_buf2_sel_hold
  wire :ibq1_ibq_buf3_sel_inst0
  wire :ibq1_ibq_buf3_sel_inst1
  wire :ibq1_ibq_buf3_sel_inst2
  wire :ibq1_ibq_buf3_sel_inst3
  wire :ibq1_ibq_buf3_sel_hold
  wire :ibq1_ibq_buf4_sel_inst0
  wire :ibq1_ibq_buf4_sel_inst1
  wire :ibq1_ibq_buf4_sel_inst2
  wire :ibq1_ibq_buf4_sel_inst3
  wire :ibq1_ibq_buf4_sel_hold
  wire :ibq1_ibq_buf5_sel_inst0
  wire :ibq1_ibq_buf5_sel_inst1
  wire :ibq1_ibq_buf5_sel_inst2
  wire :ibq1_ibq_buf5_sel_inst3
  wire :ibq1_ibq_buf5_sel_hold
  wire :ibq1_ibq_buf6_sel_inst0
  wire :ibq1_ibq_buf6_sel_inst1
  wire :ibq1_ibq_buf6_sel_inst2
  wire :ibq1_ibq_buf6_sel_inst3
  wire :ibq1_ibq_buf6_sel_hold
  wire :ibq1_ibq_buf7_sel_inst0
  wire :ibq1_ibq_buf7_sel_inst1
  wire :ibq1_ibq_buf7_sel_inst2
  wire :ibq1_ibq_buf7_sel_inst3
  wire :ibq1_ibq_buf7_sel_hold
  wire :ibq2_pku_flush_buffer0
  wire :ibq2_pku_flush_upper_buffer
  wire :ibq2_ftu_fetch_thr_c
  wire :ibq2_pku_pick_p
  wire :ibq2_ftu_buffer_wr_en_f
  wire :ibq2_ftu_redirect_bf
  wire :ibq2_ifu_buf0_valid_p
  wire :ibq2_ifu_upper_buffer_valid_p
  wire :ibq2_ibu_empty
  wire :ibq2_ibu_room_4ormore
  wire :ibq2_ibq_buff_clken
  wire :ibq2_ibq_ctl_clken
  wire :ibq2_ibq_buf0_sel_inst0_pick
  wire :ibq2_ibq_buf0_sel_inst0_pick_
  wire :ibq2_ibq_buf0_sel_inst1_pick
  wire :ibq2_ibq_buf0_sel_inst1_pick_
  wire :ibq2_ibq_buf0_sel_inst2_pick
  wire :ibq2_ibq_buf0_sel_inst2_pick_
  wire :ibq2_ibq_buf0_sel_inst3_pick
  wire :ibq2_ibq_buf0_sel_inst3_pick_
  wire :ibq2_ibq_buf0_sel_buf1
  wire :ibq2_ibq_buf0_sel_buf2
  wire :ibq2_ibq_buf0_sel_buf3
  wire :ibq2_ibq_buf0_sel_buf4
  wire :ibq2_ibq_buf0_sel_buf5
  wire :ibq2_ibq_buf0_sel_buf6
  wire :ibq2_ibq_buf0_sel_buf7
  wire :ibq2_ibq_buf0_sel_hold_pick
  wire :ibq2_ibq_buf0_sel_hold_pick_
  wire :ibq2_ibq_buf0_sel_buf1to7_pick
  wire :ibq2_ibq_buf0_sel_buf1to7_pick_
  wire :ibq2_ibq_buf1_sel_inst0
  wire :ibq2_ibq_buf1_sel_inst1
  wire :ibq2_ibq_buf1_sel_inst2
  wire :ibq2_ibq_buf1_sel_inst3
  wire :ibq2_ibq_buf1_sel_hold
  wire :ibq2_ibq_buf2_sel_inst0
  wire :ibq2_ibq_buf2_sel_inst1
  wire :ibq2_ibq_buf2_sel_inst2
  wire :ibq2_ibq_buf2_sel_inst3
  wire :ibq2_ibq_buf2_sel_hold
  wire :ibq2_ibq_buf3_sel_inst0
  wire :ibq2_ibq_buf3_sel_inst1
  wire :ibq2_ibq_buf3_sel_inst2
  wire :ibq2_ibq_buf3_sel_inst3
  wire :ibq2_ibq_buf3_sel_hold
  wire :ibq2_ibq_buf4_sel_inst0
  wire :ibq2_ibq_buf4_sel_inst1
  wire :ibq2_ibq_buf4_sel_inst2
  wire :ibq2_ibq_buf4_sel_inst3
  wire :ibq2_ibq_buf4_sel_hold
  wire :ibq2_ibq_buf5_sel_inst0
  wire :ibq2_ibq_buf5_sel_inst1
  wire :ibq2_ibq_buf5_sel_inst2
  wire :ibq2_ibq_buf5_sel_inst3
  wire :ibq2_ibq_buf5_sel_hold
  wire :ibq2_ibq_buf6_sel_inst0
  wire :ibq2_ibq_buf6_sel_inst1
  wire :ibq2_ibq_buf6_sel_inst2
  wire :ibq2_ibq_buf6_sel_inst3
  wire :ibq2_ibq_buf6_sel_hold
  wire :ibq2_ibq_buf7_sel_inst0
  wire :ibq2_ibq_buf7_sel_inst1
  wire :ibq2_ibq_buf7_sel_inst2
  wire :ibq2_ibq_buf7_sel_inst3
  wire :ibq2_ibq_buf7_sel_hold
  wire :ibq3_pku_flush_buffer0
  wire :ibq3_pku_flush_upper_buffer
  wire :ibq3_ftu_fetch_thr_c
  wire :ibq3_pku_pick_p
  wire :ibq3_ftu_buffer_wr_en_f
  wire :ibq3_ftu_redirect_bf
  wire :ibq3_ifu_buf0_valid_p
  wire :ibq3_ifu_upper_buffer_valid_p
  wire :ibq3_ibu_empty
  wire :ibq3_ibu_room_4ormore
  wire :ibq3_ibq_buff_clken
  wire :ibq3_ibq_ctl_clken
  wire :ibq3_ibq_buf0_sel_inst0_pick
  wire :ibq3_ibq_buf0_sel_inst0_pick_
  wire :ibq3_ibq_buf0_sel_inst1_pick
  wire :ibq3_ibq_buf0_sel_inst1_pick_
  wire :ibq3_ibq_buf0_sel_inst2_pick
  wire :ibq3_ibq_buf0_sel_inst2_pick_
  wire :ibq3_ibq_buf0_sel_inst3_pick
  wire :ibq3_ibq_buf0_sel_inst3_pick_
  wire :ibq3_ibq_buf0_sel_buf1
  wire :ibq3_ibq_buf0_sel_buf2
  wire :ibq3_ibq_buf0_sel_buf3
  wire :ibq3_ibq_buf0_sel_buf4
  wire :ibq3_ibq_buf0_sel_buf5
  wire :ibq3_ibq_buf0_sel_buf6
  wire :ibq3_ibq_buf0_sel_buf7
  wire :ibq3_ibq_buf0_sel_hold_pick
  wire :ibq3_ibq_buf0_sel_hold_pick_
  wire :ibq3_ibq_buf0_sel_buf1to7_pick
  wire :ibq3_ibq_buf0_sel_buf1to7_pick_
  wire :ibq3_ibq_buf1_sel_inst0
  wire :ibq3_ibq_buf1_sel_inst1
  wire :ibq3_ibq_buf1_sel_inst2
  wire :ibq3_ibq_buf1_sel_inst3
  wire :ibq3_ibq_buf1_sel_hold
  wire :ibq3_ibq_buf2_sel_inst0
  wire :ibq3_ibq_buf2_sel_inst1
  wire :ibq3_ibq_buf2_sel_inst2
  wire :ibq3_ibq_buf2_sel_inst3
  wire :ibq3_ibq_buf2_sel_hold
  wire :ibq3_ibq_buf3_sel_inst0
  wire :ibq3_ibq_buf3_sel_inst1
  wire :ibq3_ibq_buf3_sel_inst2
  wire :ibq3_ibq_buf3_sel_inst3
  wire :ibq3_ibq_buf3_sel_hold
  wire :ibq3_ibq_buf4_sel_inst0
  wire :ibq3_ibq_buf4_sel_inst1
  wire :ibq3_ibq_buf4_sel_inst2
  wire :ibq3_ibq_buf4_sel_inst3
  wire :ibq3_ibq_buf4_sel_hold
  wire :ibq3_ibq_buf5_sel_inst0
  wire :ibq3_ibq_buf5_sel_inst1
  wire :ibq3_ibq_buf5_sel_inst2
  wire :ibq3_ibq_buf5_sel_inst3
  wire :ibq3_ibq_buf5_sel_hold
  wire :ibq3_ibq_buf6_sel_inst0
  wire :ibq3_ibq_buf6_sel_inst1
  wire :ibq3_ibq_buf6_sel_inst2
  wire :ibq3_ibq_buf6_sel_inst3
  wire :ibq3_ibq_buf6_sel_hold
  wire :ibq3_ibq_buf7_sel_inst0
  wire :ibq3_ibq_buf7_sel_inst1
  wire :ibq3_ibq_buf7_sel_inst2
  wire :ibq3_ibq_buf7_sel_inst3
  wire :ibq3_ibq_buf7_sel_hold
  wire :ibq4_pku_flush_buffer0
  wire :ibq4_pku_flush_upper_buffer
  wire :ibq4_ftu_fetch_thr_c
  wire :ibq4_pku_pick_p
  wire :ibq4_ftu_buffer_wr_en_f
  wire :ibq4_ftu_redirect_bf
  wire :ibq4_ifu_buf0_valid_p
  wire :ibq4_ifu_upper_buffer_valid_p
  wire :ibq4_ibu_empty
  wire :ibq4_ibu_room_4ormore
  wire :ibq4_ibq_buff_clken
  wire :ibq4_ibq_ctl_clken
  wire :ibq4_ibq_buf0_sel_inst0_pick
  wire :ibq4_ibq_buf0_sel_inst0_pick_
  wire :ibq4_ibq_buf0_sel_inst1_pick
  wire :ibq4_ibq_buf0_sel_inst1_pick_
  wire :ibq4_ibq_buf0_sel_inst2_pick
  wire :ibq4_ibq_buf0_sel_inst2_pick_
  wire :ibq4_ibq_buf0_sel_inst3_pick
  wire :ibq4_ibq_buf0_sel_inst3_pick_
  wire :ibq4_ibq_buf0_sel_buf1
  wire :ibq4_ibq_buf0_sel_buf2
  wire :ibq4_ibq_buf0_sel_buf3
  wire :ibq4_ibq_buf0_sel_buf4
  wire :ibq4_ibq_buf0_sel_buf5
  wire :ibq4_ibq_buf0_sel_buf6
  wire :ibq4_ibq_buf0_sel_buf7
  wire :ibq4_ibq_buf0_sel_hold_pick
  wire :ibq4_ibq_buf0_sel_hold_pick_
  wire :ibq4_ibq_buf0_sel_buf1to7_pick
  wire :ibq4_ibq_buf0_sel_buf1to7_pick_
  wire :ibq4_ibq_buf1_sel_inst0
  wire :ibq4_ibq_buf1_sel_inst1
  wire :ibq4_ibq_buf1_sel_inst2
  wire :ibq4_ibq_buf1_sel_inst3
  wire :ibq4_ibq_buf1_sel_hold
  wire :ibq4_ibq_buf2_sel_inst0
  wire :ibq4_ibq_buf2_sel_inst1
  wire :ibq4_ibq_buf2_sel_inst2
  wire :ibq4_ibq_buf2_sel_inst3
  wire :ibq4_ibq_buf2_sel_hold
  wire :ibq4_ibq_buf3_sel_inst0
  wire :ibq4_ibq_buf3_sel_inst1
  wire :ibq4_ibq_buf3_sel_inst2
  wire :ibq4_ibq_buf3_sel_inst3
  wire :ibq4_ibq_buf3_sel_hold
  wire :ibq4_ibq_buf4_sel_inst0
  wire :ibq4_ibq_buf4_sel_inst1
  wire :ibq4_ibq_buf4_sel_inst2
  wire :ibq4_ibq_buf4_sel_inst3
  wire :ibq4_ibq_buf4_sel_hold
  wire :ibq4_ibq_buf5_sel_inst0
  wire :ibq4_ibq_buf5_sel_inst1
  wire :ibq4_ibq_buf5_sel_inst2
  wire :ibq4_ibq_buf5_sel_inst3
  wire :ibq4_ibq_buf5_sel_hold
  wire :ibq4_ibq_buf6_sel_inst0
  wire :ibq4_ibq_buf6_sel_inst1
  wire :ibq4_ibq_buf6_sel_inst2
  wire :ibq4_ibq_buf6_sel_inst3
  wire :ibq4_ibq_buf6_sel_hold
  wire :ibq4_ibq_buf7_sel_inst0
  wire :ibq4_ibq_buf7_sel_inst1
  wire :ibq4_ibq_buf7_sel_inst2
  wire :ibq4_ibq_buf7_sel_inst3
  wire :ibq4_ibq_buf7_sel_hold
  wire :ibq5_pku_flush_buffer0
  wire :ibq5_pku_flush_upper_buffer
  wire :ibq5_ftu_fetch_thr_c
  wire :ibq5_pku_pick_p
  wire :ibq5_ftu_buffer_wr_en_f
  wire :ibq5_ftu_redirect_bf
  wire :ibq5_ifu_buf0_valid_p
  wire :ibq5_ifu_upper_buffer_valid_p
  wire :ibq5_ibu_empty
  wire :ibq5_ibu_room_4ormore
  wire :ibq5_ibq_buff_clken
  wire :ibq5_ibq_ctl_clken
  wire :ibq5_ibq_buf0_sel_inst0_pick
  wire :ibq5_ibq_buf0_sel_inst0_pick_
  wire :ibq5_ibq_buf0_sel_inst1_pick
  wire :ibq5_ibq_buf0_sel_inst1_pick_
  wire :ibq5_ibq_buf0_sel_inst2_pick
  wire :ibq5_ibq_buf0_sel_inst2_pick_
  wire :ibq5_ibq_buf0_sel_inst3_pick
  wire :ibq5_ibq_buf0_sel_inst3_pick_
  wire :ibq5_ibq_buf0_sel_buf1
  wire :ibq5_ibq_buf0_sel_buf2
  wire :ibq5_ibq_buf0_sel_buf3
  wire :ibq5_ibq_buf0_sel_buf4
  wire :ibq5_ibq_buf0_sel_buf5
  wire :ibq5_ibq_buf0_sel_buf6
  wire :ibq5_ibq_buf0_sel_buf7
  wire :ibq5_ibq_buf0_sel_hold_pick
  wire :ibq5_ibq_buf0_sel_hold_pick_
  wire :ibq5_ibq_buf0_sel_buf1to7_pick
  wire :ibq5_ibq_buf0_sel_buf1to7_pick_
  wire :ibq5_ibq_buf1_sel_inst0
  wire :ibq5_ibq_buf1_sel_inst1
  wire :ibq5_ibq_buf1_sel_inst2
  wire :ibq5_ibq_buf1_sel_inst3
  wire :ibq5_ibq_buf1_sel_hold
  wire :ibq5_ibq_buf2_sel_inst0
  wire :ibq5_ibq_buf2_sel_inst1
  wire :ibq5_ibq_buf2_sel_inst2
  wire :ibq5_ibq_buf2_sel_inst3
  wire :ibq5_ibq_buf2_sel_hold
  wire :ibq5_ibq_buf3_sel_inst0
  wire :ibq5_ibq_buf3_sel_inst1
  wire :ibq5_ibq_buf3_sel_inst2
  wire :ibq5_ibq_buf3_sel_inst3
  wire :ibq5_ibq_buf3_sel_hold
  wire :ibq5_ibq_buf4_sel_inst0
  wire :ibq5_ibq_buf4_sel_inst1
  wire :ibq5_ibq_buf4_sel_inst2
  wire :ibq5_ibq_buf4_sel_inst3
  wire :ibq5_ibq_buf4_sel_hold
  wire :ibq5_ibq_buf5_sel_inst0
  wire :ibq5_ibq_buf5_sel_inst1
  wire :ibq5_ibq_buf5_sel_inst2
  wire :ibq5_ibq_buf5_sel_inst3
  wire :ibq5_ibq_buf5_sel_hold
  wire :ibq5_ibq_buf6_sel_inst0
  wire :ibq5_ibq_buf6_sel_inst1
  wire :ibq5_ibq_buf6_sel_inst2
  wire :ibq5_ibq_buf6_sel_inst3
  wire :ibq5_ibq_buf6_sel_hold
  wire :ibq5_ibq_buf7_sel_inst0
  wire :ibq5_ibq_buf7_sel_inst1
  wire :ibq5_ibq_buf7_sel_inst2
  wire :ibq5_ibq_buf7_sel_inst3
  wire :ibq5_ibq_buf7_sel_hold
  wire :ibq6_pku_flush_buffer0
  wire :ibq6_pku_flush_upper_buffer
  wire :ibq6_ftu_fetch_thr_c
  wire :ibq6_pku_pick_p
  wire :ibq6_ftu_buffer_wr_en_f
  wire :ibq6_ftu_redirect_bf
  wire :ibq6_ifu_buf0_valid_p
  wire :ibq6_ifu_upper_buffer_valid_p
  wire :ibq6_ibu_empty
  wire :ibq6_ibu_room_4ormore
  wire :ibq6_ibq_buff_clken
  wire :ibq6_ibq_ctl_clken
  wire :ibq6_ibq_buf0_sel_inst0_pick
  wire :ibq6_ibq_buf0_sel_inst0_pick_
  wire :ibq6_ibq_buf0_sel_inst1_pick
  wire :ibq6_ibq_buf0_sel_inst1_pick_
  wire :ibq6_ibq_buf0_sel_inst2_pick
  wire :ibq6_ibq_buf0_sel_inst2_pick_
  wire :ibq6_ibq_buf0_sel_inst3_pick
  wire :ibq6_ibq_buf0_sel_inst3_pick_
  wire :ibq6_ibq_buf0_sel_buf1
  wire :ibq6_ibq_buf0_sel_buf2
  wire :ibq6_ibq_buf0_sel_buf3
  wire :ibq6_ibq_buf0_sel_buf4
  wire :ibq6_ibq_buf0_sel_buf5
  wire :ibq6_ibq_buf0_sel_buf6
  wire :ibq6_ibq_buf0_sel_buf7
  wire :ibq6_ibq_buf0_sel_hold_pick
  wire :ibq6_ibq_buf0_sel_hold_pick_
  wire :ibq6_ibq_buf0_sel_buf1to7_pick
  wire :ibq6_ibq_buf0_sel_buf1to7_pick_
  wire :ibq6_ibq_buf1_sel_inst0
  wire :ibq6_ibq_buf1_sel_inst1
  wire :ibq6_ibq_buf1_sel_inst2
  wire :ibq6_ibq_buf1_sel_inst3
  wire :ibq6_ibq_buf1_sel_hold
  wire :ibq6_ibq_buf2_sel_inst0
  wire :ibq6_ibq_buf2_sel_inst1
  wire :ibq6_ibq_buf2_sel_inst2
  wire :ibq6_ibq_buf2_sel_inst3
  wire :ibq6_ibq_buf2_sel_hold
  wire :ibq6_ibq_buf3_sel_inst0
  wire :ibq6_ibq_buf3_sel_inst1
  wire :ibq6_ibq_buf3_sel_inst2
  wire :ibq6_ibq_buf3_sel_inst3
  wire :ibq6_ibq_buf3_sel_hold
  wire :ibq6_ibq_buf4_sel_inst0
  wire :ibq6_ibq_buf4_sel_inst1
  wire :ibq6_ibq_buf4_sel_inst2
  wire :ibq6_ibq_buf4_sel_inst3
  wire :ibq6_ibq_buf4_sel_hold
  wire :ibq6_ibq_buf5_sel_inst0
  wire :ibq6_ibq_buf5_sel_inst1
  wire :ibq6_ibq_buf5_sel_inst2
  wire :ibq6_ibq_buf5_sel_inst3
  wire :ibq6_ibq_buf5_sel_hold
  wire :ibq6_ibq_buf6_sel_inst0
  wire :ibq6_ibq_buf6_sel_inst1
  wire :ibq6_ibq_buf6_sel_inst2
  wire :ibq6_ibq_buf6_sel_inst3
  wire :ibq6_ibq_buf6_sel_hold
  wire :ibq6_ibq_buf7_sel_inst0
  wire :ibq6_ibq_buf7_sel_inst1
  wire :ibq6_ibq_buf7_sel_inst2
  wire :ibq6_ibq_buf7_sel_inst3
  wire :ibq6_ibq_buf7_sel_hold
  wire :ibq7_pku_flush_buffer0
  wire :ibq7_pku_flush_upper_buffer
  wire :ibq7_ftu_fetch_thr_c
  wire :ibq7_pku_pick_p
  wire :ibq7_ftu_buffer_wr_en_f
  wire :ibq7_ftu_redirect_bf
  wire :ibq7_ifu_buf0_valid_p
  wire :ibq7_ifu_upper_buffer_valid_p
  wire :ibq7_ibu_empty
  wire :ibq7_ibu_room_4ormore
  wire :ibq7_ibq_buff_clken
  wire :ibq7_ibq_ctl_clken
  wire :ibq7_ibq_buf0_sel_inst0_pick
  wire :ibq7_ibq_buf0_sel_inst0_pick_
  wire :ibq7_ibq_buf0_sel_inst1_pick
  wire :ibq7_ibq_buf0_sel_inst1_pick_
  wire :ibq7_ibq_buf0_sel_inst2_pick
  wire :ibq7_ibq_buf0_sel_inst2_pick_
  wire :ibq7_ibq_buf0_sel_inst3_pick
  wire :ibq7_ibq_buf0_sel_inst3_pick_
  wire :ibq7_ibq_buf0_sel_buf1
  wire :ibq7_ibq_buf0_sel_buf2
  wire :ibq7_ibq_buf0_sel_buf3
  wire :ibq7_ibq_buf0_sel_buf4
  wire :ibq7_ibq_buf0_sel_buf5
  wire :ibq7_ibq_buf0_sel_buf6
  wire :ibq7_ibq_buf0_sel_buf7
  wire :ibq7_ibq_buf0_sel_hold_pick
  wire :ibq7_ibq_buf0_sel_hold_pick_
  wire :ibq7_ibq_buf0_sel_buf1to7_pick
  wire :ibq7_ibq_buf0_sel_buf1to7_pick_
  wire :ibq7_ibq_buf1_sel_inst0
  wire :ibq7_ibq_buf1_sel_inst1
  wire :ibq7_ibq_buf1_sel_inst2
  wire :ibq7_ibq_buf1_sel_inst3
  wire :ibq7_ibq_buf1_sel_hold
  wire :ibq7_ibq_buf2_sel_inst0
  wire :ibq7_ibq_buf2_sel_inst1
  wire :ibq7_ibq_buf2_sel_inst2
  wire :ibq7_ibq_buf2_sel_inst3
  wire :ibq7_ibq_buf2_sel_hold
  wire :ibq7_ibq_buf3_sel_inst0
  wire :ibq7_ibq_buf3_sel_inst1
  wire :ibq7_ibq_buf3_sel_inst2
  wire :ibq7_ibq_buf3_sel_inst3
  wire :ibq7_ibq_buf3_sel_hold
  wire :ibq7_ibq_buf4_sel_inst0
  wire :ibq7_ibq_buf4_sel_inst1
  wire :ibq7_ibq_buf4_sel_inst2
  wire :ibq7_ibq_buf4_sel_inst3
  wire :ibq7_ibq_buf4_sel_hold
  wire :ibq7_ibq_buf5_sel_inst0
  wire :ibq7_ibq_buf5_sel_inst1
  wire :ibq7_ibq_buf5_sel_inst2
  wire :ibq7_ibq_buf5_sel_inst3
  wire :ibq7_ibq_buf5_sel_hold
  wire :ibq7_ibq_buf6_sel_inst0
  wire :ibq7_ibq_buf6_sel_inst1
  wire :ibq7_ibq_buf6_sel_inst2
  wire :ibq7_ibq_buf6_sel_inst3
  wire :ibq7_ibq_buf6_sel_hold
  wire :ibq7_ibq_buf7_sel_inst0
  wire :ibq7_ibq_buf7_sel_inst1
  wire :ibq7_ibq_buf7_sel_inst2
  wire :ibq7_ibq_buf7_sel_inst3
  wire :ibq7_ibq_buf7_sel_hold

  instance :ibf0, IfuIbuIbfDp
  port :tcu_scan_en => [:ibf0, :tcu_scan_en]
  port :l2clk => [:ibf0, :l2clk]
  port :ibf0_scanin => [:ibf0, :scan_in]
  port :tcu_pce_ov => [:ibf0, :tcu_pce_ov]
  port :spc_aclk => [:ibf0, :spc_aclk]
  port :spc_bclk => [:ibf0, :spc_bclk]
  port :ibf0_pku_pick_p => [:ibf0, :pku_pick_p]
  port :ftu_instr_0_c_rep0 => [:ibf0, :ftu_instr_0_c]
  port :ftu_instr_1_c_rep0 => [:ibf0, :ftu_instr_1_c]
  port :ftu_instr_2_c_rep0 => [:ibf0, :ftu_instr_2_c]
  port :ftu_instr_3_c_rep0 => [:ibf0, :ftu_instr_3_c]
  port :ftu_instr_0_exceptions_c_rep0 => [:ibf0, :ftu_instr_0_exceptions_c]
  port :ftu_instr_1_exceptions_c_rep0 => [:ibf0, :ftu_instr_1_exceptions_c]
  port :ftu_instr_2_exceptions_c_rep0 => [:ibf0, :ftu_instr_2_exceptions_c]
  port :ftu_instr_3_exceptions_c_rep0 => [:ibf0, :ftu_instr_3_exceptions_c]
  port :ftu_ic_no_err_c => [:ibf0, :ftu_ic_no_err_c]
  port :ibf0_ibq_buff_clken => [:ibf0, :ibq_buff_clken]
  port :ibf0_ibq_ctl_clken => [:ibf0, :ibq_ctl_clken]
  port :ibf0_ibq_buf0_sel_inst0_pick => [:ibf0, :ibq_buf0_sel_inst0_pick]
  port :ibf0_ibq_buf0_sel_inst1_pick => [:ibf0, :ibq_buf0_sel_inst1_pick]
  port :ibf0_ibq_buf0_sel_inst2_pick => [:ibf0, :ibq_buf0_sel_inst2_pick]
  port :ibf0_ibq_buf0_sel_inst3_pick => [:ibf0, :ibq_buf0_sel_inst3_pick]
  port :ibf0_ibq_buf0_sel_inst0_pick_ => [:ibf0, :ibq_buf0_sel_inst0_pick_]
  port :ibf0_ibq_buf0_sel_inst1_pick_ => [:ibf0, :ibq_buf0_sel_inst1_pick_]
  port :ibf0_ibq_buf0_sel_inst2_pick_ => [:ibf0, :ibq_buf0_sel_inst2_pick_]
  port :ibf0_ibq_buf0_sel_inst3_pick_ => [:ibf0, :ibq_buf0_sel_inst3_pick_]
  port :ibf0_ibq_buf0_sel_buf1 => [:ibf0, :ibq_buf0_sel_buf1]
  port :ibf0_ibq_buf0_sel_buf2 => [:ibf0, :ibq_buf0_sel_buf2]
  port :ibf0_ibq_buf0_sel_buf3 => [:ibf0, :ibq_buf0_sel_buf3]
  port :ibf0_ibq_buf0_sel_buf4 => [:ibf0, :ibq_buf0_sel_buf4]
  port :ibf0_ibq_buf0_sel_buf5 => [:ibf0, :ibq_buf0_sel_buf5]
  port :ibf0_ibq_buf0_sel_buf6 => [:ibf0, :ibq_buf0_sel_buf6]
  port :ibf0_ibq_buf0_sel_buf7 => [:ibf0, :ibq_buf0_sel_buf7]
  port :ibf0_ibq_buf0_sel_hold_pick => [:ibf0, :ibq_buf0_sel_hold_pick]
  port :ibf0_ibq_buf0_sel_hold_pick_ => [:ibf0, :ibq_buf0_sel_hold_pick_]
  port :ibf0_ibq_buf0_sel_buf1to7_pick => [:ibf0, :ibq_buf0_sel_buf1to7_pick]
  port :ibf0_ibq_buf0_sel_buf1to7_pick_ => [:ibf0, :ibq_buf0_sel_buf1to7_pick_]
  port :ibf0_ibq_buf1_sel_inst0 => [:ibf0, :ibq_buf1_sel_inst0]
  port :ibf0_ibq_buf1_sel_inst1 => [:ibf0, :ibq_buf1_sel_inst1]
  port :ibf0_ibq_buf1_sel_inst2 => [:ibf0, :ibq_buf1_sel_inst2]
  port :ibf0_ibq_buf1_sel_inst3 => [:ibf0, :ibq_buf1_sel_inst3]
  port :ibf0_ibq_buf1_sel_hold => [:ibf0, :ibq_buf1_sel_hold]
  port :ibf0_ibq_buf2_sel_inst0 => [:ibf0, :ibq_buf2_sel_inst0]
  port :ibf0_ibq_buf2_sel_inst1 => [:ibf0, :ibq_buf2_sel_inst1]
  port :ibf0_ibq_buf2_sel_inst2 => [:ibf0, :ibq_buf2_sel_inst2]
  port :ibf0_ibq_buf2_sel_inst3 => [:ibf0, :ibq_buf2_sel_inst3]
  port :ibf0_ibq_buf2_sel_hold => [:ibf0, :ibq_buf2_sel_hold]
  port :ibf0_ibq_buf3_sel_inst0 => [:ibf0, :ibq_buf3_sel_inst0]
  port :ibf0_ibq_buf3_sel_inst1 => [:ibf0, :ibq_buf3_sel_inst1]
  port :ibf0_ibq_buf3_sel_inst2 => [:ibf0, :ibq_buf3_sel_inst2]
  port :ibf0_ibq_buf3_sel_inst3 => [:ibf0, :ibq_buf3_sel_inst3]
  port :ibf0_ibq_buf3_sel_hold => [:ibf0, :ibq_buf3_sel_hold]
  port :ibf0_ibq_buf4_sel_inst0 => [:ibf0, :ibq_buf4_sel_inst0]
  port :ibf0_ibq_buf4_sel_inst1 => [:ibf0, :ibq_buf4_sel_inst1]
  port :ibf0_ibq_buf4_sel_inst2 => [:ibf0, :ibq_buf4_sel_inst2]
  port :ibf0_ibq_buf4_sel_inst3 => [:ibf0, :ibq_buf4_sel_inst3]
  port :ibf0_ibq_buf4_sel_hold => [:ibf0, :ibq_buf4_sel_hold]
  port :ibf0_ibq_buf5_sel_inst0 => [:ibf0, :ibq_buf5_sel_inst0]
  port :ibf0_ibq_buf5_sel_inst1 => [:ibf0, :ibq_buf5_sel_inst1]
  port :ibf0_ibq_buf5_sel_inst2 => [:ibf0, :ibq_buf5_sel_inst2]
  port :ibf0_ibq_buf5_sel_inst3 => [:ibf0, :ibq_buf5_sel_inst3]
  port :ibf0_ibq_buf5_sel_hold => [:ibf0, :ibq_buf5_sel_hold]
  port :ibf0_ibq_buf6_sel_inst0 => [:ibf0, :ibq_buf6_sel_inst0]
  port :ibf0_ibq_buf6_sel_inst1 => [:ibf0, :ibq_buf6_sel_inst1]
  port :ibf0_ibq_buf6_sel_inst2 => [:ibf0, :ibq_buf6_sel_inst2]
  port :ibf0_ibq_buf6_sel_inst3 => [:ibf0, :ibq_buf6_sel_inst3]
  port :ibf0_ibq_buf6_sel_hold => [:ibf0, :ibq_buf6_sel_hold]
  port :ibf0_ibq_buf7_sel_inst0 => [:ibf0, :ibq_buf7_sel_inst0]
  port :ibf0_ibq_buf7_sel_inst1 => [:ibf0, :ibq_buf7_sel_inst1]
  port :ibf0_ibq_buf7_sel_inst2 => [:ibf0, :ibq_buf7_sel_inst2]
  port :ibf0_ibq_buf7_sel_inst3 => [:ibf0, :ibq_buf7_sel_inst3]
  port :ibf0_ibq_buf7_sel_hold => [:ibf0, :ibq_buf7_sel_hold]
  port [:ibf0, :ifu_buf0_inst] => :ibf0_ifu_buf0_inst
  port [:ibf0, :ifu_buf0_excp] => :ifu_buf0_excp0
  port [:ibf0, :scan_out] => :ibf0_scanout

  instance :ibf1, IfuIbuIbfDp
  port :tcu_scan_en => [:ibf1, :tcu_scan_en]
  port :l2clk => [:ibf1, :l2clk]
  port :ibf1_scanin => [:ibf1, :scan_in]
  port :tcu_pce_ov => [:ibf1, :tcu_pce_ov]
  port :spc_aclk => [:ibf1, :spc_aclk]
  port :spc_bclk => [:ibf1, :spc_bclk]
  port :ibf1_pku_pick_p => [:ibf1, :pku_pick_p]
  port :ftu_instr_0_c_rep0 => [:ibf1, :ftu_instr_0_c]
  port :ftu_instr_1_c_rep0 => [:ibf1, :ftu_instr_1_c]
  port :ftu_instr_2_c_rep0 => [:ibf1, :ftu_instr_2_c]
  port :ftu_instr_3_c_rep0 => [:ibf1, :ftu_instr_3_c]
  port :ftu_instr_0_exceptions_c_rep0 => [:ibf1, :ftu_instr_0_exceptions_c]
  port :ftu_instr_1_exceptions_c_rep0 => [:ibf1, :ftu_instr_1_exceptions_c]
  port :ftu_instr_2_exceptions_c_rep0 => [:ibf1, :ftu_instr_2_exceptions_c]
  port :ftu_instr_3_exceptions_c_rep0 => [:ibf1, :ftu_instr_3_exceptions_c]
  port :ftu_ic_no_err_c => [:ibf1, :ftu_ic_no_err_c]
  port :ibf1_ibq_buff_clken => [:ibf1, :ibq_buff_clken]
  port :ibf1_ibq_ctl_clken => [:ibf1, :ibq_ctl_clken]
  port :ibf1_ibq_buf0_sel_inst0_pick => [:ibf1, :ibq_buf0_sel_inst0_pick]
  port :ibf1_ibq_buf0_sel_inst1_pick => [:ibf1, :ibq_buf0_sel_inst1_pick]
  port :ibf1_ibq_buf0_sel_inst2_pick => [:ibf1, :ibq_buf0_sel_inst2_pick]
  port :ibf1_ibq_buf0_sel_inst3_pick => [:ibf1, :ibq_buf0_sel_inst3_pick]
  port :ibf1_ibq_buf0_sel_inst0_pick_ => [:ibf1, :ibq_buf0_sel_inst0_pick_]
  port :ibf1_ibq_buf0_sel_inst1_pick_ => [:ibf1, :ibq_buf0_sel_inst1_pick_]
  port :ibf1_ibq_buf0_sel_inst2_pick_ => [:ibf1, :ibq_buf0_sel_inst2_pick_]
  port :ibf1_ibq_buf0_sel_inst3_pick_ => [:ibf1, :ibq_buf0_sel_inst3_pick_]
  port :ibf1_ibq_buf0_sel_buf1 => [:ibf1, :ibq_buf0_sel_buf1]
  port :ibf1_ibq_buf0_sel_buf2 => [:ibf1, :ibq_buf0_sel_buf2]
  port :ibf1_ibq_buf0_sel_buf3 => [:ibf1, :ibq_buf0_sel_buf3]
  port :ibf1_ibq_buf0_sel_buf4 => [:ibf1, :ibq_buf0_sel_buf4]
  port :ibf1_ibq_buf0_sel_buf5 => [:ibf1, :ibq_buf0_sel_buf5]
  port :ibf1_ibq_buf0_sel_buf6 => [:ibf1, :ibq_buf0_sel_buf6]
  port :ibf1_ibq_buf0_sel_buf7 => [:ibf1, :ibq_buf0_sel_buf7]
  port :ibf1_ibq_buf0_sel_hold_pick => [:ibf1, :ibq_buf0_sel_hold_pick]
  port :ibf1_ibq_buf0_sel_hold_pick_ => [:ibf1, :ibq_buf0_sel_hold_pick_]
  port :ibf1_ibq_buf0_sel_buf1to7_pick => [:ibf1, :ibq_buf0_sel_buf1to7_pick]
  port :ibf1_ibq_buf0_sel_buf1to7_pick_ => [:ibf1, :ibq_buf0_sel_buf1to7_pick_]
  port :ibf1_ibq_buf1_sel_inst0 => [:ibf1, :ibq_buf1_sel_inst0]
  port :ibf1_ibq_buf1_sel_inst1 => [:ibf1, :ibq_buf1_sel_inst1]
  port :ibf1_ibq_buf1_sel_inst2 => [:ibf1, :ibq_buf1_sel_inst2]
  port :ibf1_ibq_buf1_sel_inst3 => [:ibf1, :ibq_buf1_sel_inst3]
  port :ibf1_ibq_buf1_sel_hold => [:ibf1, :ibq_buf1_sel_hold]
  port :ibf1_ibq_buf2_sel_inst0 => [:ibf1, :ibq_buf2_sel_inst0]
  port :ibf1_ibq_buf2_sel_inst1 => [:ibf1, :ibq_buf2_sel_inst1]
  port :ibf1_ibq_buf2_sel_inst2 => [:ibf1, :ibq_buf2_sel_inst2]
  port :ibf1_ibq_buf2_sel_inst3 => [:ibf1, :ibq_buf2_sel_inst3]
  port :ibf1_ibq_buf2_sel_hold => [:ibf1, :ibq_buf2_sel_hold]
  port :ibf1_ibq_buf3_sel_inst0 => [:ibf1, :ibq_buf3_sel_inst0]
  port :ibf1_ibq_buf3_sel_inst1 => [:ibf1, :ibq_buf3_sel_inst1]
  port :ibf1_ibq_buf3_sel_inst2 => [:ibf1, :ibq_buf3_sel_inst2]
  port :ibf1_ibq_buf3_sel_inst3 => [:ibf1, :ibq_buf3_sel_inst3]
  port :ibf1_ibq_buf3_sel_hold => [:ibf1, :ibq_buf3_sel_hold]
  port :ibf1_ibq_buf4_sel_inst0 => [:ibf1, :ibq_buf4_sel_inst0]
  port :ibf1_ibq_buf4_sel_inst1 => [:ibf1, :ibq_buf4_sel_inst1]
  port :ibf1_ibq_buf4_sel_inst2 => [:ibf1, :ibq_buf4_sel_inst2]
  port :ibf1_ibq_buf4_sel_inst3 => [:ibf1, :ibq_buf4_sel_inst3]
  port :ibf1_ibq_buf4_sel_hold => [:ibf1, :ibq_buf4_sel_hold]
  port :ibf1_ibq_buf5_sel_inst0 => [:ibf1, :ibq_buf5_sel_inst0]
  port :ibf1_ibq_buf5_sel_inst1 => [:ibf1, :ibq_buf5_sel_inst1]
  port :ibf1_ibq_buf5_sel_inst2 => [:ibf1, :ibq_buf5_sel_inst2]
  port :ibf1_ibq_buf5_sel_inst3 => [:ibf1, :ibq_buf5_sel_inst3]
  port :ibf1_ibq_buf5_sel_hold => [:ibf1, :ibq_buf5_sel_hold]
  port :ibf1_ibq_buf6_sel_inst0 => [:ibf1, :ibq_buf6_sel_inst0]
  port :ibf1_ibq_buf6_sel_inst1 => [:ibf1, :ibq_buf6_sel_inst1]
  port :ibf1_ibq_buf6_sel_inst2 => [:ibf1, :ibq_buf6_sel_inst2]
  port :ibf1_ibq_buf6_sel_inst3 => [:ibf1, :ibq_buf6_sel_inst3]
  port :ibf1_ibq_buf6_sel_hold => [:ibf1, :ibq_buf6_sel_hold]
  port :ibf1_ibq_buf7_sel_inst0 => [:ibf1, :ibq_buf7_sel_inst0]
  port :ibf1_ibq_buf7_sel_inst1 => [:ibf1, :ibq_buf7_sel_inst1]
  port :ibf1_ibq_buf7_sel_inst2 => [:ibf1, :ibq_buf7_sel_inst2]
  port :ibf1_ibq_buf7_sel_inst3 => [:ibf1, :ibq_buf7_sel_inst3]
  port :ibf1_ibq_buf7_sel_hold => [:ibf1, :ibq_buf7_sel_hold]
  port [:ibf1, :ifu_buf0_inst] => :ibf1_ifu_buf0_inst
  port [:ibf1, :ifu_buf0_excp] => :ifu_buf0_excp1
  port [:ibf1, :scan_out] => :ibf1_scanout

  instance :ibf2, IfuIbuIbfDp
  port :tcu_scan_en => [:ibf2, :tcu_scan_en]
  port :l2clk => [:ibf2, :l2clk]
  port :ibf2_scanin => [:ibf2, :scan_in]
  port :tcu_pce_ov => [:ibf2, :tcu_pce_ov]
  port :spc_aclk => [:ibf2, :spc_aclk]
  port :spc_bclk => [:ibf2, :spc_bclk]
  port :ibf2_pku_pick_p => [:ibf2, :pku_pick_p]
  port :ftu_instr_0_c_rep1 => [:ibf2, :ftu_instr_0_c]
  port :ftu_instr_1_c_rep1 => [:ibf2, :ftu_instr_1_c]
  port :ftu_instr_2_c_rep1 => [:ibf2, :ftu_instr_2_c]
  port :ftu_instr_3_c_rep1 => [:ibf2, :ftu_instr_3_c]
  port :ftu_instr_0_exceptions_c_rep1 => [:ibf2, :ftu_instr_0_exceptions_c]
  port :ftu_instr_1_exceptions_c_rep1 => [:ibf2, :ftu_instr_1_exceptions_c]
  port :ftu_instr_2_exceptions_c_rep1 => [:ibf2, :ftu_instr_2_exceptions_c]
  port :ftu_instr_3_exceptions_c_rep1 => [:ibf2, :ftu_instr_3_exceptions_c]
  port :ftu_ic_no_err_c => [:ibf2, :ftu_ic_no_err_c]
  port :ibf2_ibq_buff_clken => [:ibf2, :ibq_buff_clken]
  port :ibf2_ibq_ctl_clken => [:ibf2, :ibq_ctl_clken]
  port :ibf2_ibq_buf0_sel_inst0_pick => [:ibf2, :ibq_buf0_sel_inst0_pick]
  port :ibf2_ibq_buf0_sel_inst1_pick => [:ibf2, :ibq_buf0_sel_inst1_pick]
  port :ibf2_ibq_buf0_sel_inst2_pick => [:ibf2, :ibq_buf0_sel_inst2_pick]
  port :ibf2_ibq_buf0_sel_inst3_pick => [:ibf2, :ibq_buf0_sel_inst3_pick]
  port :ibf2_ibq_buf0_sel_inst0_pick_ => [:ibf2, :ibq_buf0_sel_inst0_pick_]
  port :ibf2_ibq_buf0_sel_inst1_pick_ => [:ibf2, :ibq_buf0_sel_inst1_pick_]
  port :ibf2_ibq_buf0_sel_inst2_pick_ => [:ibf2, :ibq_buf0_sel_inst2_pick_]
  port :ibf2_ibq_buf0_sel_inst3_pick_ => [:ibf2, :ibq_buf0_sel_inst3_pick_]
  port :ibf2_ibq_buf0_sel_buf1 => [:ibf2, :ibq_buf0_sel_buf1]
  port :ibf2_ibq_buf0_sel_buf2 => [:ibf2, :ibq_buf0_sel_buf2]
  port :ibf2_ibq_buf0_sel_buf3 => [:ibf2, :ibq_buf0_sel_buf3]
  port :ibf2_ibq_buf0_sel_buf4 => [:ibf2, :ibq_buf0_sel_buf4]
  port :ibf2_ibq_buf0_sel_buf5 => [:ibf2, :ibq_buf0_sel_buf5]
  port :ibf2_ibq_buf0_sel_buf6 => [:ibf2, :ibq_buf0_sel_buf6]
  port :ibf2_ibq_buf0_sel_buf7 => [:ibf2, :ibq_buf0_sel_buf7]
  port :ibf2_ibq_buf0_sel_hold_pick => [:ibf2, :ibq_buf0_sel_hold_pick]
  port :ibf2_ibq_buf0_sel_hold_pick_ => [:ibf2, :ibq_buf0_sel_hold_pick_]
  port :ibf2_ibq_buf0_sel_buf1to7_pick => [:ibf2, :ibq_buf0_sel_buf1to7_pick]
  port :ibf2_ibq_buf0_sel_buf1to7_pick_ => [:ibf2, :ibq_buf0_sel_buf1to7_pick_]
  port :ibf2_ibq_buf1_sel_inst0 => [:ibf2, :ibq_buf1_sel_inst0]
  port :ibf2_ibq_buf1_sel_inst1 => [:ibf2, :ibq_buf1_sel_inst1]
  port :ibf2_ibq_buf1_sel_inst2 => [:ibf2, :ibq_buf1_sel_inst2]
  port :ibf2_ibq_buf1_sel_inst3 => [:ibf2, :ibq_buf1_sel_inst3]
  port :ibf2_ibq_buf1_sel_hold => [:ibf2, :ibq_buf1_sel_hold]
  port :ibf2_ibq_buf2_sel_inst0 => [:ibf2, :ibq_buf2_sel_inst0]
  port :ibf2_ibq_buf2_sel_inst1 => [:ibf2, :ibq_buf2_sel_inst1]
  port :ibf2_ibq_buf2_sel_inst2 => [:ibf2, :ibq_buf2_sel_inst2]
  port :ibf2_ibq_buf2_sel_inst3 => [:ibf2, :ibq_buf2_sel_inst3]
  port :ibf2_ibq_buf2_sel_hold => [:ibf2, :ibq_buf2_sel_hold]
  port :ibf2_ibq_buf3_sel_inst0 => [:ibf2, :ibq_buf3_sel_inst0]
  port :ibf2_ibq_buf3_sel_inst1 => [:ibf2, :ibq_buf3_sel_inst1]
  port :ibf2_ibq_buf3_sel_inst2 => [:ibf2, :ibq_buf3_sel_inst2]
  port :ibf2_ibq_buf3_sel_inst3 => [:ibf2, :ibq_buf3_sel_inst3]
  port :ibf2_ibq_buf3_sel_hold => [:ibf2, :ibq_buf3_sel_hold]
  port :ibf2_ibq_buf4_sel_inst0 => [:ibf2, :ibq_buf4_sel_inst0]
  port :ibf2_ibq_buf4_sel_inst1 => [:ibf2, :ibq_buf4_sel_inst1]
  port :ibf2_ibq_buf4_sel_inst2 => [:ibf2, :ibq_buf4_sel_inst2]
  port :ibf2_ibq_buf4_sel_inst3 => [:ibf2, :ibq_buf4_sel_inst3]
  port :ibf2_ibq_buf4_sel_hold => [:ibf2, :ibq_buf4_sel_hold]
  port :ibf2_ibq_buf5_sel_inst0 => [:ibf2, :ibq_buf5_sel_inst0]
  port :ibf2_ibq_buf5_sel_inst1 => [:ibf2, :ibq_buf5_sel_inst1]
  port :ibf2_ibq_buf5_sel_inst2 => [:ibf2, :ibq_buf5_sel_inst2]
  port :ibf2_ibq_buf5_sel_inst3 => [:ibf2, :ibq_buf5_sel_inst3]
  port :ibf2_ibq_buf5_sel_hold => [:ibf2, :ibq_buf5_sel_hold]
  port :ibf2_ibq_buf6_sel_inst0 => [:ibf2, :ibq_buf6_sel_inst0]
  port :ibf2_ibq_buf6_sel_inst1 => [:ibf2, :ibq_buf6_sel_inst1]
  port :ibf2_ibq_buf6_sel_inst2 => [:ibf2, :ibq_buf6_sel_inst2]
  port :ibf2_ibq_buf6_sel_inst3 => [:ibf2, :ibq_buf6_sel_inst3]
  port :ibf2_ibq_buf6_sel_hold => [:ibf2, :ibq_buf6_sel_hold]
  port :ibf2_ibq_buf7_sel_inst0 => [:ibf2, :ibq_buf7_sel_inst0]
  port :ibf2_ibq_buf7_sel_inst1 => [:ibf2, :ibq_buf7_sel_inst1]
  port :ibf2_ibq_buf7_sel_inst2 => [:ibf2, :ibq_buf7_sel_inst2]
  port :ibf2_ibq_buf7_sel_inst3 => [:ibf2, :ibq_buf7_sel_inst3]
  port :ibf2_ibq_buf7_sel_hold => [:ibf2, :ibq_buf7_sel_hold]
  port [:ibf2, :ifu_buf0_inst] => :ibf2_ifu_buf0_inst
  port [:ibf2, :ifu_buf0_excp] => :ifu_buf0_excp2
  port [:ibf2, :scan_out] => :ibf2_scanout

  instance :ibf3, IfuIbuIbfDp
  port :tcu_scan_en => [:ibf3, :tcu_scan_en]
  port :l2clk => [:ibf3, :l2clk]
  port :ibf3_scanin => [:ibf3, :scan_in]
  port :tcu_pce_ov => [:ibf3, :tcu_pce_ov]
  port :spc_aclk => [:ibf3, :spc_aclk]
  port :spc_bclk => [:ibf3, :spc_bclk]
  port :ibf3_pku_pick_p => [:ibf3, :pku_pick_p]
  port :ftu_instr_0_c_rep1 => [:ibf3, :ftu_instr_0_c]
  port :ftu_instr_1_c_rep1 => [:ibf3, :ftu_instr_1_c]
  port :ftu_instr_2_c_rep1 => [:ibf3, :ftu_instr_2_c]
  port :ftu_instr_3_c_rep1 => [:ibf3, :ftu_instr_3_c]
  port :ftu_instr_0_exceptions_c_rep1 => [:ibf3, :ftu_instr_0_exceptions_c]
  port :ftu_instr_1_exceptions_c_rep1 => [:ibf3, :ftu_instr_1_exceptions_c]
  port :ftu_instr_2_exceptions_c_rep1 => [:ibf3, :ftu_instr_2_exceptions_c]
  port :ftu_instr_3_exceptions_c_rep1 => [:ibf3, :ftu_instr_3_exceptions_c]
  port :ftu_ic_no_err_c => [:ibf3, :ftu_ic_no_err_c]
  port :ibf3_ibq_buff_clken => [:ibf3, :ibq_buff_clken]
  port :ibf3_ibq_ctl_clken => [:ibf3, :ibq_ctl_clken]
  port :ibf3_ibq_buf0_sel_inst0_pick => [:ibf3, :ibq_buf0_sel_inst0_pick]
  port :ibf3_ibq_buf0_sel_inst1_pick => [:ibf3, :ibq_buf0_sel_inst1_pick]
  port :ibf3_ibq_buf0_sel_inst2_pick => [:ibf3, :ibq_buf0_sel_inst2_pick]
  port :ibf3_ibq_buf0_sel_inst3_pick => [:ibf3, :ibq_buf0_sel_inst3_pick]
  port :ibf3_ibq_buf0_sel_inst0_pick_ => [:ibf3, :ibq_buf0_sel_inst0_pick_]
  port :ibf3_ibq_buf0_sel_inst1_pick_ => [:ibf3, :ibq_buf0_sel_inst1_pick_]
  port :ibf3_ibq_buf0_sel_inst2_pick_ => [:ibf3, :ibq_buf0_sel_inst2_pick_]
  port :ibf3_ibq_buf0_sel_inst3_pick_ => [:ibf3, :ibq_buf0_sel_inst3_pick_]
  port :ibf3_ibq_buf0_sel_buf1 => [:ibf3, :ibq_buf0_sel_buf1]
  port :ibf3_ibq_buf0_sel_buf2 => [:ibf3, :ibq_buf0_sel_buf2]
  port :ibf3_ibq_buf0_sel_buf3 => [:ibf3, :ibq_buf0_sel_buf3]
  port :ibf3_ibq_buf0_sel_buf4 => [:ibf3, :ibq_buf0_sel_buf4]
  port :ibf3_ibq_buf0_sel_buf5 => [:ibf3, :ibq_buf0_sel_buf5]
  port :ibf3_ibq_buf0_sel_buf6 => [:ibf3, :ibq_buf0_sel_buf6]
  port :ibf3_ibq_buf0_sel_buf7 => [:ibf3, :ibq_buf0_sel_buf7]
  port :ibf3_ibq_buf0_sel_hold_pick => [:ibf3, :ibq_buf0_sel_hold_pick]
  port :ibf3_ibq_buf0_sel_hold_pick_ => [:ibf3, :ibq_buf0_sel_hold_pick_]
  port :ibf3_ibq_buf0_sel_buf1to7_pick => [:ibf3, :ibq_buf0_sel_buf1to7_pick]
  port :ibf3_ibq_buf0_sel_buf1to7_pick_ => [:ibf3, :ibq_buf0_sel_buf1to7_pick_]
  port :ibf3_ibq_buf1_sel_inst0 => [:ibf3, :ibq_buf1_sel_inst0]
  port :ibf3_ibq_buf1_sel_inst1 => [:ibf3, :ibq_buf1_sel_inst1]
  port :ibf3_ibq_buf1_sel_inst2 => [:ibf3, :ibq_buf1_sel_inst2]
  port :ibf3_ibq_buf1_sel_inst3 => [:ibf3, :ibq_buf1_sel_inst3]
  port :ibf3_ibq_buf1_sel_hold => [:ibf3, :ibq_buf1_sel_hold]
  port :ibf3_ibq_buf2_sel_inst0 => [:ibf3, :ibq_buf2_sel_inst0]
  port :ibf3_ibq_buf2_sel_inst1 => [:ibf3, :ibq_buf2_sel_inst1]
  port :ibf3_ibq_buf2_sel_inst2 => [:ibf3, :ibq_buf2_sel_inst2]
  port :ibf3_ibq_buf2_sel_inst3 => [:ibf3, :ibq_buf2_sel_inst3]
  port :ibf3_ibq_buf2_sel_hold => [:ibf3, :ibq_buf2_sel_hold]
  port :ibf3_ibq_buf3_sel_inst0 => [:ibf3, :ibq_buf3_sel_inst0]
  port :ibf3_ibq_buf3_sel_inst1 => [:ibf3, :ibq_buf3_sel_inst1]
  port :ibf3_ibq_buf3_sel_inst2 => [:ibf3, :ibq_buf3_sel_inst2]
  port :ibf3_ibq_buf3_sel_inst3 => [:ibf3, :ibq_buf3_sel_inst3]
  port :ibf3_ibq_buf3_sel_hold => [:ibf3, :ibq_buf3_sel_hold]
  port :ibf3_ibq_buf4_sel_inst0 => [:ibf3, :ibq_buf4_sel_inst0]
  port :ibf3_ibq_buf4_sel_inst1 => [:ibf3, :ibq_buf4_sel_inst1]
  port :ibf3_ibq_buf4_sel_inst2 => [:ibf3, :ibq_buf4_sel_inst2]
  port :ibf3_ibq_buf4_sel_inst3 => [:ibf3, :ibq_buf4_sel_inst3]
  port :ibf3_ibq_buf4_sel_hold => [:ibf3, :ibq_buf4_sel_hold]
  port :ibf3_ibq_buf5_sel_inst0 => [:ibf3, :ibq_buf5_sel_inst0]
  port :ibf3_ibq_buf5_sel_inst1 => [:ibf3, :ibq_buf5_sel_inst1]
  port :ibf3_ibq_buf5_sel_inst2 => [:ibf3, :ibq_buf5_sel_inst2]
  port :ibf3_ibq_buf5_sel_inst3 => [:ibf3, :ibq_buf5_sel_inst3]
  port :ibf3_ibq_buf5_sel_hold => [:ibf3, :ibq_buf5_sel_hold]
  port :ibf3_ibq_buf6_sel_inst0 => [:ibf3, :ibq_buf6_sel_inst0]
  port :ibf3_ibq_buf6_sel_inst1 => [:ibf3, :ibq_buf6_sel_inst1]
  port :ibf3_ibq_buf6_sel_inst2 => [:ibf3, :ibq_buf6_sel_inst2]
  port :ibf3_ibq_buf6_sel_inst3 => [:ibf3, :ibq_buf6_sel_inst3]
  port :ibf3_ibq_buf6_sel_hold => [:ibf3, :ibq_buf6_sel_hold]
  port :ibf3_ibq_buf7_sel_inst0 => [:ibf3, :ibq_buf7_sel_inst0]
  port :ibf3_ibq_buf7_sel_inst1 => [:ibf3, :ibq_buf7_sel_inst1]
  port :ibf3_ibq_buf7_sel_inst2 => [:ibf3, :ibq_buf7_sel_inst2]
  port :ibf3_ibq_buf7_sel_inst3 => [:ibf3, :ibq_buf7_sel_inst3]
  port :ibf3_ibq_buf7_sel_hold => [:ibf3, :ibq_buf7_sel_hold]
  port [:ibf3, :ifu_buf0_inst] => :ibf3_ifu_buf0_inst
  port [:ibf3, :ifu_buf0_excp] => :ifu_buf0_excp3
  port [:ibf3, :scan_out] => :ibf3_scanout

  instance :ibf4, IfuIbuIbfDp
  port :tcu_scan_en => [:ibf4, :tcu_scan_en]
  port :l2clk => [:ibf4, :l2clk]
  port :ibf4_scanin => [:ibf4, :scan_in]
  port :tcu_pce_ov => [:ibf4, :tcu_pce_ov]
  port :spc_aclk => [:ibf4, :spc_aclk]
  port :spc_bclk => [:ibf4, :spc_bclk]
  port :ibf4_pku_pick_p => [:ibf4, :pku_pick_p]
  port :ftu_instr_0_c_rep2 => [:ibf4, :ftu_instr_0_c]
  port :ftu_instr_1_c_rep2 => [:ibf4, :ftu_instr_1_c]
  port :ftu_instr_2_c_rep2 => [:ibf4, :ftu_instr_2_c]
  port :ftu_instr_3_c_rep2 => [:ibf4, :ftu_instr_3_c]
  port :ftu_instr_0_exceptions_c_rep2 => [:ibf4, :ftu_instr_0_exceptions_c]
  port :ftu_instr_1_exceptions_c_rep2 => [:ibf4, :ftu_instr_1_exceptions_c]
  port :ftu_instr_2_exceptions_c_rep2 => [:ibf4, :ftu_instr_2_exceptions_c]
  port :ftu_instr_3_exceptions_c_rep2 => [:ibf4, :ftu_instr_3_exceptions_c]
  port :ftu_ic_no_err_c => [:ibf4, :ftu_ic_no_err_c]
  port :ibf4_ibq_buff_clken => [:ibf4, :ibq_buff_clken]
  port :ibf4_ibq_ctl_clken => [:ibf4, :ibq_ctl_clken]
  port :ibf4_ibq_buf0_sel_inst0_pick => [:ibf4, :ibq_buf0_sel_inst0_pick]
  port :ibf4_ibq_buf0_sel_inst1_pick => [:ibf4, :ibq_buf0_sel_inst1_pick]
  port :ibf4_ibq_buf0_sel_inst2_pick => [:ibf4, :ibq_buf0_sel_inst2_pick]
  port :ibf4_ibq_buf0_sel_inst3_pick => [:ibf4, :ibq_buf0_sel_inst3_pick]
  port :ibf4_ibq_buf0_sel_inst0_pick_ => [:ibf4, :ibq_buf0_sel_inst0_pick_]
  port :ibf4_ibq_buf0_sel_inst1_pick_ => [:ibf4, :ibq_buf0_sel_inst1_pick_]
  port :ibf4_ibq_buf0_sel_inst2_pick_ => [:ibf4, :ibq_buf0_sel_inst2_pick_]
  port :ibf4_ibq_buf0_sel_inst3_pick_ => [:ibf4, :ibq_buf0_sel_inst3_pick_]
  port :ibf4_ibq_buf0_sel_buf1 => [:ibf4, :ibq_buf0_sel_buf1]
  port :ibf4_ibq_buf0_sel_buf2 => [:ibf4, :ibq_buf0_sel_buf2]
  port :ibf4_ibq_buf0_sel_buf3 => [:ibf4, :ibq_buf0_sel_buf3]
  port :ibf4_ibq_buf0_sel_buf4 => [:ibf4, :ibq_buf0_sel_buf4]
  port :ibf4_ibq_buf0_sel_buf5 => [:ibf4, :ibq_buf0_sel_buf5]
  port :ibf4_ibq_buf0_sel_buf6 => [:ibf4, :ibq_buf0_sel_buf6]
  port :ibf4_ibq_buf0_sel_buf7 => [:ibf4, :ibq_buf0_sel_buf7]
  port :ibf4_ibq_buf0_sel_hold_pick => [:ibf4, :ibq_buf0_sel_hold_pick]
  port :ibf4_ibq_buf0_sel_hold_pick_ => [:ibf4, :ibq_buf0_sel_hold_pick_]
  port :ibf4_ibq_buf0_sel_buf1to7_pick => [:ibf4, :ibq_buf0_sel_buf1to7_pick]
  port :ibf4_ibq_buf0_sel_buf1to7_pick_ => [:ibf4, :ibq_buf0_sel_buf1to7_pick_]
  port :ibf4_ibq_buf1_sel_inst0 => [:ibf4, :ibq_buf1_sel_inst0]
  port :ibf4_ibq_buf1_sel_inst1 => [:ibf4, :ibq_buf1_sel_inst1]
  port :ibf4_ibq_buf1_sel_inst2 => [:ibf4, :ibq_buf1_sel_inst2]
  port :ibf4_ibq_buf1_sel_inst3 => [:ibf4, :ibq_buf1_sel_inst3]
  port :ibf4_ibq_buf1_sel_hold => [:ibf4, :ibq_buf1_sel_hold]
  port :ibf4_ibq_buf2_sel_inst0 => [:ibf4, :ibq_buf2_sel_inst0]
  port :ibf4_ibq_buf2_sel_inst1 => [:ibf4, :ibq_buf2_sel_inst1]
  port :ibf4_ibq_buf2_sel_inst2 => [:ibf4, :ibq_buf2_sel_inst2]
  port :ibf4_ibq_buf2_sel_inst3 => [:ibf4, :ibq_buf2_sel_inst3]
  port :ibf4_ibq_buf2_sel_hold => [:ibf4, :ibq_buf2_sel_hold]
  port :ibf4_ibq_buf3_sel_inst0 => [:ibf4, :ibq_buf3_sel_inst0]
  port :ibf4_ibq_buf3_sel_inst1 => [:ibf4, :ibq_buf3_sel_inst1]
  port :ibf4_ibq_buf3_sel_inst2 => [:ibf4, :ibq_buf3_sel_inst2]
  port :ibf4_ibq_buf3_sel_inst3 => [:ibf4, :ibq_buf3_sel_inst3]
  port :ibf4_ibq_buf3_sel_hold => [:ibf4, :ibq_buf3_sel_hold]
  port :ibf4_ibq_buf4_sel_inst0 => [:ibf4, :ibq_buf4_sel_inst0]
  port :ibf4_ibq_buf4_sel_inst1 => [:ibf4, :ibq_buf4_sel_inst1]
  port :ibf4_ibq_buf4_sel_inst2 => [:ibf4, :ibq_buf4_sel_inst2]
  port :ibf4_ibq_buf4_sel_inst3 => [:ibf4, :ibq_buf4_sel_inst3]
  port :ibf4_ibq_buf4_sel_hold => [:ibf4, :ibq_buf4_sel_hold]
  port :ibf4_ibq_buf5_sel_inst0 => [:ibf4, :ibq_buf5_sel_inst0]
  port :ibf4_ibq_buf5_sel_inst1 => [:ibf4, :ibq_buf5_sel_inst1]
  port :ibf4_ibq_buf5_sel_inst2 => [:ibf4, :ibq_buf5_sel_inst2]
  port :ibf4_ibq_buf5_sel_inst3 => [:ibf4, :ibq_buf5_sel_inst3]
  port :ibf4_ibq_buf5_sel_hold => [:ibf4, :ibq_buf5_sel_hold]
  port :ibf4_ibq_buf6_sel_inst0 => [:ibf4, :ibq_buf6_sel_inst0]
  port :ibf4_ibq_buf6_sel_inst1 => [:ibf4, :ibq_buf6_sel_inst1]
  port :ibf4_ibq_buf6_sel_inst2 => [:ibf4, :ibq_buf6_sel_inst2]
  port :ibf4_ibq_buf6_sel_inst3 => [:ibf4, :ibq_buf6_sel_inst3]
  port :ibf4_ibq_buf6_sel_hold => [:ibf4, :ibq_buf6_sel_hold]
  port :ibf4_ibq_buf7_sel_inst0 => [:ibf4, :ibq_buf7_sel_inst0]
  port :ibf4_ibq_buf7_sel_inst1 => [:ibf4, :ibq_buf7_sel_inst1]
  port :ibf4_ibq_buf7_sel_inst2 => [:ibf4, :ibq_buf7_sel_inst2]
  port :ibf4_ibq_buf7_sel_inst3 => [:ibf4, :ibq_buf7_sel_inst3]
  port :ibf4_ibq_buf7_sel_hold => [:ibf4, :ibq_buf7_sel_hold]
  port [:ibf4, :ifu_buf0_inst] => :ibf4_ifu_buf0_inst
  port [:ibf4, :ifu_buf0_excp] => :ifu_buf0_excp4
  port [:ibf4, :scan_out] => :ibf4_scanout

  instance :ibf5, IfuIbuIbfDp
  port :tcu_scan_en => [:ibf5, :tcu_scan_en]
  port :l2clk => [:ibf5, :l2clk]
  port :ibf5_scanin => [:ibf5, :scan_in]
  port :tcu_pce_ov => [:ibf5, :tcu_pce_ov]
  port :spc_aclk => [:ibf5, :spc_aclk]
  port :spc_bclk => [:ibf5, :spc_bclk]
  port :ibf5_pku_pick_p => [:ibf5, :pku_pick_p]
  port :ftu_instr_0_c_rep2 => [:ibf5, :ftu_instr_0_c]
  port :ftu_instr_1_c_rep2 => [:ibf5, :ftu_instr_1_c]
  port :ftu_instr_2_c_rep2 => [:ibf5, :ftu_instr_2_c]
  port :ftu_instr_3_c_rep2 => [:ibf5, :ftu_instr_3_c]
  port :ftu_instr_0_exceptions_c_rep2 => [:ibf5, :ftu_instr_0_exceptions_c]
  port :ftu_instr_1_exceptions_c_rep2 => [:ibf5, :ftu_instr_1_exceptions_c]
  port :ftu_instr_2_exceptions_c_rep2 => [:ibf5, :ftu_instr_2_exceptions_c]
  port :ftu_instr_3_exceptions_c_rep2 => [:ibf5, :ftu_instr_3_exceptions_c]
  port :ftu_ic_no_err_c => [:ibf5, :ftu_ic_no_err_c]
  port :ibf5_ibq_buff_clken => [:ibf5, :ibq_buff_clken]
  port :ibf5_ibq_ctl_clken => [:ibf5, :ibq_ctl_clken]
  port :ibf5_ibq_buf0_sel_inst0_pick => [:ibf5, :ibq_buf0_sel_inst0_pick]
  port :ibf5_ibq_buf0_sel_inst1_pick => [:ibf5, :ibq_buf0_sel_inst1_pick]
  port :ibf5_ibq_buf0_sel_inst2_pick => [:ibf5, :ibq_buf0_sel_inst2_pick]
  port :ibf5_ibq_buf0_sel_inst3_pick => [:ibf5, :ibq_buf0_sel_inst3_pick]
  port :ibf5_ibq_buf0_sel_inst0_pick_ => [:ibf5, :ibq_buf0_sel_inst0_pick_]
  port :ibf5_ibq_buf0_sel_inst1_pick_ => [:ibf5, :ibq_buf0_sel_inst1_pick_]
  port :ibf5_ibq_buf0_sel_inst2_pick_ => [:ibf5, :ibq_buf0_sel_inst2_pick_]
  port :ibf5_ibq_buf0_sel_inst3_pick_ => [:ibf5, :ibq_buf0_sel_inst3_pick_]
  port :ibf5_ibq_buf0_sel_buf1 => [:ibf5, :ibq_buf0_sel_buf1]
  port :ibf5_ibq_buf0_sel_buf2 => [:ibf5, :ibq_buf0_sel_buf2]
  port :ibf5_ibq_buf0_sel_buf3 => [:ibf5, :ibq_buf0_sel_buf3]
  port :ibf5_ibq_buf0_sel_buf4 => [:ibf5, :ibq_buf0_sel_buf4]
  port :ibf5_ibq_buf0_sel_buf5 => [:ibf5, :ibq_buf0_sel_buf5]
  port :ibf5_ibq_buf0_sel_buf6 => [:ibf5, :ibq_buf0_sel_buf6]
  port :ibf5_ibq_buf0_sel_buf7 => [:ibf5, :ibq_buf0_sel_buf7]
  port :ibf5_ibq_buf0_sel_hold_pick => [:ibf5, :ibq_buf0_sel_hold_pick]
  port :ibf5_ibq_buf0_sel_hold_pick_ => [:ibf5, :ibq_buf0_sel_hold_pick_]
  port :ibf5_ibq_buf0_sel_buf1to7_pick => [:ibf5, :ibq_buf0_sel_buf1to7_pick]
  port :ibf5_ibq_buf0_sel_buf1to7_pick_ => [:ibf5, :ibq_buf0_sel_buf1to7_pick_]
  port :ibf5_ibq_buf1_sel_inst0 => [:ibf5, :ibq_buf1_sel_inst0]
  port :ibf5_ibq_buf1_sel_inst1 => [:ibf5, :ibq_buf1_sel_inst1]
  port :ibf5_ibq_buf1_sel_inst2 => [:ibf5, :ibq_buf1_sel_inst2]
  port :ibf5_ibq_buf1_sel_inst3 => [:ibf5, :ibq_buf1_sel_inst3]
  port :ibf5_ibq_buf1_sel_hold => [:ibf5, :ibq_buf1_sel_hold]
  port :ibf5_ibq_buf2_sel_inst0 => [:ibf5, :ibq_buf2_sel_inst0]
  port :ibf5_ibq_buf2_sel_inst1 => [:ibf5, :ibq_buf2_sel_inst1]
  port :ibf5_ibq_buf2_sel_inst2 => [:ibf5, :ibq_buf2_sel_inst2]
  port :ibf5_ibq_buf2_sel_inst3 => [:ibf5, :ibq_buf2_sel_inst3]
  port :ibf5_ibq_buf2_sel_hold => [:ibf5, :ibq_buf2_sel_hold]
  port :ibf5_ibq_buf3_sel_inst0 => [:ibf5, :ibq_buf3_sel_inst0]
  port :ibf5_ibq_buf3_sel_inst1 => [:ibf5, :ibq_buf3_sel_inst1]
  port :ibf5_ibq_buf3_sel_inst2 => [:ibf5, :ibq_buf3_sel_inst2]
  port :ibf5_ibq_buf3_sel_inst3 => [:ibf5, :ibq_buf3_sel_inst3]
  port :ibf5_ibq_buf3_sel_hold => [:ibf5, :ibq_buf3_sel_hold]
  port :ibf5_ibq_buf4_sel_inst0 => [:ibf5, :ibq_buf4_sel_inst0]
  port :ibf5_ibq_buf4_sel_inst1 => [:ibf5, :ibq_buf4_sel_inst1]
  port :ibf5_ibq_buf4_sel_inst2 => [:ibf5, :ibq_buf4_sel_inst2]
  port :ibf5_ibq_buf4_sel_inst3 => [:ibf5, :ibq_buf4_sel_inst3]
  port :ibf5_ibq_buf4_sel_hold => [:ibf5, :ibq_buf4_sel_hold]
  port :ibf5_ibq_buf5_sel_inst0 => [:ibf5, :ibq_buf5_sel_inst0]
  port :ibf5_ibq_buf5_sel_inst1 => [:ibf5, :ibq_buf5_sel_inst1]
  port :ibf5_ibq_buf5_sel_inst2 => [:ibf5, :ibq_buf5_sel_inst2]
  port :ibf5_ibq_buf5_sel_inst3 => [:ibf5, :ibq_buf5_sel_inst3]
  port :ibf5_ibq_buf5_sel_hold => [:ibf5, :ibq_buf5_sel_hold]
  port :ibf5_ibq_buf6_sel_inst0 => [:ibf5, :ibq_buf6_sel_inst0]
  port :ibf5_ibq_buf6_sel_inst1 => [:ibf5, :ibq_buf6_sel_inst1]
  port :ibf5_ibq_buf6_sel_inst2 => [:ibf5, :ibq_buf6_sel_inst2]
  port :ibf5_ibq_buf6_sel_inst3 => [:ibf5, :ibq_buf6_sel_inst3]
  port :ibf5_ibq_buf6_sel_hold => [:ibf5, :ibq_buf6_sel_hold]
  port :ibf5_ibq_buf7_sel_inst0 => [:ibf5, :ibq_buf7_sel_inst0]
  port :ibf5_ibq_buf7_sel_inst1 => [:ibf5, :ibq_buf7_sel_inst1]
  port :ibf5_ibq_buf7_sel_inst2 => [:ibf5, :ibq_buf7_sel_inst2]
  port :ibf5_ibq_buf7_sel_inst3 => [:ibf5, :ibq_buf7_sel_inst3]
  port :ibf5_ibq_buf7_sel_hold => [:ibf5, :ibq_buf7_sel_hold]
  port [:ibf5, :ifu_buf0_inst] => :ibf5_ifu_buf0_inst
  port [:ibf5, :ifu_buf0_excp] => :ifu_buf0_excp5
  port [:ibf5, :scan_out] => :ibf5_scanout

  instance :ibf6, IfuIbuIbfDp
  port :tcu_scan_en => [:ibf6, :tcu_scan_en]
  port :l2clk => [:ibf6, :l2clk]
  port :ibf6_scanin => [:ibf6, :scan_in]
  port :tcu_pce_ov => [:ibf6, :tcu_pce_ov]
  port :spc_aclk => [:ibf6, :spc_aclk]
  port :spc_bclk => [:ibf6, :spc_bclk]
  port :ibf6_pku_pick_p => [:ibf6, :pku_pick_p]
  port :ftu_instr_0_c_rep3 => [:ibf6, :ftu_instr_0_c]
  port :ftu_instr_1_c_rep3 => [:ibf6, :ftu_instr_1_c]
  port :ftu_instr_2_c_rep3 => [:ibf6, :ftu_instr_2_c]
  port :ftu_instr_3_c_rep3 => [:ibf6, :ftu_instr_3_c]
  port :ftu_instr_0_exceptions_c_rep3 => [:ibf6, :ftu_instr_0_exceptions_c]
  port :ftu_instr_1_exceptions_c_rep3 => [:ibf6, :ftu_instr_1_exceptions_c]
  port :ftu_instr_2_exceptions_c_rep3 => [:ibf6, :ftu_instr_2_exceptions_c]
  port :ftu_instr_3_exceptions_c_rep3 => [:ibf6, :ftu_instr_3_exceptions_c]
  port :ftu_ic_no_err_c => [:ibf6, :ftu_ic_no_err_c]
  port :ibf6_ibq_buff_clken => [:ibf6, :ibq_buff_clken]
  port :ibf6_ibq_ctl_clken => [:ibf6, :ibq_ctl_clken]
  port :ibf6_ibq_buf0_sel_inst0_pick => [:ibf6, :ibq_buf0_sel_inst0_pick]
  port :ibf6_ibq_buf0_sel_inst1_pick => [:ibf6, :ibq_buf0_sel_inst1_pick]
  port :ibf6_ibq_buf0_sel_inst2_pick => [:ibf6, :ibq_buf0_sel_inst2_pick]
  port :ibf6_ibq_buf0_sel_inst3_pick => [:ibf6, :ibq_buf0_sel_inst3_pick]
  port :ibf6_ibq_buf0_sel_inst0_pick_ => [:ibf6, :ibq_buf0_sel_inst0_pick_]
  port :ibf6_ibq_buf0_sel_inst1_pick_ => [:ibf6, :ibq_buf0_sel_inst1_pick_]
  port :ibf6_ibq_buf0_sel_inst2_pick_ => [:ibf6, :ibq_buf0_sel_inst2_pick_]
  port :ibf6_ibq_buf0_sel_inst3_pick_ => [:ibf6, :ibq_buf0_sel_inst3_pick_]
  port :ibf6_ibq_buf0_sel_buf1 => [:ibf6, :ibq_buf0_sel_buf1]
  port :ibf6_ibq_buf0_sel_buf2 => [:ibf6, :ibq_buf0_sel_buf2]
  port :ibf6_ibq_buf0_sel_buf3 => [:ibf6, :ibq_buf0_sel_buf3]
  port :ibf6_ibq_buf0_sel_buf4 => [:ibf6, :ibq_buf0_sel_buf4]
  port :ibf6_ibq_buf0_sel_buf5 => [:ibf6, :ibq_buf0_sel_buf5]
  port :ibf6_ibq_buf0_sel_buf6 => [:ibf6, :ibq_buf0_sel_buf6]
  port :ibf6_ibq_buf0_sel_buf7 => [:ibf6, :ibq_buf0_sel_buf7]
  port :ibf6_ibq_buf0_sel_hold_pick => [:ibf6, :ibq_buf0_sel_hold_pick]
  port :ibf6_ibq_buf0_sel_hold_pick_ => [:ibf6, :ibq_buf0_sel_hold_pick_]
  port :ibf6_ibq_buf0_sel_buf1to7_pick => [:ibf6, :ibq_buf0_sel_buf1to7_pick]
  port :ibf6_ibq_buf0_sel_buf1to7_pick_ => [:ibf6, :ibq_buf0_sel_buf1to7_pick_]
  port :ibf6_ibq_buf1_sel_inst0 => [:ibf6, :ibq_buf1_sel_inst0]
  port :ibf6_ibq_buf1_sel_inst1 => [:ibf6, :ibq_buf1_sel_inst1]
  port :ibf6_ibq_buf1_sel_inst2 => [:ibf6, :ibq_buf1_sel_inst2]
  port :ibf6_ibq_buf1_sel_inst3 => [:ibf6, :ibq_buf1_sel_inst3]
  port :ibf6_ibq_buf1_sel_hold => [:ibf6, :ibq_buf1_sel_hold]
  port :ibf6_ibq_buf2_sel_inst0 => [:ibf6, :ibq_buf2_sel_inst0]
  port :ibf6_ibq_buf2_sel_inst1 => [:ibf6, :ibq_buf2_sel_inst1]
  port :ibf6_ibq_buf2_sel_inst2 => [:ibf6, :ibq_buf2_sel_inst2]
  port :ibf6_ibq_buf2_sel_inst3 => [:ibf6, :ibq_buf2_sel_inst3]
  port :ibf6_ibq_buf2_sel_hold => [:ibf6, :ibq_buf2_sel_hold]
  port :ibf6_ibq_buf3_sel_inst0 => [:ibf6, :ibq_buf3_sel_inst0]
  port :ibf6_ibq_buf3_sel_inst1 => [:ibf6, :ibq_buf3_sel_inst1]
  port :ibf6_ibq_buf3_sel_inst2 => [:ibf6, :ibq_buf3_sel_inst2]
  port :ibf6_ibq_buf3_sel_inst3 => [:ibf6, :ibq_buf3_sel_inst3]
  port :ibf6_ibq_buf3_sel_hold => [:ibf6, :ibq_buf3_sel_hold]
  port :ibf6_ibq_buf4_sel_inst0 => [:ibf6, :ibq_buf4_sel_inst0]
  port :ibf6_ibq_buf4_sel_inst1 => [:ibf6, :ibq_buf4_sel_inst1]
  port :ibf6_ibq_buf4_sel_inst2 => [:ibf6, :ibq_buf4_sel_inst2]
  port :ibf6_ibq_buf4_sel_inst3 => [:ibf6, :ibq_buf4_sel_inst3]
  port :ibf6_ibq_buf4_sel_hold => [:ibf6, :ibq_buf4_sel_hold]
  port :ibf6_ibq_buf5_sel_inst0 => [:ibf6, :ibq_buf5_sel_inst0]
  port :ibf6_ibq_buf5_sel_inst1 => [:ibf6, :ibq_buf5_sel_inst1]
  port :ibf6_ibq_buf5_sel_inst2 => [:ibf6, :ibq_buf5_sel_inst2]
  port :ibf6_ibq_buf5_sel_inst3 => [:ibf6, :ibq_buf5_sel_inst3]
  port :ibf6_ibq_buf5_sel_hold => [:ibf6, :ibq_buf5_sel_hold]
  port :ibf6_ibq_buf6_sel_inst0 => [:ibf6, :ibq_buf6_sel_inst0]
  port :ibf6_ibq_buf6_sel_inst1 => [:ibf6, :ibq_buf6_sel_inst1]
  port :ibf6_ibq_buf6_sel_inst2 => [:ibf6, :ibq_buf6_sel_inst2]
  port :ibf6_ibq_buf6_sel_inst3 => [:ibf6, :ibq_buf6_sel_inst3]
  port :ibf6_ibq_buf6_sel_hold => [:ibf6, :ibq_buf6_sel_hold]
  port :ibf6_ibq_buf7_sel_inst0 => [:ibf6, :ibq_buf7_sel_inst0]
  port :ibf6_ibq_buf7_sel_inst1 => [:ibf6, :ibq_buf7_sel_inst1]
  port :ibf6_ibq_buf7_sel_inst2 => [:ibf6, :ibq_buf7_sel_inst2]
  port :ibf6_ibq_buf7_sel_inst3 => [:ibf6, :ibq_buf7_sel_inst3]
  port :ibf6_ibq_buf7_sel_hold => [:ibf6, :ibq_buf7_sel_hold]
  port [:ibf6, :ifu_buf0_inst] => :ibf6_ifu_buf0_inst
  port [:ibf6, :ifu_buf0_excp] => :ifu_buf0_excp6
  port [:ibf6, :scan_out] => :ibf6_scanout

  instance :ibf7, IfuIbuIbfDp
  port :tcu_scan_en => [:ibf7, :tcu_scan_en]
  port :l2clk => [:ibf7, :l2clk]
  port :ibf7_scanin => [:ibf7, :scan_in]
  port :tcu_pce_ov => [:ibf7, :tcu_pce_ov]
  port :spc_aclk => [:ibf7, :spc_aclk]
  port :spc_bclk => [:ibf7, :spc_bclk]
  port :ibf7_pku_pick_p => [:ibf7, :pku_pick_p]
  port :ftu_instr_0_c_rep3 => [:ibf7, :ftu_instr_0_c]
  port :ftu_instr_1_c_rep3 => [:ibf7, :ftu_instr_1_c]
  port :ftu_instr_2_c_rep3 => [:ibf7, :ftu_instr_2_c]
  port :ftu_instr_3_c_rep3 => [:ibf7, :ftu_instr_3_c]
  port :ftu_instr_0_exceptions_c_rep3 => [:ibf7, :ftu_instr_0_exceptions_c]
  port :ftu_instr_1_exceptions_c_rep3 => [:ibf7, :ftu_instr_1_exceptions_c]
  port :ftu_instr_2_exceptions_c_rep3 => [:ibf7, :ftu_instr_2_exceptions_c]
  port :ftu_instr_3_exceptions_c_rep3 => [:ibf7, :ftu_instr_3_exceptions_c]
  port :ftu_ic_no_err_c => [:ibf7, :ftu_ic_no_err_c]
  port :ibf7_ibq_buff_clken => [:ibf7, :ibq_buff_clken]
  port :ibf7_ibq_ctl_clken => [:ibf7, :ibq_ctl_clken]
  port :ibf7_ibq_buf0_sel_inst0_pick => [:ibf7, :ibq_buf0_sel_inst0_pick]
  port :ibf7_ibq_buf0_sel_inst1_pick => [:ibf7, :ibq_buf0_sel_inst1_pick]
  port :ibf7_ibq_buf0_sel_inst2_pick => [:ibf7, :ibq_buf0_sel_inst2_pick]
  port :ibf7_ibq_buf0_sel_inst3_pick => [:ibf7, :ibq_buf0_sel_inst3_pick]
  port :ibf7_ibq_buf0_sel_inst0_pick_ => [:ibf7, :ibq_buf0_sel_inst0_pick_]
  port :ibf7_ibq_buf0_sel_inst1_pick_ => [:ibf7, :ibq_buf0_sel_inst1_pick_]
  port :ibf7_ibq_buf0_sel_inst2_pick_ => [:ibf7, :ibq_buf0_sel_inst2_pick_]
  port :ibf7_ibq_buf0_sel_inst3_pick_ => [:ibf7, :ibq_buf0_sel_inst3_pick_]
  port :ibf7_ibq_buf0_sel_buf1 => [:ibf7, :ibq_buf0_sel_buf1]
  port :ibf7_ibq_buf0_sel_buf2 => [:ibf7, :ibq_buf0_sel_buf2]
  port :ibf7_ibq_buf0_sel_buf3 => [:ibf7, :ibq_buf0_sel_buf3]
  port :ibf7_ibq_buf0_sel_buf4 => [:ibf7, :ibq_buf0_sel_buf4]
  port :ibf7_ibq_buf0_sel_buf5 => [:ibf7, :ibq_buf0_sel_buf5]
  port :ibf7_ibq_buf0_sel_buf6 => [:ibf7, :ibq_buf0_sel_buf6]
  port :ibf7_ibq_buf0_sel_buf7 => [:ibf7, :ibq_buf0_sel_buf7]
  port :ibf7_ibq_buf0_sel_hold_pick => [:ibf7, :ibq_buf0_sel_hold_pick]
  port :ibf7_ibq_buf0_sel_hold_pick_ => [:ibf7, :ibq_buf0_sel_hold_pick_]
  port :ibf7_ibq_buf0_sel_buf1to7_pick => [:ibf7, :ibq_buf0_sel_buf1to7_pick]
  port :ibf7_ibq_buf0_sel_buf1to7_pick_ => [:ibf7, :ibq_buf0_sel_buf1to7_pick_]
  port :ibf7_ibq_buf1_sel_inst0 => [:ibf7, :ibq_buf1_sel_inst0]
  port :ibf7_ibq_buf1_sel_inst1 => [:ibf7, :ibq_buf1_sel_inst1]
  port :ibf7_ibq_buf1_sel_inst2 => [:ibf7, :ibq_buf1_sel_inst2]
  port :ibf7_ibq_buf1_sel_inst3 => [:ibf7, :ibq_buf1_sel_inst3]
  port :ibf7_ibq_buf1_sel_hold => [:ibf7, :ibq_buf1_sel_hold]
  port :ibf7_ibq_buf2_sel_inst0 => [:ibf7, :ibq_buf2_sel_inst0]
  port :ibf7_ibq_buf2_sel_inst1 => [:ibf7, :ibq_buf2_sel_inst1]
  port :ibf7_ibq_buf2_sel_inst2 => [:ibf7, :ibq_buf2_sel_inst2]
  port :ibf7_ibq_buf2_sel_inst3 => [:ibf7, :ibq_buf2_sel_inst3]
  port :ibf7_ibq_buf2_sel_hold => [:ibf7, :ibq_buf2_sel_hold]
  port :ibf7_ibq_buf3_sel_inst0 => [:ibf7, :ibq_buf3_sel_inst0]
  port :ibf7_ibq_buf3_sel_inst1 => [:ibf7, :ibq_buf3_sel_inst1]
  port :ibf7_ibq_buf3_sel_inst2 => [:ibf7, :ibq_buf3_sel_inst2]
  port :ibf7_ibq_buf3_sel_inst3 => [:ibf7, :ibq_buf3_sel_inst3]
  port :ibf7_ibq_buf3_sel_hold => [:ibf7, :ibq_buf3_sel_hold]
  port :ibf7_ibq_buf4_sel_inst0 => [:ibf7, :ibq_buf4_sel_inst0]
  port :ibf7_ibq_buf4_sel_inst1 => [:ibf7, :ibq_buf4_sel_inst1]
  port :ibf7_ibq_buf4_sel_inst2 => [:ibf7, :ibq_buf4_sel_inst2]
  port :ibf7_ibq_buf4_sel_inst3 => [:ibf7, :ibq_buf4_sel_inst3]
  port :ibf7_ibq_buf4_sel_hold => [:ibf7, :ibq_buf4_sel_hold]
  port :ibf7_ibq_buf5_sel_inst0 => [:ibf7, :ibq_buf5_sel_inst0]
  port :ibf7_ibq_buf5_sel_inst1 => [:ibf7, :ibq_buf5_sel_inst1]
  port :ibf7_ibq_buf5_sel_inst2 => [:ibf7, :ibq_buf5_sel_inst2]
  port :ibf7_ibq_buf5_sel_inst3 => [:ibf7, :ibq_buf5_sel_inst3]
  port :ibf7_ibq_buf5_sel_hold => [:ibf7, :ibq_buf5_sel_hold]
  port :ibf7_ibq_buf6_sel_inst0 => [:ibf7, :ibq_buf6_sel_inst0]
  port :ibf7_ibq_buf6_sel_inst1 => [:ibf7, :ibq_buf6_sel_inst1]
  port :ibf7_ibq_buf6_sel_inst2 => [:ibf7, :ibq_buf6_sel_inst2]
  port :ibf7_ibq_buf6_sel_inst3 => [:ibf7, :ibq_buf6_sel_inst3]
  port :ibf7_ibq_buf6_sel_hold => [:ibf7, :ibq_buf6_sel_hold]
  port :ibf7_ibq_buf7_sel_inst0 => [:ibf7, :ibq_buf7_sel_inst0]
  port :ibf7_ibq_buf7_sel_inst1 => [:ibf7, :ibq_buf7_sel_inst1]
  port :ibf7_ibq_buf7_sel_inst2 => [:ibf7, :ibq_buf7_sel_inst2]
  port :ibf7_ibq_buf7_sel_inst3 => [:ibf7, :ibq_buf7_sel_inst3]
  port :ibf7_ibq_buf7_sel_hold => [:ibf7, :ibq_buf7_sel_hold]
  port [:ibf7, :ifu_buf0_inst] => :ibf7_ifu_buf0_inst
  port [:ibf7, :ifu_buf0_excp] => :ifu_buf0_excp7
  port [:ibf7, :scan_out] => :ibf7_scanout

  instance :ibq0, IfuIbuIbqCtl
  port :tcu_scan_en => [:ibq0, :tcu_scan_en]
  port :l2clk => [:ibq0, :l2clk]
  port :ibq0_scanin => [:ibq0, :scan_in]
  port :tcu_pce_ov => [:ibq0, :tcu_pce_ov]
  port :spc_aclk => [:ibq0, :spc_aclk]
  port :spc_bclk => [:ibq0, :spc_bclk]
  port :ibq0_pku_flush_buffer0 => [:ibq0, :pku_flush_buffer0]
  port :ibq0_pku_flush_upper_buffer => [:ibq0, :pku_flush_upper_buffer]
  port :ibq0_ftu_fetch_thr_c => [:ibq0, :ftu_fetch_thr_c]
  port :ftu_instr_sf_valid_c => [:ibq0, :ftu_instr_sf_valid_c]
  port :ibq0_pku_pick_p => [:ibq0, :pku_pick_p]
  port :lsu_ifu_ibu_pmen => [:ibq0, :lsu_ifu_ibu_pmen]
  port :ibq0_ftu_buffer_wr_en_f => [:ibq0, :ftu_buffer_wr_en_f]
  port :l15_ifu_valid => [:ibq0, :l15_ifu_valid]
  port :ibq0_ftu_redirect_bf => [:ibq0, :ftu_redirect_bf]
  port :ftu_exception_valid_c => [:ibq0, :ftu_exception_valid_c]
  port :ftu_instr_valid_c => [:ibq0, :ftu_instr_valid_c]
  port :ftu_bus_0_is_first => [:ibq0, :ftu_bus_0_is_first]
  port :ftu_bus_1_is_first => [:ibq0, :ftu_bus_1_is_first]
  port :ftu_bus_2_is_first => [:ibq0, :ftu_bus_2_is_first]
  port :ftu_bus_3_is_first => [:ibq0, :ftu_bus_3_is_first]
  port [:ibq0, :ifu_buf0_valid_p] => :ibq0_ifu_buf0_valid_p
  port [:ibq0, :ifu_upper_buffer_valid_p] => :ibq0_ifu_upper_buffer_valid_p
  port [:ibq0, :ibu_empty] => :ibq0_ibu_empty
  port [:ibq0, :ibu_room_4ormore] => :ibq0_ibu_room_4ormore
  port [:ibq0, :ibq_buff_clken] => :ibq0_ibq_buff_clken
  port [:ibq0, :ibq_ctl_clken] => :ibq0_ibq_ctl_clken
  port [:ibq0, :ibq_buf0_sel_inst0_pick] => :ibq0_ibq_buf0_sel_inst0_pick
  port [:ibq0, :ibq_buf0_sel_inst0_pick_] => :ibq0_ibq_buf0_sel_inst0_pick_
  port [:ibq0, :ibq_buf0_sel_inst1_pick] => :ibq0_ibq_buf0_sel_inst1_pick
  port [:ibq0, :ibq_buf0_sel_inst1_pick_] => :ibq0_ibq_buf0_sel_inst1_pick_
  port [:ibq0, :ibq_buf0_sel_inst2_pick] => :ibq0_ibq_buf0_sel_inst2_pick
  port [:ibq0, :ibq_buf0_sel_inst2_pick_] => :ibq0_ibq_buf0_sel_inst2_pick_
  port [:ibq0, :ibq_buf0_sel_inst3_pick] => :ibq0_ibq_buf0_sel_inst3_pick
  port [:ibq0, :ibq_buf0_sel_inst3_pick_] => :ibq0_ibq_buf0_sel_inst3_pick_
  port [:ibq0, :ibq_buf0_sel_buf1] => :ibq0_ibq_buf0_sel_buf1
  port [:ibq0, :ibq_buf0_sel_buf2] => :ibq0_ibq_buf0_sel_buf2
  port [:ibq0, :ibq_buf0_sel_buf3] => :ibq0_ibq_buf0_sel_buf3
  port [:ibq0, :ibq_buf0_sel_buf4] => :ibq0_ibq_buf0_sel_buf4
  port [:ibq0, :ibq_buf0_sel_buf5] => :ibq0_ibq_buf0_sel_buf5
  port [:ibq0, :ibq_buf0_sel_buf6] => :ibq0_ibq_buf0_sel_buf6
  port [:ibq0, :ibq_buf0_sel_buf7] => :ibq0_ibq_buf0_sel_buf7
  port [:ibq0, :ibq_buf0_sel_hold_pick] => :ibq0_ibq_buf0_sel_hold_pick
  port [:ibq0, :ibq_buf0_sel_hold_pick_] => :ibq0_ibq_buf0_sel_hold_pick_
  port [:ibq0, :ibq_buf0_sel_buf1to7_pick] => :ibq0_ibq_buf0_sel_buf1to7_pick
  port [:ibq0, :ibq_buf0_sel_buf1to7_pick_] => :ibq0_ibq_buf0_sel_buf1to7_pick_
  port [:ibq0, :ibq_buf1_sel_inst0] => :ibq0_ibq_buf1_sel_inst0
  port [:ibq0, :ibq_buf1_sel_inst1] => :ibq0_ibq_buf1_sel_inst1
  port [:ibq0, :ibq_buf1_sel_inst2] => :ibq0_ibq_buf1_sel_inst2
  port [:ibq0, :ibq_buf1_sel_inst3] => :ibq0_ibq_buf1_sel_inst3
  port [:ibq0, :ibq_buf1_sel_hold] => :ibq0_ibq_buf1_sel_hold
  port [:ibq0, :ibq_buf2_sel_inst0] => :ibq0_ibq_buf2_sel_inst0
  port [:ibq0, :ibq_buf2_sel_inst1] => :ibq0_ibq_buf2_sel_inst1
  port [:ibq0, :ibq_buf2_sel_inst2] => :ibq0_ibq_buf2_sel_inst2
  port [:ibq0, :ibq_buf2_sel_inst3] => :ibq0_ibq_buf2_sel_inst3
  port [:ibq0, :ibq_buf2_sel_hold] => :ibq0_ibq_buf2_sel_hold
  port [:ibq0, :ibq_buf3_sel_inst0] => :ibq0_ibq_buf3_sel_inst0
  port [:ibq0, :ibq_buf3_sel_inst1] => :ibq0_ibq_buf3_sel_inst1
  port [:ibq0, :ibq_buf3_sel_inst2] => :ibq0_ibq_buf3_sel_inst2
  port [:ibq0, :ibq_buf3_sel_inst3] => :ibq0_ibq_buf3_sel_inst3
  port [:ibq0, :ibq_buf3_sel_hold] => :ibq0_ibq_buf3_sel_hold
  port [:ibq0, :ibq_buf4_sel_inst0] => :ibq0_ibq_buf4_sel_inst0
  port [:ibq0, :ibq_buf4_sel_inst1] => :ibq0_ibq_buf4_sel_inst1
  port [:ibq0, :ibq_buf4_sel_inst2] => :ibq0_ibq_buf4_sel_inst2
  port [:ibq0, :ibq_buf4_sel_inst3] => :ibq0_ibq_buf4_sel_inst3
  port [:ibq0, :ibq_buf4_sel_hold] => :ibq0_ibq_buf4_sel_hold
  port [:ibq0, :ibq_buf5_sel_inst0] => :ibq0_ibq_buf5_sel_inst0
  port [:ibq0, :ibq_buf5_sel_inst1] => :ibq0_ibq_buf5_sel_inst1
  port [:ibq0, :ibq_buf5_sel_inst2] => :ibq0_ibq_buf5_sel_inst2
  port [:ibq0, :ibq_buf5_sel_inst3] => :ibq0_ibq_buf5_sel_inst3
  port [:ibq0, :ibq_buf5_sel_hold] => :ibq0_ibq_buf5_sel_hold
  port [:ibq0, :ibq_buf6_sel_inst0] => :ibq0_ibq_buf6_sel_inst0
  port [:ibq0, :ibq_buf6_sel_inst1] => :ibq0_ibq_buf6_sel_inst1
  port [:ibq0, :ibq_buf6_sel_inst2] => :ibq0_ibq_buf6_sel_inst2
  port [:ibq0, :ibq_buf6_sel_inst3] => :ibq0_ibq_buf6_sel_inst3
  port [:ibq0, :ibq_buf6_sel_hold] => :ibq0_ibq_buf6_sel_hold
  port [:ibq0, :ibq_buf7_sel_inst0] => :ibq0_ibq_buf7_sel_inst0
  port [:ibq0, :ibq_buf7_sel_inst1] => :ibq0_ibq_buf7_sel_inst1
  port [:ibq0, :ibq_buf7_sel_inst2] => :ibq0_ibq_buf7_sel_inst2
  port [:ibq0, :ibq_buf7_sel_inst3] => :ibq0_ibq_buf7_sel_inst3
  port [:ibq0, :ibq_buf7_sel_hold] => :ibq0_ibq_buf7_sel_hold
  port [:ibq0, :scan_out] => :ibq0_scanout

  instance :ibq1, IfuIbuIbqCtl
  port :tcu_scan_en => [:ibq1, :tcu_scan_en]
  port :l2clk => [:ibq1, :l2clk]
  port :ibq1_scanin => [:ibq1, :scan_in]
  port :tcu_pce_ov => [:ibq1, :tcu_pce_ov]
  port :spc_aclk => [:ibq1, :spc_aclk]
  port :spc_bclk => [:ibq1, :spc_bclk]
  port :ibq1_pku_flush_buffer0 => [:ibq1, :pku_flush_buffer0]
  port :ibq1_pku_flush_upper_buffer => [:ibq1, :pku_flush_upper_buffer]
  port :ibq1_ftu_fetch_thr_c => [:ibq1, :ftu_fetch_thr_c]
  port :ftu_instr_sf_valid_c => [:ibq1, :ftu_instr_sf_valid_c]
  port :ibq1_pku_pick_p => [:ibq1, :pku_pick_p]
  port :lsu_ifu_ibu_pmen => [:ibq1, :lsu_ifu_ibu_pmen]
  port :ibq1_ftu_buffer_wr_en_f => [:ibq1, :ftu_buffer_wr_en_f]
  port :l15_ifu_valid => [:ibq1, :l15_ifu_valid]
  port :ibq1_ftu_redirect_bf => [:ibq1, :ftu_redirect_bf]
  port :ftu_exception_valid_c => [:ibq1, :ftu_exception_valid_c]
  port :ftu_instr_valid_c => [:ibq1, :ftu_instr_valid_c]
  port :ftu_bus_0_is_first => [:ibq1, :ftu_bus_0_is_first]
  port :ftu_bus_1_is_first => [:ibq1, :ftu_bus_1_is_first]
  port :ftu_bus_2_is_first => [:ibq1, :ftu_bus_2_is_first]
  port :ftu_bus_3_is_first => [:ibq1, :ftu_bus_3_is_first]
  port [:ibq1, :ifu_buf0_valid_p] => :ibq1_ifu_buf0_valid_p
  port [:ibq1, :ifu_upper_buffer_valid_p] => :ibq1_ifu_upper_buffer_valid_p
  port [:ibq1, :ibu_empty] => :ibq1_ibu_empty
  port [:ibq1, :ibu_room_4ormore] => :ibq1_ibu_room_4ormore
  port [:ibq1, :ibq_buff_clken] => :ibq1_ibq_buff_clken
  port [:ibq1, :ibq_ctl_clken] => :ibq1_ibq_ctl_clken
  port [:ibq1, :ibq_buf0_sel_inst0_pick] => :ibq1_ibq_buf0_sel_inst0_pick
  port [:ibq1, :ibq_buf0_sel_inst0_pick_] => :ibq1_ibq_buf0_sel_inst0_pick_
  port [:ibq1, :ibq_buf0_sel_inst1_pick] => :ibq1_ibq_buf0_sel_inst1_pick
  port [:ibq1, :ibq_buf0_sel_inst1_pick_] => :ibq1_ibq_buf0_sel_inst1_pick_
  port [:ibq1, :ibq_buf0_sel_inst2_pick] => :ibq1_ibq_buf0_sel_inst2_pick
  port [:ibq1, :ibq_buf0_sel_inst2_pick_] => :ibq1_ibq_buf0_sel_inst2_pick_
  port [:ibq1, :ibq_buf0_sel_inst3_pick] => :ibq1_ibq_buf0_sel_inst3_pick
  port [:ibq1, :ibq_buf0_sel_inst3_pick_] => :ibq1_ibq_buf0_sel_inst3_pick_
  port [:ibq1, :ibq_buf0_sel_buf1] => :ibq1_ibq_buf0_sel_buf1
  port [:ibq1, :ibq_buf0_sel_buf2] => :ibq1_ibq_buf0_sel_buf2
  port [:ibq1, :ibq_buf0_sel_buf3] => :ibq1_ibq_buf0_sel_buf3
  port [:ibq1, :ibq_buf0_sel_buf4] => :ibq1_ibq_buf0_sel_buf4
  port [:ibq1, :ibq_buf0_sel_buf5] => :ibq1_ibq_buf0_sel_buf5
  port [:ibq1, :ibq_buf0_sel_buf6] => :ibq1_ibq_buf0_sel_buf6
  port [:ibq1, :ibq_buf0_sel_buf7] => :ibq1_ibq_buf0_sel_buf7
  port [:ibq1, :ibq_buf0_sel_hold_pick] => :ibq1_ibq_buf0_sel_hold_pick
  port [:ibq1, :ibq_buf0_sel_hold_pick_] => :ibq1_ibq_buf0_sel_hold_pick_
  port [:ibq1, :ibq_buf0_sel_buf1to7_pick] => :ibq1_ibq_buf0_sel_buf1to7_pick
  port [:ibq1, :ibq_buf0_sel_buf1to7_pick_] => :ibq1_ibq_buf0_sel_buf1to7_pick_
  port [:ibq1, :ibq_buf1_sel_inst0] => :ibq1_ibq_buf1_sel_inst0
  port [:ibq1, :ibq_buf1_sel_inst1] => :ibq1_ibq_buf1_sel_inst1
  port [:ibq1, :ibq_buf1_sel_inst2] => :ibq1_ibq_buf1_sel_inst2
  port [:ibq1, :ibq_buf1_sel_inst3] => :ibq1_ibq_buf1_sel_inst3
  port [:ibq1, :ibq_buf1_sel_hold] => :ibq1_ibq_buf1_sel_hold
  port [:ibq1, :ibq_buf2_sel_inst0] => :ibq1_ibq_buf2_sel_inst0
  port [:ibq1, :ibq_buf2_sel_inst1] => :ibq1_ibq_buf2_sel_inst1
  port [:ibq1, :ibq_buf2_sel_inst2] => :ibq1_ibq_buf2_sel_inst2
  port [:ibq1, :ibq_buf2_sel_inst3] => :ibq1_ibq_buf2_sel_inst3
  port [:ibq1, :ibq_buf2_sel_hold] => :ibq1_ibq_buf2_sel_hold
  port [:ibq1, :ibq_buf3_sel_inst0] => :ibq1_ibq_buf3_sel_inst0
  port [:ibq1, :ibq_buf3_sel_inst1] => :ibq1_ibq_buf3_sel_inst1
  port [:ibq1, :ibq_buf3_sel_inst2] => :ibq1_ibq_buf3_sel_inst2
  port [:ibq1, :ibq_buf3_sel_inst3] => :ibq1_ibq_buf3_sel_inst3
  port [:ibq1, :ibq_buf3_sel_hold] => :ibq1_ibq_buf3_sel_hold
  port [:ibq1, :ibq_buf4_sel_inst0] => :ibq1_ibq_buf4_sel_inst0
  port [:ibq1, :ibq_buf4_sel_inst1] => :ibq1_ibq_buf4_sel_inst1
  port [:ibq1, :ibq_buf4_sel_inst2] => :ibq1_ibq_buf4_sel_inst2
  port [:ibq1, :ibq_buf4_sel_inst3] => :ibq1_ibq_buf4_sel_inst3
  port [:ibq1, :ibq_buf4_sel_hold] => :ibq1_ibq_buf4_sel_hold
  port [:ibq1, :ibq_buf5_sel_inst0] => :ibq1_ibq_buf5_sel_inst0
  port [:ibq1, :ibq_buf5_sel_inst1] => :ibq1_ibq_buf5_sel_inst1
  port [:ibq1, :ibq_buf5_sel_inst2] => :ibq1_ibq_buf5_sel_inst2
  port [:ibq1, :ibq_buf5_sel_inst3] => :ibq1_ibq_buf5_sel_inst3
  port [:ibq1, :ibq_buf5_sel_hold] => :ibq1_ibq_buf5_sel_hold
  port [:ibq1, :ibq_buf6_sel_inst0] => :ibq1_ibq_buf6_sel_inst0
  port [:ibq1, :ibq_buf6_sel_inst1] => :ibq1_ibq_buf6_sel_inst1
  port [:ibq1, :ibq_buf6_sel_inst2] => :ibq1_ibq_buf6_sel_inst2
  port [:ibq1, :ibq_buf6_sel_inst3] => :ibq1_ibq_buf6_sel_inst3
  port [:ibq1, :ibq_buf6_sel_hold] => :ibq1_ibq_buf6_sel_hold
  port [:ibq1, :ibq_buf7_sel_inst0] => :ibq1_ibq_buf7_sel_inst0
  port [:ibq1, :ibq_buf7_sel_inst1] => :ibq1_ibq_buf7_sel_inst1
  port [:ibq1, :ibq_buf7_sel_inst2] => :ibq1_ibq_buf7_sel_inst2
  port [:ibq1, :ibq_buf7_sel_inst3] => :ibq1_ibq_buf7_sel_inst3
  port [:ibq1, :ibq_buf7_sel_hold] => :ibq1_ibq_buf7_sel_hold
  port [:ibq1, :scan_out] => :ibq1_scanout

  instance :ibq2, IfuIbuIbqCtl
  port :tcu_scan_en => [:ibq2, :tcu_scan_en]
  port :l2clk => [:ibq2, :l2clk]
  port :ibq2_scanin => [:ibq2, :scan_in]
  port :tcu_pce_ov => [:ibq2, :tcu_pce_ov]
  port :spc_aclk => [:ibq2, :spc_aclk]
  port :spc_bclk => [:ibq2, :spc_bclk]
  port :ibq2_pku_flush_buffer0 => [:ibq2, :pku_flush_buffer0]
  port :ibq2_pku_flush_upper_buffer => [:ibq2, :pku_flush_upper_buffer]
  port :ibq2_ftu_fetch_thr_c => [:ibq2, :ftu_fetch_thr_c]
  port :ftu_instr_sf_valid_c => [:ibq2, :ftu_instr_sf_valid_c]
  port :ibq2_pku_pick_p => [:ibq2, :pku_pick_p]
  port :lsu_ifu_ibu_pmen => [:ibq2, :lsu_ifu_ibu_pmen]
  port :ibq2_ftu_buffer_wr_en_f => [:ibq2, :ftu_buffer_wr_en_f]
  port :l15_ifu_valid => [:ibq2, :l15_ifu_valid]
  port :ibq2_ftu_redirect_bf => [:ibq2, :ftu_redirect_bf]
  port :ftu_exception_valid_c => [:ibq2, :ftu_exception_valid_c]
  port :ftu_instr_valid_c => [:ibq2, :ftu_instr_valid_c]
  port :ftu_bus_0_is_first => [:ibq2, :ftu_bus_0_is_first]
  port :ftu_bus_1_is_first => [:ibq2, :ftu_bus_1_is_first]
  port :ftu_bus_2_is_first => [:ibq2, :ftu_bus_2_is_first]
  port :ftu_bus_3_is_first => [:ibq2, :ftu_bus_3_is_first]
  port [:ibq2, :ifu_buf0_valid_p] => :ibq2_ifu_buf0_valid_p
  port [:ibq2, :ifu_upper_buffer_valid_p] => :ibq2_ifu_upper_buffer_valid_p
  port [:ibq2, :ibu_empty] => :ibq2_ibu_empty
  port [:ibq2, :ibu_room_4ormore] => :ibq2_ibu_room_4ormore
  port [:ibq2, :ibq_buff_clken] => :ibq2_ibq_buff_clken
  port [:ibq2, :ibq_ctl_clken] => :ibq2_ibq_ctl_clken
  port [:ibq2, :ibq_buf0_sel_inst0_pick] => :ibq2_ibq_buf0_sel_inst0_pick
  port [:ibq2, :ibq_buf0_sel_inst0_pick_] => :ibq2_ibq_buf0_sel_inst0_pick_
  port [:ibq2, :ibq_buf0_sel_inst1_pick] => :ibq2_ibq_buf0_sel_inst1_pick
  port [:ibq2, :ibq_buf0_sel_inst1_pick_] => :ibq2_ibq_buf0_sel_inst1_pick_
  port [:ibq2, :ibq_buf0_sel_inst2_pick] => :ibq2_ibq_buf0_sel_inst2_pick
  port [:ibq2, :ibq_buf0_sel_inst2_pick_] => :ibq2_ibq_buf0_sel_inst2_pick_
  port [:ibq2, :ibq_buf0_sel_inst3_pick] => :ibq2_ibq_buf0_sel_inst3_pick
  port [:ibq2, :ibq_buf0_sel_inst3_pick_] => :ibq2_ibq_buf0_sel_inst3_pick_
  port [:ibq2, :ibq_buf0_sel_buf1] => :ibq2_ibq_buf0_sel_buf1
  port [:ibq2, :ibq_buf0_sel_buf2] => :ibq2_ibq_buf0_sel_buf2
  port [:ibq2, :ibq_buf0_sel_buf3] => :ibq2_ibq_buf0_sel_buf3
  port [:ibq2, :ibq_buf0_sel_buf4] => :ibq2_ibq_buf0_sel_buf4
  port [:ibq2, :ibq_buf0_sel_buf5] => :ibq2_ibq_buf0_sel_buf5
  port [:ibq2, :ibq_buf0_sel_buf6] => :ibq2_ibq_buf0_sel_buf6
  port [:ibq2, :ibq_buf0_sel_buf7] => :ibq2_ibq_buf0_sel_buf7
  port [:ibq2, :ibq_buf0_sel_hold_pick] => :ibq2_ibq_buf0_sel_hold_pick
  port [:ibq2, :ibq_buf0_sel_hold_pick_] => :ibq2_ibq_buf0_sel_hold_pick_
  port [:ibq2, :ibq_buf0_sel_buf1to7_pick] => :ibq2_ibq_buf0_sel_buf1to7_pick
  port [:ibq2, :ibq_buf0_sel_buf1to7_pick_] => :ibq2_ibq_buf0_sel_buf1to7_pick_
  port [:ibq2, :ibq_buf1_sel_inst0] => :ibq2_ibq_buf1_sel_inst0
  port [:ibq2, :ibq_buf1_sel_inst1] => :ibq2_ibq_buf1_sel_inst1
  port [:ibq2, :ibq_buf1_sel_inst2] => :ibq2_ibq_buf1_sel_inst2
  port [:ibq2, :ibq_buf1_sel_inst3] => :ibq2_ibq_buf1_sel_inst3
  port [:ibq2, :ibq_buf1_sel_hold] => :ibq2_ibq_buf1_sel_hold
  port [:ibq2, :ibq_buf2_sel_inst0] => :ibq2_ibq_buf2_sel_inst0
  port [:ibq2, :ibq_buf2_sel_inst1] => :ibq2_ibq_buf2_sel_inst1
  port [:ibq2, :ibq_buf2_sel_inst2] => :ibq2_ibq_buf2_sel_inst2
  port [:ibq2, :ibq_buf2_sel_inst3] => :ibq2_ibq_buf2_sel_inst3
  port [:ibq2, :ibq_buf2_sel_hold] => :ibq2_ibq_buf2_sel_hold
  port [:ibq2, :ibq_buf3_sel_inst0] => :ibq2_ibq_buf3_sel_inst0
  port [:ibq2, :ibq_buf3_sel_inst1] => :ibq2_ibq_buf3_sel_inst1
  port [:ibq2, :ibq_buf3_sel_inst2] => :ibq2_ibq_buf3_sel_inst2
  port [:ibq2, :ibq_buf3_sel_inst3] => :ibq2_ibq_buf3_sel_inst3
  port [:ibq2, :ibq_buf3_sel_hold] => :ibq2_ibq_buf3_sel_hold
  port [:ibq2, :ibq_buf4_sel_inst0] => :ibq2_ibq_buf4_sel_inst0
  port [:ibq2, :ibq_buf4_sel_inst1] => :ibq2_ibq_buf4_sel_inst1
  port [:ibq2, :ibq_buf4_sel_inst2] => :ibq2_ibq_buf4_sel_inst2
  port [:ibq2, :ibq_buf4_sel_inst3] => :ibq2_ibq_buf4_sel_inst3
  port [:ibq2, :ibq_buf4_sel_hold] => :ibq2_ibq_buf4_sel_hold
  port [:ibq2, :ibq_buf5_sel_inst0] => :ibq2_ibq_buf5_sel_inst0
  port [:ibq2, :ibq_buf5_sel_inst1] => :ibq2_ibq_buf5_sel_inst1
  port [:ibq2, :ibq_buf5_sel_inst2] => :ibq2_ibq_buf5_sel_inst2
  port [:ibq2, :ibq_buf5_sel_inst3] => :ibq2_ibq_buf5_sel_inst3
  port [:ibq2, :ibq_buf5_sel_hold] => :ibq2_ibq_buf5_sel_hold
  port [:ibq2, :ibq_buf6_sel_inst0] => :ibq2_ibq_buf6_sel_inst0
  port [:ibq2, :ibq_buf6_sel_inst1] => :ibq2_ibq_buf6_sel_inst1
  port [:ibq2, :ibq_buf6_sel_inst2] => :ibq2_ibq_buf6_sel_inst2
  port [:ibq2, :ibq_buf6_sel_inst3] => :ibq2_ibq_buf6_sel_inst3
  port [:ibq2, :ibq_buf6_sel_hold] => :ibq2_ibq_buf6_sel_hold
  port [:ibq2, :ibq_buf7_sel_inst0] => :ibq2_ibq_buf7_sel_inst0
  port [:ibq2, :ibq_buf7_sel_inst1] => :ibq2_ibq_buf7_sel_inst1
  port [:ibq2, :ibq_buf7_sel_inst2] => :ibq2_ibq_buf7_sel_inst2
  port [:ibq2, :ibq_buf7_sel_inst3] => :ibq2_ibq_buf7_sel_inst3
  port [:ibq2, :ibq_buf7_sel_hold] => :ibq2_ibq_buf7_sel_hold
  port [:ibq2, :scan_out] => :ibq2_scanout

  instance :ibq3, IfuIbuIbqCtl
  port :tcu_scan_en => [:ibq3, :tcu_scan_en]
  port :l2clk => [:ibq3, :l2clk]
  port :ibq3_scanin => [:ibq3, :scan_in]
  port :tcu_pce_ov => [:ibq3, :tcu_pce_ov]
  port :spc_aclk => [:ibq3, :spc_aclk]
  port :spc_bclk => [:ibq3, :spc_bclk]
  port :ibq3_pku_flush_buffer0 => [:ibq3, :pku_flush_buffer0]
  port :ibq3_pku_flush_upper_buffer => [:ibq3, :pku_flush_upper_buffer]
  port :ibq3_ftu_fetch_thr_c => [:ibq3, :ftu_fetch_thr_c]
  port :ftu_instr_sf_valid_c => [:ibq3, :ftu_instr_sf_valid_c]
  port :ibq3_pku_pick_p => [:ibq3, :pku_pick_p]
  port :lsu_ifu_ibu_pmen => [:ibq3, :lsu_ifu_ibu_pmen]
  port :ibq3_ftu_buffer_wr_en_f => [:ibq3, :ftu_buffer_wr_en_f]
  port :l15_ifu_valid => [:ibq3, :l15_ifu_valid]
  port :ibq3_ftu_redirect_bf => [:ibq3, :ftu_redirect_bf]
  port :ftu_exception_valid_c => [:ibq3, :ftu_exception_valid_c]
  port :ftu_instr_valid_c => [:ibq3, :ftu_instr_valid_c]
  port :ftu_bus_0_is_first => [:ibq3, :ftu_bus_0_is_first]
  port :ftu_bus_1_is_first => [:ibq3, :ftu_bus_1_is_first]
  port :ftu_bus_2_is_first => [:ibq3, :ftu_bus_2_is_first]
  port :ftu_bus_3_is_first => [:ibq3, :ftu_bus_3_is_first]
  port [:ibq3, :ifu_buf0_valid_p] => :ibq3_ifu_buf0_valid_p
  port [:ibq3, :ifu_upper_buffer_valid_p] => :ibq3_ifu_upper_buffer_valid_p
  port [:ibq3, :ibu_empty] => :ibq3_ibu_empty
  port [:ibq3, :ibu_room_4ormore] => :ibq3_ibu_room_4ormore
  port [:ibq3, :ibq_buff_clken] => :ibq3_ibq_buff_clken
  port [:ibq3, :ibq_ctl_clken] => :ibq3_ibq_ctl_clken
  port [:ibq3, :ibq_buf0_sel_inst0_pick] => :ibq3_ibq_buf0_sel_inst0_pick
  port [:ibq3, :ibq_buf0_sel_inst0_pick_] => :ibq3_ibq_buf0_sel_inst0_pick_
  port [:ibq3, :ibq_buf0_sel_inst1_pick] => :ibq3_ibq_buf0_sel_inst1_pick
  port [:ibq3, :ibq_buf0_sel_inst1_pick_] => :ibq3_ibq_buf0_sel_inst1_pick_
  port [:ibq3, :ibq_buf0_sel_inst2_pick] => :ibq3_ibq_buf0_sel_inst2_pick
  port [:ibq3, :ibq_buf0_sel_inst2_pick_] => :ibq3_ibq_buf0_sel_inst2_pick_
  port [:ibq3, :ibq_buf0_sel_inst3_pick] => :ibq3_ibq_buf0_sel_inst3_pick
  port [:ibq3, :ibq_buf0_sel_inst3_pick_] => :ibq3_ibq_buf0_sel_inst3_pick_
  port [:ibq3, :ibq_buf0_sel_buf1] => :ibq3_ibq_buf0_sel_buf1
  port [:ibq3, :ibq_buf0_sel_buf2] => :ibq3_ibq_buf0_sel_buf2
  port [:ibq3, :ibq_buf0_sel_buf3] => :ibq3_ibq_buf0_sel_buf3
  port [:ibq3, :ibq_buf0_sel_buf4] => :ibq3_ibq_buf0_sel_buf4
  port [:ibq3, :ibq_buf0_sel_buf5] => :ibq3_ibq_buf0_sel_buf5
  port [:ibq3, :ibq_buf0_sel_buf6] => :ibq3_ibq_buf0_sel_buf6
  port [:ibq3, :ibq_buf0_sel_buf7] => :ibq3_ibq_buf0_sel_buf7
  port [:ibq3, :ibq_buf0_sel_hold_pick] => :ibq3_ibq_buf0_sel_hold_pick
  port [:ibq3, :ibq_buf0_sel_hold_pick_] => :ibq3_ibq_buf0_sel_hold_pick_
  port [:ibq3, :ibq_buf0_sel_buf1to7_pick] => :ibq3_ibq_buf0_sel_buf1to7_pick
  port [:ibq3, :ibq_buf0_sel_buf1to7_pick_] => :ibq3_ibq_buf0_sel_buf1to7_pick_
  port [:ibq3, :ibq_buf1_sel_inst0] => :ibq3_ibq_buf1_sel_inst0
  port [:ibq3, :ibq_buf1_sel_inst1] => :ibq3_ibq_buf1_sel_inst1
  port [:ibq3, :ibq_buf1_sel_inst2] => :ibq3_ibq_buf1_sel_inst2
  port [:ibq3, :ibq_buf1_sel_inst3] => :ibq3_ibq_buf1_sel_inst3
  port [:ibq3, :ibq_buf1_sel_hold] => :ibq3_ibq_buf1_sel_hold
  port [:ibq3, :ibq_buf2_sel_inst0] => :ibq3_ibq_buf2_sel_inst0
  port [:ibq3, :ibq_buf2_sel_inst1] => :ibq3_ibq_buf2_sel_inst1
  port [:ibq3, :ibq_buf2_sel_inst2] => :ibq3_ibq_buf2_sel_inst2
  port [:ibq3, :ibq_buf2_sel_inst3] => :ibq3_ibq_buf2_sel_inst3
  port [:ibq3, :ibq_buf2_sel_hold] => :ibq3_ibq_buf2_sel_hold
  port [:ibq3, :ibq_buf3_sel_inst0] => :ibq3_ibq_buf3_sel_inst0
  port [:ibq3, :ibq_buf3_sel_inst1] => :ibq3_ibq_buf3_sel_inst1
  port [:ibq3, :ibq_buf3_sel_inst2] => :ibq3_ibq_buf3_sel_inst2
  port [:ibq3, :ibq_buf3_sel_inst3] => :ibq3_ibq_buf3_sel_inst3
  port [:ibq3, :ibq_buf3_sel_hold] => :ibq3_ibq_buf3_sel_hold
  port [:ibq3, :ibq_buf4_sel_inst0] => :ibq3_ibq_buf4_sel_inst0
  port [:ibq3, :ibq_buf4_sel_inst1] => :ibq3_ibq_buf4_sel_inst1
  port [:ibq3, :ibq_buf4_sel_inst2] => :ibq3_ibq_buf4_sel_inst2
  port [:ibq3, :ibq_buf4_sel_inst3] => :ibq3_ibq_buf4_sel_inst3
  port [:ibq3, :ibq_buf4_sel_hold] => :ibq3_ibq_buf4_sel_hold
  port [:ibq3, :ibq_buf5_sel_inst0] => :ibq3_ibq_buf5_sel_inst0
  port [:ibq3, :ibq_buf5_sel_inst1] => :ibq3_ibq_buf5_sel_inst1
  port [:ibq3, :ibq_buf5_sel_inst2] => :ibq3_ibq_buf5_sel_inst2
  port [:ibq3, :ibq_buf5_sel_inst3] => :ibq3_ibq_buf5_sel_inst3
  port [:ibq3, :ibq_buf5_sel_hold] => :ibq3_ibq_buf5_sel_hold
  port [:ibq3, :ibq_buf6_sel_inst0] => :ibq3_ibq_buf6_sel_inst0
  port [:ibq3, :ibq_buf6_sel_inst1] => :ibq3_ibq_buf6_sel_inst1
  port [:ibq3, :ibq_buf6_sel_inst2] => :ibq3_ibq_buf6_sel_inst2
  port [:ibq3, :ibq_buf6_sel_inst3] => :ibq3_ibq_buf6_sel_inst3
  port [:ibq3, :ibq_buf6_sel_hold] => :ibq3_ibq_buf6_sel_hold
  port [:ibq3, :ibq_buf7_sel_inst0] => :ibq3_ibq_buf7_sel_inst0
  port [:ibq3, :ibq_buf7_sel_inst1] => :ibq3_ibq_buf7_sel_inst1
  port [:ibq3, :ibq_buf7_sel_inst2] => :ibq3_ibq_buf7_sel_inst2
  port [:ibq3, :ibq_buf7_sel_inst3] => :ibq3_ibq_buf7_sel_inst3
  port [:ibq3, :ibq_buf7_sel_hold] => :ibq3_ibq_buf7_sel_hold
  port [:ibq3, :scan_out] => :ibq3_scanout

  instance :ibq4, IfuIbuIbqCtl
  port :tcu_scan_en => [:ibq4, :tcu_scan_en]
  port :l2clk => [:ibq4, :l2clk]
  port :ibq4_scanin => [:ibq4, :scan_in]
  port :tcu_pce_ov => [:ibq4, :tcu_pce_ov]
  port :spc_aclk => [:ibq4, :spc_aclk]
  port :spc_bclk => [:ibq4, :spc_bclk]
  port :ibq4_pku_flush_buffer0 => [:ibq4, :pku_flush_buffer0]
  port :ibq4_pku_flush_upper_buffer => [:ibq4, :pku_flush_upper_buffer]
  port :ibq4_ftu_fetch_thr_c => [:ibq4, :ftu_fetch_thr_c]
  port :ftu_instr_sf_valid_c => [:ibq4, :ftu_instr_sf_valid_c]
  port :ibq4_pku_pick_p => [:ibq4, :pku_pick_p]
  port :lsu_ifu_ibu_pmen => [:ibq4, :lsu_ifu_ibu_pmen]
  port :ibq4_ftu_buffer_wr_en_f => [:ibq4, :ftu_buffer_wr_en_f]
  port :l15_ifu_valid => [:ibq4, :l15_ifu_valid]
  port :ibq4_ftu_redirect_bf => [:ibq4, :ftu_redirect_bf]
  port :ftu_exception_valid_c => [:ibq4, :ftu_exception_valid_c]
  port :ftu_instr_valid_c => [:ibq4, :ftu_instr_valid_c]
  port :ftu_bus_0_is_first => [:ibq4, :ftu_bus_0_is_first]
  port :ftu_bus_1_is_first => [:ibq4, :ftu_bus_1_is_first]
  port :ftu_bus_2_is_first => [:ibq4, :ftu_bus_2_is_first]
  port :ftu_bus_3_is_first => [:ibq4, :ftu_bus_3_is_first]
  port [:ibq4, :ifu_buf0_valid_p] => :ibq4_ifu_buf0_valid_p
  port [:ibq4, :ifu_upper_buffer_valid_p] => :ibq4_ifu_upper_buffer_valid_p
  port [:ibq4, :ibu_empty] => :ibq4_ibu_empty
  port [:ibq4, :ibu_room_4ormore] => :ibq4_ibu_room_4ormore
  port [:ibq4, :ibq_buff_clken] => :ibq4_ibq_buff_clken
  port [:ibq4, :ibq_ctl_clken] => :ibq4_ibq_ctl_clken
  port [:ibq4, :ibq_buf0_sel_inst0_pick] => :ibq4_ibq_buf0_sel_inst0_pick
  port [:ibq4, :ibq_buf0_sel_inst0_pick_] => :ibq4_ibq_buf0_sel_inst0_pick_
  port [:ibq4, :ibq_buf0_sel_inst1_pick] => :ibq4_ibq_buf0_sel_inst1_pick
  port [:ibq4, :ibq_buf0_sel_inst1_pick_] => :ibq4_ibq_buf0_sel_inst1_pick_
  port [:ibq4, :ibq_buf0_sel_inst2_pick] => :ibq4_ibq_buf0_sel_inst2_pick
  port [:ibq4, :ibq_buf0_sel_inst2_pick_] => :ibq4_ibq_buf0_sel_inst2_pick_
  port [:ibq4, :ibq_buf0_sel_inst3_pick] => :ibq4_ibq_buf0_sel_inst3_pick
  port [:ibq4, :ibq_buf0_sel_inst3_pick_] => :ibq4_ibq_buf0_sel_inst3_pick_
  port [:ibq4, :ibq_buf0_sel_buf1] => :ibq4_ibq_buf0_sel_buf1
  port [:ibq4, :ibq_buf0_sel_buf2] => :ibq4_ibq_buf0_sel_buf2
  port [:ibq4, :ibq_buf0_sel_buf3] => :ibq4_ibq_buf0_sel_buf3
  port [:ibq4, :ibq_buf0_sel_buf4] => :ibq4_ibq_buf0_sel_buf4
  port [:ibq4, :ibq_buf0_sel_buf5] => :ibq4_ibq_buf0_sel_buf5
  port [:ibq4, :ibq_buf0_sel_buf6] => :ibq4_ibq_buf0_sel_buf6
  port [:ibq4, :ibq_buf0_sel_buf7] => :ibq4_ibq_buf0_sel_buf7
  port [:ibq4, :ibq_buf0_sel_hold_pick] => :ibq4_ibq_buf0_sel_hold_pick
  port [:ibq4, :ibq_buf0_sel_hold_pick_] => :ibq4_ibq_buf0_sel_hold_pick_
  port [:ibq4, :ibq_buf0_sel_buf1to7_pick] => :ibq4_ibq_buf0_sel_buf1to7_pick
  port [:ibq4, :ibq_buf0_sel_buf1to7_pick_] => :ibq4_ibq_buf0_sel_buf1to7_pick_
  port [:ibq4, :ibq_buf1_sel_inst0] => :ibq4_ibq_buf1_sel_inst0
  port [:ibq4, :ibq_buf1_sel_inst1] => :ibq4_ibq_buf1_sel_inst1
  port [:ibq4, :ibq_buf1_sel_inst2] => :ibq4_ibq_buf1_sel_inst2
  port [:ibq4, :ibq_buf1_sel_inst3] => :ibq4_ibq_buf1_sel_inst3
  port [:ibq4, :ibq_buf1_sel_hold] => :ibq4_ibq_buf1_sel_hold
  port [:ibq4, :ibq_buf2_sel_inst0] => :ibq4_ibq_buf2_sel_inst0
  port [:ibq4, :ibq_buf2_sel_inst1] => :ibq4_ibq_buf2_sel_inst1
  port [:ibq4, :ibq_buf2_sel_inst2] => :ibq4_ibq_buf2_sel_inst2
  port [:ibq4, :ibq_buf2_sel_inst3] => :ibq4_ibq_buf2_sel_inst3
  port [:ibq4, :ibq_buf2_sel_hold] => :ibq4_ibq_buf2_sel_hold
  port [:ibq4, :ibq_buf3_sel_inst0] => :ibq4_ibq_buf3_sel_inst0
  port [:ibq4, :ibq_buf3_sel_inst1] => :ibq4_ibq_buf3_sel_inst1
  port [:ibq4, :ibq_buf3_sel_inst2] => :ibq4_ibq_buf3_sel_inst2
  port [:ibq4, :ibq_buf3_sel_inst3] => :ibq4_ibq_buf3_sel_inst3
  port [:ibq4, :ibq_buf3_sel_hold] => :ibq4_ibq_buf3_sel_hold
  port [:ibq4, :ibq_buf4_sel_inst0] => :ibq4_ibq_buf4_sel_inst0
  port [:ibq4, :ibq_buf4_sel_inst1] => :ibq4_ibq_buf4_sel_inst1
  port [:ibq4, :ibq_buf4_sel_inst2] => :ibq4_ibq_buf4_sel_inst2
  port [:ibq4, :ibq_buf4_sel_inst3] => :ibq4_ibq_buf4_sel_inst3
  port [:ibq4, :ibq_buf4_sel_hold] => :ibq4_ibq_buf4_sel_hold
  port [:ibq4, :ibq_buf5_sel_inst0] => :ibq4_ibq_buf5_sel_inst0
  port [:ibq4, :ibq_buf5_sel_inst1] => :ibq4_ibq_buf5_sel_inst1
  port [:ibq4, :ibq_buf5_sel_inst2] => :ibq4_ibq_buf5_sel_inst2
  port [:ibq4, :ibq_buf5_sel_inst3] => :ibq4_ibq_buf5_sel_inst3
  port [:ibq4, :ibq_buf5_sel_hold] => :ibq4_ibq_buf5_sel_hold
  port [:ibq4, :ibq_buf6_sel_inst0] => :ibq4_ibq_buf6_sel_inst0
  port [:ibq4, :ibq_buf6_sel_inst1] => :ibq4_ibq_buf6_sel_inst1
  port [:ibq4, :ibq_buf6_sel_inst2] => :ibq4_ibq_buf6_sel_inst2
  port [:ibq4, :ibq_buf6_sel_inst3] => :ibq4_ibq_buf6_sel_inst3
  port [:ibq4, :ibq_buf6_sel_hold] => :ibq4_ibq_buf6_sel_hold
  port [:ibq4, :ibq_buf7_sel_inst0] => :ibq4_ibq_buf7_sel_inst0
  port [:ibq4, :ibq_buf7_sel_inst1] => :ibq4_ibq_buf7_sel_inst1
  port [:ibq4, :ibq_buf7_sel_inst2] => :ibq4_ibq_buf7_sel_inst2
  port [:ibq4, :ibq_buf7_sel_inst3] => :ibq4_ibq_buf7_sel_inst3
  port [:ibq4, :ibq_buf7_sel_hold] => :ibq4_ibq_buf7_sel_hold
  port [:ibq4, :scan_out] => :ibq4_scanout

  instance :ibq5, IfuIbuIbqCtl
  port :tcu_scan_en => [:ibq5, :tcu_scan_en]
  port :l2clk => [:ibq5, :l2clk]
  port :ibq5_scanin => [:ibq5, :scan_in]
  port :tcu_pce_ov => [:ibq5, :tcu_pce_ov]
  port :spc_aclk => [:ibq5, :spc_aclk]
  port :spc_bclk => [:ibq5, :spc_bclk]
  port :ibq5_pku_flush_buffer0 => [:ibq5, :pku_flush_buffer0]
  port :ibq5_pku_flush_upper_buffer => [:ibq5, :pku_flush_upper_buffer]
  port :ibq5_ftu_fetch_thr_c => [:ibq5, :ftu_fetch_thr_c]
  port :ftu_instr_sf_valid_c => [:ibq5, :ftu_instr_sf_valid_c]
  port :ibq5_pku_pick_p => [:ibq5, :pku_pick_p]
  port :lsu_ifu_ibu_pmen => [:ibq5, :lsu_ifu_ibu_pmen]
  port :ibq5_ftu_buffer_wr_en_f => [:ibq5, :ftu_buffer_wr_en_f]
  port :l15_ifu_valid => [:ibq5, :l15_ifu_valid]
  port :ibq5_ftu_redirect_bf => [:ibq5, :ftu_redirect_bf]
  port :ftu_exception_valid_c => [:ibq5, :ftu_exception_valid_c]
  port :ftu_instr_valid_c => [:ibq5, :ftu_instr_valid_c]
  port :ftu_bus_0_is_first => [:ibq5, :ftu_bus_0_is_first]
  port :ftu_bus_1_is_first => [:ibq5, :ftu_bus_1_is_first]
  port :ftu_bus_2_is_first => [:ibq5, :ftu_bus_2_is_first]
  port :ftu_bus_3_is_first => [:ibq5, :ftu_bus_3_is_first]
  port [:ibq5, :ifu_buf0_valid_p] => :ibq5_ifu_buf0_valid_p
  port [:ibq5, :ifu_upper_buffer_valid_p] => :ibq5_ifu_upper_buffer_valid_p
  port [:ibq5, :ibu_empty] => :ibq5_ibu_empty
  port [:ibq5, :ibu_room_4ormore] => :ibq5_ibu_room_4ormore
  port [:ibq5, :ibq_buff_clken] => :ibq5_ibq_buff_clken
  port [:ibq5, :ibq_ctl_clken] => :ibq5_ibq_ctl_clken
  port [:ibq5, :ibq_buf0_sel_inst0_pick] => :ibq5_ibq_buf0_sel_inst0_pick
  port [:ibq5, :ibq_buf0_sel_inst0_pick_] => :ibq5_ibq_buf0_sel_inst0_pick_
  port [:ibq5, :ibq_buf0_sel_inst1_pick] => :ibq5_ibq_buf0_sel_inst1_pick
  port [:ibq5, :ibq_buf0_sel_inst1_pick_] => :ibq5_ibq_buf0_sel_inst1_pick_
  port [:ibq5, :ibq_buf0_sel_inst2_pick] => :ibq5_ibq_buf0_sel_inst2_pick
  port [:ibq5, :ibq_buf0_sel_inst2_pick_] => :ibq5_ibq_buf0_sel_inst2_pick_
  port [:ibq5, :ibq_buf0_sel_inst3_pick] => :ibq5_ibq_buf0_sel_inst3_pick
  port [:ibq5, :ibq_buf0_sel_inst3_pick_] => :ibq5_ibq_buf0_sel_inst3_pick_
  port [:ibq5, :ibq_buf0_sel_buf1] => :ibq5_ibq_buf0_sel_buf1
  port [:ibq5, :ibq_buf0_sel_buf2] => :ibq5_ibq_buf0_sel_buf2
  port [:ibq5, :ibq_buf0_sel_buf3] => :ibq5_ibq_buf0_sel_buf3
  port [:ibq5, :ibq_buf0_sel_buf4] => :ibq5_ibq_buf0_sel_buf4
  port [:ibq5, :ibq_buf0_sel_buf5] => :ibq5_ibq_buf0_sel_buf5
  port [:ibq5, :ibq_buf0_sel_buf6] => :ibq5_ibq_buf0_sel_buf6
  port [:ibq5, :ibq_buf0_sel_buf7] => :ibq5_ibq_buf0_sel_buf7
  port [:ibq5, :ibq_buf0_sel_hold_pick] => :ibq5_ibq_buf0_sel_hold_pick
  port [:ibq5, :ibq_buf0_sel_hold_pick_] => :ibq5_ibq_buf0_sel_hold_pick_
  port [:ibq5, :ibq_buf0_sel_buf1to7_pick] => :ibq5_ibq_buf0_sel_buf1to7_pick
  port [:ibq5, :ibq_buf0_sel_buf1to7_pick_] => :ibq5_ibq_buf0_sel_buf1to7_pick_
  port [:ibq5, :ibq_buf1_sel_inst0] => :ibq5_ibq_buf1_sel_inst0
  port [:ibq5, :ibq_buf1_sel_inst1] => :ibq5_ibq_buf1_sel_inst1
  port [:ibq5, :ibq_buf1_sel_inst2] => :ibq5_ibq_buf1_sel_inst2
  port [:ibq5, :ibq_buf1_sel_inst3] => :ibq5_ibq_buf1_sel_inst3
  port [:ibq5, :ibq_buf1_sel_hold] => :ibq5_ibq_buf1_sel_hold
  port [:ibq5, :ibq_buf2_sel_inst0] => :ibq5_ibq_buf2_sel_inst0
  port [:ibq5, :ibq_buf2_sel_inst1] => :ibq5_ibq_buf2_sel_inst1
  port [:ibq5, :ibq_buf2_sel_inst2] => :ibq5_ibq_buf2_sel_inst2
  port [:ibq5, :ibq_buf2_sel_inst3] => :ibq5_ibq_buf2_sel_inst3
  port [:ibq5, :ibq_buf2_sel_hold] => :ibq5_ibq_buf2_sel_hold
  port [:ibq5, :ibq_buf3_sel_inst0] => :ibq5_ibq_buf3_sel_inst0
  port [:ibq5, :ibq_buf3_sel_inst1] => :ibq5_ibq_buf3_sel_inst1
  port [:ibq5, :ibq_buf3_sel_inst2] => :ibq5_ibq_buf3_sel_inst2
  port [:ibq5, :ibq_buf3_sel_inst3] => :ibq5_ibq_buf3_sel_inst3
  port [:ibq5, :ibq_buf3_sel_hold] => :ibq5_ibq_buf3_sel_hold
  port [:ibq5, :ibq_buf4_sel_inst0] => :ibq5_ibq_buf4_sel_inst0
  port [:ibq5, :ibq_buf4_sel_inst1] => :ibq5_ibq_buf4_sel_inst1
  port [:ibq5, :ibq_buf4_sel_inst2] => :ibq5_ibq_buf4_sel_inst2
  port [:ibq5, :ibq_buf4_sel_inst3] => :ibq5_ibq_buf4_sel_inst3
  port [:ibq5, :ibq_buf4_sel_hold] => :ibq5_ibq_buf4_sel_hold
  port [:ibq5, :ibq_buf5_sel_inst0] => :ibq5_ibq_buf5_sel_inst0
  port [:ibq5, :ibq_buf5_sel_inst1] => :ibq5_ibq_buf5_sel_inst1
  port [:ibq5, :ibq_buf5_sel_inst2] => :ibq5_ibq_buf5_sel_inst2
  port [:ibq5, :ibq_buf5_sel_inst3] => :ibq5_ibq_buf5_sel_inst3
  port [:ibq5, :ibq_buf5_sel_hold] => :ibq5_ibq_buf5_sel_hold
  port [:ibq5, :ibq_buf6_sel_inst0] => :ibq5_ibq_buf6_sel_inst0
  port [:ibq5, :ibq_buf6_sel_inst1] => :ibq5_ibq_buf6_sel_inst1
  port [:ibq5, :ibq_buf6_sel_inst2] => :ibq5_ibq_buf6_sel_inst2
  port [:ibq5, :ibq_buf6_sel_inst3] => :ibq5_ibq_buf6_sel_inst3
  port [:ibq5, :ibq_buf6_sel_hold] => :ibq5_ibq_buf6_sel_hold
  port [:ibq5, :ibq_buf7_sel_inst0] => :ibq5_ibq_buf7_sel_inst0
  port [:ibq5, :ibq_buf7_sel_inst1] => :ibq5_ibq_buf7_sel_inst1
  port [:ibq5, :ibq_buf7_sel_inst2] => :ibq5_ibq_buf7_sel_inst2
  port [:ibq5, :ibq_buf7_sel_inst3] => :ibq5_ibq_buf7_sel_inst3
  port [:ibq5, :ibq_buf7_sel_hold] => :ibq5_ibq_buf7_sel_hold
  port [:ibq5, :scan_out] => :ibq5_scanout

  instance :ibq6, IfuIbuIbqCtl
  port :tcu_scan_en => [:ibq6, :tcu_scan_en]
  port :l2clk => [:ibq6, :l2clk]
  port :ibq6_scanin => [:ibq6, :scan_in]
  port :tcu_pce_ov => [:ibq6, :tcu_pce_ov]
  port :spc_aclk => [:ibq6, :spc_aclk]
  port :spc_bclk => [:ibq6, :spc_bclk]
  port :ibq6_pku_flush_buffer0 => [:ibq6, :pku_flush_buffer0]
  port :ibq6_pku_flush_upper_buffer => [:ibq6, :pku_flush_upper_buffer]
  port :ibq6_ftu_fetch_thr_c => [:ibq6, :ftu_fetch_thr_c]
  port :ftu_instr_sf_valid_c => [:ibq6, :ftu_instr_sf_valid_c]
  port :ibq6_pku_pick_p => [:ibq6, :pku_pick_p]
  port :lsu_ifu_ibu_pmen => [:ibq6, :lsu_ifu_ibu_pmen]
  port :ibq6_ftu_buffer_wr_en_f => [:ibq6, :ftu_buffer_wr_en_f]
  port :l15_ifu_valid => [:ibq6, :l15_ifu_valid]
  port :ibq6_ftu_redirect_bf => [:ibq6, :ftu_redirect_bf]
  port :ftu_exception_valid_c => [:ibq6, :ftu_exception_valid_c]
  port :ftu_instr_valid_c => [:ibq6, :ftu_instr_valid_c]
  port :ftu_bus_0_is_first => [:ibq6, :ftu_bus_0_is_first]
  port :ftu_bus_1_is_first => [:ibq6, :ftu_bus_1_is_first]
  port :ftu_bus_2_is_first => [:ibq6, :ftu_bus_2_is_first]
  port :ftu_bus_3_is_first => [:ibq6, :ftu_bus_3_is_first]
  port [:ibq6, :ifu_buf0_valid_p] => :ibq6_ifu_buf0_valid_p
  port [:ibq6, :ifu_upper_buffer_valid_p] => :ibq6_ifu_upper_buffer_valid_p
  port [:ibq6, :ibu_empty] => :ibq6_ibu_empty
  port [:ibq6, :ibu_room_4ormore] => :ibq6_ibu_room_4ormore
  port [:ibq6, :ibq_buff_clken] => :ibq6_ibq_buff_clken
  port [:ibq6, :ibq_ctl_clken] => :ibq6_ibq_ctl_clken
  port [:ibq6, :ibq_buf0_sel_inst0_pick] => :ibq6_ibq_buf0_sel_inst0_pick
  port [:ibq6, :ibq_buf0_sel_inst0_pick_] => :ibq6_ibq_buf0_sel_inst0_pick_
  port [:ibq6, :ibq_buf0_sel_inst1_pick] => :ibq6_ibq_buf0_sel_inst1_pick
  port [:ibq6, :ibq_buf0_sel_inst1_pick_] => :ibq6_ibq_buf0_sel_inst1_pick_
  port [:ibq6, :ibq_buf0_sel_inst2_pick] => :ibq6_ibq_buf0_sel_inst2_pick
  port [:ibq6, :ibq_buf0_sel_inst2_pick_] => :ibq6_ibq_buf0_sel_inst2_pick_
  port [:ibq6, :ibq_buf0_sel_inst3_pick] => :ibq6_ibq_buf0_sel_inst3_pick
  port [:ibq6, :ibq_buf0_sel_inst3_pick_] => :ibq6_ibq_buf0_sel_inst3_pick_
  port [:ibq6, :ibq_buf0_sel_buf1] => :ibq6_ibq_buf0_sel_buf1
  port [:ibq6, :ibq_buf0_sel_buf2] => :ibq6_ibq_buf0_sel_buf2
  port [:ibq6, :ibq_buf0_sel_buf3] => :ibq6_ibq_buf0_sel_buf3
  port [:ibq6, :ibq_buf0_sel_buf4] => :ibq6_ibq_buf0_sel_buf4
  port [:ibq6, :ibq_buf0_sel_buf5] => :ibq6_ibq_buf0_sel_buf5
  port [:ibq6, :ibq_buf0_sel_buf6] => :ibq6_ibq_buf0_sel_buf6
  port [:ibq6, :ibq_buf0_sel_buf7] => :ibq6_ibq_buf0_sel_buf7
  port [:ibq6, :ibq_buf0_sel_hold_pick] => :ibq6_ibq_buf0_sel_hold_pick
  port [:ibq6, :ibq_buf0_sel_hold_pick_] => :ibq6_ibq_buf0_sel_hold_pick_
  port [:ibq6, :ibq_buf0_sel_buf1to7_pick] => :ibq6_ibq_buf0_sel_buf1to7_pick
  port [:ibq6, :ibq_buf0_sel_buf1to7_pick_] => :ibq6_ibq_buf0_sel_buf1to7_pick_
  port [:ibq6, :ibq_buf1_sel_inst0] => :ibq6_ibq_buf1_sel_inst0
  port [:ibq6, :ibq_buf1_sel_inst1] => :ibq6_ibq_buf1_sel_inst1
  port [:ibq6, :ibq_buf1_sel_inst2] => :ibq6_ibq_buf1_sel_inst2
  port [:ibq6, :ibq_buf1_sel_inst3] => :ibq6_ibq_buf1_sel_inst3
  port [:ibq6, :ibq_buf1_sel_hold] => :ibq6_ibq_buf1_sel_hold
  port [:ibq6, :ibq_buf2_sel_inst0] => :ibq6_ibq_buf2_sel_inst0
  port [:ibq6, :ibq_buf2_sel_inst1] => :ibq6_ibq_buf2_sel_inst1
  port [:ibq6, :ibq_buf2_sel_inst2] => :ibq6_ibq_buf2_sel_inst2
  port [:ibq6, :ibq_buf2_sel_inst3] => :ibq6_ibq_buf2_sel_inst3
  port [:ibq6, :ibq_buf2_sel_hold] => :ibq6_ibq_buf2_sel_hold
  port [:ibq6, :ibq_buf3_sel_inst0] => :ibq6_ibq_buf3_sel_inst0
  port [:ibq6, :ibq_buf3_sel_inst1] => :ibq6_ibq_buf3_sel_inst1
  port [:ibq6, :ibq_buf3_sel_inst2] => :ibq6_ibq_buf3_sel_inst2
  port [:ibq6, :ibq_buf3_sel_inst3] => :ibq6_ibq_buf3_sel_inst3
  port [:ibq6, :ibq_buf3_sel_hold] => :ibq6_ibq_buf3_sel_hold
  port [:ibq6, :ibq_buf4_sel_inst0] => :ibq6_ibq_buf4_sel_inst0
  port [:ibq6, :ibq_buf4_sel_inst1] => :ibq6_ibq_buf4_sel_inst1
  port [:ibq6, :ibq_buf4_sel_inst2] => :ibq6_ibq_buf4_sel_inst2
  port [:ibq6, :ibq_buf4_sel_inst3] => :ibq6_ibq_buf4_sel_inst3
  port [:ibq6, :ibq_buf4_sel_hold] => :ibq6_ibq_buf4_sel_hold
  port [:ibq6, :ibq_buf5_sel_inst0] => :ibq6_ibq_buf5_sel_inst0
  port [:ibq6, :ibq_buf5_sel_inst1] => :ibq6_ibq_buf5_sel_inst1
  port [:ibq6, :ibq_buf5_sel_inst2] => :ibq6_ibq_buf5_sel_inst2
  port [:ibq6, :ibq_buf5_sel_inst3] => :ibq6_ibq_buf5_sel_inst3
  port [:ibq6, :ibq_buf5_sel_hold] => :ibq6_ibq_buf5_sel_hold
  port [:ibq6, :ibq_buf6_sel_inst0] => :ibq6_ibq_buf6_sel_inst0
  port [:ibq6, :ibq_buf6_sel_inst1] => :ibq6_ibq_buf6_sel_inst1
  port [:ibq6, :ibq_buf6_sel_inst2] => :ibq6_ibq_buf6_sel_inst2
  port [:ibq6, :ibq_buf6_sel_inst3] => :ibq6_ibq_buf6_sel_inst3
  port [:ibq6, :ibq_buf6_sel_hold] => :ibq6_ibq_buf6_sel_hold
  port [:ibq6, :ibq_buf7_sel_inst0] => :ibq6_ibq_buf7_sel_inst0
  port [:ibq6, :ibq_buf7_sel_inst1] => :ibq6_ibq_buf7_sel_inst1
  port [:ibq6, :ibq_buf7_sel_inst2] => :ibq6_ibq_buf7_sel_inst2
  port [:ibq6, :ibq_buf7_sel_inst3] => :ibq6_ibq_buf7_sel_inst3
  port [:ibq6, :ibq_buf7_sel_hold] => :ibq6_ibq_buf7_sel_hold
  port [:ibq6, :scan_out] => :ibq6_scanout

  instance :ibq7, IfuIbuIbqCtl
  port :tcu_scan_en => [:ibq7, :tcu_scan_en]
  port :l2clk => [:ibq7, :l2clk]
  port :ibq7_scanin => [:ibq7, :scan_in]
  port :tcu_pce_ov => [:ibq7, :tcu_pce_ov]
  port :spc_aclk => [:ibq7, :spc_aclk]
  port :spc_bclk => [:ibq7, :spc_bclk]
  port :ibq7_pku_flush_buffer0 => [:ibq7, :pku_flush_buffer0]
  port :ibq7_pku_flush_upper_buffer => [:ibq7, :pku_flush_upper_buffer]
  port :ibq7_ftu_fetch_thr_c => [:ibq7, :ftu_fetch_thr_c]
  port :ftu_instr_sf_valid_c => [:ibq7, :ftu_instr_sf_valid_c]
  port :ibq7_pku_pick_p => [:ibq7, :pku_pick_p]
  port :lsu_ifu_ibu_pmen => [:ibq7, :lsu_ifu_ibu_pmen]
  port :ibq7_ftu_buffer_wr_en_f => [:ibq7, :ftu_buffer_wr_en_f]
  port :l15_ifu_valid => [:ibq7, :l15_ifu_valid]
  port :ibq7_ftu_redirect_bf => [:ibq7, :ftu_redirect_bf]
  port :ftu_exception_valid_c => [:ibq7, :ftu_exception_valid_c]
  port :ftu_instr_valid_c => [:ibq7, :ftu_instr_valid_c]
  port :ftu_bus_0_is_first => [:ibq7, :ftu_bus_0_is_first]
  port :ftu_bus_1_is_first => [:ibq7, :ftu_bus_1_is_first]
  port :ftu_bus_2_is_first => [:ibq7, :ftu_bus_2_is_first]
  port :ftu_bus_3_is_first => [:ibq7, :ftu_bus_3_is_first]
  port [:ibq7, :ifu_buf0_valid_p] => :ibq7_ifu_buf0_valid_p
  port [:ibq7, :ifu_upper_buffer_valid_p] => :ibq7_ifu_upper_buffer_valid_p
  port [:ibq7, :ibu_empty] => :ibq7_ibu_empty
  port [:ibq7, :ibu_room_4ormore] => :ibq7_ibu_room_4ormore
  port [:ibq7, :ibq_buff_clken] => :ibq7_ibq_buff_clken
  port [:ibq7, :ibq_ctl_clken] => :ibq7_ibq_ctl_clken
  port [:ibq7, :ibq_buf0_sel_inst0_pick] => :ibq7_ibq_buf0_sel_inst0_pick
  port [:ibq7, :ibq_buf0_sel_inst0_pick_] => :ibq7_ibq_buf0_sel_inst0_pick_
  port [:ibq7, :ibq_buf0_sel_inst1_pick] => :ibq7_ibq_buf0_sel_inst1_pick
  port [:ibq7, :ibq_buf0_sel_inst1_pick_] => :ibq7_ibq_buf0_sel_inst1_pick_
  port [:ibq7, :ibq_buf0_sel_inst2_pick] => :ibq7_ibq_buf0_sel_inst2_pick
  port [:ibq7, :ibq_buf0_sel_inst2_pick_] => :ibq7_ibq_buf0_sel_inst2_pick_
  port [:ibq7, :ibq_buf0_sel_inst3_pick] => :ibq7_ibq_buf0_sel_inst3_pick
  port [:ibq7, :ibq_buf0_sel_inst3_pick_] => :ibq7_ibq_buf0_sel_inst3_pick_
  port [:ibq7, :ibq_buf0_sel_buf1] => :ibq7_ibq_buf0_sel_buf1
  port [:ibq7, :ibq_buf0_sel_buf2] => :ibq7_ibq_buf0_sel_buf2
  port [:ibq7, :ibq_buf0_sel_buf3] => :ibq7_ibq_buf0_sel_buf3
  port [:ibq7, :ibq_buf0_sel_buf4] => :ibq7_ibq_buf0_sel_buf4
  port [:ibq7, :ibq_buf0_sel_buf5] => :ibq7_ibq_buf0_sel_buf5
  port [:ibq7, :ibq_buf0_sel_buf6] => :ibq7_ibq_buf0_sel_buf6
  port [:ibq7, :ibq_buf0_sel_buf7] => :ibq7_ibq_buf0_sel_buf7
  port [:ibq7, :ibq_buf0_sel_hold_pick] => :ibq7_ibq_buf0_sel_hold_pick
  port [:ibq7, :ibq_buf0_sel_hold_pick_] => :ibq7_ibq_buf0_sel_hold_pick_
  port [:ibq7, :ibq_buf0_sel_buf1to7_pick] => :ibq7_ibq_buf0_sel_buf1to7_pick
  port [:ibq7, :ibq_buf0_sel_buf1to7_pick_] => :ibq7_ibq_buf0_sel_buf1to7_pick_
  port [:ibq7, :ibq_buf1_sel_inst0] => :ibq7_ibq_buf1_sel_inst0
  port [:ibq7, :ibq_buf1_sel_inst1] => :ibq7_ibq_buf1_sel_inst1
  port [:ibq7, :ibq_buf1_sel_inst2] => :ibq7_ibq_buf1_sel_inst2
  port [:ibq7, :ibq_buf1_sel_inst3] => :ibq7_ibq_buf1_sel_inst3
  port [:ibq7, :ibq_buf1_sel_hold] => :ibq7_ibq_buf1_sel_hold
  port [:ibq7, :ibq_buf2_sel_inst0] => :ibq7_ibq_buf2_sel_inst0
  port [:ibq7, :ibq_buf2_sel_inst1] => :ibq7_ibq_buf2_sel_inst1
  port [:ibq7, :ibq_buf2_sel_inst2] => :ibq7_ibq_buf2_sel_inst2
  port [:ibq7, :ibq_buf2_sel_inst3] => :ibq7_ibq_buf2_sel_inst3
  port [:ibq7, :ibq_buf2_sel_hold] => :ibq7_ibq_buf2_sel_hold
  port [:ibq7, :ibq_buf3_sel_inst0] => :ibq7_ibq_buf3_sel_inst0
  port [:ibq7, :ibq_buf3_sel_inst1] => :ibq7_ibq_buf3_sel_inst1
  port [:ibq7, :ibq_buf3_sel_inst2] => :ibq7_ibq_buf3_sel_inst2
  port [:ibq7, :ibq_buf3_sel_inst3] => :ibq7_ibq_buf3_sel_inst3
  port [:ibq7, :ibq_buf3_sel_hold] => :ibq7_ibq_buf3_sel_hold
  port [:ibq7, :ibq_buf4_sel_inst0] => :ibq7_ibq_buf4_sel_inst0
  port [:ibq7, :ibq_buf4_sel_inst1] => :ibq7_ibq_buf4_sel_inst1
  port [:ibq7, :ibq_buf4_sel_inst2] => :ibq7_ibq_buf4_sel_inst2
  port [:ibq7, :ibq_buf4_sel_inst3] => :ibq7_ibq_buf4_sel_inst3
  port [:ibq7, :ibq_buf4_sel_hold] => :ibq7_ibq_buf4_sel_hold
  port [:ibq7, :ibq_buf5_sel_inst0] => :ibq7_ibq_buf5_sel_inst0
  port [:ibq7, :ibq_buf5_sel_inst1] => :ibq7_ibq_buf5_sel_inst1
  port [:ibq7, :ibq_buf5_sel_inst2] => :ibq7_ibq_buf5_sel_inst2
  port [:ibq7, :ibq_buf5_sel_inst3] => :ibq7_ibq_buf5_sel_inst3
  port [:ibq7, :ibq_buf5_sel_hold] => :ibq7_ibq_buf5_sel_hold
  port [:ibq7, :ibq_buf6_sel_inst0] => :ibq7_ibq_buf6_sel_inst0
  port [:ibq7, :ibq_buf6_sel_inst1] => :ibq7_ibq_buf6_sel_inst1
  port [:ibq7, :ibq_buf6_sel_inst2] => :ibq7_ibq_buf6_sel_inst2
  port [:ibq7, :ibq_buf6_sel_inst3] => :ibq7_ibq_buf6_sel_inst3
  port [:ibq7, :ibq_buf6_sel_hold] => :ibq7_ibq_buf6_sel_hold
  port [:ibq7, :ibq_buf7_sel_inst0] => :ibq7_ibq_buf7_sel_inst0
  port [:ibq7, :ibq_buf7_sel_inst1] => :ibq7_ibq_buf7_sel_inst1
  port [:ibq7, :ibq_buf7_sel_inst2] => :ibq7_ibq_buf7_sel_inst2
  port [:ibq7, :ibq_buf7_sel_inst3] => :ibq7_ibq_buf7_sel_inst3
  port [:ibq7, :ibq_buf7_sel_hold] => :ibq7_ibq_buf7_sel_hold
  port [:ibq7, :scan_out] => :ibq7_scanout

  behavior do
    ibf0_scanin <= scan_in
    ibf1_scanin <= ibf0_scanout
    ibf2_scanin <= ibf1_scanout
    ibf3_scanin <= ibf2_scanout
    ibf4_scanin <= ibf3_scanout
    ibf5_scanin <= ibf4_scanout
    ibf6_scanin <= ibf5_scanout
    ibf7_scanin <= ibf6_scanout
    ibq0_scanin <= ibf7_scanout
    ibq1_scanin <= ibq0_scanout
    ibq2_scanin <= ibq1_scanout
    ibq3_scanin <= ibq2_scanout
    ibq4_scanin <= ibq3_scanout
    ibq5_scanin <= ibq4_scanout
    ibq6_scanin <= ibq5_scanout
    ibq7_scanin <= ibq6_scanout
    scan_out <= ibq7_scanout
    ibf0_pku_pick_p <= pku_pick_p[0]
    ibf0_ibq_buff_clken <= ibq0_ibq_buff_clken
    ibf0_ibq_ctl_clken <= ibq0_ibq_ctl_clken
    ibf0_ibq_buf0_sel_inst0_pick <= ibq0_ibq_buf0_sel_inst0_pick
    ibf0_ibq_buf0_sel_inst1_pick <= ibq0_ibq_buf0_sel_inst1_pick
    ibf0_ibq_buf0_sel_inst2_pick <= ibq0_ibq_buf0_sel_inst2_pick
    ibf0_ibq_buf0_sel_inst3_pick <= ibq0_ibq_buf0_sel_inst3_pick
    ibf0_ibq_buf0_sel_inst0_pick_ <= ibq0_ibq_buf0_sel_inst0_pick_
    ibf0_ibq_buf0_sel_inst1_pick_ <= ibq0_ibq_buf0_sel_inst1_pick_
    ibf0_ibq_buf0_sel_inst2_pick_ <= ibq0_ibq_buf0_sel_inst2_pick_
    ibf0_ibq_buf0_sel_inst3_pick_ <= ibq0_ibq_buf0_sel_inst3_pick_
    ibf0_ibq_buf0_sel_buf1 <= ibq0_ibq_buf0_sel_buf1
    ibf0_ibq_buf0_sel_buf2 <= ibq0_ibq_buf0_sel_buf2
    ibf0_ibq_buf0_sel_buf3 <= ibq0_ibq_buf0_sel_buf3
    ibf0_ibq_buf0_sel_buf4 <= ibq0_ibq_buf0_sel_buf4
    ibf0_ibq_buf0_sel_buf5 <= ibq0_ibq_buf0_sel_buf5
    ibf0_ibq_buf0_sel_buf6 <= ibq0_ibq_buf0_sel_buf6
    ibf0_ibq_buf0_sel_buf7 <= ibq0_ibq_buf0_sel_buf7
    ibf0_ibq_buf0_sel_hold_pick <= ibq0_ibq_buf0_sel_hold_pick
    ibf0_ibq_buf0_sel_hold_pick_ <= ibq0_ibq_buf0_sel_hold_pick_
    ibf0_ibq_buf0_sel_buf1to7_pick <= ibq0_ibq_buf0_sel_buf1to7_pick
    ibf0_ibq_buf0_sel_buf1to7_pick_ <= ibq0_ibq_buf0_sel_buf1to7_pick_
    ibf0_ibq_buf1_sel_inst0 <= ibq0_ibq_buf1_sel_inst0
    ibf0_ibq_buf1_sel_inst1 <= ibq0_ibq_buf1_sel_inst1
    ibf0_ibq_buf1_sel_inst2 <= ibq0_ibq_buf1_sel_inst2
    ibf0_ibq_buf1_sel_inst3 <= ibq0_ibq_buf1_sel_inst3
    ibf0_ibq_buf1_sel_hold <= ibq0_ibq_buf1_sel_hold
    ibf0_ibq_buf2_sel_inst0 <= ibq0_ibq_buf2_sel_inst0
    ibf0_ibq_buf2_sel_inst1 <= ibq0_ibq_buf2_sel_inst1
    ibf0_ibq_buf2_sel_inst2 <= ibq0_ibq_buf2_sel_inst2
    ibf0_ibq_buf2_sel_inst3 <= ibq0_ibq_buf2_sel_inst3
    ibf0_ibq_buf2_sel_hold <= ibq0_ibq_buf2_sel_hold
    ibf0_ibq_buf3_sel_inst0 <= ibq0_ibq_buf3_sel_inst0
    ibf0_ibq_buf3_sel_inst1 <= ibq0_ibq_buf3_sel_inst1
    ibf0_ibq_buf3_sel_inst2 <= ibq0_ibq_buf3_sel_inst2
    ibf0_ibq_buf3_sel_inst3 <= ibq0_ibq_buf3_sel_inst3
    ibf0_ibq_buf3_sel_hold <= ibq0_ibq_buf3_sel_hold
    ibf0_ibq_buf4_sel_inst0 <= ibq0_ibq_buf4_sel_inst0
    ibf0_ibq_buf4_sel_inst1 <= ibq0_ibq_buf4_sel_inst1
    ibf0_ibq_buf4_sel_inst2 <= ibq0_ibq_buf4_sel_inst2
    ibf0_ibq_buf4_sel_inst3 <= ibq0_ibq_buf4_sel_inst3
    ibf0_ibq_buf4_sel_hold <= ibq0_ibq_buf4_sel_hold
    ibf0_ibq_buf5_sel_inst0 <= ibq0_ibq_buf5_sel_inst0
    ibf0_ibq_buf5_sel_inst1 <= ibq0_ibq_buf5_sel_inst1
    ibf0_ibq_buf5_sel_inst2 <= ibq0_ibq_buf5_sel_inst2
    ibf0_ibq_buf5_sel_inst3 <= ibq0_ibq_buf5_sel_inst3
    ibf0_ibq_buf5_sel_hold <= ibq0_ibq_buf5_sel_hold
    ibf0_ibq_buf6_sel_inst0 <= ibq0_ibq_buf6_sel_inst0
    ibf0_ibq_buf6_sel_inst1 <= ibq0_ibq_buf6_sel_inst1
    ibf0_ibq_buf6_sel_inst2 <= ibq0_ibq_buf6_sel_inst2
    ibf0_ibq_buf6_sel_inst3 <= ibq0_ibq_buf6_sel_inst3
    ibf0_ibq_buf6_sel_hold <= ibq0_ibq_buf6_sel_hold
    ibf0_ibq_buf7_sel_inst0 <= ibq0_ibq_buf7_sel_inst0
    ibf0_ibq_buf7_sel_inst1 <= ibq0_ibq_buf7_sel_inst1
    ibf0_ibq_buf7_sel_inst2 <= ibq0_ibq_buf7_sel_inst2
    ibf0_ibq_buf7_sel_inst3 <= ibq0_ibq_buf7_sel_inst3
    ibf0_ibq_buf7_sel_hold <= ibq0_ibq_buf7_sel_hold
    ifu_buf0_inst0 <= ibf0_ifu_buf0_inst
    ibf1_pku_pick_p <= pku_pick_p[1]
    ibf1_ibq_buff_clken <= ibq1_ibq_buff_clken
    ibf1_ibq_ctl_clken <= ibq1_ibq_ctl_clken
    ibf1_ibq_buf0_sel_inst0_pick <= ibq1_ibq_buf0_sel_inst0_pick
    ibf1_ibq_buf0_sel_inst1_pick <= ibq1_ibq_buf0_sel_inst1_pick
    ibf1_ibq_buf0_sel_inst2_pick <= ibq1_ibq_buf0_sel_inst2_pick
    ibf1_ibq_buf0_sel_inst3_pick <= ibq1_ibq_buf0_sel_inst3_pick
    ibf1_ibq_buf0_sel_inst0_pick_ <= ibq1_ibq_buf0_sel_inst0_pick_
    ibf1_ibq_buf0_sel_inst1_pick_ <= ibq1_ibq_buf0_sel_inst1_pick_
    ibf1_ibq_buf0_sel_inst2_pick_ <= ibq1_ibq_buf0_sel_inst2_pick_
    ibf1_ibq_buf0_sel_inst3_pick_ <= ibq1_ibq_buf0_sel_inst3_pick_
    ibf1_ibq_buf0_sel_buf1 <= ibq1_ibq_buf0_sel_buf1
    ibf1_ibq_buf0_sel_buf2 <= ibq1_ibq_buf0_sel_buf2
    ibf1_ibq_buf0_sel_buf3 <= ibq1_ibq_buf0_sel_buf3
    ibf1_ibq_buf0_sel_buf4 <= ibq1_ibq_buf0_sel_buf4
    ibf1_ibq_buf0_sel_buf5 <= ibq1_ibq_buf0_sel_buf5
    ibf1_ibq_buf0_sel_buf6 <= ibq1_ibq_buf0_sel_buf6
    ibf1_ibq_buf0_sel_buf7 <= ibq1_ibq_buf0_sel_buf7
    ibf1_ibq_buf0_sel_hold_pick <= ibq1_ibq_buf0_sel_hold_pick
    ibf1_ibq_buf0_sel_hold_pick_ <= ibq1_ibq_buf0_sel_hold_pick_
    ibf1_ibq_buf0_sel_buf1to7_pick <= ibq1_ibq_buf0_sel_buf1to7_pick
    ibf1_ibq_buf0_sel_buf1to7_pick_ <= ibq1_ibq_buf0_sel_buf1to7_pick_
    ibf1_ibq_buf1_sel_inst0 <= ibq1_ibq_buf1_sel_inst0
    ibf1_ibq_buf1_sel_inst1 <= ibq1_ibq_buf1_sel_inst1
    ibf1_ibq_buf1_sel_inst2 <= ibq1_ibq_buf1_sel_inst2
    ibf1_ibq_buf1_sel_inst3 <= ibq1_ibq_buf1_sel_inst3
    ibf1_ibq_buf1_sel_hold <= ibq1_ibq_buf1_sel_hold
    ibf1_ibq_buf2_sel_inst0 <= ibq1_ibq_buf2_sel_inst0
    ibf1_ibq_buf2_sel_inst1 <= ibq1_ibq_buf2_sel_inst1
    ibf1_ibq_buf2_sel_inst2 <= ibq1_ibq_buf2_sel_inst2
    ibf1_ibq_buf2_sel_inst3 <= ibq1_ibq_buf2_sel_inst3
    ibf1_ibq_buf2_sel_hold <= ibq1_ibq_buf2_sel_hold
    ibf1_ibq_buf3_sel_inst0 <= ibq1_ibq_buf3_sel_inst0
    ibf1_ibq_buf3_sel_inst1 <= ibq1_ibq_buf3_sel_inst1
    ibf1_ibq_buf3_sel_inst2 <= ibq1_ibq_buf3_sel_inst2
    ibf1_ibq_buf3_sel_inst3 <= ibq1_ibq_buf3_sel_inst3
    ibf1_ibq_buf3_sel_hold <= ibq1_ibq_buf3_sel_hold
    ibf1_ibq_buf4_sel_inst0 <= ibq1_ibq_buf4_sel_inst0
    ibf1_ibq_buf4_sel_inst1 <= ibq1_ibq_buf4_sel_inst1
    ibf1_ibq_buf4_sel_inst2 <= ibq1_ibq_buf4_sel_inst2
    ibf1_ibq_buf4_sel_inst3 <= ibq1_ibq_buf4_sel_inst3
    ibf1_ibq_buf4_sel_hold <= ibq1_ibq_buf4_sel_hold
    ibf1_ibq_buf5_sel_inst0 <= ibq1_ibq_buf5_sel_inst0
    ibf1_ibq_buf5_sel_inst1 <= ibq1_ibq_buf5_sel_inst1
    ibf1_ibq_buf5_sel_inst2 <= ibq1_ibq_buf5_sel_inst2
    ibf1_ibq_buf5_sel_inst3 <= ibq1_ibq_buf5_sel_inst3
    ibf1_ibq_buf5_sel_hold <= ibq1_ibq_buf5_sel_hold
    ibf1_ibq_buf6_sel_inst0 <= ibq1_ibq_buf6_sel_inst0
    ibf1_ibq_buf6_sel_inst1 <= ibq1_ibq_buf6_sel_inst1
    ibf1_ibq_buf6_sel_inst2 <= ibq1_ibq_buf6_sel_inst2
    ibf1_ibq_buf6_sel_inst3 <= ibq1_ibq_buf6_sel_inst3
    ibf1_ibq_buf6_sel_hold <= ibq1_ibq_buf6_sel_hold
    ibf1_ibq_buf7_sel_inst0 <= ibq1_ibq_buf7_sel_inst0
    ibf1_ibq_buf7_sel_inst1 <= ibq1_ibq_buf7_sel_inst1
    ibf1_ibq_buf7_sel_inst2 <= ibq1_ibq_buf7_sel_inst2
    ibf1_ibq_buf7_sel_inst3 <= ibq1_ibq_buf7_sel_inst3
    ibf1_ibq_buf7_sel_hold <= ibq1_ibq_buf7_sel_hold
    ifu_buf0_inst1 <= ibf1_ifu_buf0_inst
    ibf2_pku_pick_p <= pku_pick_p[2]
    ibf2_ibq_buff_clken <= ibq2_ibq_buff_clken
    ibf2_ibq_ctl_clken <= ibq2_ibq_ctl_clken
    ibf2_ibq_buf0_sel_inst0_pick <= ibq2_ibq_buf0_sel_inst0_pick
    ibf2_ibq_buf0_sel_inst1_pick <= ibq2_ibq_buf0_sel_inst1_pick
    ibf2_ibq_buf0_sel_inst2_pick <= ibq2_ibq_buf0_sel_inst2_pick
    ibf2_ibq_buf0_sel_inst3_pick <= ibq2_ibq_buf0_sel_inst3_pick
    ibf2_ibq_buf0_sel_inst0_pick_ <= ibq2_ibq_buf0_sel_inst0_pick_
    ibf2_ibq_buf0_sel_inst1_pick_ <= ibq2_ibq_buf0_sel_inst1_pick_
    ibf2_ibq_buf0_sel_inst2_pick_ <= ibq2_ibq_buf0_sel_inst2_pick_
    ibf2_ibq_buf0_sel_inst3_pick_ <= ibq2_ibq_buf0_sel_inst3_pick_
    ibf2_ibq_buf0_sel_buf1 <= ibq2_ibq_buf0_sel_buf1
    ibf2_ibq_buf0_sel_buf2 <= ibq2_ibq_buf0_sel_buf2
    ibf2_ibq_buf0_sel_buf3 <= ibq2_ibq_buf0_sel_buf3
    ibf2_ibq_buf0_sel_buf4 <= ibq2_ibq_buf0_sel_buf4
    ibf2_ibq_buf0_sel_buf5 <= ibq2_ibq_buf0_sel_buf5
    ibf2_ibq_buf0_sel_buf6 <= ibq2_ibq_buf0_sel_buf6
    ibf2_ibq_buf0_sel_buf7 <= ibq2_ibq_buf0_sel_buf7
    ibf2_ibq_buf0_sel_hold_pick <= ibq2_ibq_buf0_sel_hold_pick
    ibf2_ibq_buf0_sel_hold_pick_ <= ibq2_ibq_buf0_sel_hold_pick_
    ibf2_ibq_buf0_sel_buf1to7_pick <= ibq2_ibq_buf0_sel_buf1to7_pick
    ibf2_ibq_buf0_sel_buf1to7_pick_ <= ibq2_ibq_buf0_sel_buf1to7_pick_
    ibf2_ibq_buf1_sel_inst0 <= ibq2_ibq_buf1_sel_inst0
    ibf2_ibq_buf1_sel_inst1 <= ibq2_ibq_buf1_sel_inst1
    ibf2_ibq_buf1_sel_inst2 <= ibq2_ibq_buf1_sel_inst2
    ibf2_ibq_buf1_sel_inst3 <= ibq2_ibq_buf1_sel_inst3
    ibf2_ibq_buf1_sel_hold <= ibq2_ibq_buf1_sel_hold
    ibf2_ibq_buf2_sel_inst0 <= ibq2_ibq_buf2_sel_inst0
    ibf2_ibq_buf2_sel_inst1 <= ibq2_ibq_buf2_sel_inst1
    ibf2_ibq_buf2_sel_inst2 <= ibq2_ibq_buf2_sel_inst2
    ibf2_ibq_buf2_sel_inst3 <= ibq2_ibq_buf2_sel_inst3
    ibf2_ibq_buf2_sel_hold <= ibq2_ibq_buf2_sel_hold
    ibf2_ibq_buf3_sel_inst0 <= ibq2_ibq_buf3_sel_inst0
    ibf2_ibq_buf3_sel_inst1 <= ibq2_ibq_buf3_sel_inst1
    ibf2_ibq_buf3_sel_inst2 <= ibq2_ibq_buf3_sel_inst2
    ibf2_ibq_buf3_sel_inst3 <= ibq2_ibq_buf3_sel_inst3
    ibf2_ibq_buf3_sel_hold <= ibq2_ibq_buf3_sel_hold
    ibf2_ibq_buf4_sel_inst0 <= ibq2_ibq_buf4_sel_inst0
    ibf2_ibq_buf4_sel_inst1 <= ibq2_ibq_buf4_sel_inst1
    ibf2_ibq_buf4_sel_inst2 <= ibq2_ibq_buf4_sel_inst2
    ibf2_ibq_buf4_sel_inst3 <= ibq2_ibq_buf4_sel_inst3
    ibf2_ibq_buf4_sel_hold <= ibq2_ibq_buf4_sel_hold
    ibf2_ibq_buf5_sel_inst0 <= ibq2_ibq_buf5_sel_inst0
    ibf2_ibq_buf5_sel_inst1 <= ibq2_ibq_buf5_sel_inst1
    ibf2_ibq_buf5_sel_inst2 <= ibq2_ibq_buf5_sel_inst2
    ibf2_ibq_buf5_sel_inst3 <= ibq2_ibq_buf5_sel_inst3
    ibf2_ibq_buf5_sel_hold <= ibq2_ibq_buf5_sel_hold
    ibf2_ibq_buf6_sel_inst0 <= ibq2_ibq_buf6_sel_inst0
    ibf2_ibq_buf6_sel_inst1 <= ibq2_ibq_buf6_sel_inst1
    ibf2_ibq_buf6_sel_inst2 <= ibq2_ibq_buf6_sel_inst2
    ibf2_ibq_buf6_sel_inst3 <= ibq2_ibq_buf6_sel_inst3
    ibf2_ibq_buf6_sel_hold <= ibq2_ibq_buf6_sel_hold
    ibf2_ibq_buf7_sel_inst0 <= ibq2_ibq_buf7_sel_inst0
    ibf2_ibq_buf7_sel_inst1 <= ibq2_ibq_buf7_sel_inst1
    ibf2_ibq_buf7_sel_inst2 <= ibq2_ibq_buf7_sel_inst2
    ibf2_ibq_buf7_sel_inst3 <= ibq2_ibq_buf7_sel_inst3
    ibf2_ibq_buf7_sel_hold <= ibq2_ibq_buf7_sel_hold
    ifu_buf0_inst2 <= ibf2_ifu_buf0_inst
    ibf3_pku_pick_p <= pku_pick_p[3]
    ibf3_ibq_buff_clken <= ibq3_ibq_buff_clken
    ibf3_ibq_ctl_clken <= ibq3_ibq_ctl_clken
    ibf3_ibq_buf0_sel_inst0_pick <= ibq3_ibq_buf0_sel_inst0_pick
    ibf3_ibq_buf0_sel_inst1_pick <= ibq3_ibq_buf0_sel_inst1_pick
    ibf3_ibq_buf0_sel_inst2_pick <= ibq3_ibq_buf0_sel_inst2_pick
    ibf3_ibq_buf0_sel_inst3_pick <= ibq3_ibq_buf0_sel_inst3_pick
    ibf3_ibq_buf0_sel_inst0_pick_ <= ibq3_ibq_buf0_sel_inst0_pick_
    ibf3_ibq_buf0_sel_inst1_pick_ <= ibq3_ibq_buf0_sel_inst1_pick_
    ibf3_ibq_buf0_sel_inst2_pick_ <= ibq3_ibq_buf0_sel_inst2_pick_
    ibf3_ibq_buf0_sel_inst3_pick_ <= ibq3_ibq_buf0_sel_inst3_pick_
    ibf3_ibq_buf0_sel_buf1 <= ibq3_ibq_buf0_sel_buf1
    ibf3_ibq_buf0_sel_buf2 <= ibq3_ibq_buf0_sel_buf2
    ibf3_ibq_buf0_sel_buf3 <= ibq3_ibq_buf0_sel_buf3
    ibf3_ibq_buf0_sel_buf4 <= ibq3_ibq_buf0_sel_buf4
    ibf3_ibq_buf0_sel_buf5 <= ibq3_ibq_buf0_sel_buf5
    ibf3_ibq_buf0_sel_buf6 <= ibq3_ibq_buf0_sel_buf6
    ibf3_ibq_buf0_sel_buf7 <= ibq3_ibq_buf0_sel_buf7
    ibf3_ibq_buf0_sel_hold_pick <= ibq3_ibq_buf0_sel_hold_pick
    ibf3_ibq_buf0_sel_hold_pick_ <= ibq3_ibq_buf0_sel_hold_pick_
    ibf3_ibq_buf0_sel_buf1to7_pick <= ibq3_ibq_buf0_sel_buf1to7_pick
    ibf3_ibq_buf0_sel_buf1to7_pick_ <= ibq3_ibq_buf0_sel_buf1to7_pick_
    ibf3_ibq_buf1_sel_inst0 <= ibq3_ibq_buf1_sel_inst0
    ibf3_ibq_buf1_sel_inst1 <= ibq3_ibq_buf1_sel_inst1
    ibf3_ibq_buf1_sel_inst2 <= ibq3_ibq_buf1_sel_inst2
    ibf3_ibq_buf1_sel_inst3 <= ibq3_ibq_buf1_sel_inst3
    ibf3_ibq_buf1_sel_hold <= ibq3_ibq_buf1_sel_hold
    ibf3_ibq_buf2_sel_inst0 <= ibq3_ibq_buf2_sel_inst0
    ibf3_ibq_buf2_sel_inst1 <= ibq3_ibq_buf2_sel_inst1
    ibf3_ibq_buf2_sel_inst2 <= ibq3_ibq_buf2_sel_inst2
    ibf3_ibq_buf2_sel_inst3 <= ibq3_ibq_buf2_sel_inst3
    ibf3_ibq_buf2_sel_hold <= ibq3_ibq_buf2_sel_hold
    ibf3_ibq_buf3_sel_inst0 <= ibq3_ibq_buf3_sel_inst0
    ibf3_ibq_buf3_sel_inst1 <= ibq3_ibq_buf3_sel_inst1
    ibf3_ibq_buf3_sel_inst2 <= ibq3_ibq_buf3_sel_inst2
    ibf3_ibq_buf3_sel_inst3 <= ibq3_ibq_buf3_sel_inst3
    ibf3_ibq_buf3_sel_hold <= ibq3_ibq_buf3_sel_hold
    ibf3_ibq_buf4_sel_inst0 <= ibq3_ibq_buf4_sel_inst0
    ibf3_ibq_buf4_sel_inst1 <= ibq3_ibq_buf4_sel_inst1
    ibf3_ibq_buf4_sel_inst2 <= ibq3_ibq_buf4_sel_inst2
    ibf3_ibq_buf4_sel_inst3 <= ibq3_ibq_buf4_sel_inst3
    ibf3_ibq_buf4_sel_hold <= ibq3_ibq_buf4_sel_hold
    ibf3_ibq_buf5_sel_inst0 <= ibq3_ibq_buf5_sel_inst0
    ibf3_ibq_buf5_sel_inst1 <= ibq3_ibq_buf5_sel_inst1
    ibf3_ibq_buf5_sel_inst2 <= ibq3_ibq_buf5_sel_inst2
    ibf3_ibq_buf5_sel_inst3 <= ibq3_ibq_buf5_sel_inst3
    ibf3_ibq_buf5_sel_hold <= ibq3_ibq_buf5_sel_hold
    ibf3_ibq_buf6_sel_inst0 <= ibq3_ibq_buf6_sel_inst0
    ibf3_ibq_buf6_sel_inst1 <= ibq3_ibq_buf6_sel_inst1
    ibf3_ibq_buf6_sel_inst2 <= ibq3_ibq_buf6_sel_inst2
    ibf3_ibq_buf6_sel_inst3 <= ibq3_ibq_buf6_sel_inst3
    ibf3_ibq_buf6_sel_hold <= ibq3_ibq_buf6_sel_hold
    ibf3_ibq_buf7_sel_inst0 <= ibq3_ibq_buf7_sel_inst0
    ibf3_ibq_buf7_sel_inst1 <= ibq3_ibq_buf7_sel_inst1
    ibf3_ibq_buf7_sel_inst2 <= ibq3_ibq_buf7_sel_inst2
    ibf3_ibq_buf7_sel_inst3 <= ibq3_ibq_buf7_sel_inst3
    ibf3_ibq_buf7_sel_hold <= ibq3_ibq_buf7_sel_hold
    ifu_buf0_inst3 <= ibf3_ifu_buf0_inst
    ibf4_pku_pick_p <= pku_pick_p[4]
    ibf4_ibq_buff_clken <= ibq4_ibq_buff_clken
    ibf4_ibq_ctl_clken <= ibq4_ibq_ctl_clken
    ibf4_ibq_buf0_sel_inst0_pick <= ibq4_ibq_buf0_sel_inst0_pick
    ibf4_ibq_buf0_sel_inst1_pick <= ibq4_ibq_buf0_sel_inst1_pick
    ibf4_ibq_buf0_sel_inst2_pick <= ibq4_ibq_buf0_sel_inst2_pick
    ibf4_ibq_buf0_sel_inst3_pick <= ibq4_ibq_buf0_sel_inst3_pick
    ibf4_ibq_buf0_sel_inst0_pick_ <= ibq4_ibq_buf0_sel_inst0_pick_
    ibf4_ibq_buf0_sel_inst1_pick_ <= ibq4_ibq_buf0_sel_inst1_pick_
    ibf4_ibq_buf0_sel_inst2_pick_ <= ibq4_ibq_buf0_sel_inst2_pick_
    ibf4_ibq_buf0_sel_inst3_pick_ <= ibq4_ibq_buf0_sel_inst3_pick_
    ibf4_ibq_buf0_sel_buf1 <= ibq4_ibq_buf0_sel_buf1
    ibf4_ibq_buf0_sel_buf2 <= ibq4_ibq_buf0_sel_buf2
    ibf4_ibq_buf0_sel_buf3 <= ibq4_ibq_buf0_sel_buf3
    ibf4_ibq_buf0_sel_buf4 <= ibq4_ibq_buf0_sel_buf4
    ibf4_ibq_buf0_sel_buf5 <= ibq4_ibq_buf0_sel_buf5
    ibf4_ibq_buf0_sel_buf6 <= ibq4_ibq_buf0_sel_buf6
    ibf4_ibq_buf0_sel_buf7 <= ibq4_ibq_buf0_sel_buf7
    ibf4_ibq_buf0_sel_hold_pick <= ibq4_ibq_buf0_sel_hold_pick
    ibf4_ibq_buf0_sel_hold_pick_ <= ibq4_ibq_buf0_sel_hold_pick_
    ibf4_ibq_buf0_sel_buf1to7_pick <= ibq4_ibq_buf0_sel_buf1to7_pick
    ibf4_ibq_buf0_sel_buf1to7_pick_ <= ibq4_ibq_buf0_sel_buf1to7_pick_
    ibf4_ibq_buf1_sel_inst0 <= ibq4_ibq_buf1_sel_inst0
    ibf4_ibq_buf1_sel_inst1 <= ibq4_ibq_buf1_sel_inst1
    ibf4_ibq_buf1_sel_inst2 <= ibq4_ibq_buf1_sel_inst2
    ibf4_ibq_buf1_sel_inst3 <= ibq4_ibq_buf1_sel_inst3
    ibf4_ibq_buf1_sel_hold <= ibq4_ibq_buf1_sel_hold
    ibf4_ibq_buf2_sel_inst0 <= ibq4_ibq_buf2_sel_inst0
    ibf4_ibq_buf2_sel_inst1 <= ibq4_ibq_buf2_sel_inst1
    ibf4_ibq_buf2_sel_inst2 <= ibq4_ibq_buf2_sel_inst2
    ibf4_ibq_buf2_sel_inst3 <= ibq4_ibq_buf2_sel_inst3
    ibf4_ibq_buf2_sel_hold <= ibq4_ibq_buf2_sel_hold
    ibf4_ibq_buf3_sel_inst0 <= ibq4_ibq_buf3_sel_inst0
    ibf4_ibq_buf3_sel_inst1 <= ibq4_ibq_buf3_sel_inst1
    ibf4_ibq_buf3_sel_inst2 <= ibq4_ibq_buf3_sel_inst2
    ibf4_ibq_buf3_sel_inst3 <= ibq4_ibq_buf3_sel_inst3
    ibf4_ibq_buf3_sel_hold <= ibq4_ibq_buf3_sel_hold
    ibf4_ibq_buf4_sel_inst0 <= ibq4_ibq_buf4_sel_inst0
    ibf4_ibq_buf4_sel_inst1 <= ibq4_ibq_buf4_sel_inst1
    ibf4_ibq_buf4_sel_inst2 <= ibq4_ibq_buf4_sel_inst2
    ibf4_ibq_buf4_sel_inst3 <= ibq4_ibq_buf4_sel_inst3
    ibf4_ibq_buf4_sel_hold <= ibq4_ibq_buf4_sel_hold
    ibf4_ibq_buf5_sel_inst0 <= ibq4_ibq_buf5_sel_inst0
    ibf4_ibq_buf5_sel_inst1 <= ibq4_ibq_buf5_sel_inst1
    ibf4_ibq_buf5_sel_inst2 <= ibq4_ibq_buf5_sel_inst2
    ibf4_ibq_buf5_sel_inst3 <= ibq4_ibq_buf5_sel_inst3
    ibf4_ibq_buf5_sel_hold <= ibq4_ibq_buf5_sel_hold
    ibf4_ibq_buf6_sel_inst0 <= ibq4_ibq_buf6_sel_inst0
    ibf4_ibq_buf6_sel_inst1 <= ibq4_ibq_buf6_sel_inst1
    ibf4_ibq_buf6_sel_inst2 <= ibq4_ibq_buf6_sel_inst2
    ibf4_ibq_buf6_sel_inst3 <= ibq4_ibq_buf6_sel_inst3
    ibf4_ibq_buf6_sel_hold <= ibq4_ibq_buf6_sel_hold
    ibf4_ibq_buf7_sel_inst0 <= ibq4_ibq_buf7_sel_inst0
    ibf4_ibq_buf7_sel_inst1 <= ibq4_ibq_buf7_sel_inst1
    ibf4_ibq_buf7_sel_inst2 <= ibq4_ibq_buf7_sel_inst2
    ibf4_ibq_buf7_sel_inst3 <= ibq4_ibq_buf7_sel_inst3
    ibf4_ibq_buf7_sel_hold <= ibq4_ibq_buf7_sel_hold
    ifu_buf0_inst4 <= ibf4_ifu_buf0_inst
    ibf5_pku_pick_p <= pku_pick_p[5]
    ibf5_ibq_buff_clken <= ibq5_ibq_buff_clken
    ibf5_ibq_ctl_clken <= ibq5_ibq_ctl_clken
    ibf5_ibq_buf0_sel_inst0_pick <= ibq5_ibq_buf0_sel_inst0_pick
    ibf5_ibq_buf0_sel_inst1_pick <= ibq5_ibq_buf0_sel_inst1_pick
    ibf5_ibq_buf0_sel_inst2_pick <= ibq5_ibq_buf0_sel_inst2_pick
    ibf5_ibq_buf0_sel_inst3_pick <= ibq5_ibq_buf0_sel_inst3_pick
    ibf5_ibq_buf0_sel_inst0_pick_ <= ibq5_ibq_buf0_sel_inst0_pick_
    ibf5_ibq_buf0_sel_inst1_pick_ <= ibq5_ibq_buf0_sel_inst1_pick_
    ibf5_ibq_buf0_sel_inst2_pick_ <= ibq5_ibq_buf0_sel_inst2_pick_
    ibf5_ibq_buf0_sel_inst3_pick_ <= ibq5_ibq_buf0_sel_inst3_pick_
    ibf5_ibq_buf0_sel_buf1 <= ibq5_ibq_buf0_sel_buf1
    ibf5_ibq_buf0_sel_buf2 <= ibq5_ibq_buf0_sel_buf2
    ibf5_ibq_buf0_sel_buf3 <= ibq5_ibq_buf0_sel_buf3
    ibf5_ibq_buf0_sel_buf4 <= ibq5_ibq_buf0_sel_buf4
    ibf5_ibq_buf0_sel_buf5 <= ibq5_ibq_buf0_sel_buf5
    ibf5_ibq_buf0_sel_buf6 <= ibq5_ibq_buf0_sel_buf6
    ibf5_ibq_buf0_sel_buf7 <= ibq5_ibq_buf0_sel_buf7
    ibf5_ibq_buf0_sel_hold_pick <= ibq5_ibq_buf0_sel_hold_pick
    ibf5_ibq_buf0_sel_hold_pick_ <= ibq5_ibq_buf0_sel_hold_pick_
    ibf5_ibq_buf0_sel_buf1to7_pick <= ibq5_ibq_buf0_sel_buf1to7_pick
    ibf5_ibq_buf0_sel_buf1to7_pick_ <= ibq5_ibq_buf0_sel_buf1to7_pick_
    ibf5_ibq_buf1_sel_inst0 <= ibq5_ibq_buf1_sel_inst0
    ibf5_ibq_buf1_sel_inst1 <= ibq5_ibq_buf1_sel_inst1
    ibf5_ibq_buf1_sel_inst2 <= ibq5_ibq_buf1_sel_inst2
    ibf5_ibq_buf1_sel_inst3 <= ibq5_ibq_buf1_sel_inst3
    ibf5_ibq_buf1_sel_hold <= ibq5_ibq_buf1_sel_hold
    ibf5_ibq_buf2_sel_inst0 <= ibq5_ibq_buf2_sel_inst0
    ibf5_ibq_buf2_sel_inst1 <= ibq5_ibq_buf2_sel_inst1
    ibf5_ibq_buf2_sel_inst2 <= ibq5_ibq_buf2_sel_inst2
    ibf5_ibq_buf2_sel_inst3 <= ibq5_ibq_buf2_sel_inst3
    ibf5_ibq_buf2_sel_hold <= ibq5_ibq_buf2_sel_hold
    ibf5_ibq_buf3_sel_inst0 <= ibq5_ibq_buf3_sel_inst0
    ibf5_ibq_buf3_sel_inst1 <= ibq5_ibq_buf3_sel_inst1
    ibf5_ibq_buf3_sel_inst2 <= ibq5_ibq_buf3_sel_inst2
    ibf5_ibq_buf3_sel_inst3 <= ibq5_ibq_buf3_sel_inst3
    ibf5_ibq_buf3_sel_hold <= ibq5_ibq_buf3_sel_hold
    ibf5_ibq_buf4_sel_inst0 <= ibq5_ibq_buf4_sel_inst0
    ibf5_ibq_buf4_sel_inst1 <= ibq5_ibq_buf4_sel_inst1
    ibf5_ibq_buf4_sel_inst2 <= ibq5_ibq_buf4_sel_inst2
    ibf5_ibq_buf4_sel_inst3 <= ibq5_ibq_buf4_sel_inst3
    ibf5_ibq_buf4_sel_hold <= ibq5_ibq_buf4_sel_hold
    ibf5_ibq_buf5_sel_inst0 <= ibq5_ibq_buf5_sel_inst0
    ibf5_ibq_buf5_sel_inst1 <= ibq5_ibq_buf5_sel_inst1
    ibf5_ibq_buf5_sel_inst2 <= ibq5_ibq_buf5_sel_inst2
    ibf5_ibq_buf5_sel_inst3 <= ibq5_ibq_buf5_sel_inst3
    ibf5_ibq_buf5_sel_hold <= ibq5_ibq_buf5_sel_hold
    ibf5_ibq_buf6_sel_inst0 <= ibq5_ibq_buf6_sel_inst0
    ibf5_ibq_buf6_sel_inst1 <= ibq5_ibq_buf6_sel_inst1
    ibf5_ibq_buf6_sel_inst2 <= ibq5_ibq_buf6_sel_inst2
    ibf5_ibq_buf6_sel_inst3 <= ibq5_ibq_buf6_sel_inst3
    ibf5_ibq_buf6_sel_hold <= ibq5_ibq_buf6_sel_hold
    ibf5_ibq_buf7_sel_inst0 <= ibq5_ibq_buf7_sel_inst0
    ibf5_ibq_buf7_sel_inst1 <= ibq5_ibq_buf7_sel_inst1
    ibf5_ibq_buf7_sel_inst2 <= ibq5_ibq_buf7_sel_inst2
    ibf5_ibq_buf7_sel_inst3 <= ibq5_ibq_buf7_sel_inst3
    ibf5_ibq_buf7_sel_hold <= ibq5_ibq_buf7_sel_hold
    ifu_buf0_inst5 <= ibf5_ifu_buf0_inst
    ibf6_pku_pick_p <= pku_pick_p[6]
    ibf6_ibq_buff_clken <= ibq6_ibq_buff_clken
    ibf6_ibq_ctl_clken <= ibq6_ibq_ctl_clken
    ibf6_ibq_buf0_sel_inst0_pick <= ibq6_ibq_buf0_sel_inst0_pick
    ibf6_ibq_buf0_sel_inst1_pick <= ibq6_ibq_buf0_sel_inst1_pick
    ibf6_ibq_buf0_sel_inst2_pick <= ibq6_ibq_buf0_sel_inst2_pick
    ibf6_ibq_buf0_sel_inst3_pick <= ibq6_ibq_buf0_sel_inst3_pick
    ibf6_ibq_buf0_sel_inst0_pick_ <= ibq6_ibq_buf0_sel_inst0_pick_
    ibf6_ibq_buf0_sel_inst1_pick_ <= ibq6_ibq_buf0_sel_inst1_pick_
    ibf6_ibq_buf0_sel_inst2_pick_ <= ibq6_ibq_buf0_sel_inst2_pick_
    ibf6_ibq_buf0_sel_inst3_pick_ <= ibq6_ibq_buf0_sel_inst3_pick_
    ibf6_ibq_buf0_sel_buf1 <= ibq6_ibq_buf0_sel_buf1
    ibf6_ibq_buf0_sel_buf2 <= ibq6_ibq_buf0_sel_buf2
    ibf6_ibq_buf0_sel_buf3 <= ibq6_ibq_buf0_sel_buf3
    ibf6_ibq_buf0_sel_buf4 <= ibq6_ibq_buf0_sel_buf4
    ibf6_ibq_buf0_sel_buf5 <= ibq6_ibq_buf0_sel_buf5
    ibf6_ibq_buf0_sel_buf6 <= ibq6_ibq_buf0_sel_buf6
    ibf6_ibq_buf0_sel_buf7 <= ibq6_ibq_buf0_sel_buf7
    ibf6_ibq_buf0_sel_hold_pick <= ibq6_ibq_buf0_sel_hold_pick
    ibf6_ibq_buf0_sel_hold_pick_ <= ibq6_ibq_buf0_sel_hold_pick_
    ibf6_ibq_buf0_sel_buf1to7_pick <= ibq6_ibq_buf0_sel_buf1to7_pick
    ibf6_ibq_buf0_sel_buf1to7_pick_ <= ibq6_ibq_buf0_sel_buf1to7_pick_
    ibf6_ibq_buf1_sel_inst0 <= ibq6_ibq_buf1_sel_inst0
    ibf6_ibq_buf1_sel_inst1 <= ibq6_ibq_buf1_sel_inst1
    ibf6_ibq_buf1_sel_inst2 <= ibq6_ibq_buf1_sel_inst2
    ibf6_ibq_buf1_sel_inst3 <= ibq6_ibq_buf1_sel_inst3
    ibf6_ibq_buf1_sel_hold <= ibq6_ibq_buf1_sel_hold
    ibf6_ibq_buf2_sel_inst0 <= ibq6_ibq_buf2_sel_inst0
    ibf6_ibq_buf2_sel_inst1 <= ibq6_ibq_buf2_sel_inst1
    ibf6_ibq_buf2_sel_inst2 <= ibq6_ibq_buf2_sel_inst2
    ibf6_ibq_buf2_sel_inst3 <= ibq6_ibq_buf2_sel_inst3
    ibf6_ibq_buf2_sel_hold <= ibq6_ibq_buf2_sel_hold
    ibf6_ibq_buf3_sel_inst0 <= ibq6_ibq_buf3_sel_inst0
    ibf6_ibq_buf3_sel_inst1 <= ibq6_ibq_buf3_sel_inst1
    ibf6_ibq_buf3_sel_inst2 <= ibq6_ibq_buf3_sel_inst2
    ibf6_ibq_buf3_sel_inst3 <= ibq6_ibq_buf3_sel_inst3
    ibf6_ibq_buf3_sel_hold <= ibq6_ibq_buf3_sel_hold
    ibf6_ibq_buf4_sel_inst0 <= ibq6_ibq_buf4_sel_inst0
    ibf6_ibq_buf4_sel_inst1 <= ibq6_ibq_buf4_sel_inst1
    ibf6_ibq_buf4_sel_inst2 <= ibq6_ibq_buf4_sel_inst2
    ibf6_ibq_buf4_sel_inst3 <= ibq6_ibq_buf4_sel_inst3
    ibf6_ibq_buf4_sel_hold <= ibq6_ibq_buf4_sel_hold
    ibf6_ibq_buf5_sel_inst0 <= ibq6_ibq_buf5_sel_inst0
    ibf6_ibq_buf5_sel_inst1 <= ibq6_ibq_buf5_sel_inst1
    ibf6_ibq_buf5_sel_inst2 <= ibq6_ibq_buf5_sel_inst2
    ibf6_ibq_buf5_sel_inst3 <= ibq6_ibq_buf5_sel_inst3
    ibf6_ibq_buf5_sel_hold <= ibq6_ibq_buf5_sel_hold
    ibf6_ibq_buf6_sel_inst0 <= ibq6_ibq_buf6_sel_inst0
    ibf6_ibq_buf6_sel_inst1 <= ibq6_ibq_buf6_sel_inst1
    ibf6_ibq_buf6_sel_inst2 <= ibq6_ibq_buf6_sel_inst2
    ibf6_ibq_buf6_sel_inst3 <= ibq6_ibq_buf6_sel_inst3
    ibf6_ibq_buf6_sel_hold <= ibq6_ibq_buf6_sel_hold
    ibf6_ibq_buf7_sel_inst0 <= ibq6_ibq_buf7_sel_inst0
    ibf6_ibq_buf7_sel_inst1 <= ibq6_ibq_buf7_sel_inst1
    ibf6_ibq_buf7_sel_inst2 <= ibq6_ibq_buf7_sel_inst2
    ibf6_ibq_buf7_sel_inst3 <= ibq6_ibq_buf7_sel_inst3
    ibf6_ibq_buf7_sel_hold <= ibq6_ibq_buf7_sel_hold
    ifu_buf0_inst6 <= ibf6_ifu_buf0_inst
    ibf7_pku_pick_p <= pku_pick_p[7]
    ibf7_ibq_buff_clken <= ibq7_ibq_buff_clken
    ibf7_ibq_ctl_clken <= ibq7_ibq_ctl_clken
    ibf7_ibq_buf0_sel_inst0_pick <= ibq7_ibq_buf0_sel_inst0_pick
    ibf7_ibq_buf0_sel_inst1_pick <= ibq7_ibq_buf0_sel_inst1_pick
    ibf7_ibq_buf0_sel_inst2_pick <= ibq7_ibq_buf0_sel_inst2_pick
    ibf7_ibq_buf0_sel_inst3_pick <= ibq7_ibq_buf0_sel_inst3_pick
    ibf7_ibq_buf0_sel_inst0_pick_ <= ibq7_ibq_buf0_sel_inst0_pick_
    ibf7_ibq_buf0_sel_inst1_pick_ <= ibq7_ibq_buf0_sel_inst1_pick_
    ibf7_ibq_buf0_sel_inst2_pick_ <= ibq7_ibq_buf0_sel_inst2_pick_
    ibf7_ibq_buf0_sel_inst3_pick_ <= ibq7_ibq_buf0_sel_inst3_pick_
    ibf7_ibq_buf0_sel_buf1 <= ibq7_ibq_buf0_sel_buf1
    ibf7_ibq_buf0_sel_buf2 <= ibq7_ibq_buf0_sel_buf2
    ibf7_ibq_buf0_sel_buf3 <= ibq7_ibq_buf0_sel_buf3
    ibf7_ibq_buf0_sel_buf4 <= ibq7_ibq_buf0_sel_buf4
    ibf7_ibq_buf0_sel_buf5 <= ibq7_ibq_buf0_sel_buf5
    ibf7_ibq_buf0_sel_buf6 <= ibq7_ibq_buf0_sel_buf6
    ibf7_ibq_buf0_sel_buf7 <= ibq7_ibq_buf0_sel_buf7
    ibf7_ibq_buf0_sel_hold_pick <= ibq7_ibq_buf0_sel_hold_pick
    ibf7_ibq_buf0_sel_hold_pick_ <= ibq7_ibq_buf0_sel_hold_pick_
    ibf7_ibq_buf0_sel_buf1to7_pick <= ibq7_ibq_buf0_sel_buf1to7_pick
    ibf7_ibq_buf0_sel_buf1to7_pick_ <= ibq7_ibq_buf0_sel_buf1to7_pick_
    ibf7_ibq_buf1_sel_inst0 <= ibq7_ibq_buf1_sel_inst0
    ibf7_ibq_buf1_sel_inst1 <= ibq7_ibq_buf1_sel_inst1
    ibf7_ibq_buf1_sel_inst2 <= ibq7_ibq_buf1_sel_inst2
    ibf7_ibq_buf1_sel_inst3 <= ibq7_ibq_buf1_sel_inst3
    ibf7_ibq_buf1_sel_hold <= ibq7_ibq_buf1_sel_hold
    ibf7_ibq_buf2_sel_inst0 <= ibq7_ibq_buf2_sel_inst0
    ibf7_ibq_buf2_sel_inst1 <= ibq7_ibq_buf2_sel_inst1
    ibf7_ibq_buf2_sel_inst2 <= ibq7_ibq_buf2_sel_inst2
    ibf7_ibq_buf2_sel_inst3 <= ibq7_ibq_buf2_sel_inst3
    ibf7_ibq_buf2_sel_hold <= ibq7_ibq_buf2_sel_hold
    ibf7_ibq_buf3_sel_inst0 <= ibq7_ibq_buf3_sel_inst0
    ibf7_ibq_buf3_sel_inst1 <= ibq7_ibq_buf3_sel_inst1
    ibf7_ibq_buf3_sel_inst2 <= ibq7_ibq_buf3_sel_inst2
    ibf7_ibq_buf3_sel_inst3 <= ibq7_ibq_buf3_sel_inst3
    ibf7_ibq_buf3_sel_hold <= ibq7_ibq_buf3_sel_hold
    ibf7_ibq_buf4_sel_inst0 <= ibq7_ibq_buf4_sel_inst0
    ibf7_ibq_buf4_sel_inst1 <= ibq7_ibq_buf4_sel_inst1
    ibf7_ibq_buf4_sel_inst2 <= ibq7_ibq_buf4_sel_inst2
    ibf7_ibq_buf4_sel_inst3 <= ibq7_ibq_buf4_sel_inst3
    ibf7_ibq_buf4_sel_hold <= ibq7_ibq_buf4_sel_hold
    ibf7_ibq_buf5_sel_inst0 <= ibq7_ibq_buf5_sel_inst0
    ibf7_ibq_buf5_sel_inst1 <= ibq7_ibq_buf5_sel_inst1
    ibf7_ibq_buf5_sel_inst2 <= ibq7_ibq_buf5_sel_inst2
    ibf7_ibq_buf5_sel_inst3 <= ibq7_ibq_buf5_sel_inst3
    ibf7_ibq_buf5_sel_hold <= ibq7_ibq_buf5_sel_hold
    ibf7_ibq_buf6_sel_inst0 <= ibq7_ibq_buf6_sel_inst0
    ibf7_ibq_buf6_sel_inst1 <= ibq7_ibq_buf6_sel_inst1
    ibf7_ibq_buf6_sel_inst2 <= ibq7_ibq_buf6_sel_inst2
    ibf7_ibq_buf6_sel_inst3 <= ibq7_ibq_buf6_sel_inst3
    ibf7_ibq_buf6_sel_hold <= ibq7_ibq_buf6_sel_hold
    ibf7_ibq_buf7_sel_inst0 <= ibq7_ibq_buf7_sel_inst0
    ibf7_ibq_buf7_sel_inst1 <= ibq7_ibq_buf7_sel_inst1
    ibf7_ibq_buf7_sel_inst2 <= ibq7_ibq_buf7_sel_inst2
    ibf7_ibq_buf7_sel_inst3 <= ibq7_ibq_buf7_sel_inst3
    ibf7_ibq_buf7_sel_hold <= ibq7_ibq_buf7_sel_hold
    ifu_buf0_inst7 <= ibf7_ifu_buf0_inst
    ibq0_pku_flush_buffer0 <= pku_flush_buffer0[0]
    ibq0_pku_flush_upper_buffer <= pku_flush_upper_buffer[0]
    ibq0_ftu_fetch_thr_c <= ftu_fetch_thr_c[0]
    ibq0_pku_pick_p <= pku_pick_p[0]
    ibq0_ftu_buffer_wr_en_f <= ftu_buffer_wr_en_f[0]
    ibq0_ftu_redirect_bf <= ftu_ibu_redirect_bf[0]
    ibq1_pku_flush_buffer0 <= pku_flush_buffer0[1]
    ibq1_pku_flush_upper_buffer <= pku_flush_upper_buffer[1]
    ibq1_ftu_fetch_thr_c <= ftu_fetch_thr_c[1]
    ibq1_pku_pick_p <= pku_pick_p[1]
    ibq1_ftu_buffer_wr_en_f <= ftu_buffer_wr_en_f[1]
    ibq1_ftu_redirect_bf <= ftu_ibu_redirect_bf[1]
    ibq2_pku_flush_buffer0 <= pku_flush_buffer0[2]
    ibq2_pku_flush_upper_buffer <= pku_flush_upper_buffer[2]
    ibq2_ftu_fetch_thr_c <= ftu_fetch_thr_c[2]
    ibq2_pku_pick_p <= pku_pick_p[2]
    ibq2_ftu_buffer_wr_en_f <= ftu_buffer_wr_en_f[2]
    ibq2_ftu_redirect_bf <= ftu_ibu_redirect_bf[2]
    ibq3_pku_flush_buffer0 <= pku_flush_buffer0[3]
    ibq3_pku_flush_upper_buffer <= pku_flush_upper_buffer[3]
    ibq3_ftu_fetch_thr_c <= ftu_fetch_thr_c[3]
    ibq3_pku_pick_p <= pku_pick_p[3]
    ibq3_ftu_buffer_wr_en_f <= ftu_buffer_wr_en_f[3]
    ibq3_ftu_redirect_bf <= ftu_ibu_redirect_bf[3]
    ibq4_pku_flush_buffer0 <= pku_flush_buffer0[4]
    ibq4_pku_flush_upper_buffer <= pku_flush_upper_buffer[4]
    ibq4_ftu_fetch_thr_c <= ftu_fetch_thr_c[4]
    ibq4_pku_pick_p <= pku_pick_p[4]
    ibq4_ftu_buffer_wr_en_f <= ftu_buffer_wr_en_f[4]
    ibq4_ftu_redirect_bf <= ftu_ibu_redirect_bf[4]
    ibq5_pku_flush_buffer0 <= pku_flush_buffer0[5]
    ibq5_pku_flush_upper_buffer <= pku_flush_upper_buffer[5]
    ibq5_ftu_fetch_thr_c <= ftu_fetch_thr_c[5]
    ibq5_pku_pick_p <= pku_pick_p[5]
    ibq5_ftu_buffer_wr_en_f <= ftu_buffer_wr_en_f[5]
    ibq5_ftu_redirect_bf <= ftu_ibu_redirect_bf[5]
    ibq6_pku_flush_buffer0 <= pku_flush_buffer0[6]
    ibq6_pku_flush_upper_buffer <= pku_flush_upper_buffer[6]
    ibq6_ftu_fetch_thr_c <= ftu_fetch_thr_c[6]
    ibq6_pku_pick_p <= pku_pick_p[6]
    ibq6_ftu_buffer_wr_en_f <= ftu_buffer_wr_en_f[6]
    ibq6_ftu_redirect_bf <= ftu_ibu_redirect_bf[6]
    ibq7_pku_flush_buffer0 <= pku_flush_buffer0[7]
    ibq7_pku_flush_upper_buffer <= pku_flush_upper_buffer[7]
    ibq7_ftu_fetch_thr_c <= ftu_fetch_thr_c[7]
    ibq7_pku_pick_p <= pku_pick_p[7]
    ibq7_ftu_buffer_wr_en_f <= ftu_buffer_wr_en_f[7]
    ibq7_ftu_redirect_bf <= ftu_ibu_redirect_bf[7]
    ifu_buf0_valid_p <= cat(
      ibq7_ifu_buf0_valid_p, ibq6_ifu_buf0_valid_p, ibq5_ifu_buf0_valid_p, ibq4_ifu_buf0_valid_p,
      ibq3_ifu_buf0_valid_p, ibq2_ifu_buf0_valid_p, ibq1_ifu_buf0_valid_p, ibq0_ifu_buf0_valid_p
    )
    ifu_upper_buffer_valid_p <= cat(
      ibq7_ifu_upper_buffer_valid_p, ibq6_ifu_upper_buffer_valid_p, ibq5_ifu_upper_buffer_valid_p,
      ibq4_ifu_upper_buffer_valid_p, ibq3_ifu_upper_buffer_valid_p, ibq2_ifu_upper_buffer_valid_p,
      ibq1_ifu_upper_buffer_valid_p, ibq0_ifu_upper_buffer_valid_p
    )
    ibu_empty <= cat(
      ibq7_ibu_empty, ibq6_ibu_empty, ibq5_ibu_empty, ibq4_ibu_empty, ibq3_ibu_empty, ibq2_ibu_empty,
      ibq1_ibu_empty, ibq0_ibu_empty
    )
    ibu_room_4ormore <= cat(
      ibq7_ibu_room_4ormore, ibq6_ibu_room_4ormore, ibq5_ibu_room_4ormore, ibq4_ibu_room_4ormore,
      ibq3_ibu_room_4ormore, ibq2_ibu_room_4ormore, ibq1_ibu_room_4ormore, ibq0_ibu_room_4ormore
    )
    ibq_buff_clken <= cat(
      ibq7_ibq_buff_clken, ibq6_ibq_buff_clken, ibq5_ibq_buff_clken, ibq4_ibq_buff_clken,
      ibq3_ibq_buff_clken, ibq2_ibq_buff_clken, ibq1_ibq_buff_clken, ibq0_ibq_buff_clken
    )
    ibq_ctl_clken <= cat(
      ibq7_ibq_ctl_clken, ibq6_ibq_ctl_clken, ibq5_ibq_ctl_clken, ibq4_ibq_ctl_clken,
      ibq3_ibq_ctl_clken, ibq2_ibq_ctl_clken, ibq1_ibq_ctl_clken, ibq0_ibq_ctl_clken
    )
    ibq_buf0_sel_inst0_pick <= cat(
      ibq7_ibq_buf0_sel_inst0_pick, ibq6_ibq_buf0_sel_inst0_pick, ibq5_ibq_buf0_sel_inst0_pick,
      ibq4_ibq_buf0_sel_inst0_pick, ibq3_ibq_buf0_sel_inst0_pick, ibq2_ibq_buf0_sel_inst0_pick,
      ibq1_ibq_buf0_sel_inst0_pick, ibq0_ibq_buf0_sel_inst0_pick
    )
    ibq_buf0_sel_inst0_pick_ <= cat(
      ibq7_ibq_buf0_sel_inst0_pick_, ibq6_ibq_buf0_sel_inst0_pick_, ibq5_ibq_buf0_sel_inst0_pick_,
      ibq4_ibq_buf0_sel_inst0_pick_, ibq3_ibq_buf0_sel_inst0_pick_, ibq2_ibq_buf0_sel_inst0_pick_,
      ibq1_ibq_buf0_sel_inst0_pick_, ibq0_ibq_buf0_sel_inst0_pick_
    )
    ibq_buf0_sel_inst1_pick <= cat(
      ibq7_ibq_buf0_sel_inst1_pick, ibq6_ibq_buf0_sel_inst1_pick, ibq5_ibq_buf0_sel_inst1_pick,
      ibq4_ibq_buf0_sel_inst1_pick, ibq3_ibq_buf0_sel_inst1_pick, ibq2_ibq_buf0_sel_inst1_pick,
      ibq1_ibq_buf0_sel_inst1_pick, ibq0_ibq_buf0_sel_inst1_pick
    )
    ibq_buf0_sel_inst1_pick_ <= cat(
      ibq7_ibq_buf0_sel_inst1_pick_, ibq6_ibq_buf0_sel_inst1_pick_, ibq5_ibq_buf0_sel_inst1_pick_,
      ibq4_ibq_buf0_sel_inst1_pick_, ibq3_ibq_buf0_sel_inst1_pick_, ibq2_ibq_buf0_sel_inst1_pick_,
      ibq1_ibq_buf0_sel_inst1_pick_, ibq0_ibq_buf0_sel_inst1_pick_
    )
    ibq_buf0_sel_inst2_pick <= cat(
      ibq7_ibq_buf0_sel_inst2_pick, ibq6_ibq_buf0_sel_inst2_pick, ibq5_ibq_buf0_sel_inst2_pick,
      ibq4_ibq_buf0_sel_inst2_pick, ibq3_ibq_buf0_sel_inst2_pick, ibq2_ibq_buf0_sel_inst2_pick,
      ibq1_ibq_buf0_sel_inst2_pick, ibq0_ibq_buf0_sel_inst2_pick
    )
    ibq_buf0_sel_inst2_pick_ <= cat(
      ibq7_ibq_buf0_sel_inst2_pick_, ibq6_ibq_buf0_sel_inst2_pick_, ibq5_ibq_buf0_sel_inst2_pick_,
      ibq4_ibq_buf0_sel_inst2_pick_, ibq3_ibq_buf0_sel_inst2_pick_, ibq2_ibq_buf0_sel_inst2_pick_,
      ibq1_ibq_buf0_sel_inst2_pick_, ibq0_ibq_buf0_sel_inst2_pick_
    )
    ibq_buf0_sel_inst3_pick <= cat(
      ibq7_ibq_buf0_sel_inst3_pick, ibq6_ibq_buf0_sel_inst3_pick, ibq5_ibq_buf0_sel_inst3_pick,
      ibq4_ibq_buf0_sel_inst3_pick, ibq3_ibq_buf0_sel_inst3_pick, ibq2_ibq_buf0_sel_inst3_pick,
      ibq1_ibq_buf0_sel_inst3_pick, ibq0_ibq_buf0_sel_inst3_pick
    )
    ibq_buf0_sel_inst3_pick_ <= cat(
      ibq7_ibq_buf0_sel_inst3_pick_, ibq6_ibq_buf0_sel_inst3_pick_, ibq5_ibq_buf0_sel_inst3_pick_,
      ibq4_ibq_buf0_sel_inst3_pick_, ibq3_ibq_buf0_sel_inst3_pick_, ibq2_ibq_buf0_sel_inst3_pick_,
      ibq1_ibq_buf0_sel_inst3_pick_, ibq0_ibq_buf0_sel_inst3_pick_
    )
    ibq_buf0_sel_buf1 <= cat(
      ibq7_ibq_buf0_sel_buf1, ibq6_ibq_buf0_sel_buf1, ibq5_ibq_buf0_sel_buf1, ibq4_ibq_buf0_sel_buf1,
      ibq3_ibq_buf0_sel_buf1, ibq2_ibq_buf0_sel_buf1, ibq1_ibq_buf0_sel_buf1, ibq0_ibq_buf0_sel_buf1
    )
    ibq_buf0_sel_buf2 <= cat(
      ibq7_ibq_buf0_sel_buf2, ibq6_ibq_buf0_sel_buf2, ibq5_ibq_buf0_sel_buf2, ibq4_ibq_buf0_sel_buf2,
      ibq3_ibq_buf0_sel_buf2, ibq2_ibq_buf0_sel_buf2, ibq1_ibq_buf0_sel_buf2, ibq0_ibq_buf0_sel_buf2
    )
    ibq_buf0_sel_buf3 <= cat(
      ibq7_ibq_buf0_sel_buf3, ibq6_ibq_buf0_sel_buf3, ibq5_ibq_buf0_sel_buf3, ibq4_ibq_buf0_sel_buf3,
      ibq3_ibq_buf0_sel_buf3, ibq2_ibq_buf0_sel_buf3, ibq1_ibq_buf0_sel_buf3, ibq0_ibq_buf0_sel_buf3
    )
    ibq_buf0_sel_buf4 <= cat(
      ibq7_ibq_buf0_sel_buf4, ibq6_ibq_buf0_sel_buf4, ibq5_ibq_buf0_sel_buf4, ibq4_ibq_buf0_sel_buf4,
      ibq3_ibq_buf0_sel_buf4, ibq2_ibq_buf0_sel_buf4, ibq1_ibq_buf0_sel_buf4, ibq0_ibq_buf0_sel_buf4
    )
    ibq_buf0_sel_buf5 <= cat(
      ibq7_ibq_buf0_sel_buf5, ibq6_ibq_buf0_sel_buf5, ibq5_ibq_buf0_sel_buf5, ibq4_ibq_buf0_sel_buf5,
      ibq3_ibq_buf0_sel_buf5, ibq2_ibq_buf0_sel_buf5, ibq1_ibq_buf0_sel_buf5, ibq0_ibq_buf0_sel_buf5
    )
    ibq_buf0_sel_buf6 <= cat(
      ibq7_ibq_buf0_sel_buf6, ibq6_ibq_buf0_sel_buf6, ibq5_ibq_buf0_sel_buf6, ibq4_ibq_buf0_sel_buf6,
      ibq3_ibq_buf0_sel_buf6, ibq2_ibq_buf0_sel_buf6, ibq1_ibq_buf0_sel_buf6, ibq0_ibq_buf0_sel_buf6
    )
    ibq_buf0_sel_buf7 <= cat(
      ibq7_ibq_buf0_sel_buf7, ibq6_ibq_buf0_sel_buf7, ibq5_ibq_buf0_sel_buf7, ibq4_ibq_buf0_sel_buf7,
      ibq3_ibq_buf0_sel_buf7, ibq2_ibq_buf0_sel_buf7, ibq1_ibq_buf0_sel_buf7, ibq0_ibq_buf0_sel_buf7
    )
    ibq_buf0_sel_hold_pick <= cat(
      ibq7_ibq_buf0_sel_hold_pick, ibq6_ibq_buf0_sel_hold_pick, ibq5_ibq_buf0_sel_hold_pick,
      ibq4_ibq_buf0_sel_hold_pick, ibq3_ibq_buf0_sel_hold_pick, ibq2_ibq_buf0_sel_hold_pick,
      ibq1_ibq_buf0_sel_hold_pick, ibq0_ibq_buf0_sel_hold_pick
    )
    ibq_buf0_sel_hold_pick_ <= cat(
      ibq7_ibq_buf0_sel_hold_pick_, ibq6_ibq_buf0_sel_hold_pick_, ibq5_ibq_buf0_sel_hold_pick_,
      ibq4_ibq_buf0_sel_hold_pick_, ibq3_ibq_buf0_sel_hold_pick_, ibq2_ibq_buf0_sel_hold_pick_,
      ibq1_ibq_buf0_sel_hold_pick_, ibq0_ibq_buf0_sel_hold_pick_
    )
    ibq_buf0_sel_buf1to7_pick <= cat(
      ibq7_ibq_buf0_sel_buf1to7_pick, ibq6_ibq_buf0_sel_buf1to7_pick, ibq5_ibq_buf0_sel_buf1to7_pick,
      ibq4_ibq_buf0_sel_buf1to7_pick, ibq3_ibq_buf0_sel_buf1to7_pick, ibq2_ibq_buf0_sel_buf1to7_pick,
      ibq1_ibq_buf0_sel_buf1to7_pick, ibq0_ibq_buf0_sel_buf1to7_pick
    )
    ibq_buf0_sel_buf1to7_pick_ <= cat(
      ibq7_ibq_buf0_sel_buf1to7_pick_, ibq6_ibq_buf0_sel_buf1to7_pick_,
      ibq5_ibq_buf0_sel_buf1to7_pick_, ibq4_ibq_buf0_sel_buf1to7_pick_,
      ibq3_ibq_buf0_sel_buf1to7_pick_, ibq2_ibq_buf0_sel_buf1to7_pick_,
      ibq1_ibq_buf0_sel_buf1to7_pick_, ibq0_ibq_buf0_sel_buf1to7_pick_
    )
    ibq_buf1_sel_inst0 <= cat(
      ibq7_ibq_buf1_sel_inst0, ibq6_ibq_buf1_sel_inst0, ibq5_ibq_buf1_sel_inst0,
      ibq4_ibq_buf1_sel_inst0, ibq3_ibq_buf1_sel_inst0, ibq2_ibq_buf1_sel_inst0,
      ibq1_ibq_buf1_sel_inst0, ibq0_ibq_buf1_sel_inst0
    )
    ibq_buf1_sel_inst1 <= cat(
      ibq7_ibq_buf1_sel_inst1, ibq6_ibq_buf1_sel_inst1, ibq5_ibq_buf1_sel_inst1,
      ibq4_ibq_buf1_sel_inst1, ibq3_ibq_buf1_sel_inst1, ibq2_ibq_buf1_sel_inst1,
      ibq1_ibq_buf1_sel_inst1, ibq0_ibq_buf1_sel_inst1
    )
    ibq_buf1_sel_inst2 <= cat(
      ibq7_ibq_buf1_sel_inst2, ibq6_ibq_buf1_sel_inst2, ibq5_ibq_buf1_sel_inst2,
      ibq4_ibq_buf1_sel_inst2, ibq3_ibq_buf1_sel_inst2, ibq2_ibq_buf1_sel_inst2,
      ibq1_ibq_buf1_sel_inst2, ibq0_ibq_buf1_sel_inst2
    )
    ibq_buf1_sel_inst3 <= cat(
      ibq7_ibq_buf1_sel_inst3, ibq6_ibq_buf1_sel_inst3, ibq5_ibq_buf1_sel_inst3,
      ibq4_ibq_buf1_sel_inst3, ibq3_ibq_buf1_sel_inst3, ibq2_ibq_buf1_sel_inst3,
      ibq1_ibq_buf1_sel_inst3, ibq0_ibq_buf1_sel_inst3
    )
    ibq_buf1_sel_hold <= cat(
      ibq7_ibq_buf1_sel_hold, ibq6_ibq_buf1_sel_hold, ibq5_ibq_buf1_sel_hold, ibq4_ibq_buf1_sel_hold,
      ibq3_ibq_buf1_sel_hold, ibq2_ibq_buf1_sel_hold, ibq1_ibq_buf1_sel_hold, ibq0_ibq_buf1_sel_hold
    )
    ibq_buf2_sel_inst0 <= cat(
      ibq7_ibq_buf2_sel_inst0, ibq6_ibq_buf2_sel_inst0, ibq5_ibq_buf2_sel_inst0,
      ibq4_ibq_buf2_sel_inst0, ibq3_ibq_buf2_sel_inst0, ibq2_ibq_buf2_sel_inst0,
      ibq1_ibq_buf2_sel_inst0, ibq0_ibq_buf2_sel_inst0
    )
    ibq_buf2_sel_inst1 <= cat(
      ibq7_ibq_buf2_sel_inst1, ibq6_ibq_buf2_sel_inst1, ibq5_ibq_buf2_sel_inst1,
      ibq4_ibq_buf2_sel_inst1, ibq3_ibq_buf2_sel_inst1, ibq2_ibq_buf2_sel_inst1,
      ibq1_ibq_buf2_sel_inst1, ibq0_ibq_buf2_sel_inst1
    )
    ibq_buf2_sel_inst2 <= cat(
      ibq7_ibq_buf2_sel_inst2, ibq6_ibq_buf2_sel_inst2, ibq5_ibq_buf2_sel_inst2,
      ibq4_ibq_buf2_sel_inst2, ibq3_ibq_buf2_sel_inst2, ibq2_ibq_buf2_sel_inst2,
      ibq1_ibq_buf2_sel_inst2, ibq0_ibq_buf2_sel_inst2
    )
    ibq_buf2_sel_inst3 <= cat(
      ibq7_ibq_buf2_sel_inst3, ibq6_ibq_buf2_sel_inst3, ibq5_ibq_buf2_sel_inst3,
      ibq4_ibq_buf2_sel_inst3, ibq3_ibq_buf2_sel_inst3, ibq2_ibq_buf2_sel_inst3,
      ibq1_ibq_buf2_sel_inst3, ibq0_ibq_buf2_sel_inst3
    )
    ibq_buf2_sel_hold <= cat(
      ibq7_ibq_buf2_sel_hold, ibq6_ibq_buf2_sel_hold, ibq5_ibq_buf2_sel_hold, ibq4_ibq_buf2_sel_hold,
      ibq3_ibq_buf2_sel_hold, ibq2_ibq_buf2_sel_hold, ibq1_ibq_buf2_sel_hold, ibq0_ibq_buf2_sel_hold
    )
    ibq_buf3_sel_inst0 <= cat(
      ibq7_ibq_buf3_sel_inst0, ibq6_ibq_buf3_sel_inst0, ibq5_ibq_buf3_sel_inst0,
      ibq4_ibq_buf3_sel_inst0, ibq3_ibq_buf3_sel_inst0, ibq2_ibq_buf3_sel_inst0,
      ibq1_ibq_buf3_sel_inst0, ibq0_ibq_buf3_sel_inst0
    )
    ibq_buf3_sel_inst1 <= cat(
      ibq7_ibq_buf3_sel_inst1, ibq6_ibq_buf3_sel_inst1, ibq5_ibq_buf3_sel_inst1,
      ibq4_ibq_buf3_sel_inst1, ibq3_ibq_buf3_sel_inst1, ibq2_ibq_buf3_sel_inst1,
      ibq1_ibq_buf3_sel_inst1, ibq0_ibq_buf3_sel_inst1
    )
    ibq_buf3_sel_inst2 <= cat(
      ibq7_ibq_buf3_sel_inst2, ibq6_ibq_buf3_sel_inst2, ibq5_ibq_buf3_sel_inst2,
      ibq4_ibq_buf3_sel_inst2, ibq3_ibq_buf3_sel_inst2, ibq2_ibq_buf3_sel_inst2,
      ibq1_ibq_buf3_sel_inst2, ibq0_ibq_buf3_sel_inst2
    )
    ibq_buf3_sel_inst3 <= cat(
      ibq7_ibq_buf3_sel_inst3, ibq6_ibq_buf3_sel_inst3, ibq5_ibq_buf3_sel_inst3,
      ibq4_ibq_buf3_sel_inst3, ibq3_ibq_buf3_sel_inst3, ibq2_ibq_buf3_sel_inst3,
      ibq1_ibq_buf3_sel_inst3, ibq0_ibq_buf3_sel_inst3
    )
    ibq_buf3_sel_hold <= cat(
      ibq7_ibq_buf3_sel_hold, ibq6_ibq_buf3_sel_hold, ibq5_ibq_buf3_sel_hold, ibq4_ibq_buf3_sel_hold,
      ibq3_ibq_buf3_sel_hold, ibq2_ibq_buf3_sel_hold, ibq1_ibq_buf3_sel_hold, ibq0_ibq_buf3_sel_hold
    )
    ibq_buf4_sel_inst0 <= cat(
      ibq7_ibq_buf4_sel_inst0, ibq6_ibq_buf4_sel_inst0, ibq5_ibq_buf4_sel_inst0,
      ibq4_ibq_buf4_sel_inst0, ibq3_ibq_buf4_sel_inst0, ibq2_ibq_buf4_sel_inst0,
      ibq1_ibq_buf4_sel_inst0, ibq0_ibq_buf4_sel_inst0
    )
    ibq_buf4_sel_inst1 <= cat(
      ibq7_ibq_buf4_sel_inst1, ibq6_ibq_buf4_sel_inst1, ibq5_ibq_buf4_sel_inst1,
      ibq4_ibq_buf4_sel_inst1, ibq3_ibq_buf4_sel_inst1, ibq2_ibq_buf4_sel_inst1,
      ibq1_ibq_buf4_sel_inst1, ibq0_ibq_buf4_sel_inst1
    )
    ibq_buf4_sel_inst2 <= cat(
      ibq7_ibq_buf4_sel_inst2, ibq6_ibq_buf4_sel_inst2, ibq5_ibq_buf4_sel_inst2,
      ibq4_ibq_buf4_sel_inst2, ibq3_ibq_buf4_sel_inst2, ibq2_ibq_buf4_sel_inst2,
      ibq1_ibq_buf4_sel_inst2, ibq0_ibq_buf4_sel_inst2
    )
    ibq_buf4_sel_inst3 <= cat(
      ibq7_ibq_buf4_sel_inst3, ibq6_ibq_buf4_sel_inst3, ibq5_ibq_buf4_sel_inst3,
      ibq4_ibq_buf4_sel_inst3, ibq3_ibq_buf4_sel_inst3, ibq2_ibq_buf4_sel_inst3,
      ibq1_ibq_buf4_sel_inst3, ibq0_ibq_buf4_sel_inst3
    )
    ibq_buf4_sel_hold <= cat(
      ibq7_ibq_buf4_sel_hold, ibq6_ibq_buf4_sel_hold, ibq5_ibq_buf4_sel_hold, ibq4_ibq_buf4_sel_hold,
      ibq3_ibq_buf4_sel_hold, ibq2_ibq_buf4_sel_hold, ibq1_ibq_buf4_sel_hold, ibq0_ibq_buf4_sel_hold
    )
    ibq_buf5_sel_inst0 <= cat(
      ibq7_ibq_buf5_sel_inst0, ibq6_ibq_buf5_sel_inst0, ibq5_ibq_buf5_sel_inst0,
      ibq4_ibq_buf5_sel_inst0, ibq3_ibq_buf5_sel_inst0, ibq2_ibq_buf5_sel_inst0,
      ibq1_ibq_buf5_sel_inst0, ibq0_ibq_buf5_sel_inst0
    )
    ibq_buf5_sel_inst1 <= cat(
      ibq7_ibq_buf5_sel_inst1, ibq6_ibq_buf5_sel_inst1, ibq5_ibq_buf5_sel_inst1,
      ibq4_ibq_buf5_sel_inst1, ibq3_ibq_buf5_sel_inst1, ibq2_ibq_buf5_sel_inst1,
      ibq1_ibq_buf5_sel_inst1, ibq0_ibq_buf5_sel_inst1
    )
    ibq_buf5_sel_inst2 <= cat(
      ibq7_ibq_buf5_sel_inst2, ibq6_ibq_buf5_sel_inst2, ibq5_ibq_buf5_sel_inst2,
      ibq4_ibq_buf5_sel_inst2, ibq3_ibq_buf5_sel_inst2, ibq2_ibq_buf5_sel_inst2,
      ibq1_ibq_buf5_sel_inst2, ibq0_ibq_buf5_sel_inst2
    )
    ibq_buf5_sel_inst3 <= cat(
      ibq7_ibq_buf5_sel_inst3, ibq6_ibq_buf5_sel_inst3, ibq5_ibq_buf5_sel_inst3,
      ibq4_ibq_buf5_sel_inst3, ibq3_ibq_buf5_sel_inst3, ibq2_ibq_buf5_sel_inst3,
      ibq1_ibq_buf5_sel_inst3, ibq0_ibq_buf5_sel_inst3
    )
    ibq_buf5_sel_hold <= cat(
      ibq7_ibq_buf5_sel_hold, ibq6_ibq_buf5_sel_hold, ibq5_ibq_buf5_sel_hold, ibq4_ibq_buf5_sel_hold,
      ibq3_ibq_buf5_sel_hold, ibq2_ibq_buf5_sel_hold, ibq1_ibq_buf5_sel_hold, ibq0_ibq_buf5_sel_hold
    )
    ibq_buf6_sel_inst0 <= cat(
      ibq7_ibq_buf6_sel_inst0, ibq6_ibq_buf6_sel_inst0, ibq5_ibq_buf6_sel_inst0,
      ibq4_ibq_buf6_sel_inst0, ibq3_ibq_buf6_sel_inst0, ibq2_ibq_buf6_sel_inst0,
      ibq1_ibq_buf6_sel_inst0, ibq0_ibq_buf6_sel_inst0
    )
    ibq_buf6_sel_inst1 <= cat(
      ibq7_ibq_buf6_sel_inst1, ibq6_ibq_buf6_sel_inst1, ibq5_ibq_buf6_sel_inst1,
      ibq4_ibq_buf6_sel_inst1, ibq3_ibq_buf6_sel_inst1, ibq2_ibq_buf6_sel_inst1,
      ibq1_ibq_buf6_sel_inst1, ibq0_ibq_buf6_sel_inst1
    )
    ibq_buf6_sel_inst2 <= cat(
      ibq7_ibq_buf6_sel_inst2, ibq6_ibq_buf6_sel_inst2, ibq5_ibq_buf6_sel_inst2,
      ibq4_ibq_buf6_sel_inst2, ibq3_ibq_buf6_sel_inst2, ibq2_ibq_buf6_sel_inst2,
      ibq1_ibq_buf6_sel_inst2, ibq0_ibq_buf6_sel_inst2
    )
    ibq_buf6_sel_inst3 <= cat(
      ibq7_ibq_buf6_sel_inst3, ibq6_ibq_buf6_sel_inst3, ibq5_ibq_buf6_sel_inst3,
      ibq4_ibq_buf6_sel_inst3, ibq3_ibq_buf6_sel_inst3, ibq2_ibq_buf6_sel_inst3,
      ibq1_ibq_buf6_sel_inst3, ibq0_ibq_buf6_sel_inst3
    )
    ibq_buf6_sel_hold <= cat(
      ibq7_ibq_buf6_sel_hold, ibq6_ibq_buf6_sel_hold, ibq5_ibq_buf6_sel_hold, ibq4_ibq_buf6_sel_hold,
      ibq3_ibq_buf6_sel_hold, ibq2_ibq_buf6_sel_hold, ibq1_ibq_buf6_sel_hold, ibq0_ibq_buf6_sel_hold
    )
    ibq_buf7_sel_inst0 <= cat(
      ibq7_ibq_buf7_sel_inst0, ibq6_ibq_buf7_sel_inst0, ibq5_ibq_buf7_sel_inst0,
      ibq4_ibq_buf7_sel_inst0, ibq3_ibq_buf7_sel_inst0, ibq2_ibq_buf7_sel_inst0,
      ibq1_ibq_buf7_sel_inst0, ibq0_ibq_buf7_sel_inst0
    )
    ibq_buf7_sel_inst1 <= cat(
      ibq7_ibq_buf7_sel_inst1, ibq6_ibq_buf7_sel_inst1, ibq5_ibq_buf7_sel_inst1,
      ibq4_ibq_buf7_sel_inst1, ibq3_ibq_buf7_sel_inst1, ibq2_ibq_buf7_sel_inst1,
      ibq1_ibq_buf7_sel_inst1, ibq0_ibq_buf7_sel_inst1
    )
    ibq_buf7_sel_inst2 <= cat(
      ibq7_ibq_buf7_sel_inst2, ibq6_ibq_buf7_sel_inst2, ibq5_ibq_buf7_sel_inst2,
      ibq4_ibq_buf7_sel_inst2, ibq3_ibq_buf7_sel_inst2, ibq2_ibq_buf7_sel_inst2,
      ibq1_ibq_buf7_sel_inst2, ibq0_ibq_buf7_sel_inst2
    )
    ibq_buf7_sel_inst3 <= cat(
      ibq7_ibq_buf7_sel_inst3, ibq6_ibq_buf7_sel_inst3, ibq5_ibq_buf7_sel_inst3,
      ibq4_ibq_buf7_sel_inst3, ibq3_ibq_buf7_sel_inst3, ibq2_ibq_buf7_sel_inst3,
      ibq1_ibq_buf7_sel_inst3, ibq0_ibq_buf7_sel_inst3
    )
    ibq_buf7_sel_hold <= cat(
      ibq7_ibq_buf7_sel_hold, ibq6_ibq_buf7_sel_hold, ibq5_ibq_buf7_sel_hold, ibq4_ibq_buf7_sel_hold,
      ibq3_ibq_buf7_sel_hold, ibq2_ibq_buf7_sel_hold, ibq1_ibq_buf7_sel_hold, ibq0_ibq_buf7_sel_hold
    )
  end
end

# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ccx_arb.v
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

# design/sys/iop/ccx/rtl/ccx_arb.v:3258 (fixed configuration)
class CcxArb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_arb"
  end

  output :arb_grant_a, width: 9
  output :arb_q0_holdbar_a, width: 9
  output :arb_qsel0_a, width: 9
  output :arb_qsel1_a, width: 9
  output :arb_shift_a, width: 9
  output :arb_src0_grant_a
  output :arb_src1_grant_a
  output :arb_src2_grant_a
  output :arb_src3_grant_a
  output :arb_src4_grant_a
  output :arb_src5_grant_a
  output :arb_src6_grant_a
  output :arb_src7_grant_a
  output :arb_src8_grant_a
  output :ccx_dest_atom_a
  output :ccx_dest_data_rdy_a
  input :src0_arb_atom_q
  input :src0_arb_req_q
  input :src1_arb_atom_q
  input :src1_arb_req_q
  input :src2_arb_atom_q
  input :src2_arb_req_q
  input :src3_arb_atom_q
  input :src3_arb_req_q
  input :src4_arb_atom_q
  input :src4_arb_req_q
  input :src5_arb_atom_q
  input :src5_arb_req_q
  input :src6_arb_atom_q
  input :src6_arb_req_q
  input :src7_arb_atom_q
  input :src7_arb_req_q
  input :src8_arb_atom_q
  input :src8_arb_req_q
  input :stall_q_d1
  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  output :scan_out

  wire :direction
  wire :write_fifo_a, width: 18
  wire :fifo_rptr_a, width: 3
  wire :fifo_read_select, width: 2
  wire :input_req_sel_a
  wire :input_req_sel_a_
  wire :fifo_req_sel_a
  wire :qfullbar_a, width: 9
  wire :atom_x, width: 9
  wire :grant_a, width: 9
  wire :req_pkt_empty_a
  wire :arc_scanin
  wire :arc_scanout
  wire :tcu_pce_ov_out
  wire :tcu_scan_en_out
  wire :ccx_aclk_out
  wire :ccx_bclk_out
  wire :ard_scanin
  wire :ard_scanout
  wire :atom_a, width: 9
  wire :req_a, width: 9
  wire :arc_write_fifo_a, width: 18
  wire :arc_fifo_rptr_a, width: 3
  wire :arc_fifo_read_select, width: 2
  wire :arc_qfullbar_a, width: 9
  wire :arc_atom_x, width: 9
  wire :arc_arb_qsel0_a, width: 9
  wire :arc_arb_qsel1_a, width: 9
  wire :arc_arb_shift_a, width: 9
  wire :arc_arb_q0_holdbar_a, width: 9
  wire :ard_arb_grant_a, width: 9
  wire :ard_grant_a, width: 9
  wire :ard_req_a, width: 9
  wire :ard_atom_a, width: 9

  instance :arc, CcxArcCtl
  port :grant_a => [:arc, :grant_a]
  port :req_pkt_empty_a => [:arc, :req_pkt_empty_a]
  port [:arc, :direction] => :direction
  port [:arc, :write_fifo_a] => :arc_write_fifo_a
  port [:arc, :fifo_rptr_a] => :arc_fifo_rptr_a
  port [:arc, :fifo_read_select] => :arc_fifo_read_select
  port [:arc, :input_req_sel_a] => :input_req_sel_a
  port [:arc, :input_req_sel_a_] => :input_req_sel_a_
  port [:arc, :fifo_req_sel_a] => :fifo_req_sel_a
  port [:arc, :qfullbar_a] => :arc_qfullbar_a
  port [:arc, :atom_x] => :arc_atom_x
  port [:arc, :arb_qsel0_a] => :arc_arb_qsel0_a
  port [:arc, :arb_qsel1_a] => :arc_arb_qsel1_a
  port [:arc, :arb_shift_a] => :arc_arb_shift_a
  port [:arc, :arb_q0_holdbar_a] => :arc_arb_q0_holdbar_a
  port :atom_a => [:arc, :atom_a]
  port :req_a => [:arc, :req_a]
  port :tcu_scan_en_out => [:arc, :tcu_scan_en]
  port :l2clk => [:arc, :l2clk]
  port :arc_scanin => [:arc, :scan_in]
  port :tcu_pce_ov_out => [:arc, :tcu_pce_ov]
  port :ccx_aclk_out => [:arc, :ccx_aclk]
  port :ccx_bclk_out => [:arc, :ccx_bclk]
  port [:arc, :scan_out] => :arc_scanout

  instance :ard, CcxArdDp
  port [:ard, :arb_grant_a] => :ard_arb_grant_a
  port [:ard, :arb_src8_grant_a] => :arb_src8_grant_a
  port [:ard, :arb_src7_grant_a] => :arb_src7_grant_a
  port [:ard, :arb_src6_grant_a] => :arb_src6_grant_a
  port [:ard, :arb_src5_grant_a] => :arb_src5_grant_a
  port [:ard, :arb_src4_grant_a] => :arb_src4_grant_a
  port [:ard, :arb_src3_grant_a] => :arb_src3_grant_a
  port [:ard, :arb_src2_grant_a] => :arb_src2_grant_a
  port [:ard, :arb_src1_grant_a] => :arb_src1_grant_a
  port [:ard, :arb_src0_grant_a] => :arb_src0_grant_a
  port [:ard, :ccx_dest_data_rdy_a] => :ccx_dest_data_rdy_a
  port [:ard, :ccx_dest_atom_a] => :ccx_dest_atom_a
  port [:ard, :req_pkt_empty_a] => :req_pkt_empty_a
  port [:ard, :grant_a] => :ard_grant_a
  port [:ard, :req_a] => :ard_req_a
  port [:ard, :atom_a] => :ard_atom_a
  port :src8_arb_atom_q => [:ard, :src8_arb_atom_q]
  port :src7_arb_atom_q => [:ard, :src7_arb_atom_q]
  port :src6_arb_atom_q => [:ard, :src6_arb_atom_q]
  port :src5_arb_atom_q => [:ard, :src5_arb_atom_q]
  port :src4_arb_atom_q => [:ard, :src4_arb_atom_q]
  port :src3_arb_atom_q => [:ard, :src3_arb_atom_q]
  port :src2_arb_atom_q => [:ard, :src2_arb_atom_q]
  port :src1_arb_atom_q => [:ard, :src1_arb_atom_q]
  port :src0_arb_atom_q => [:ard, :src0_arb_atom_q]
  port :src8_arb_req_q => [:ard, :src8_arb_req_q]
  port :src7_arb_req_q => [:ard, :src7_arb_req_q]
  port :src6_arb_req_q => [:ard, :src6_arb_req_q]
  port :src5_arb_req_q => [:ard, :src5_arb_req_q]
  port :src4_arb_req_q => [:ard, :src4_arb_req_q]
  port :src3_arb_req_q => [:ard, :src3_arb_req_q]
  port :src2_arb_req_q => [:ard, :src2_arb_req_q]
  port :src1_arb_req_q => [:ard, :src1_arb_req_q]
  port :src0_arb_req_q => [:ard, :src0_arb_req_q]
  port :qfullbar_a => [:ard, :qfullbar_a]
  port :direction => [:ard, :direction]
  port :fifo_req_sel_a => [:ard, :fifo_req_sel_a]
  port :input_req_sel_a => [:ard, :input_req_sel_a]
  port :input_req_sel_a_ => [:ard, :input_req_sel_a_]
  port :write_fifo_a => [:ard, :write_fifo_a]
  port :fifo_rptr_a => [:ard, :fifo_rptr_a]
  port :fifo_read_select => [:ard, :fifo_read_select]
  port :atom_x => [:ard, :atom_x]
  port :stall_q_d1 => [:ard, :stall_q_d1]
  port :tcu_scan_en => [:ard, :tcu_scan_en]
  port :l2clk => [:ard, :l2clk]
  port :ard_scanin => [:ard, :scan_in]
  port :tcu_pce_ov => [:ard, :tcu_pce_ov]
  port :ccx_aclk => [:ard, :ccx_aclk]
  port :ccx_bclk => [:ard, :ccx_bclk]
  port [:ard, :scan_out] => :ard_scanout
  port [:ard, :tcu_pce_ov_out] => :tcu_pce_ov_out
  port [:ard, :tcu_scan_en_out] => :tcu_scan_en_out
  port [:ard, :ccx_aclk_out] => :ccx_aclk_out
  port [:ard, :ccx_bclk_out] => :ccx_bclk_out

  behavior do
    arc_scanin <= scan_in
    ard_scanin <= arc_scanout
    scan_out <= ard_scanout
    write_fifo_a <= arc_write_fifo_a
    fifo_rptr_a <= arc_fifo_rptr_a
    fifo_read_select <= arc_fifo_read_select
    qfullbar_a <= arc_qfullbar_a
    atom_x <= arc_atom_x
    arb_qsel0_a <= arc_arb_qsel0_a
    arb_qsel1_a <= arc_arb_qsel1_a
    arb_shift_a <= arc_arb_shift_a
    arb_q0_holdbar_a <= arc_arb_q0_holdbar_a
    arb_grant_a <= ard_arb_grant_a
    grant_a <= ard_grant_a
    req_a <= ard_req_a
    atom_a <= ard_atom_a
  end
end

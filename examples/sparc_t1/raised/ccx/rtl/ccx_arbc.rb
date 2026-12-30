# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ccx_arbc.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/ccx/rtl/ccx_arbc.v:39 (fixed configuration)
class CcxArbc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_arbc"
  end

  output :scan_out
  output :ccx_dest_data_rdy_x
  output :arb_src5_grant_a
  output :arb_src4_grant_a
  output :arb_src3_grant_a
  output :arb_src2_grant_a
  output :arb_src1_grant_a
  output :arb_src0_grant_a
  output :arb_dp_grant_a, width: 6
  output :arb_dp_q0_hold_a, width: 6
  output :arb_dp_qsel0_a, width: 6
  output :arb_dp_qsel1_a, width: 6
  output :arb_dp_shift_x, width: 6
  input :src5_arb_req_q
  input :src5_arb_atom_q
  input :src4_arb_req_q
  input :src4_arb_atom_q
  input :src3_arb_req_q
  input :src3_arb_atom_q
  input :src2_arb_req_q
  input :src2_arb_atom_q
  input :src1_arb_req_q
  input :src1_arb_atom_q
  input :src0_arb_req_q
  input :src0_arb_atom_q
  input :se
  input :scan_in
  input :reset_l
  input :rclk
  input :adbginit_l

  wire :src6_arb_atom_q
  wire :src6_arb_req_q
  wire :src7_arb_atom_q
  wire :src7_arb_req_q
  wire :stall1_q
  wire :stall2_q
  wire :sinka, width: 2
  wire :sinkb, width: 2
  wire :sinkc, width: 2
  wire :sinkd, width: 2
  wire :sinke, width: 2
  wire :ccx_arb_arb_dp_shift_x, width: 8
  wire :ccx_arb_arb_dp_qsel1_a, width: 8
  wire :ccx_arb_arb_dp_qsel0_a, width: 8
  wire :ccx_arb_arb_dp_q0_hold_a, width: 8
  wire :ccx_arb_arb_dp_grant_a, width: 8
  wire :sinke_0_0
  wire :sinke_1_1
  wire :sinkd_0_0
  wire :sinkd_1_1
  wire :sinkc_0_0
  wire :sinkc_1_1
  wire :sinkb_0_0
  wire :sinkb_1_1
  wire :sinka_0_0
  wire :sinka_1_1

  instance :ccx_arb, CcxArb
  port [:ccx_arb, :ccx_dest_data_rdy_x] => :ccx_dest_data_rdy_x
  port [:ccx_arb, :arb_src5_grant_a] => :arb_src5_grant_a
  port [:ccx_arb, :arb_src4_grant_a] => :arb_src4_grant_a
  port [:ccx_arb, :arb_src3_grant_a] => :arb_src3_grant_a
  port [:ccx_arb, :arb_src2_grant_a] => :arb_src2_grant_a
  port [:ccx_arb, :arb_src1_grant_a] => :arb_src1_grant_a
  port [:ccx_arb, :arb_src0_grant_a] => :arb_src0_grant_a
  port [:ccx_arb, :arb_dp_shift_x] => :ccx_arb_arb_dp_shift_x
  port [:ccx_arb, :arb_dp_qsel1_a] => :ccx_arb_arb_dp_qsel1_a
  port [:ccx_arb, :arb_dp_qsel0_a] => :ccx_arb_arb_dp_qsel0_a
  port [:ccx_arb, :arb_dp_q0_hold_a] => :ccx_arb_arb_dp_q0_hold_a
  port [:ccx_arb, :arb_dp_grant_a] => :ccx_arb_arb_dp_grant_a
  port [:ccx_arb, :scan_out] => :scan_out
  port :stall2_q => [:ccx_arb, :stall2_q]
  port :stall1_q => [:ccx_arb, :stall1_q]
  port :src7_arb_req_q => [:ccx_arb, :src7_arb_req_q]
  port :src7_arb_atom_q => [:ccx_arb, :src7_arb_atom_q]
  port :src6_arb_req_q => [:ccx_arb, :src6_arb_req_q]
  port :src6_arb_atom_q => [:ccx_arb, :src6_arb_atom_q]
  port :src5_arb_req_q => [:ccx_arb, :src5_arb_req_q]
  port :src5_arb_atom_q => [:ccx_arb, :src5_arb_atom_q]
  port :src4_arb_req_q => [:ccx_arb, :src4_arb_req_q]
  port :src4_arb_atom_q => [:ccx_arb, :src4_arb_atom_q]
  port :src3_arb_req_q => [:ccx_arb, :src3_arb_req_q]
  port :src3_arb_atom_q => [:ccx_arb, :src3_arb_atom_q]
  port :src2_arb_req_q => [:ccx_arb, :src2_arb_req_q]
  port :src2_arb_atom_q => [:ccx_arb, :src2_arb_atom_q]
  port :src1_arb_req_q => [:ccx_arb, :src1_arb_req_q]
  port :src1_arb_atom_q => [:ccx_arb, :src1_arb_atom_q]
  port :src0_arb_req_q => [:ccx_arb, :src0_arb_req_q]
  port :src0_arb_atom_q => [:ccx_arb, :src0_arb_atom_q]
  port :reset_l => [:ccx_arb, :reset_l]
  port :rclk => [:ccx_arb, :rclk]
  port :adbginit_l => [:ccx_arb, :adbginit_l]
  port :scan_in => [:ccx_arb, :scan_in]
  port :se => [:ccx_arb, :se]

  behavior do
    src6_arb_atom_q <= lit(0, width: 1)
    src6_arb_req_q <= lit(0, width: 1)
    src7_arb_atom_q <= lit(0, width: 1)
    src7_arb_req_q <= lit(0, width: 1)
    stall1_q <= lit(0, width: 1)
    stall2_q <= lit(0, width: 1)
    arb_dp_shift_x <= ccx_arb_arb_dp_shift_x[5..0]
    arb_dp_qsel1_a <= ccx_arb_arb_dp_qsel1_a[5..0]
    arb_dp_qsel0_a <= ccx_arb_arb_dp_qsel0_a[5..0]
    arb_dp_q0_hold_a <= ccx_arb_arb_dp_q0_hold_a[5..0]
    arb_dp_grant_a <= ccx_arb_arb_dp_grant_a[5..0]
    sinke_0_0 <= ccx_arb_arb_dp_shift_x[7]
    sinke_1_1 <= ccx_arb_arb_dp_shift_x[6]
    sinke <= cat(sinke_1_1, sinke_0_0)
    sinkd_0_0 <= ccx_arb_arb_dp_qsel1_a[7]
    sinkd_1_1 <= ccx_arb_arb_dp_qsel1_a[6]
    sinkd <= cat(sinkd_1_1, sinkd_0_0)
    sinkc_0_0 <= ccx_arb_arb_dp_qsel0_a[7]
    sinkc_1_1 <= ccx_arb_arb_dp_qsel0_a[6]
    sinkc <= cat(sinkc_1_1, sinkc_0_0)
    sinkb_0_0 <= ccx_arb_arb_dp_q0_hold_a[7]
    sinkb_1_1 <= ccx_arb_arb_dp_q0_hold_a[6]
    sinkb <= cat(sinkb_1_1, sinkb_0_0)
    sinka_0_0 <= ccx_arb_arb_dp_grant_a[7]
    sinka_1_1 <= ccx_arb_arb_dp_grant_a[6]
    sinka <= cat(sinka_1_1, sinka_0_0)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ccx_arb.v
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

# design/sys/iop/ccx/rtl/ccx_arb.v:39 (fixed configuration)
class CcxArb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_arb"
  end

  output :ccx_dest_data_rdy_x
  output :ccx_dest_atom_x
  output :arb_src7_grant_a
  output :arb_src6_grant_a
  output :arb_src5_grant_a
  output :arb_src4_grant_a
  output :arb_src3_grant_a
  output :arb_src2_grant_a
  output :arb_src1_grant_a
  output :arb_src0_grant_a
  output :arb_dp_shift_x, width: 8
  output :arb_dp_qsel1_a, width: 8
  output :arb_dp_qsel0_a, width: 8
  output :arb_dp_q0_hold_a, width: 8
  output :arb_dp_grant_a, width: 8
  output :scan_out
  input :stall2_q
  input :stall1_q
  input :src7_arb_req_q
  input :src7_arb_atom_q
  input :src6_arb_req_q
  input :src6_arb_atom_q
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
  input :reset_l
  input :rclk
  input :adbginit_l
  input :scan_in
  input :se

  wire :arbctl_atom, width: 8
  wire :ccx_dest_atom_a
  wire :ccx_dest_data_rdy_a
  wire :current_req_sel
  wire :direction
  wire :fifo_bypass
  wire :fifo_bypass_l
  wire :fifo_req_sel
  wire :fifo_sel11_8
  wire :fifo_sel15_12
  wire :fifo_sel3_0
  wire :fifo_sel7_4
  wire :fifo_valid
  wire :grant_a, width: 8
  wire :input_req_sel
  wire :input_req_sel_d1
  wire :inreg_req_vld_d1
  wire :qfull, width: 8
  wire :rdptr, width: 16
  wire :req_pkt_empty
  wire :reset_d1
  wire :stall_a
  wire :wrptr_l, width: 16
  wire :arbctl_arbctl_atom, width: 8
  wire :arbctl_wrptr_l, width: 16
  wire :arbctl_rdptr, width: 16
  wire :arbctl_qfull, width: 8
  wire :arbctl_arb_dp_q0_hold_a, width: 8
  wire :arbctl_arb_dp_qsel0_a, width: 8
  wire :arbctl_arb_dp_qsel1_a, width: 8
  wire :arbctl_arb_dp_shift_x, width: 8
  wire :arbdp_arb_dp_grant_a, width: 8
  wire :arbdp_grant_a, width: 8

  instance :arbctl, CcxArbctl
  port [:arbctl, :scan_out] => :scan_out
  port [:arbctl, :arbctl_atom] => :arbctl_arbctl_atom
  port [:arbctl, :reset_d1] => :reset_d1
  port [:arbctl, :direction] => :direction
  port [:arbctl, :wrptr_l] => :arbctl_wrptr_l
  port [:arbctl, :rdptr] => :arbctl_rdptr
  port [:arbctl, :fifo_sel15_12] => :fifo_sel15_12
  port [:arbctl, :fifo_sel11_8] => :fifo_sel11_8
  port [:arbctl, :fifo_sel7_4] => :fifo_sel7_4
  port [:arbctl, :fifo_sel3_0] => :fifo_sel3_0
  port [:arbctl, :fifo_bypass] => :fifo_bypass
  port [:arbctl, :fifo_bypass_l] => :fifo_bypass_l
  port [:arbctl, :fifo_valid] => :fifo_valid
  port [:arbctl, :qfull] => :arbctl_qfull
  port [:arbctl, :input_req_sel] => :input_req_sel
  port [:arbctl, :input_req_sel_d1] => :input_req_sel_d1
  port [:arbctl, :fifo_req_sel] => :fifo_req_sel
  port [:arbctl, :current_req_sel] => :current_req_sel
  port [:arbctl, :stall_a] => :stall_a
  port [:arbctl, :ccx_dest_data_rdy_x] => :ccx_dest_data_rdy_x
  port [:arbctl, :ccx_dest_atom_x] => :ccx_dest_atom_x
  port [:arbctl, :arb_dp_q0_hold_a] => :arbctl_arb_dp_q0_hold_a
  port [:arbctl, :arb_dp_qsel0_a] => :arbctl_arb_dp_qsel0_a
  port [:arbctl, :arb_dp_qsel1_a] => :arbctl_arb_dp_qsel1_a
  port [:arbctl, :arb_dp_shift_x] => :arbctl_arb_dp_shift_x
  port :src7_arb_atom_q => [:arbctl, :src7_arb_atom_q]
  port :src6_arb_atom_q => [:arbctl, :src6_arb_atom_q]
  port :src5_arb_atom_q => [:arbctl, :src5_arb_atom_q]
  port :src4_arb_atom_q => [:arbctl, :src4_arb_atom_q]
  port :src3_arb_atom_q => [:arbctl, :src3_arb_atom_q]
  port :src2_arb_atom_q => [:arbctl, :src2_arb_atom_q]
  port :src1_arb_atom_q => [:arbctl, :src1_arb_atom_q]
  port :src0_arb_atom_q => [:arbctl, :src0_arb_atom_q]
  port :src7_arb_req_q => [:arbctl, :src7_arb_req_q]
  port :src6_arb_req_q => [:arbctl, :src6_arb_req_q]
  port :src5_arb_req_q => [:arbctl, :src5_arb_req_q]
  port :src4_arb_req_q => [:arbctl, :src4_arb_req_q]
  port :src3_arb_req_q => [:arbctl, :src3_arb_req_q]
  port :src2_arb_req_q => [:arbctl, :src2_arb_req_q]
  port :src1_arb_req_q => [:arbctl, :src1_arb_req_q]
  port :src0_arb_req_q => [:arbctl, :src0_arb_req_q]
  port :stall1_q => [:arbctl, :stall1_q]
  port :stall2_q => [:arbctl, :stall2_q]
  port :ccx_dest_data_rdy_a => [:arbctl, :ccx_dest_data_rdy_a]
  port :ccx_dest_atom_a => [:arbctl, :ccx_dest_atom_a]
  port :grant_a => [:arbctl, :grant_a]
  port :req_pkt_empty => [:arbctl, :req_pkt_empty]
  port :inreg_req_vld_d1 => [:arbctl, :inreg_req_vld_d1]
  port :reset_l => [:arbctl, :reset_l]
  port :rclk => [:arbctl, :rclk]
  port :adbginit_l => [:arbctl, :adbginit_l]
  port :se => [:arbctl, :se]

  instance :arbdp, CcxArbdp
  port [:arbdp, :arb_dp_grant_a] => :arbdp_arb_dp_grant_a
  port [:arbdp, :arb_src7_grant_a] => :arb_src7_grant_a
  port [:arbdp, :arb_src6_grant_a] => :arb_src6_grant_a
  port [:arbdp, :arb_src5_grant_a] => :arb_src5_grant_a
  port [:arbdp, :arb_src4_grant_a] => :arb_src4_grant_a
  port [:arbdp, :arb_src3_grant_a] => :arb_src3_grant_a
  port [:arbdp, :arb_src2_grant_a] => :arb_src2_grant_a
  port [:arbdp, :arb_src1_grant_a] => :arb_src1_grant_a
  port [:arbdp, :arb_src0_grant_a] => :arb_src0_grant_a
  port [:arbdp, :ccx_dest_data_rdy_a] => :ccx_dest_data_rdy_a
  port [:arbdp, :ccx_dest_atom_a] => :ccx_dest_atom_a
  port [:arbdp, :req_pkt_empty] => :req_pkt_empty
  port [:arbdp, :grant_a] => :arbdp_grant_a
  port [:arbdp, :inreg_req_vld_d1] => :inreg_req_vld_d1
  port :src7_arb_atom_q => [:arbdp, :src7_arb_atom_q]
  port :src6_arb_atom_q => [:arbdp, :src6_arb_atom_q]
  port :src5_arb_atom_q => [:arbdp, :src5_arb_atom_q]
  port :src4_arb_atom_q => [:arbdp, :src4_arb_atom_q]
  port :src3_arb_atom_q => [:arbdp, :src3_arb_atom_q]
  port :src2_arb_atom_q => [:arbdp, :src2_arb_atom_q]
  port :src1_arb_atom_q => [:arbdp, :src1_arb_atom_q]
  port :src0_arb_atom_q => [:arbdp, :src0_arb_atom_q]
  port :src7_arb_req_q => [:arbdp, :src7_arb_req_q]
  port :src6_arb_req_q => [:arbdp, :src6_arb_req_q]
  port :src5_arb_req_q => [:arbdp, :src5_arb_req_q]
  port :src4_arb_req_q => [:arbdp, :src4_arb_req_q]
  port :src3_arb_req_q => [:arbdp, :src3_arb_req_q]
  port :src2_arb_req_q => [:arbdp, :src2_arb_req_q]
  port :src1_arb_req_q => [:arbdp, :src1_arb_req_q]
  port :src0_arb_req_q => [:arbdp, :src0_arb_req_q]
  port :reset_d1 => [:arbdp, :reset_d1]
  port :qfull => [:arbdp, :qfull]
  port :direction => [:arbdp, :direction]
  port :stall_a => [:arbdp, :stall_a]
  port :fifo_req_sel => [:arbdp, :fifo_req_sel]
  port :current_req_sel => [:arbdp, :current_req_sel]
  port :input_req_sel => [:arbdp, :input_req_sel]
  port :input_req_sel_d1 => [:arbdp, :input_req_sel_d1]
  port :fifo_bypass => [:arbdp, :fifo_bypass]
  port :fifo_bypass_l => [:arbdp, :fifo_bypass_l]
  port :wrptr_l => [:arbdp, :wrptr_l]
  port :rdptr => [:arbdp, :rdptr]
  port :fifo_sel15_12 => [:arbdp, :fifo_sel15_12]
  port :fifo_sel11_8 => [:arbdp, :fifo_sel11_8]
  port :fifo_sel7_4 => [:arbdp, :fifo_sel7_4]
  port :fifo_sel3_0 => [:arbdp, :fifo_sel3_0]
  port :fifo_valid => [:arbdp, :fifo_valid]
  port :arbctl_atom => [:arbdp, :arbctl_atom]
  port :rclk => [:arbdp, :rclk]
  port :se => [:arbdp, :se]

  behavior do
    arbctl_atom <= arbctl_arbctl_atom
    wrptr_l <= arbctl_wrptr_l
    rdptr <= arbctl_rdptr
    qfull <= arbctl_qfull
    arb_dp_q0_hold_a <= arbctl_arb_dp_q0_hold_a
    arb_dp_qsel0_a <= arbctl_arb_dp_qsel0_a
    arb_dp_qsel1_a <= arbctl_arb_dp_qsel1_a
    arb_dp_shift_x <= arbctl_arb_dp_shift_x
    arb_dp_grant_a <= arbdp_arb_dp_grant_a
    grant_a <= arbdp_grant_a
  end
end

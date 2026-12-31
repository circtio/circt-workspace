# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: tlu_trl_ctl.v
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

# design/sys/iop/spc/tlu/rtl/tlu_trl_ctl.v:8339 (fixed configuration)
class TluTrlCtlSpareCtlMacroNum16 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlu_trl_ctl_spare_ctl_macro__num_16"
  end

  input :l1clk
  input :scan_in
  input :siclk
  input :soclk
  output :scan_out

  wire :si_0
  wire :so_0
  wire :spare0_flop_unused
  wire :spare0_buf_32x_unused
  wire :spare0_nand3_8x_unused
  wire :spare0_inv_8x_unused
  wire :spare0_aoi22_4x_unused
  wire :spare0_buf_8x_unused
  wire :spare0_oai22_4x_unused
  wire :spare0_inv_16x_unused
  wire :spare0_nand2_16x_unused
  wire :spare0_nor3_4x_unused
  wire :spare0_nand2_8x_unused
  wire :spare0_buf_16x_unused
  wire :spare0_nor2_16x_unused
  wire :spare0_inv_32x_unused
  wire :si_1
  wire :so_1
  wire :spare1_flop_unused
  wire :spare1_buf_32x_unused
  wire :spare1_nand3_8x_unused
  wire :spare1_inv_8x_unused
  wire :spare1_aoi22_4x_unused
  wire :spare1_buf_8x_unused
  wire :spare1_oai22_4x_unused
  wire :spare1_inv_16x_unused
  wire :spare1_nand2_16x_unused
  wire :spare1_nor3_4x_unused
  wire :spare1_nand2_8x_unused
  wire :spare1_buf_16x_unused
  wire :spare1_nor2_16x_unused
  wire :spare1_inv_32x_unused
  wire :si_2
  wire :so_2
  wire :spare2_flop_unused
  wire :spare2_buf_32x_unused
  wire :spare2_nand3_8x_unused
  wire :spare2_inv_8x_unused
  wire :spare2_aoi22_4x_unused
  wire :spare2_buf_8x_unused
  wire :spare2_oai22_4x_unused
  wire :spare2_inv_16x_unused
  wire :spare2_nand2_16x_unused
  wire :spare2_nor3_4x_unused
  wire :spare2_nand2_8x_unused
  wire :spare2_buf_16x_unused
  wire :spare2_nor2_16x_unused
  wire :spare2_inv_32x_unused
  wire :si_3
  wire :so_3
  wire :spare3_flop_unused
  wire :spare3_buf_32x_unused
  wire :spare3_nand3_8x_unused
  wire :spare3_inv_8x_unused
  wire :spare3_aoi22_4x_unused
  wire :spare3_buf_8x_unused
  wire :spare3_oai22_4x_unused
  wire :spare3_inv_16x_unused
  wire :spare3_nand2_16x_unused
  wire :spare3_nor3_4x_unused
  wire :spare3_nand2_8x_unused
  wire :spare3_buf_16x_unused
  wire :spare3_nor2_16x_unused
  wire :spare3_inv_32x_unused
  wire :si_4
  wire :so_4
  wire :spare4_flop_unused
  wire :spare4_buf_32x_unused
  wire :spare4_nand3_8x_unused
  wire :spare4_inv_8x_unused
  wire :spare4_aoi22_4x_unused
  wire :spare4_buf_8x_unused
  wire :spare4_oai22_4x_unused
  wire :spare4_inv_16x_unused
  wire :spare4_nand2_16x_unused
  wire :spare4_nor3_4x_unused
  wire :spare4_nand2_8x_unused
  wire :spare4_buf_16x_unused
  wire :spare4_nor2_16x_unused
  wire :spare4_inv_32x_unused
  wire :si_5
  wire :so_5
  wire :spare5_flop_unused
  wire :spare5_buf_32x_unused
  wire :spare5_nand3_8x_unused
  wire :spare5_inv_8x_unused
  wire :spare5_aoi22_4x_unused
  wire :spare5_buf_8x_unused
  wire :spare5_oai22_4x_unused
  wire :spare5_inv_16x_unused
  wire :spare5_nand2_16x_unused
  wire :spare5_nor3_4x_unused
  wire :spare5_nand2_8x_unused
  wire :spare5_buf_16x_unused
  wire :spare5_nor2_16x_unused
  wire :spare5_inv_32x_unused
  wire :si_6
  wire :so_6
  wire :spare6_flop_unused
  wire :spare6_buf_32x_unused
  wire :spare6_nand3_8x_unused
  wire :spare6_inv_8x_unused
  wire :spare6_aoi22_4x_unused
  wire :spare6_buf_8x_unused
  wire :spare6_oai22_4x_unused
  wire :spare6_inv_16x_unused
  wire :spare6_nand2_16x_unused
  wire :spare6_nor3_4x_unused
  wire :spare6_nand2_8x_unused
  wire :spare6_buf_16x_unused
  wire :spare6_nor2_16x_unused
  wire :spare6_inv_32x_unused
  wire :si_7
  wire :so_7
  wire :spare7_flop_unused
  wire :spare7_buf_32x_unused
  wire :spare7_nand3_8x_unused
  wire :spare7_inv_8x_unused
  wire :spare7_aoi22_4x_unused
  wire :spare7_buf_8x_unused
  wire :spare7_oai22_4x_unused
  wire :spare7_inv_16x_unused
  wire :spare7_nand2_16x_unused
  wire :spare7_nor3_4x_unused
  wire :spare7_nand2_8x_unused
  wire :spare7_buf_16x_unused
  wire :spare7_nor2_16x_unused
  wire :spare7_inv_32x_unused
  wire :si_8
  wire :so_8
  wire :spare8_flop_unused
  wire :spare8_buf_32x_unused
  wire :spare8_nand3_8x_unused
  wire :spare8_inv_8x_unused
  wire :spare8_aoi22_4x_unused
  wire :spare8_buf_8x_unused
  wire :spare8_oai22_4x_unused
  wire :spare8_inv_16x_unused
  wire :spare8_nand2_16x_unused
  wire :spare8_nor3_4x_unused
  wire :spare8_nand2_8x_unused
  wire :spare8_buf_16x_unused
  wire :spare8_nor2_16x_unused
  wire :spare8_inv_32x_unused
  wire :si_9
  wire :so_9
  wire :spare9_flop_unused
  wire :spare9_buf_32x_unused
  wire :spare9_nand3_8x_unused
  wire :spare9_inv_8x_unused
  wire :spare9_aoi22_4x_unused
  wire :spare9_buf_8x_unused
  wire :spare9_oai22_4x_unused
  wire :spare9_inv_16x_unused
  wire :spare9_nand2_16x_unused
  wire :spare9_nor3_4x_unused
  wire :spare9_nand2_8x_unused
  wire :spare9_buf_16x_unused
  wire :spare9_nor2_16x_unused
  wire :spare9_inv_32x_unused
  wire :si_10
  wire :so_10
  wire :spare10_flop_unused
  wire :spare10_buf_32x_unused
  wire :spare10_nand3_8x_unused
  wire :spare10_inv_8x_unused
  wire :spare10_aoi22_4x_unused
  wire :spare10_buf_8x_unused
  wire :spare10_oai22_4x_unused
  wire :spare10_inv_16x_unused
  wire :spare10_nand2_16x_unused
  wire :spare10_nor3_4x_unused
  wire :spare10_nand2_8x_unused
  wire :spare10_buf_16x_unused
  wire :spare10_nor2_16x_unused
  wire :spare10_inv_32x_unused
  wire :si_11
  wire :so_11
  wire :spare11_flop_unused
  wire :spare11_buf_32x_unused
  wire :spare11_nand3_8x_unused
  wire :spare11_inv_8x_unused
  wire :spare11_aoi22_4x_unused
  wire :spare11_buf_8x_unused
  wire :spare11_oai22_4x_unused
  wire :spare11_inv_16x_unused
  wire :spare11_nand2_16x_unused
  wire :spare11_nor3_4x_unused
  wire :spare11_nand2_8x_unused
  wire :spare11_buf_16x_unused
  wire :spare11_nor2_16x_unused
  wire :spare11_inv_32x_unused
  wire :si_12
  wire :so_12
  wire :spare12_flop_unused
  wire :spare12_buf_32x_unused
  wire :spare12_nand3_8x_unused
  wire :spare12_inv_8x_unused
  wire :spare12_aoi22_4x_unused
  wire :spare12_buf_8x_unused
  wire :spare12_oai22_4x_unused
  wire :spare12_inv_16x_unused
  wire :spare12_nand2_16x_unused
  wire :spare12_nor3_4x_unused
  wire :spare12_nand2_8x_unused
  wire :spare12_buf_16x_unused
  wire :spare12_nor2_16x_unused
  wire :spare12_inv_32x_unused
  wire :si_13
  wire :so_13
  wire :spare13_flop_unused
  wire :spare13_buf_32x_unused
  wire :spare13_nand3_8x_unused
  wire :spare13_inv_8x_unused
  wire :spare13_aoi22_4x_unused
  wire :spare13_buf_8x_unused
  wire :spare13_oai22_4x_unused
  wire :spare13_inv_16x_unused
  wire :spare13_nand2_16x_unused
  wire :spare13_nor3_4x_unused
  wire :spare13_nand2_8x_unused
  wire :spare13_buf_16x_unused
  wire :spare13_nor2_16x_unused
  wire :spare13_inv_32x_unused
  wire :si_14
  wire :so_14
  wire :spare14_flop_unused
  wire :spare14_buf_32x_unused
  wire :spare14_nand3_8x_unused
  wire :spare14_inv_8x_unused
  wire :spare14_aoi22_4x_unused
  wire :spare14_buf_8x_unused
  wire :spare14_oai22_4x_unused
  wire :spare14_inv_16x_unused
  wire :spare14_nand2_16x_unused
  wire :spare14_nor3_4x_unused
  wire :spare14_nand2_8x_unused
  wire :spare14_buf_16x_unused
  wire :spare14_nor2_16x_unused
  wire :spare14_inv_32x_unused
  wire :si_15
  wire :so_15
  wire :spare15_flop_unused
  wire :spare15_buf_32x_unused
  wire :spare15_nand3_8x_unused
  wire :spare15_inv_8x_unused
  wire :spare15_aoi22_4x_unused
  wire :spare15_buf_8x_unused
  wire :spare15_oai22_4x_unused
  wire :spare15_inv_16x_unused
  wire :spare15_nand2_16x_unused
  wire :spare15_nor3_4x_unused
  wire :spare15_nand2_8x_unused
  wire :spare15_buf_16x_unused
  wire :spare15_nor2_16x_unused
  wire :spare15_inv_32x_unused
  wire :spare0_flop_d
  wire :spare0_buf_32x_in
  wire :spare0_nand3_8x_in0
  wire :spare0_nand3_8x_in1
  wire :spare0_nand3_8x_in2
  wire :spare0_inv_8x_in
  wire :spare0_aoi22_4x_in10
  wire :spare0_aoi22_4x_in11
  wire :spare0_aoi22_4x_in00
  wire :spare0_aoi22_4x_in01
  wire :spare0_buf_8x_in
  wire :spare0_oai22_4x_in10
  wire :spare0_oai22_4x_in11
  wire :spare0_oai22_4x_in00
  wire :spare0_oai22_4x_in01
  wire :spare0_inv_16x_in
  wire :spare0_nand2_16x_in0
  wire :spare0_nand2_16x_in1
  wire :spare0_nor3_4x_in0
  wire :spare0_nor3_4x_in1
  wire :spare0_nor3_4x_in2
  wire :spare0_nand2_8x_in0
  wire :spare0_nand2_8x_in1
  wire :spare0_buf_16x_in
  wire :spare0_nor2_16x_in0
  wire :spare0_nor2_16x_in1
  wire :spare0_inv_32x_in
  wire :spare1_flop_d
  wire :spare1_buf_32x_in
  wire :spare1_nand3_8x_in0
  wire :spare1_nand3_8x_in1
  wire :spare1_nand3_8x_in2
  wire :spare1_inv_8x_in
  wire :spare1_aoi22_4x_in10
  wire :spare1_aoi22_4x_in11
  wire :spare1_aoi22_4x_in00
  wire :spare1_aoi22_4x_in01
  wire :spare1_buf_8x_in
  wire :spare1_oai22_4x_in10
  wire :spare1_oai22_4x_in11
  wire :spare1_oai22_4x_in00
  wire :spare1_oai22_4x_in01
  wire :spare1_inv_16x_in
  wire :spare1_nand2_16x_in0
  wire :spare1_nand2_16x_in1
  wire :spare1_nor3_4x_in0
  wire :spare1_nor3_4x_in1
  wire :spare1_nor3_4x_in2
  wire :spare1_nand2_8x_in0
  wire :spare1_nand2_8x_in1
  wire :spare1_buf_16x_in
  wire :spare1_nor2_16x_in0
  wire :spare1_nor2_16x_in1
  wire :spare1_inv_32x_in
  wire :spare2_flop_d
  wire :spare2_buf_32x_in
  wire :spare2_nand3_8x_in0
  wire :spare2_nand3_8x_in1
  wire :spare2_nand3_8x_in2
  wire :spare2_inv_8x_in
  wire :spare2_aoi22_4x_in10
  wire :spare2_aoi22_4x_in11
  wire :spare2_aoi22_4x_in00
  wire :spare2_aoi22_4x_in01
  wire :spare2_buf_8x_in
  wire :spare2_oai22_4x_in10
  wire :spare2_oai22_4x_in11
  wire :spare2_oai22_4x_in00
  wire :spare2_oai22_4x_in01
  wire :spare2_inv_16x_in
  wire :spare2_nand2_16x_in0
  wire :spare2_nand2_16x_in1
  wire :spare2_nor3_4x_in0
  wire :spare2_nor3_4x_in1
  wire :spare2_nor3_4x_in2
  wire :spare2_nand2_8x_in0
  wire :spare2_nand2_8x_in1
  wire :spare2_buf_16x_in
  wire :spare2_nor2_16x_in0
  wire :spare2_nor2_16x_in1
  wire :spare2_inv_32x_in
  wire :spare3_flop_d
  wire :spare3_buf_32x_in
  wire :spare3_nand3_8x_in0
  wire :spare3_nand3_8x_in1
  wire :spare3_nand3_8x_in2
  wire :spare3_inv_8x_in
  wire :spare3_aoi22_4x_in10
  wire :spare3_aoi22_4x_in11
  wire :spare3_aoi22_4x_in00
  wire :spare3_aoi22_4x_in01
  wire :spare3_buf_8x_in
  wire :spare3_oai22_4x_in10
  wire :spare3_oai22_4x_in11
  wire :spare3_oai22_4x_in00
  wire :spare3_oai22_4x_in01
  wire :spare3_inv_16x_in
  wire :spare3_nand2_16x_in0
  wire :spare3_nand2_16x_in1
  wire :spare3_nor3_4x_in0
  wire :spare3_nor3_4x_in1
  wire :spare3_nor3_4x_in2
  wire :spare3_nand2_8x_in0
  wire :spare3_nand2_8x_in1
  wire :spare3_buf_16x_in
  wire :spare3_nor2_16x_in0
  wire :spare3_nor2_16x_in1
  wire :spare3_inv_32x_in
  wire :spare4_flop_d
  wire :spare4_buf_32x_in
  wire :spare4_nand3_8x_in0
  wire :spare4_nand3_8x_in1
  wire :spare4_nand3_8x_in2
  wire :spare4_inv_8x_in
  wire :spare4_aoi22_4x_in10
  wire :spare4_aoi22_4x_in11
  wire :spare4_aoi22_4x_in00
  wire :spare4_aoi22_4x_in01
  wire :spare4_buf_8x_in
  wire :spare4_oai22_4x_in10
  wire :spare4_oai22_4x_in11
  wire :spare4_oai22_4x_in00
  wire :spare4_oai22_4x_in01
  wire :spare4_inv_16x_in
  wire :spare4_nand2_16x_in0
  wire :spare4_nand2_16x_in1
  wire :spare4_nor3_4x_in0
  wire :spare4_nor3_4x_in1
  wire :spare4_nor3_4x_in2
  wire :spare4_nand2_8x_in0
  wire :spare4_nand2_8x_in1
  wire :spare4_buf_16x_in
  wire :spare4_nor2_16x_in0
  wire :spare4_nor2_16x_in1
  wire :spare4_inv_32x_in
  wire :spare5_flop_d
  wire :spare5_buf_32x_in
  wire :spare5_nand3_8x_in0
  wire :spare5_nand3_8x_in1
  wire :spare5_nand3_8x_in2
  wire :spare5_inv_8x_in
  wire :spare5_aoi22_4x_in10
  wire :spare5_aoi22_4x_in11
  wire :spare5_aoi22_4x_in00
  wire :spare5_aoi22_4x_in01
  wire :spare5_buf_8x_in
  wire :spare5_oai22_4x_in10
  wire :spare5_oai22_4x_in11
  wire :spare5_oai22_4x_in00
  wire :spare5_oai22_4x_in01
  wire :spare5_inv_16x_in
  wire :spare5_nand2_16x_in0
  wire :spare5_nand2_16x_in1
  wire :spare5_nor3_4x_in0
  wire :spare5_nor3_4x_in1
  wire :spare5_nor3_4x_in2
  wire :spare5_nand2_8x_in0
  wire :spare5_nand2_8x_in1
  wire :spare5_buf_16x_in
  wire :spare5_nor2_16x_in0
  wire :spare5_nor2_16x_in1
  wire :spare5_inv_32x_in
  wire :spare6_flop_d
  wire :spare6_buf_32x_in
  wire :spare6_nand3_8x_in0
  wire :spare6_nand3_8x_in1
  wire :spare6_nand3_8x_in2
  wire :spare6_inv_8x_in
  wire :spare6_aoi22_4x_in10
  wire :spare6_aoi22_4x_in11
  wire :spare6_aoi22_4x_in00
  wire :spare6_aoi22_4x_in01
  wire :spare6_buf_8x_in
  wire :spare6_oai22_4x_in10
  wire :spare6_oai22_4x_in11
  wire :spare6_oai22_4x_in00
  wire :spare6_oai22_4x_in01
  wire :spare6_inv_16x_in
  wire :spare6_nand2_16x_in0
  wire :spare6_nand2_16x_in1
  wire :spare6_nor3_4x_in0
  wire :spare6_nor3_4x_in1
  wire :spare6_nor3_4x_in2
  wire :spare6_nand2_8x_in0
  wire :spare6_nand2_8x_in1
  wire :spare6_buf_16x_in
  wire :spare6_nor2_16x_in0
  wire :spare6_nor2_16x_in1
  wire :spare6_inv_32x_in
  wire :spare7_flop_d
  wire :spare7_buf_32x_in
  wire :spare7_nand3_8x_in0
  wire :spare7_nand3_8x_in1
  wire :spare7_nand3_8x_in2
  wire :spare7_inv_8x_in
  wire :spare7_aoi22_4x_in10
  wire :spare7_aoi22_4x_in11
  wire :spare7_aoi22_4x_in00
  wire :spare7_aoi22_4x_in01
  wire :spare7_buf_8x_in
  wire :spare7_oai22_4x_in10
  wire :spare7_oai22_4x_in11
  wire :spare7_oai22_4x_in00
  wire :spare7_oai22_4x_in01
  wire :spare7_inv_16x_in
  wire :spare7_nand2_16x_in0
  wire :spare7_nand2_16x_in1
  wire :spare7_nor3_4x_in0
  wire :spare7_nor3_4x_in1
  wire :spare7_nor3_4x_in2
  wire :spare7_nand2_8x_in0
  wire :spare7_nand2_8x_in1
  wire :spare7_buf_16x_in
  wire :spare7_nor2_16x_in0
  wire :spare7_nor2_16x_in1
  wire :spare7_inv_32x_in
  wire :spare8_flop_d
  wire :spare8_buf_32x_in
  wire :spare8_nand3_8x_in0
  wire :spare8_nand3_8x_in1
  wire :spare8_nand3_8x_in2
  wire :spare8_inv_8x_in
  wire :spare8_aoi22_4x_in10
  wire :spare8_aoi22_4x_in11
  wire :spare8_aoi22_4x_in00
  wire :spare8_aoi22_4x_in01
  wire :spare8_buf_8x_in
  wire :spare8_oai22_4x_in10
  wire :spare8_oai22_4x_in11
  wire :spare8_oai22_4x_in00
  wire :spare8_oai22_4x_in01
  wire :spare8_inv_16x_in
  wire :spare8_nand2_16x_in0
  wire :spare8_nand2_16x_in1
  wire :spare8_nor3_4x_in0
  wire :spare8_nor3_4x_in1
  wire :spare8_nor3_4x_in2
  wire :spare8_nand2_8x_in0
  wire :spare8_nand2_8x_in1
  wire :spare8_buf_16x_in
  wire :spare8_nor2_16x_in0
  wire :spare8_nor2_16x_in1
  wire :spare8_inv_32x_in
  wire :spare9_flop_d
  wire :spare9_buf_32x_in
  wire :spare9_nand3_8x_in0
  wire :spare9_nand3_8x_in1
  wire :spare9_nand3_8x_in2
  wire :spare9_inv_8x_in
  wire :spare9_aoi22_4x_in10
  wire :spare9_aoi22_4x_in11
  wire :spare9_aoi22_4x_in00
  wire :spare9_aoi22_4x_in01
  wire :spare9_buf_8x_in
  wire :spare9_oai22_4x_in10
  wire :spare9_oai22_4x_in11
  wire :spare9_oai22_4x_in00
  wire :spare9_oai22_4x_in01
  wire :spare9_inv_16x_in
  wire :spare9_nand2_16x_in0
  wire :spare9_nand2_16x_in1
  wire :spare9_nor3_4x_in0
  wire :spare9_nor3_4x_in1
  wire :spare9_nor3_4x_in2
  wire :spare9_nand2_8x_in0
  wire :spare9_nand2_8x_in1
  wire :spare9_buf_16x_in
  wire :spare9_nor2_16x_in0
  wire :spare9_nor2_16x_in1
  wire :spare9_inv_32x_in
  wire :spare10_flop_d
  wire :spare10_buf_32x_in
  wire :spare10_nand3_8x_in0
  wire :spare10_nand3_8x_in1
  wire :spare10_nand3_8x_in2
  wire :spare10_inv_8x_in
  wire :spare10_aoi22_4x_in10
  wire :spare10_aoi22_4x_in11
  wire :spare10_aoi22_4x_in00
  wire :spare10_aoi22_4x_in01
  wire :spare10_buf_8x_in
  wire :spare10_oai22_4x_in10
  wire :spare10_oai22_4x_in11
  wire :spare10_oai22_4x_in00
  wire :spare10_oai22_4x_in01
  wire :spare10_inv_16x_in
  wire :spare10_nand2_16x_in0
  wire :spare10_nand2_16x_in1
  wire :spare10_nor3_4x_in0
  wire :spare10_nor3_4x_in1
  wire :spare10_nor3_4x_in2
  wire :spare10_nand2_8x_in0
  wire :spare10_nand2_8x_in1
  wire :spare10_buf_16x_in
  wire :spare10_nor2_16x_in0
  wire :spare10_nor2_16x_in1
  wire :spare10_inv_32x_in
  wire :spare11_flop_d
  wire :spare11_buf_32x_in
  wire :spare11_nand3_8x_in0
  wire :spare11_nand3_8x_in1
  wire :spare11_nand3_8x_in2
  wire :spare11_inv_8x_in
  wire :spare11_aoi22_4x_in10
  wire :spare11_aoi22_4x_in11
  wire :spare11_aoi22_4x_in00
  wire :spare11_aoi22_4x_in01
  wire :spare11_buf_8x_in
  wire :spare11_oai22_4x_in10
  wire :spare11_oai22_4x_in11
  wire :spare11_oai22_4x_in00
  wire :spare11_oai22_4x_in01
  wire :spare11_inv_16x_in
  wire :spare11_nand2_16x_in0
  wire :spare11_nand2_16x_in1
  wire :spare11_nor3_4x_in0
  wire :spare11_nor3_4x_in1
  wire :spare11_nor3_4x_in2
  wire :spare11_nand2_8x_in0
  wire :spare11_nand2_8x_in1
  wire :spare11_buf_16x_in
  wire :spare11_nor2_16x_in0
  wire :spare11_nor2_16x_in1
  wire :spare11_inv_32x_in
  wire :spare12_flop_d
  wire :spare12_buf_32x_in
  wire :spare12_nand3_8x_in0
  wire :spare12_nand3_8x_in1
  wire :spare12_nand3_8x_in2
  wire :spare12_inv_8x_in
  wire :spare12_aoi22_4x_in10
  wire :spare12_aoi22_4x_in11
  wire :spare12_aoi22_4x_in00
  wire :spare12_aoi22_4x_in01
  wire :spare12_buf_8x_in
  wire :spare12_oai22_4x_in10
  wire :spare12_oai22_4x_in11
  wire :spare12_oai22_4x_in00
  wire :spare12_oai22_4x_in01
  wire :spare12_inv_16x_in
  wire :spare12_nand2_16x_in0
  wire :spare12_nand2_16x_in1
  wire :spare12_nor3_4x_in0
  wire :spare12_nor3_4x_in1
  wire :spare12_nor3_4x_in2
  wire :spare12_nand2_8x_in0
  wire :spare12_nand2_8x_in1
  wire :spare12_buf_16x_in
  wire :spare12_nor2_16x_in0
  wire :spare12_nor2_16x_in1
  wire :spare12_inv_32x_in
  wire :spare13_flop_d
  wire :spare13_buf_32x_in
  wire :spare13_nand3_8x_in0
  wire :spare13_nand3_8x_in1
  wire :spare13_nand3_8x_in2
  wire :spare13_inv_8x_in
  wire :spare13_aoi22_4x_in10
  wire :spare13_aoi22_4x_in11
  wire :spare13_aoi22_4x_in00
  wire :spare13_aoi22_4x_in01
  wire :spare13_buf_8x_in
  wire :spare13_oai22_4x_in10
  wire :spare13_oai22_4x_in11
  wire :spare13_oai22_4x_in00
  wire :spare13_oai22_4x_in01
  wire :spare13_inv_16x_in
  wire :spare13_nand2_16x_in0
  wire :spare13_nand2_16x_in1
  wire :spare13_nor3_4x_in0
  wire :spare13_nor3_4x_in1
  wire :spare13_nor3_4x_in2
  wire :spare13_nand2_8x_in0
  wire :spare13_nand2_8x_in1
  wire :spare13_buf_16x_in
  wire :spare13_nor2_16x_in0
  wire :spare13_nor2_16x_in1
  wire :spare13_inv_32x_in
  wire :spare14_flop_d
  wire :spare14_buf_32x_in
  wire :spare14_nand3_8x_in0
  wire :spare14_nand3_8x_in1
  wire :spare14_nand3_8x_in2
  wire :spare14_inv_8x_in
  wire :spare14_aoi22_4x_in10
  wire :spare14_aoi22_4x_in11
  wire :spare14_aoi22_4x_in00
  wire :spare14_aoi22_4x_in01
  wire :spare14_buf_8x_in
  wire :spare14_oai22_4x_in10
  wire :spare14_oai22_4x_in11
  wire :spare14_oai22_4x_in00
  wire :spare14_oai22_4x_in01
  wire :spare14_inv_16x_in
  wire :spare14_nand2_16x_in0
  wire :spare14_nand2_16x_in1
  wire :spare14_nor3_4x_in0
  wire :spare14_nor3_4x_in1
  wire :spare14_nor3_4x_in2
  wire :spare14_nand2_8x_in0
  wire :spare14_nand2_8x_in1
  wire :spare14_buf_16x_in
  wire :spare14_nor2_16x_in0
  wire :spare14_nor2_16x_in1
  wire :spare14_inv_32x_in
  wire :spare15_flop_d
  wire :spare15_buf_32x_in
  wire :spare15_nand3_8x_in0
  wire :spare15_nand3_8x_in1
  wire :spare15_nand3_8x_in2
  wire :spare15_inv_8x_in
  wire :spare15_aoi22_4x_in10
  wire :spare15_aoi22_4x_in11
  wire :spare15_aoi22_4x_in00
  wire :spare15_aoi22_4x_in01
  wire :spare15_buf_8x_in
  wire :spare15_oai22_4x_in10
  wire :spare15_oai22_4x_in11
  wire :spare15_oai22_4x_in00
  wire :spare15_oai22_4x_in01
  wire :spare15_inv_16x_in
  wire :spare15_nand2_16x_in0
  wire :spare15_nand2_16x_in1
  wire :spare15_nor3_4x_in0
  wire :spare15_nor3_4x_in1
  wire :spare15_nor3_4x_in2
  wire :spare15_nand2_8x_in0
  wire :spare15_nand2_8x_in1
  wire :spare15_buf_16x_in
  wire :spare15_nor2_16x_in0
  wire :spare15_nor2_16x_in1
  wire :spare15_inv_32x_in

  instance :spare0_flop, ClSc1Msff8x
  port [:spare0_flop, :q] => :spare0_flop_unused
  port [:spare0_flop, :so] => :so_0
  port :spare0_flop_d => [:spare0_flop, :d]
  port :l1clk => [:spare0_flop, :l1clk]
  port :si_0 => [:spare0_flop, :si]
  port :siclk => [:spare0_flop, :siclk]
  port :soclk => [:spare0_flop, :soclk]

  instance :spare0_buf_32x, ClU1Buf32x
  port :spare0_buf_32x_in => [:spare0_buf_32x, :_in]
  port [:spare0_buf_32x, :out] => :spare0_buf_32x_unused

  instance :spare0_nand3_8x, ClU1Nand38x
  port :spare0_nand3_8x_in0 => [:spare0_nand3_8x, :in0]
  port :spare0_nand3_8x_in1 => [:spare0_nand3_8x, :in1]
  port :spare0_nand3_8x_in2 => [:spare0_nand3_8x, :in2]
  port [:spare0_nand3_8x, :out] => :spare0_nand3_8x_unused

  instance :spare0_inv_8x, ClU1Inv8x
  port :spare0_inv_8x_in => [:spare0_inv_8x, :_in]
  port [:spare0_inv_8x, :out] => :spare0_inv_8x_unused

  instance :spare0_aoi22_4x, ClU1Aoi224x
  port [:spare0_aoi22_4x, :out] => :spare0_aoi22_4x_unused
  port :spare0_aoi22_4x_in10 => [:spare0_aoi22_4x, :in10]
  port :spare0_aoi22_4x_in11 => [:spare0_aoi22_4x, :in11]
  port :spare0_aoi22_4x_in00 => [:spare0_aoi22_4x, :in00]
  port :spare0_aoi22_4x_in01 => [:spare0_aoi22_4x, :in01]

  instance :spare0_buf_8x, ClU1Buf8x
  port :spare0_buf_8x_in => [:spare0_buf_8x, :_in]
  port [:spare0_buf_8x, :out] => :spare0_buf_8x_unused

  instance :spare0_oai22_4x, ClU1Oai224x
  port [:spare0_oai22_4x, :out] => :spare0_oai22_4x_unused
  port :spare0_oai22_4x_in10 => [:spare0_oai22_4x, :in10]
  port :spare0_oai22_4x_in11 => [:spare0_oai22_4x, :in11]
  port :spare0_oai22_4x_in00 => [:spare0_oai22_4x, :in00]
  port :spare0_oai22_4x_in01 => [:spare0_oai22_4x, :in01]

  instance :spare0_inv_16x, ClU1Inv16x
  port :spare0_inv_16x_in => [:spare0_inv_16x, :_in]
  port [:spare0_inv_16x, :out] => :spare0_inv_16x_unused

  instance :spare0_nand2_16x, ClU1Nand216x
  port :spare0_nand2_16x_in0 => [:spare0_nand2_16x, :in0]
  port :spare0_nand2_16x_in1 => [:spare0_nand2_16x, :in1]
  port [:spare0_nand2_16x, :out] => :spare0_nand2_16x_unused

  instance :spare0_nor3_4x, ClU1Nor34x
  port :spare0_nor3_4x_in0 => [:spare0_nor3_4x, :in0]
  port :spare0_nor3_4x_in1 => [:spare0_nor3_4x, :in1]
  port :spare0_nor3_4x_in2 => [:spare0_nor3_4x, :in2]
  port [:spare0_nor3_4x, :out] => :spare0_nor3_4x_unused

  instance :spare0_nand2_8x, ClU1Nand28x
  port :spare0_nand2_8x_in0 => [:spare0_nand2_8x, :in0]
  port :spare0_nand2_8x_in1 => [:spare0_nand2_8x, :in1]
  port [:spare0_nand2_8x, :out] => :spare0_nand2_8x_unused

  instance :spare0_buf_16x, ClU1Buf16x
  port :spare0_buf_16x_in => [:spare0_buf_16x, :_in]
  port [:spare0_buf_16x, :out] => :spare0_buf_16x_unused

  instance :spare0_nor2_16x, ClU1Nor216x
  port :spare0_nor2_16x_in0 => [:spare0_nor2_16x, :in0]
  port :spare0_nor2_16x_in1 => [:spare0_nor2_16x, :in1]
  port [:spare0_nor2_16x, :out] => :spare0_nor2_16x_unused

  instance :spare0_inv_32x, ClU1Inv32x
  port :spare0_inv_32x_in => [:spare0_inv_32x, :_in]
  port [:spare0_inv_32x, :out] => :spare0_inv_32x_unused

  instance :spare1_flop, ClSc1Msff8x
  port [:spare1_flop, :q] => :spare1_flop_unused
  port [:spare1_flop, :so] => :so_1
  port :spare1_flop_d => [:spare1_flop, :d]
  port :l1clk => [:spare1_flop, :l1clk]
  port :si_1 => [:spare1_flop, :si]
  port :siclk => [:spare1_flop, :siclk]
  port :soclk => [:spare1_flop, :soclk]

  instance :spare1_buf_32x, ClU1Buf32x
  port :spare1_buf_32x_in => [:spare1_buf_32x, :_in]
  port [:spare1_buf_32x, :out] => :spare1_buf_32x_unused

  instance :spare1_nand3_8x, ClU1Nand38x
  port :spare1_nand3_8x_in0 => [:spare1_nand3_8x, :in0]
  port :spare1_nand3_8x_in1 => [:spare1_nand3_8x, :in1]
  port :spare1_nand3_8x_in2 => [:spare1_nand3_8x, :in2]
  port [:spare1_nand3_8x, :out] => :spare1_nand3_8x_unused

  instance :spare1_inv_8x, ClU1Inv8x
  port :spare1_inv_8x_in => [:spare1_inv_8x, :_in]
  port [:spare1_inv_8x, :out] => :spare1_inv_8x_unused

  instance :spare1_aoi22_4x, ClU1Aoi224x
  port [:spare1_aoi22_4x, :out] => :spare1_aoi22_4x_unused
  port :spare1_aoi22_4x_in10 => [:spare1_aoi22_4x, :in10]
  port :spare1_aoi22_4x_in11 => [:spare1_aoi22_4x, :in11]
  port :spare1_aoi22_4x_in00 => [:spare1_aoi22_4x, :in00]
  port :spare1_aoi22_4x_in01 => [:spare1_aoi22_4x, :in01]

  instance :spare1_buf_8x, ClU1Buf8x
  port :spare1_buf_8x_in => [:spare1_buf_8x, :_in]
  port [:spare1_buf_8x, :out] => :spare1_buf_8x_unused

  instance :spare1_oai22_4x, ClU1Oai224x
  port [:spare1_oai22_4x, :out] => :spare1_oai22_4x_unused
  port :spare1_oai22_4x_in10 => [:spare1_oai22_4x, :in10]
  port :spare1_oai22_4x_in11 => [:spare1_oai22_4x, :in11]
  port :spare1_oai22_4x_in00 => [:spare1_oai22_4x, :in00]
  port :spare1_oai22_4x_in01 => [:spare1_oai22_4x, :in01]

  instance :spare1_inv_16x, ClU1Inv16x
  port :spare1_inv_16x_in => [:spare1_inv_16x, :_in]
  port [:spare1_inv_16x, :out] => :spare1_inv_16x_unused

  instance :spare1_nand2_16x, ClU1Nand216x
  port :spare1_nand2_16x_in0 => [:spare1_nand2_16x, :in0]
  port :spare1_nand2_16x_in1 => [:spare1_nand2_16x, :in1]
  port [:spare1_nand2_16x, :out] => :spare1_nand2_16x_unused

  instance :spare1_nor3_4x, ClU1Nor34x
  port :spare1_nor3_4x_in0 => [:spare1_nor3_4x, :in0]
  port :spare1_nor3_4x_in1 => [:spare1_nor3_4x, :in1]
  port :spare1_nor3_4x_in2 => [:spare1_nor3_4x, :in2]
  port [:spare1_nor3_4x, :out] => :spare1_nor3_4x_unused

  instance :spare1_nand2_8x, ClU1Nand28x
  port :spare1_nand2_8x_in0 => [:spare1_nand2_8x, :in0]
  port :spare1_nand2_8x_in1 => [:spare1_nand2_8x, :in1]
  port [:spare1_nand2_8x, :out] => :spare1_nand2_8x_unused

  instance :spare1_buf_16x, ClU1Buf16x
  port :spare1_buf_16x_in => [:spare1_buf_16x, :_in]
  port [:spare1_buf_16x, :out] => :spare1_buf_16x_unused

  instance :spare1_nor2_16x, ClU1Nor216x
  port :spare1_nor2_16x_in0 => [:spare1_nor2_16x, :in0]
  port :spare1_nor2_16x_in1 => [:spare1_nor2_16x, :in1]
  port [:spare1_nor2_16x, :out] => :spare1_nor2_16x_unused

  instance :spare1_inv_32x, ClU1Inv32x
  port :spare1_inv_32x_in => [:spare1_inv_32x, :_in]
  port [:spare1_inv_32x, :out] => :spare1_inv_32x_unused

  instance :spare2_flop, ClSc1Msff8x
  port [:spare2_flop, :q] => :spare2_flop_unused
  port [:spare2_flop, :so] => :so_2
  port :spare2_flop_d => [:spare2_flop, :d]
  port :l1clk => [:spare2_flop, :l1clk]
  port :si_2 => [:spare2_flop, :si]
  port :siclk => [:spare2_flop, :siclk]
  port :soclk => [:spare2_flop, :soclk]

  instance :spare2_buf_32x, ClU1Buf32x
  port :spare2_buf_32x_in => [:spare2_buf_32x, :_in]
  port [:spare2_buf_32x, :out] => :spare2_buf_32x_unused

  instance :spare2_nand3_8x, ClU1Nand38x
  port :spare2_nand3_8x_in0 => [:spare2_nand3_8x, :in0]
  port :spare2_nand3_8x_in1 => [:spare2_nand3_8x, :in1]
  port :spare2_nand3_8x_in2 => [:spare2_nand3_8x, :in2]
  port [:spare2_nand3_8x, :out] => :spare2_nand3_8x_unused

  instance :spare2_inv_8x, ClU1Inv8x
  port :spare2_inv_8x_in => [:spare2_inv_8x, :_in]
  port [:spare2_inv_8x, :out] => :spare2_inv_8x_unused

  instance :spare2_aoi22_4x, ClU1Aoi224x
  port [:spare2_aoi22_4x, :out] => :spare2_aoi22_4x_unused
  port :spare2_aoi22_4x_in10 => [:spare2_aoi22_4x, :in10]
  port :spare2_aoi22_4x_in11 => [:spare2_aoi22_4x, :in11]
  port :spare2_aoi22_4x_in00 => [:spare2_aoi22_4x, :in00]
  port :spare2_aoi22_4x_in01 => [:spare2_aoi22_4x, :in01]

  instance :spare2_buf_8x, ClU1Buf8x
  port :spare2_buf_8x_in => [:spare2_buf_8x, :_in]
  port [:spare2_buf_8x, :out] => :spare2_buf_8x_unused

  instance :spare2_oai22_4x, ClU1Oai224x
  port [:spare2_oai22_4x, :out] => :spare2_oai22_4x_unused
  port :spare2_oai22_4x_in10 => [:spare2_oai22_4x, :in10]
  port :spare2_oai22_4x_in11 => [:spare2_oai22_4x, :in11]
  port :spare2_oai22_4x_in00 => [:spare2_oai22_4x, :in00]
  port :spare2_oai22_4x_in01 => [:spare2_oai22_4x, :in01]

  instance :spare2_inv_16x, ClU1Inv16x
  port :spare2_inv_16x_in => [:spare2_inv_16x, :_in]
  port [:spare2_inv_16x, :out] => :spare2_inv_16x_unused

  instance :spare2_nand2_16x, ClU1Nand216x
  port :spare2_nand2_16x_in0 => [:spare2_nand2_16x, :in0]
  port :spare2_nand2_16x_in1 => [:spare2_nand2_16x, :in1]
  port [:spare2_nand2_16x, :out] => :spare2_nand2_16x_unused

  instance :spare2_nor3_4x, ClU1Nor34x
  port :spare2_nor3_4x_in0 => [:spare2_nor3_4x, :in0]
  port :spare2_nor3_4x_in1 => [:spare2_nor3_4x, :in1]
  port :spare2_nor3_4x_in2 => [:spare2_nor3_4x, :in2]
  port [:spare2_nor3_4x, :out] => :spare2_nor3_4x_unused

  instance :spare2_nand2_8x, ClU1Nand28x
  port :spare2_nand2_8x_in0 => [:spare2_nand2_8x, :in0]
  port :spare2_nand2_8x_in1 => [:spare2_nand2_8x, :in1]
  port [:spare2_nand2_8x, :out] => :spare2_nand2_8x_unused

  instance :spare2_buf_16x, ClU1Buf16x
  port :spare2_buf_16x_in => [:spare2_buf_16x, :_in]
  port [:spare2_buf_16x, :out] => :spare2_buf_16x_unused

  instance :spare2_nor2_16x, ClU1Nor216x
  port :spare2_nor2_16x_in0 => [:spare2_nor2_16x, :in0]
  port :spare2_nor2_16x_in1 => [:spare2_nor2_16x, :in1]
  port [:spare2_nor2_16x, :out] => :spare2_nor2_16x_unused

  instance :spare2_inv_32x, ClU1Inv32x
  port :spare2_inv_32x_in => [:spare2_inv_32x, :_in]
  port [:spare2_inv_32x, :out] => :spare2_inv_32x_unused

  instance :spare3_flop, ClSc1Msff8x
  port [:spare3_flop, :q] => :spare3_flop_unused
  port [:spare3_flop, :so] => :so_3
  port :spare3_flop_d => [:spare3_flop, :d]
  port :l1clk => [:spare3_flop, :l1clk]
  port :si_3 => [:spare3_flop, :si]
  port :siclk => [:spare3_flop, :siclk]
  port :soclk => [:spare3_flop, :soclk]

  instance :spare3_buf_32x, ClU1Buf32x
  port :spare3_buf_32x_in => [:spare3_buf_32x, :_in]
  port [:spare3_buf_32x, :out] => :spare3_buf_32x_unused

  instance :spare3_nand3_8x, ClU1Nand38x
  port :spare3_nand3_8x_in0 => [:spare3_nand3_8x, :in0]
  port :spare3_nand3_8x_in1 => [:spare3_nand3_8x, :in1]
  port :spare3_nand3_8x_in2 => [:spare3_nand3_8x, :in2]
  port [:spare3_nand3_8x, :out] => :spare3_nand3_8x_unused

  instance :spare3_inv_8x, ClU1Inv8x
  port :spare3_inv_8x_in => [:spare3_inv_8x, :_in]
  port [:spare3_inv_8x, :out] => :spare3_inv_8x_unused

  instance :spare3_aoi22_4x, ClU1Aoi224x
  port [:spare3_aoi22_4x, :out] => :spare3_aoi22_4x_unused
  port :spare3_aoi22_4x_in10 => [:spare3_aoi22_4x, :in10]
  port :spare3_aoi22_4x_in11 => [:spare3_aoi22_4x, :in11]
  port :spare3_aoi22_4x_in00 => [:spare3_aoi22_4x, :in00]
  port :spare3_aoi22_4x_in01 => [:spare3_aoi22_4x, :in01]

  instance :spare3_buf_8x, ClU1Buf8x
  port :spare3_buf_8x_in => [:spare3_buf_8x, :_in]
  port [:spare3_buf_8x, :out] => :spare3_buf_8x_unused

  instance :spare3_oai22_4x, ClU1Oai224x
  port [:spare3_oai22_4x, :out] => :spare3_oai22_4x_unused
  port :spare3_oai22_4x_in10 => [:spare3_oai22_4x, :in10]
  port :spare3_oai22_4x_in11 => [:spare3_oai22_4x, :in11]
  port :spare3_oai22_4x_in00 => [:spare3_oai22_4x, :in00]
  port :spare3_oai22_4x_in01 => [:spare3_oai22_4x, :in01]

  instance :spare3_inv_16x, ClU1Inv16x
  port :spare3_inv_16x_in => [:spare3_inv_16x, :_in]
  port [:spare3_inv_16x, :out] => :spare3_inv_16x_unused

  instance :spare3_nand2_16x, ClU1Nand216x
  port :spare3_nand2_16x_in0 => [:spare3_nand2_16x, :in0]
  port :spare3_nand2_16x_in1 => [:spare3_nand2_16x, :in1]
  port [:spare3_nand2_16x, :out] => :spare3_nand2_16x_unused

  instance :spare3_nor3_4x, ClU1Nor34x
  port :spare3_nor3_4x_in0 => [:spare3_nor3_4x, :in0]
  port :spare3_nor3_4x_in1 => [:spare3_nor3_4x, :in1]
  port :spare3_nor3_4x_in2 => [:spare3_nor3_4x, :in2]
  port [:spare3_nor3_4x, :out] => :spare3_nor3_4x_unused

  instance :spare3_nand2_8x, ClU1Nand28x
  port :spare3_nand2_8x_in0 => [:spare3_nand2_8x, :in0]
  port :spare3_nand2_8x_in1 => [:spare3_nand2_8x, :in1]
  port [:spare3_nand2_8x, :out] => :spare3_nand2_8x_unused

  instance :spare3_buf_16x, ClU1Buf16x
  port :spare3_buf_16x_in => [:spare3_buf_16x, :_in]
  port [:spare3_buf_16x, :out] => :spare3_buf_16x_unused

  instance :spare3_nor2_16x, ClU1Nor216x
  port :spare3_nor2_16x_in0 => [:spare3_nor2_16x, :in0]
  port :spare3_nor2_16x_in1 => [:spare3_nor2_16x, :in1]
  port [:spare3_nor2_16x, :out] => :spare3_nor2_16x_unused

  instance :spare3_inv_32x, ClU1Inv32x
  port :spare3_inv_32x_in => [:spare3_inv_32x, :_in]
  port [:spare3_inv_32x, :out] => :spare3_inv_32x_unused

  instance :spare4_flop, ClSc1Msff8x
  port [:spare4_flop, :q] => :spare4_flop_unused
  port [:spare4_flop, :so] => :so_4
  port :spare4_flop_d => [:spare4_flop, :d]
  port :l1clk => [:spare4_flop, :l1clk]
  port :si_4 => [:spare4_flop, :si]
  port :siclk => [:spare4_flop, :siclk]
  port :soclk => [:spare4_flop, :soclk]

  instance :spare4_buf_32x, ClU1Buf32x
  port :spare4_buf_32x_in => [:spare4_buf_32x, :_in]
  port [:spare4_buf_32x, :out] => :spare4_buf_32x_unused

  instance :spare4_nand3_8x, ClU1Nand38x
  port :spare4_nand3_8x_in0 => [:spare4_nand3_8x, :in0]
  port :spare4_nand3_8x_in1 => [:spare4_nand3_8x, :in1]
  port :spare4_nand3_8x_in2 => [:spare4_nand3_8x, :in2]
  port [:spare4_nand3_8x, :out] => :spare4_nand3_8x_unused

  instance :spare4_inv_8x, ClU1Inv8x
  port :spare4_inv_8x_in => [:spare4_inv_8x, :_in]
  port [:spare4_inv_8x, :out] => :spare4_inv_8x_unused

  instance :spare4_aoi22_4x, ClU1Aoi224x
  port [:spare4_aoi22_4x, :out] => :spare4_aoi22_4x_unused
  port :spare4_aoi22_4x_in10 => [:spare4_aoi22_4x, :in10]
  port :spare4_aoi22_4x_in11 => [:spare4_aoi22_4x, :in11]
  port :spare4_aoi22_4x_in00 => [:spare4_aoi22_4x, :in00]
  port :spare4_aoi22_4x_in01 => [:spare4_aoi22_4x, :in01]

  instance :spare4_buf_8x, ClU1Buf8x
  port :spare4_buf_8x_in => [:spare4_buf_8x, :_in]
  port [:spare4_buf_8x, :out] => :spare4_buf_8x_unused

  instance :spare4_oai22_4x, ClU1Oai224x
  port [:spare4_oai22_4x, :out] => :spare4_oai22_4x_unused
  port :spare4_oai22_4x_in10 => [:spare4_oai22_4x, :in10]
  port :spare4_oai22_4x_in11 => [:spare4_oai22_4x, :in11]
  port :spare4_oai22_4x_in00 => [:spare4_oai22_4x, :in00]
  port :spare4_oai22_4x_in01 => [:spare4_oai22_4x, :in01]

  instance :spare4_inv_16x, ClU1Inv16x
  port :spare4_inv_16x_in => [:spare4_inv_16x, :_in]
  port [:spare4_inv_16x, :out] => :spare4_inv_16x_unused

  instance :spare4_nand2_16x, ClU1Nand216x
  port :spare4_nand2_16x_in0 => [:spare4_nand2_16x, :in0]
  port :spare4_nand2_16x_in1 => [:spare4_nand2_16x, :in1]
  port [:spare4_nand2_16x, :out] => :spare4_nand2_16x_unused

  instance :spare4_nor3_4x, ClU1Nor34x
  port :spare4_nor3_4x_in0 => [:spare4_nor3_4x, :in0]
  port :spare4_nor3_4x_in1 => [:spare4_nor3_4x, :in1]
  port :spare4_nor3_4x_in2 => [:spare4_nor3_4x, :in2]
  port [:spare4_nor3_4x, :out] => :spare4_nor3_4x_unused

  instance :spare4_nand2_8x, ClU1Nand28x
  port :spare4_nand2_8x_in0 => [:spare4_nand2_8x, :in0]
  port :spare4_nand2_8x_in1 => [:spare4_nand2_8x, :in1]
  port [:spare4_nand2_8x, :out] => :spare4_nand2_8x_unused

  instance :spare4_buf_16x, ClU1Buf16x
  port :spare4_buf_16x_in => [:spare4_buf_16x, :_in]
  port [:spare4_buf_16x, :out] => :spare4_buf_16x_unused

  instance :spare4_nor2_16x, ClU1Nor216x
  port :spare4_nor2_16x_in0 => [:spare4_nor2_16x, :in0]
  port :spare4_nor2_16x_in1 => [:spare4_nor2_16x, :in1]
  port [:spare4_nor2_16x, :out] => :spare4_nor2_16x_unused

  instance :spare4_inv_32x, ClU1Inv32x
  port :spare4_inv_32x_in => [:spare4_inv_32x, :_in]
  port [:spare4_inv_32x, :out] => :spare4_inv_32x_unused

  instance :spare5_flop, ClSc1Msff8x
  port [:spare5_flop, :q] => :spare5_flop_unused
  port [:spare5_flop, :so] => :so_5
  port :spare5_flop_d => [:spare5_flop, :d]
  port :l1clk => [:spare5_flop, :l1clk]
  port :si_5 => [:spare5_flop, :si]
  port :siclk => [:spare5_flop, :siclk]
  port :soclk => [:spare5_flop, :soclk]

  instance :spare5_buf_32x, ClU1Buf32x
  port :spare5_buf_32x_in => [:spare5_buf_32x, :_in]
  port [:spare5_buf_32x, :out] => :spare5_buf_32x_unused

  instance :spare5_nand3_8x, ClU1Nand38x
  port :spare5_nand3_8x_in0 => [:spare5_nand3_8x, :in0]
  port :spare5_nand3_8x_in1 => [:spare5_nand3_8x, :in1]
  port :spare5_nand3_8x_in2 => [:spare5_nand3_8x, :in2]
  port [:spare5_nand3_8x, :out] => :spare5_nand3_8x_unused

  instance :spare5_inv_8x, ClU1Inv8x
  port :spare5_inv_8x_in => [:spare5_inv_8x, :_in]
  port [:spare5_inv_8x, :out] => :spare5_inv_8x_unused

  instance :spare5_aoi22_4x, ClU1Aoi224x
  port [:spare5_aoi22_4x, :out] => :spare5_aoi22_4x_unused
  port :spare5_aoi22_4x_in10 => [:spare5_aoi22_4x, :in10]
  port :spare5_aoi22_4x_in11 => [:spare5_aoi22_4x, :in11]
  port :spare5_aoi22_4x_in00 => [:spare5_aoi22_4x, :in00]
  port :spare5_aoi22_4x_in01 => [:spare5_aoi22_4x, :in01]

  instance :spare5_buf_8x, ClU1Buf8x
  port :spare5_buf_8x_in => [:spare5_buf_8x, :_in]
  port [:spare5_buf_8x, :out] => :spare5_buf_8x_unused

  instance :spare5_oai22_4x, ClU1Oai224x
  port [:spare5_oai22_4x, :out] => :spare5_oai22_4x_unused
  port :spare5_oai22_4x_in10 => [:spare5_oai22_4x, :in10]
  port :spare5_oai22_4x_in11 => [:spare5_oai22_4x, :in11]
  port :spare5_oai22_4x_in00 => [:spare5_oai22_4x, :in00]
  port :spare5_oai22_4x_in01 => [:spare5_oai22_4x, :in01]

  instance :spare5_inv_16x, ClU1Inv16x
  port :spare5_inv_16x_in => [:spare5_inv_16x, :_in]
  port [:spare5_inv_16x, :out] => :spare5_inv_16x_unused

  instance :spare5_nand2_16x, ClU1Nand216x
  port :spare5_nand2_16x_in0 => [:spare5_nand2_16x, :in0]
  port :spare5_nand2_16x_in1 => [:spare5_nand2_16x, :in1]
  port [:spare5_nand2_16x, :out] => :spare5_nand2_16x_unused

  instance :spare5_nor3_4x, ClU1Nor34x
  port :spare5_nor3_4x_in0 => [:spare5_nor3_4x, :in0]
  port :spare5_nor3_4x_in1 => [:spare5_nor3_4x, :in1]
  port :spare5_nor3_4x_in2 => [:spare5_nor3_4x, :in2]
  port [:spare5_nor3_4x, :out] => :spare5_nor3_4x_unused

  instance :spare5_nand2_8x, ClU1Nand28x
  port :spare5_nand2_8x_in0 => [:spare5_nand2_8x, :in0]
  port :spare5_nand2_8x_in1 => [:spare5_nand2_8x, :in1]
  port [:spare5_nand2_8x, :out] => :spare5_nand2_8x_unused

  instance :spare5_buf_16x, ClU1Buf16x
  port :spare5_buf_16x_in => [:spare5_buf_16x, :_in]
  port [:spare5_buf_16x, :out] => :spare5_buf_16x_unused

  instance :spare5_nor2_16x, ClU1Nor216x
  port :spare5_nor2_16x_in0 => [:spare5_nor2_16x, :in0]
  port :spare5_nor2_16x_in1 => [:spare5_nor2_16x, :in1]
  port [:spare5_nor2_16x, :out] => :spare5_nor2_16x_unused

  instance :spare5_inv_32x, ClU1Inv32x
  port :spare5_inv_32x_in => [:spare5_inv_32x, :_in]
  port [:spare5_inv_32x, :out] => :spare5_inv_32x_unused

  instance :spare6_flop, ClSc1Msff8x
  port [:spare6_flop, :q] => :spare6_flop_unused
  port [:spare6_flop, :so] => :so_6
  port :spare6_flop_d => [:spare6_flop, :d]
  port :l1clk => [:spare6_flop, :l1clk]
  port :si_6 => [:spare6_flop, :si]
  port :siclk => [:spare6_flop, :siclk]
  port :soclk => [:spare6_flop, :soclk]

  instance :spare6_buf_32x, ClU1Buf32x
  port :spare6_buf_32x_in => [:spare6_buf_32x, :_in]
  port [:spare6_buf_32x, :out] => :spare6_buf_32x_unused

  instance :spare6_nand3_8x, ClU1Nand38x
  port :spare6_nand3_8x_in0 => [:spare6_nand3_8x, :in0]
  port :spare6_nand3_8x_in1 => [:spare6_nand3_8x, :in1]
  port :spare6_nand3_8x_in2 => [:spare6_nand3_8x, :in2]
  port [:spare6_nand3_8x, :out] => :spare6_nand3_8x_unused

  instance :spare6_inv_8x, ClU1Inv8x
  port :spare6_inv_8x_in => [:spare6_inv_8x, :_in]
  port [:spare6_inv_8x, :out] => :spare6_inv_8x_unused

  instance :spare6_aoi22_4x, ClU1Aoi224x
  port [:spare6_aoi22_4x, :out] => :spare6_aoi22_4x_unused
  port :spare6_aoi22_4x_in10 => [:spare6_aoi22_4x, :in10]
  port :spare6_aoi22_4x_in11 => [:spare6_aoi22_4x, :in11]
  port :spare6_aoi22_4x_in00 => [:spare6_aoi22_4x, :in00]
  port :spare6_aoi22_4x_in01 => [:spare6_aoi22_4x, :in01]

  instance :spare6_buf_8x, ClU1Buf8x
  port :spare6_buf_8x_in => [:spare6_buf_8x, :_in]
  port [:spare6_buf_8x, :out] => :spare6_buf_8x_unused

  instance :spare6_oai22_4x, ClU1Oai224x
  port [:spare6_oai22_4x, :out] => :spare6_oai22_4x_unused
  port :spare6_oai22_4x_in10 => [:spare6_oai22_4x, :in10]
  port :spare6_oai22_4x_in11 => [:spare6_oai22_4x, :in11]
  port :spare6_oai22_4x_in00 => [:spare6_oai22_4x, :in00]
  port :spare6_oai22_4x_in01 => [:spare6_oai22_4x, :in01]

  instance :spare6_inv_16x, ClU1Inv16x
  port :spare6_inv_16x_in => [:spare6_inv_16x, :_in]
  port [:spare6_inv_16x, :out] => :spare6_inv_16x_unused

  instance :spare6_nand2_16x, ClU1Nand216x
  port :spare6_nand2_16x_in0 => [:spare6_nand2_16x, :in0]
  port :spare6_nand2_16x_in1 => [:spare6_nand2_16x, :in1]
  port [:spare6_nand2_16x, :out] => :spare6_nand2_16x_unused

  instance :spare6_nor3_4x, ClU1Nor34x
  port :spare6_nor3_4x_in0 => [:spare6_nor3_4x, :in0]
  port :spare6_nor3_4x_in1 => [:spare6_nor3_4x, :in1]
  port :spare6_nor3_4x_in2 => [:spare6_nor3_4x, :in2]
  port [:spare6_nor3_4x, :out] => :spare6_nor3_4x_unused

  instance :spare6_nand2_8x, ClU1Nand28x
  port :spare6_nand2_8x_in0 => [:spare6_nand2_8x, :in0]
  port :spare6_nand2_8x_in1 => [:spare6_nand2_8x, :in1]
  port [:spare6_nand2_8x, :out] => :spare6_nand2_8x_unused

  instance :spare6_buf_16x, ClU1Buf16x
  port :spare6_buf_16x_in => [:spare6_buf_16x, :_in]
  port [:spare6_buf_16x, :out] => :spare6_buf_16x_unused

  instance :spare6_nor2_16x, ClU1Nor216x
  port :spare6_nor2_16x_in0 => [:spare6_nor2_16x, :in0]
  port :spare6_nor2_16x_in1 => [:spare6_nor2_16x, :in1]
  port [:spare6_nor2_16x, :out] => :spare6_nor2_16x_unused

  instance :spare6_inv_32x, ClU1Inv32x
  port :spare6_inv_32x_in => [:spare6_inv_32x, :_in]
  port [:spare6_inv_32x, :out] => :spare6_inv_32x_unused

  instance :spare7_flop, ClSc1Msff8x
  port [:spare7_flop, :q] => :spare7_flop_unused
  port [:spare7_flop, :so] => :so_7
  port :spare7_flop_d => [:spare7_flop, :d]
  port :l1clk => [:spare7_flop, :l1clk]
  port :si_7 => [:spare7_flop, :si]
  port :siclk => [:spare7_flop, :siclk]
  port :soclk => [:spare7_flop, :soclk]

  instance :spare7_buf_32x, ClU1Buf32x
  port :spare7_buf_32x_in => [:spare7_buf_32x, :_in]
  port [:spare7_buf_32x, :out] => :spare7_buf_32x_unused

  instance :spare7_nand3_8x, ClU1Nand38x
  port :spare7_nand3_8x_in0 => [:spare7_nand3_8x, :in0]
  port :spare7_nand3_8x_in1 => [:spare7_nand3_8x, :in1]
  port :spare7_nand3_8x_in2 => [:spare7_nand3_8x, :in2]
  port [:spare7_nand3_8x, :out] => :spare7_nand3_8x_unused

  instance :spare7_inv_8x, ClU1Inv8x
  port :spare7_inv_8x_in => [:spare7_inv_8x, :_in]
  port [:spare7_inv_8x, :out] => :spare7_inv_8x_unused

  instance :spare7_aoi22_4x, ClU1Aoi224x
  port [:spare7_aoi22_4x, :out] => :spare7_aoi22_4x_unused
  port :spare7_aoi22_4x_in10 => [:spare7_aoi22_4x, :in10]
  port :spare7_aoi22_4x_in11 => [:spare7_aoi22_4x, :in11]
  port :spare7_aoi22_4x_in00 => [:spare7_aoi22_4x, :in00]
  port :spare7_aoi22_4x_in01 => [:spare7_aoi22_4x, :in01]

  instance :spare7_buf_8x, ClU1Buf8x
  port :spare7_buf_8x_in => [:spare7_buf_8x, :_in]
  port [:spare7_buf_8x, :out] => :spare7_buf_8x_unused

  instance :spare7_oai22_4x, ClU1Oai224x
  port [:spare7_oai22_4x, :out] => :spare7_oai22_4x_unused
  port :spare7_oai22_4x_in10 => [:spare7_oai22_4x, :in10]
  port :spare7_oai22_4x_in11 => [:spare7_oai22_4x, :in11]
  port :spare7_oai22_4x_in00 => [:spare7_oai22_4x, :in00]
  port :spare7_oai22_4x_in01 => [:spare7_oai22_4x, :in01]

  instance :spare7_inv_16x, ClU1Inv16x
  port :spare7_inv_16x_in => [:spare7_inv_16x, :_in]
  port [:spare7_inv_16x, :out] => :spare7_inv_16x_unused

  instance :spare7_nand2_16x, ClU1Nand216x
  port :spare7_nand2_16x_in0 => [:spare7_nand2_16x, :in0]
  port :spare7_nand2_16x_in1 => [:spare7_nand2_16x, :in1]
  port [:spare7_nand2_16x, :out] => :spare7_nand2_16x_unused

  instance :spare7_nor3_4x, ClU1Nor34x
  port :spare7_nor3_4x_in0 => [:spare7_nor3_4x, :in0]
  port :spare7_nor3_4x_in1 => [:spare7_nor3_4x, :in1]
  port :spare7_nor3_4x_in2 => [:spare7_nor3_4x, :in2]
  port [:spare7_nor3_4x, :out] => :spare7_nor3_4x_unused

  instance :spare7_nand2_8x, ClU1Nand28x
  port :spare7_nand2_8x_in0 => [:spare7_nand2_8x, :in0]
  port :spare7_nand2_8x_in1 => [:spare7_nand2_8x, :in1]
  port [:spare7_nand2_8x, :out] => :spare7_nand2_8x_unused

  instance :spare7_buf_16x, ClU1Buf16x
  port :spare7_buf_16x_in => [:spare7_buf_16x, :_in]
  port [:spare7_buf_16x, :out] => :spare7_buf_16x_unused

  instance :spare7_nor2_16x, ClU1Nor216x
  port :spare7_nor2_16x_in0 => [:spare7_nor2_16x, :in0]
  port :spare7_nor2_16x_in1 => [:spare7_nor2_16x, :in1]
  port [:spare7_nor2_16x, :out] => :spare7_nor2_16x_unused

  instance :spare7_inv_32x, ClU1Inv32x
  port :spare7_inv_32x_in => [:spare7_inv_32x, :_in]
  port [:spare7_inv_32x, :out] => :spare7_inv_32x_unused

  instance :spare8_flop, ClSc1Msff8x
  port [:spare8_flop, :q] => :spare8_flop_unused
  port [:spare8_flop, :so] => :so_8
  port :spare8_flop_d => [:spare8_flop, :d]
  port :l1clk => [:spare8_flop, :l1clk]
  port :si_8 => [:spare8_flop, :si]
  port :siclk => [:spare8_flop, :siclk]
  port :soclk => [:spare8_flop, :soclk]

  instance :spare8_buf_32x, ClU1Buf32x
  port :spare8_buf_32x_in => [:spare8_buf_32x, :_in]
  port [:spare8_buf_32x, :out] => :spare8_buf_32x_unused

  instance :spare8_nand3_8x, ClU1Nand38x
  port :spare8_nand3_8x_in0 => [:spare8_nand3_8x, :in0]
  port :spare8_nand3_8x_in1 => [:spare8_nand3_8x, :in1]
  port :spare8_nand3_8x_in2 => [:spare8_nand3_8x, :in2]
  port [:spare8_nand3_8x, :out] => :spare8_nand3_8x_unused

  instance :spare8_inv_8x, ClU1Inv8x
  port :spare8_inv_8x_in => [:spare8_inv_8x, :_in]
  port [:spare8_inv_8x, :out] => :spare8_inv_8x_unused

  instance :spare8_aoi22_4x, ClU1Aoi224x
  port [:spare8_aoi22_4x, :out] => :spare8_aoi22_4x_unused
  port :spare8_aoi22_4x_in10 => [:spare8_aoi22_4x, :in10]
  port :spare8_aoi22_4x_in11 => [:spare8_aoi22_4x, :in11]
  port :spare8_aoi22_4x_in00 => [:spare8_aoi22_4x, :in00]
  port :spare8_aoi22_4x_in01 => [:spare8_aoi22_4x, :in01]

  instance :spare8_buf_8x, ClU1Buf8x
  port :spare8_buf_8x_in => [:spare8_buf_8x, :_in]
  port [:spare8_buf_8x, :out] => :spare8_buf_8x_unused

  instance :spare8_oai22_4x, ClU1Oai224x
  port [:spare8_oai22_4x, :out] => :spare8_oai22_4x_unused
  port :spare8_oai22_4x_in10 => [:spare8_oai22_4x, :in10]
  port :spare8_oai22_4x_in11 => [:spare8_oai22_4x, :in11]
  port :spare8_oai22_4x_in00 => [:spare8_oai22_4x, :in00]
  port :spare8_oai22_4x_in01 => [:spare8_oai22_4x, :in01]

  instance :spare8_inv_16x, ClU1Inv16x
  port :spare8_inv_16x_in => [:spare8_inv_16x, :_in]
  port [:spare8_inv_16x, :out] => :spare8_inv_16x_unused

  instance :spare8_nand2_16x, ClU1Nand216x
  port :spare8_nand2_16x_in0 => [:spare8_nand2_16x, :in0]
  port :spare8_nand2_16x_in1 => [:spare8_nand2_16x, :in1]
  port [:spare8_nand2_16x, :out] => :spare8_nand2_16x_unused

  instance :spare8_nor3_4x, ClU1Nor34x
  port :spare8_nor3_4x_in0 => [:spare8_nor3_4x, :in0]
  port :spare8_nor3_4x_in1 => [:spare8_nor3_4x, :in1]
  port :spare8_nor3_4x_in2 => [:spare8_nor3_4x, :in2]
  port [:spare8_nor3_4x, :out] => :spare8_nor3_4x_unused

  instance :spare8_nand2_8x, ClU1Nand28x
  port :spare8_nand2_8x_in0 => [:spare8_nand2_8x, :in0]
  port :spare8_nand2_8x_in1 => [:spare8_nand2_8x, :in1]
  port [:spare8_nand2_8x, :out] => :spare8_nand2_8x_unused

  instance :spare8_buf_16x, ClU1Buf16x
  port :spare8_buf_16x_in => [:spare8_buf_16x, :_in]
  port [:spare8_buf_16x, :out] => :spare8_buf_16x_unused

  instance :spare8_nor2_16x, ClU1Nor216x
  port :spare8_nor2_16x_in0 => [:spare8_nor2_16x, :in0]
  port :spare8_nor2_16x_in1 => [:spare8_nor2_16x, :in1]
  port [:spare8_nor2_16x, :out] => :spare8_nor2_16x_unused

  instance :spare8_inv_32x, ClU1Inv32x
  port :spare8_inv_32x_in => [:spare8_inv_32x, :_in]
  port [:spare8_inv_32x, :out] => :spare8_inv_32x_unused

  instance :spare9_flop, ClSc1Msff8x
  port [:spare9_flop, :q] => :spare9_flop_unused
  port [:spare9_flop, :so] => :so_9
  port :spare9_flop_d => [:spare9_flop, :d]
  port :l1clk => [:spare9_flop, :l1clk]
  port :si_9 => [:spare9_flop, :si]
  port :siclk => [:spare9_flop, :siclk]
  port :soclk => [:spare9_flop, :soclk]

  instance :spare9_buf_32x, ClU1Buf32x
  port :spare9_buf_32x_in => [:spare9_buf_32x, :_in]
  port [:spare9_buf_32x, :out] => :spare9_buf_32x_unused

  instance :spare9_nand3_8x, ClU1Nand38x
  port :spare9_nand3_8x_in0 => [:spare9_nand3_8x, :in0]
  port :spare9_nand3_8x_in1 => [:spare9_nand3_8x, :in1]
  port :spare9_nand3_8x_in2 => [:spare9_nand3_8x, :in2]
  port [:spare9_nand3_8x, :out] => :spare9_nand3_8x_unused

  instance :spare9_inv_8x, ClU1Inv8x
  port :spare9_inv_8x_in => [:spare9_inv_8x, :_in]
  port [:spare9_inv_8x, :out] => :spare9_inv_8x_unused

  instance :spare9_aoi22_4x, ClU1Aoi224x
  port [:spare9_aoi22_4x, :out] => :spare9_aoi22_4x_unused
  port :spare9_aoi22_4x_in10 => [:spare9_aoi22_4x, :in10]
  port :spare9_aoi22_4x_in11 => [:spare9_aoi22_4x, :in11]
  port :spare9_aoi22_4x_in00 => [:spare9_aoi22_4x, :in00]
  port :spare9_aoi22_4x_in01 => [:spare9_aoi22_4x, :in01]

  instance :spare9_buf_8x, ClU1Buf8x
  port :spare9_buf_8x_in => [:spare9_buf_8x, :_in]
  port [:spare9_buf_8x, :out] => :spare9_buf_8x_unused

  instance :spare9_oai22_4x, ClU1Oai224x
  port [:spare9_oai22_4x, :out] => :spare9_oai22_4x_unused
  port :spare9_oai22_4x_in10 => [:spare9_oai22_4x, :in10]
  port :spare9_oai22_4x_in11 => [:spare9_oai22_4x, :in11]
  port :spare9_oai22_4x_in00 => [:spare9_oai22_4x, :in00]
  port :spare9_oai22_4x_in01 => [:spare9_oai22_4x, :in01]

  instance :spare9_inv_16x, ClU1Inv16x
  port :spare9_inv_16x_in => [:spare9_inv_16x, :_in]
  port [:spare9_inv_16x, :out] => :spare9_inv_16x_unused

  instance :spare9_nand2_16x, ClU1Nand216x
  port :spare9_nand2_16x_in0 => [:spare9_nand2_16x, :in0]
  port :spare9_nand2_16x_in1 => [:spare9_nand2_16x, :in1]
  port [:spare9_nand2_16x, :out] => :spare9_nand2_16x_unused

  instance :spare9_nor3_4x, ClU1Nor34x
  port :spare9_nor3_4x_in0 => [:spare9_nor3_4x, :in0]
  port :spare9_nor3_4x_in1 => [:spare9_nor3_4x, :in1]
  port :spare9_nor3_4x_in2 => [:spare9_nor3_4x, :in2]
  port [:spare9_nor3_4x, :out] => :spare9_nor3_4x_unused

  instance :spare9_nand2_8x, ClU1Nand28x
  port :spare9_nand2_8x_in0 => [:spare9_nand2_8x, :in0]
  port :spare9_nand2_8x_in1 => [:spare9_nand2_8x, :in1]
  port [:spare9_nand2_8x, :out] => :spare9_nand2_8x_unused

  instance :spare9_buf_16x, ClU1Buf16x
  port :spare9_buf_16x_in => [:spare9_buf_16x, :_in]
  port [:spare9_buf_16x, :out] => :spare9_buf_16x_unused

  instance :spare9_nor2_16x, ClU1Nor216x
  port :spare9_nor2_16x_in0 => [:spare9_nor2_16x, :in0]
  port :spare9_nor2_16x_in1 => [:spare9_nor2_16x, :in1]
  port [:spare9_nor2_16x, :out] => :spare9_nor2_16x_unused

  instance :spare9_inv_32x, ClU1Inv32x
  port :spare9_inv_32x_in => [:spare9_inv_32x, :_in]
  port [:spare9_inv_32x, :out] => :spare9_inv_32x_unused

  instance :spare10_flop, ClSc1Msff8x
  port [:spare10_flop, :q] => :spare10_flop_unused
  port [:spare10_flop, :so] => :so_10
  port :spare10_flop_d => [:spare10_flop, :d]
  port :l1clk => [:spare10_flop, :l1clk]
  port :si_10 => [:spare10_flop, :si]
  port :siclk => [:spare10_flop, :siclk]
  port :soclk => [:spare10_flop, :soclk]

  instance :spare10_buf_32x, ClU1Buf32x
  port :spare10_buf_32x_in => [:spare10_buf_32x, :_in]
  port [:spare10_buf_32x, :out] => :spare10_buf_32x_unused

  instance :spare10_nand3_8x, ClU1Nand38x
  port :spare10_nand3_8x_in0 => [:spare10_nand3_8x, :in0]
  port :spare10_nand3_8x_in1 => [:spare10_nand3_8x, :in1]
  port :spare10_nand3_8x_in2 => [:spare10_nand3_8x, :in2]
  port [:spare10_nand3_8x, :out] => :spare10_nand3_8x_unused

  instance :spare10_inv_8x, ClU1Inv8x
  port :spare10_inv_8x_in => [:spare10_inv_8x, :_in]
  port [:spare10_inv_8x, :out] => :spare10_inv_8x_unused

  instance :spare10_aoi22_4x, ClU1Aoi224x
  port [:spare10_aoi22_4x, :out] => :spare10_aoi22_4x_unused
  port :spare10_aoi22_4x_in10 => [:spare10_aoi22_4x, :in10]
  port :spare10_aoi22_4x_in11 => [:spare10_aoi22_4x, :in11]
  port :spare10_aoi22_4x_in00 => [:spare10_aoi22_4x, :in00]
  port :spare10_aoi22_4x_in01 => [:spare10_aoi22_4x, :in01]

  instance :spare10_buf_8x, ClU1Buf8x
  port :spare10_buf_8x_in => [:spare10_buf_8x, :_in]
  port [:spare10_buf_8x, :out] => :spare10_buf_8x_unused

  instance :spare10_oai22_4x, ClU1Oai224x
  port [:spare10_oai22_4x, :out] => :spare10_oai22_4x_unused
  port :spare10_oai22_4x_in10 => [:spare10_oai22_4x, :in10]
  port :spare10_oai22_4x_in11 => [:spare10_oai22_4x, :in11]
  port :spare10_oai22_4x_in00 => [:spare10_oai22_4x, :in00]
  port :spare10_oai22_4x_in01 => [:spare10_oai22_4x, :in01]

  instance :spare10_inv_16x, ClU1Inv16x
  port :spare10_inv_16x_in => [:spare10_inv_16x, :_in]
  port [:spare10_inv_16x, :out] => :spare10_inv_16x_unused

  instance :spare10_nand2_16x, ClU1Nand216x
  port :spare10_nand2_16x_in0 => [:spare10_nand2_16x, :in0]
  port :spare10_nand2_16x_in1 => [:spare10_nand2_16x, :in1]
  port [:spare10_nand2_16x, :out] => :spare10_nand2_16x_unused

  instance :spare10_nor3_4x, ClU1Nor34x
  port :spare10_nor3_4x_in0 => [:spare10_nor3_4x, :in0]
  port :spare10_nor3_4x_in1 => [:spare10_nor3_4x, :in1]
  port :spare10_nor3_4x_in2 => [:spare10_nor3_4x, :in2]
  port [:spare10_nor3_4x, :out] => :spare10_nor3_4x_unused

  instance :spare10_nand2_8x, ClU1Nand28x
  port :spare10_nand2_8x_in0 => [:spare10_nand2_8x, :in0]
  port :spare10_nand2_8x_in1 => [:spare10_nand2_8x, :in1]
  port [:spare10_nand2_8x, :out] => :spare10_nand2_8x_unused

  instance :spare10_buf_16x, ClU1Buf16x
  port :spare10_buf_16x_in => [:spare10_buf_16x, :_in]
  port [:spare10_buf_16x, :out] => :spare10_buf_16x_unused

  instance :spare10_nor2_16x, ClU1Nor216x
  port :spare10_nor2_16x_in0 => [:spare10_nor2_16x, :in0]
  port :spare10_nor2_16x_in1 => [:spare10_nor2_16x, :in1]
  port [:spare10_nor2_16x, :out] => :spare10_nor2_16x_unused

  instance :spare10_inv_32x, ClU1Inv32x
  port :spare10_inv_32x_in => [:spare10_inv_32x, :_in]
  port [:spare10_inv_32x, :out] => :spare10_inv_32x_unused

  instance :spare11_flop, ClSc1Msff8x
  port [:spare11_flop, :q] => :spare11_flop_unused
  port [:spare11_flop, :so] => :so_11
  port :spare11_flop_d => [:spare11_flop, :d]
  port :l1clk => [:spare11_flop, :l1clk]
  port :si_11 => [:spare11_flop, :si]
  port :siclk => [:spare11_flop, :siclk]
  port :soclk => [:spare11_flop, :soclk]

  instance :spare11_buf_32x, ClU1Buf32x
  port :spare11_buf_32x_in => [:spare11_buf_32x, :_in]
  port [:spare11_buf_32x, :out] => :spare11_buf_32x_unused

  instance :spare11_nand3_8x, ClU1Nand38x
  port :spare11_nand3_8x_in0 => [:spare11_nand3_8x, :in0]
  port :spare11_nand3_8x_in1 => [:spare11_nand3_8x, :in1]
  port :spare11_nand3_8x_in2 => [:spare11_nand3_8x, :in2]
  port [:spare11_nand3_8x, :out] => :spare11_nand3_8x_unused

  instance :spare11_inv_8x, ClU1Inv8x
  port :spare11_inv_8x_in => [:spare11_inv_8x, :_in]
  port [:spare11_inv_8x, :out] => :spare11_inv_8x_unused

  instance :spare11_aoi22_4x, ClU1Aoi224x
  port [:spare11_aoi22_4x, :out] => :spare11_aoi22_4x_unused
  port :spare11_aoi22_4x_in10 => [:spare11_aoi22_4x, :in10]
  port :spare11_aoi22_4x_in11 => [:spare11_aoi22_4x, :in11]
  port :spare11_aoi22_4x_in00 => [:spare11_aoi22_4x, :in00]
  port :spare11_aoi22_4x_in01 => [:spare11_aoi22_4x, :in01]

  instance :spare11_buf_8x, ClU1Buf8x
  port :spare11_buf_8x_in => [:spare11_buf_8x, :_in]
  port [:spare11_buf_8x, :out] => :spare11_buf_8x_unused

  instance :spare11_oai22_4x, ClU1Oai224x
  port [:spare11_oai22_4x, :out] => :spare11_oai22_4x_unused
  port :spare11_oai22_4x_in10 => [:spare11_oai22_4x, :in10]
  port :spare11_oai22_4x_in11 => [:spare11_oai22_4x, :in11]
  port :spare11_oai22_4x_in00 => [:spare11_oai22_4x, :in00]
  port :spare11_oai22_4x_in01 => [:spare11_oai22_4x, :in01]

  instance :spare11_inv_16x, ClU1Inv16x
  port :spare11_inv_16x_in => [:spare11_inv_16x, :_in]
  port [:spare11_inv_16x, :out] => :spare11_inv_16x_unused

  instance :spare11_nand2_16x, ClU1Nand216x
  port :spare11_nand2_16x_in0 => [:spare11_nand2_16x, :in0]
  port :spare11_nand2_16x_in1 => [:spare11_nand2_16x, :in1]
  port [:spare11_nand2_16x, :out] => :spare11_nand2_16x_unused

  instance :spare11_nor3_4x, ClU1Nor34x
  port :spare11_nor3_4x_in0 => [:spare11_nor3_4x, :in0]
  port :spare11_nor3_4x_in1 => [:spare11_nor3_4x, :in1]
  port :spare11_nor3_4x_in2 => [:spare11_nor3_4x, :in2]
  port [:spare11_nor3_4x, :out] => :spare11_nor3_4x_unused

  instance :spare11_nand2_8x, ClU1Nand28x
  port :spare11_nand2_8x_in0 => [:spare11_nand2_8x, :in0]
  port :spare11_nand2_8x_in1 => [:spare11_nand2_8x, :in1]
  port [:spare11_nand2_8x, :out] => :spare11_nand2_8x_unused

  instance :spare11_buf_16x, ClU1Buf16x
  port :spare11_buf_16x_in => [:spare11_buf_16x, :_in]
  port [:spare11_buf_16x, :out] => :spare11_buf_16x_unused

  instance :spare11_nor2_16x, ClU1Nor216x
  port :spare11_nor2_16x_in0 => [:spare11_nor2_16x, :in0]
  port :spare11_nor2_16x_in1 => [:spare11_nor2_16x, :in1]
  port [:spare11_nor2_16x, :out] => :spare11_nor2_16x_unused

  instance :spare11_inv_32x, ClU1Inv32x
  port :spare11_inv_32x_in => [:spare11_inv_32x, :_in]
  port [:spare11_inv_32x, :out] => :spare11_inv_32x_unused

  instance :spare12_flop, ClSc1Msff8x
  port [:spare12_flop, :q] => :spare12_flop_unused
  port [:spare12_flop, :so] => :so_12
  port :spare12_flop_d => [:spare12_flop, :d]
  port :l1clk => [:spare12_flop, :l1clk]
  port :si_12 => [:spare12_flop, :si]
  port :siclk => [:spare12_flop, :siclk]
  port :soclk => [:spare12_flop, :soclk]

  instance :spare12_buf_32x, ClU1Buf32x
  port :spare12_buf_32x_in => [:spare12_buf_32x, :_in]
  port [:spare12_buf_32x, :out] => :spare12_buf_32x_unused

  instance :spare12_nand3_8x, ClU1Nand38x
  port :spare12_nand3_8x_in0 => [:spare12_nand3_8x, :in0]
  port :spare12_nand3_8x_in1 => [:spare12_nand3_8x, :in1]
  port :spare12_nand3_8x_in2 => [:spare12_nand3_8x, :in2]
  port [:spare12_nand3_8x, :out] => :spare12_nand3_8x_unused

  instance :spare12_inv_8x, ClU1Inv8x
  port :spare12_inv_8x_in => [:spare12_inv_8x, :_in]
  port [:spare12_inv_8x, :out] => :spare12_inv_8x_unused

  instance :spare12_aoi22_4x, ClU1Aoi224x
  port [:spare12_aoi22_4x, :out] => :spare12_aoi22_4x_unused
  port :spare12_aoi22_4x_in10 => [:spare12_aoi22_4x, :in10]
  port :spare12_aoi22_4x_in11 => [:spare12_aoi22_4x, :in11]
  port :spare12_aoi22_4x_in00 => [:spare12_aoi22_4x, :in00]
  port :spare12_aoi22_4x_in01 => [:spare12_aoi22_4x, :in01]

  instance :spare12_buf_8x, ClU1Buf8x
  port :spare12_buf_8x_in => [:spare12_buf_8x, :_in]
  port [:spare12_buf_8x, :out] => :spare12_buf_8x_unused

  instance :spare12_oai22_4x, ClU1Oai224x
  port [:spare12_oai22_4x, :out] => :spare12_oai22_4x_unused
  port :spare12_oai22_4x_in10 => [:spare12_oai22_4x, :in10]
  port :spare12_oai22_4x_in11 => [:spare12_oai22_4x, :in11]
  port :spare12_oai22_4x_in00 => [:spare12_oai22_4x, :in00]
  port :spare12_oai22_4x_in01 => [:spare12_oai22_4x, :in01]

  instance :spare12_inv_16x, ClU1Inv16x
  port :spare12_inv_16x_in => [:spare12_inv_16x, :_in]
  port [:spare12_inv_16x, :out] => :spare12_inv_16x_unused

  instance :spare12_nand2_16x, ClU1Nand216x
  port :spare12_nand2_16x_in0 => [:spare12_nand2_16x, :in0]
  port :spare12_nand2_16x_in1 => [:spare12_nand2_16x, :in1]
  port [:spare12_nand2_16x, :out] => :spare12_nand2_16x_unused

  instance :spare12_nor3_4x, ClU1Nor34x
  port :spare12_nor3_4x_in0 => [:spare12_nor3_4x, :in0]
  port :spare12_nor3_4x_in1 => [:spare12_nor3_4x, :in1]
  port :spare12_nor3_4x_in2 => [:spare12_nor3_4x, :in2]
  port [:spare12_nor3_4x, :out] => :spare12_nor3_4x_unused

  instance :spare12_nand2_8x, ClU1Nand28x
  port :spare12_nand2_8x_in0 => [:spare12_nand2_8x, :in0]
  port :spare12_nand2_8x_in1 => [:spare12_nand2_8x, :in1]
  port [:spare12_nand2_8x, :out] => :spare12_nand2_8x_unused

  instance :spare12_buf_16x, ClU1Buf16x
  port :spare12_buf_16x_in => [:spare12_buf_16x, :_in]
  port [:spare12_buf_16x, :out] => :spare12_buf_16x_unused

  instance :spare12_nor2_16x, ClU1Nor216x
  port :spare12_nor2_16x_in0 => [:spare12_nor2_16x, :in0]
  port :spare12_nor2_16x_in1 => [:spare12_nor2_16x, :in1]
  port [:spare12_nor2_16x, :out] => :spare12_nor2_16x_unused

  instance :spare12_inv_32x, ClU1Inv32x
  port :spare12_inv_32x_in => [:spare12_inv_32x, :_in]
  port [:spare12_inv_32x, :out] => :spare12_inv_32x_unused

  instance :spare13_flop, ClSc1Msff8x
  port [:spare13_flop, :q] => :spare13_flop_unused
  port [:spare13_flop, :so] => :so_13
  port :spare13_flop_d => [:spare13_flop, :d]
  port :l1clk => [:spare13_flop, :l1clk]
  port :si_13 => [:spare13_flop, :si]
  port :siclk => [:spare13_flop, :siclk]
  port :soclk => [:spare13_flop, :soclk]

  instance :spare13_buf_32x, ClU1Buf32x
  port :spare13_buf_32x_in => [:spare13_buf_32x, :_in]
  port [:spare13_buf_32x, :out] => :spare13_buf_32x_unused

  instance :spare13_nand3_8x, ClU1Nand38x
  port :spare13_nand3_8x_in0 => [:spare13_nand3_8x, :in0]
  port :spare13_nand3_8x_in1 => [:spare13_nand3_8x, :in1]
  port :spare13_nand3_8x_in2 => [:spare13_nand3_8x, :in2]
  port [:spare13_nand3_8x, :out] => :spare13_nand3_8x_unused

  instance :spare13_inv_8x, ClU1Inv8x
  port :spare13_inv_8x_in => [:spare13_inv_8x, :_in]
  port [:spare13_inv_8x, :out] => :spare13_inv_8x_unused

  instance :spare13_aoi22_4x, ClU1Aoi224x
  port [:spare13_aoi22_4x, :out] => :spare13_aoi22_4x_unused
  port :spare13_aoi22_4x_in10 => [:spare13_aoi22_4x, :in10]
  port :spare13_aoi22_4x_in11 => [:spare13_aoi22_4x, :in11]
  port :spare13_aoi22_4x_in00 => [:spare13_aoi22_4x, :in00]
  port :spare13_aoi22_4x_in01 => [:spare13_aoi22_4x, :in01]

  instance :spare13_buf_8x, ClU1Buf8x
  port :spare13_buf_8x_in => [:spare13_buf_8x, :_in]
  port [:spare13_buf_8x, :out] => :spare13_buf_8x_unused

  instance :spare13_oai22_4x, ClU1Oai224x
  port [:spare13_oai22_4x, :out] => :spare13_oai22_4x_unused
  port :spare13_oai22_4x_in10 => [:spare13_oai22_4x, :in10]
  port :spare13_oai22_4x_in11 => [:spare13_oai22_4x, :in11]
  port :spare13_oai22_4x_in00 => [:spare13_oai22_4x, :in00]
  port :spare13_oai22_4x_in01 => [:spare13_oai22_4x, :in01]

  instance :spare13_inv_16x, ClU1Inv16x
  port :spare13_inv_16x_in => [:spare13_inv_16x, :_in]
  port [:spare13_inv_16x, :out] => :spare13_inv_16x_unused

  instance :spare13_nand2_16x, ClU1Nand216x
  port :spare13_nand2_16x_in0 => [:spare13_nand2_16x, :in0]
  port :spare13_nand2_16x_in1 => [:spare13_nand2_16x, :in1]
  port [:spare13_nand2_16x, :out] => :spare13_nand2_16x_unused

  instance :spare13_nor3_4x, ClU1Nor34x
  port :spare13_nor3_4x_in0 => [:spare13_nor3_4x, :in0]
  port :spare13_nor3_4x_in1 => [:spare13_nor3_4x, :in1]
  port :spare13_nor3_4x_in2 => [:spare13_nor3_4x, :in2]
  port [:spare13_nor3_4x, :out] => :spare13_nor3_4x_unused

  instance :spare13_nand2_8x, ClU1Nand28x
  port :spare13_nand2_8x_in0 => [:spare13_nand2_8x, :in0]
  port :spare13_nand2_8x_in1 => [:spare13_nand2_8x, :in1]
  port [:spare13_nand2_8x, :out] => :spare13_nand2_8x_unused

  instance :spare13_buf_16x, ClU1Buf16x
  port :spare13_buf_16x_in => [:spare13_buf_16x, :_in]
  port [:spare13_buf_16x, :out] => :spare13_buf_16x_unused

  instance :spare13_nor2_16x, ClU1Nor216x
  port :spare13_nor2_16x_in0 => [:spare13_nor2_16x, :in0]
  port :spare13_nor2_16x_in1 => [:spare13_nor2_16x, :in1]
  port [:spare13_nor2_16x, :out] => :spare13_nor2_16x_unused

  instance :spare13_inv_32x, ClU1Inv32x
  port :spare13_inv_32x_in => [:spare13_inv_32x, :_in]
  port [:spare13_inv_32x, :out] => :spare13_inv_32x_unused

  instance :spare14_flop, ClSc1Msff8x
  port [:spare14_flop, :q] => :spare14_flop_unused
  port [:spare14_flop, :so] => :so_14
  port :spare14_flop_d => [:spare14_flop, :d]
  port :l1clk => [:spare14_flop, :l1clk]
  port :si_14 => [:spare14_flop, :si]
  port :siclk => [:spare14_flop, :siclk]
  port :soclk => [:spare14_flop, :soclk]

  instance :spare14_buf_32x, ClU1Buf32x
  port :spare14_buf_32x_in => [:spare14_buf_32x, :_in]
  port [:spare14_buf_32x, :out] => :spare14_buf_32x_unused

  instance :spare14_nand3_8x, ClU1Nand38x
  port :spare14_nand3_8x_in0 => [:spare14_nand3_8x, :in0]
  port :spare14_nand3_8x_in1 => [:spare14_nand3_8x, :in1]
  port :spare14_nand3_8x_in2 => [:spare14_nand3_8x, :in2]
  port [:spare14_nand3_8x, :out] => :spare14_nand3_8x_unused

  instance :spare14_inv_8x, ClU1Inv8x
  port :spare14_inv_8x_in => [:spare14_inv_8x, :_in]
  port [:spare14_inv_8x, :out] => :spare14_inv_8x_unused

  instance :spare14_aoi22_4x, ClU1Aoi224x
  port [:spare14_aoi22_4x, :out] => :spare14_aoi22_4x_unused
  port :spare14_aoi22_4x_in10 => [:spare14_aoi22_4x, :in10]
  port :spare14_aoi22_4x_in11 => [:spare14_aoi22_4x, :in11]
  port :spare14_aoi22_4x_in00 => [:spare14_aoi22_4x, :in00]
  port :spare14_aoi22_4x_in01 => [:spare14_aoi22_4x, :in01]

  instance :spare14_buf_8x, ClU1Buf8x
  port :spare14_buf_8x_in => [:spare14_buf_8x, :_in]
  port [:spare14_buf_8x, :out] => :spare14_buf_8x_unused

  instance :spare14_oai22_4x, ClU1Oai224x
  port [:spare14_oai22_4x, :out] => :spare14_oai22_4x_unused
  port :spare14_oai22_4x_in10 => [:spare14_oai22_4x, :in10]
  port :spare14_oai22_4x_in11 => [:spare14_oai22_4x, :in11]
  port :spare14_oai22_4x_in00 => [:spare14_oai22_4x, :in00]
  port :spare14_oai22_4x_in01 => [:spare14_oai22_4x, :in01]

  instance :spare14_inv_16x, ClU1Inv16x
  port :spare14_inv_16x_in => [:spare14_inv_16x, :_in]
  port [:spare14_inv_16x, :out] => :spare14_inv_16x_unused

  instance :spare14_nand2_16x, ClU1Nand216x
  port :spare14_nand2_16x_in0 => [:spare14_nand2_16x, :in0]
  port :spare14_nand2_16x_in1 => [:spare14_nand2_16x, :in1]
  port [:spare14_nand2_16x, :out] => :spare14_nand2_16x_unused

  instance :spare14_nor3_4x, ClU1Nor34x
  port :spare14_nor3_4x_in0 => [:spare14_nor3_4x, :in0]
  port :spare14_nor3_4x_in1 => [:spare14_nor3_4x, :in1]
  port :spare14_nor3_4x_in2 => [:spare14_nor3_4x, :in2]
  port [:spare14_nor3_4x, :out] => :spare14_nor3_4x_unused

  instance :spare14_nand2_8x, ClU1Nand28x
  port :spare14_nand2_8x_in0 => [:spare14_nand2_8x, :in0]
  port :spare14_nand2_8x_in1 => [:spare14_nand2_8x, :in1]
  port [:spare14_nand2_8x, :out] => :spare14_nand2_8x_unused

  instance :spare14_buf_16x, ClU1Buf16x
  port :spare14_buf_16x_in => [:spare14_buf_16x, :_in]
  port [:spare14_buf_16x, :out] => :spare14_buf_16x_unused

  instance :spare14_nor2_16x, ClU1Nor216x
  port :spare14_nor2_16x_in0 => [:spare14_nor2_16x, :in0]
  port :spare14_nor2_16x_in1 => [:spare14_nor2_16x, :in1]
  port [:spare14_nor2_16x, :out] => :spare14_nor2_16x_unused

  instance :spare14_inv_32x, ClU1Inv32x
  port :spare14_inv_32x_in => [:spare14_inv_32x, :_in]
  port [:spare14_inv_32x, :out] => :spare14_inv_32x_unused

  instance :spare15_flop, ClSc1Msff8x
  port [:spare15_flop, :q] => :spare15_flop_unused
  port [:spare15_flop, :so] => :so_15
  port :spare15_flop_d => [:spare15_flop, :d]
  port :l1clk => [:spare15_flop, :l1clk]
  port :si_15 => [:spare15_flop, :si]
  port :siclk => [:spare15_flop, :siclk]
  port :soclk => [:spare15_flop, :soclk]

  instance :spare15_buf_32x, ClU1Buf32x
  port :spare15_buf_32x_in => [:spare15_buf_32x, :_in]
  port [:spare15_buf_32x, :out] => :spare15_buf_32x_unused

  instance :spare15_nand3_8x, ClU1Nand38x
  port :spare15_nand3_8x_in0 => [:spare15_nand3_8x, :in0]
  port :spare15_nand3_8x_in1 => [:spare15_nand3_8x, :in1]
  port :spare15_nand3_8x_in2 => [:spare15_nand3_8x, :in2]
  port [:spare15_nand3_8x, :out] => :spare15_nand3_8x_unused

  instance :spare15_inv_8x, ClU1Inv8x
  port :spare15_inv_8x_in => [:spare15_inv_8x, :_in]
  port [:spare15_inv_8x, :out] => :spare15_inv_8x_unused

  instance :spare15_aoi22_4x, ClU1Aoi224x
  port [:spare15_aoi22_4x, :out] => :spare15_aoi22_4x_unused
  port :spare15_aoi22_4x_in10 => [:spare15_aoi22_4x, :in10]
  port :spare15_aoi22_4x_in11 => [:spare15_aoi22_4x, :in11]
  port :spare15_aoi22_4x_in00 => [:spare15_aoi22_4x, :in00]
  port :spare15_aoi22_4x_in01 => [:spare15_aoi22_4x, :in01]

  instance :spare15_buf_8x, ClU1Buf8x
  port :spare15_buf_8x_in => [:spare15_buf_8x, :_in]
  port [:spare15_buf_8x, :out] => :spare15_buf_8x_unused

  instance :spare15_oai22_4x, ClU1Oai224x
  port [:spare15_oai22_4x, :out] => :spare15_oai22_4x_unused
  port :spare15_oai22_4x_in10 => [:spare15_oai22_4x, :in10]
  port :spare15_oai22_4x_in11 => [:spare15_oai22_4x, :in11]
  port :spare15_oai22_4x_in00 => [:spare15_oai22_4x, :in00]
  port :spare15_oai22_4x_in01 => [:spare15_oai22_4x, :in01]

  instance :spare15_inv_16x, ClU1Inv16x
  port :spare15_inv_16x_in => [:spare15_inv_16x, :_in]
  port [:spare15_inv_16x, :out] => :spare15_inv_16x_unused

  instance :spare15_nand2_16x, ClU1Nand216x
  port :spare15_nand2_16x_in0 => [:spare15_nand2_16x, :in0]
  port :spare15_nand2_16x_in1 => [:spare15_nand2_16x, :in1]
  port [:spare15_nand2_16x, :out] => :spare15_nand2_16x_unused

  instance :spare15_nor3_4x, ClU1Nor34x
  port :spare15_nor3_4x_in0 => [:spare15_nor3_4x, :in0]
  port :spare15_nor3_4x_in1 => [:spare15_nor3_4x, :in1]
  port :spare15_nor3_4x_in2 => [:spare15_nor3_4x, :in2]
  port [:spare15_nor3_4x, :out] => :spare15_nor3_4x_unused

  instance :spare15_nand2_8x, ClU1Nand28x
  port :spare15_nand2_8x_in0 => [:spare15_nand2_8x, :in0]
  port :spare15_nand2_8x_in1 => [:spare15_nand2_8x, :in1]
  port [:spare15_nand2_8x, :out] => :spare15_nand2_8x_unused

  instance :spare15_buf_16x, ClU1Buf16x
  port :spare15_buf_16x_in => [:spare15_buf_16x, :_in]
  port [:spare15_buf_16x, :out] => :spare15_buf_16x_unused

  instance :spare15_nor2_16x, ClU1Nor216x
  port :spare15_nor2_16x_in0 => [:spare15_nor2_16x, :in0]
  port :spare15_nor2_16x_in1 => [:spare15_nor2_16x, :in1]
  port [:spare15_nor2_16x, :out] => :spare15_nor2_16x_unused

  instance :spare15_inv_32x, ClU1Inv32x
  port :spare15_inv_32x_in => [:spare15_inv_32x, :_in]
  port [:spare15_inv_32x, :out] => :spare15_inv_32x_unused

  behavior do
    si_0 <= scan_in
    si_1 <= so_0
    si_2 <= so_1
    si_3 <= so_2
    si_4 <= so_3
    si_5 <= so_4
    si_6 <= so_5
    si_7 <= so_6
    si_8 <= so_7
    si_9 <= so_8
    si_10 <= so_9
    si_11 <= so_10
    si_12 <= so_11
    si_13 <= so_12
    si_14 <= so_13
    si_15 <= so_14
    scan_out <= so_15
    spare0_flop_d <= lit(0, width: 1)
    spare0_buf_32x_in <= lit(1, width: 1)
    spare0_nand3_8x_in0 <= lit(1, width: 1)
    spare0_nand3_8x_in1 <= lit(1, width: 1)
    spare0_nand3_8x_in2 <= lit(1, width: 1)
    spare0_inv_8x_in <= lit(1, width: 1)
    spare0_aoi22_4x_in10 <= lit(1, width: 1)
    spare0_aoi22_4x_in11 <= lit(1, width: 1)
    spare0_aoi22_4x_in00 <= lit(1, width: 1)
    spare0_aoi22_4x_in01 <= lit(1, width: 1)
    spare0_buf_8x_in <= lit(1, width: 1)
    spare0_oai22_4x_in10 <= lit(1, width: 1)
    spare0_oai22_4x_in11 <= lit(1, width: 1)
    spare0_oai22_4x_in00 <= lit(1, width: 1)
    spare0_oai22_4x_in01 <= lit(1, width: 1)
    spare0_inv_16x_in <= lit(1, width: 1)
    spare0_nand2_16x_in0 <= lit(1, width: 1)
    spare0_nand2_16x_in1 <= lit(1, width: 1)
    spare0_nor3_4x_in0 <= lit(0, width: 1)
    spare0_nor3_4x_in1 <= lit(0, width: 1)
    spare0_nor3_4x_in2 <= lit(0, width: 1)
    spare0_nand2_8x_in0 <= lit(1, width: 1)
    spare0_nand2_8x_in1 <= lit(1, width: 1)
    spare0_buf_16x_in <= lit(1, width: 1)
    spare0_nor2_16x_in0 <= lit(0, width: 1)
    spare0_nor2_16x_in1 <= lit(0, width: 1)
    spare0_inv_32x_in <= lit(1, width: 1)
    spare1_flop_d <= lit(0, width: 1)
    spare1_buf_32x_in <= lit(1, width: 1)
    spare1_nand3_8x_in0 <= lit(1, width: 1)
    spare1_nand3_8x_in1 <= lit(1, width: 1)
    spare1_nand3_8x_in2 <= lit(1, width: 1)
    spare1_inv_8x_in <= lit(1, width: 1)
    spare1_aoi22_4x_in10 <= lit(1, width: 1)
    spare1_aoi22_4x_in11 <= lit(1, width: 1)
    spare1_aoi22_4x_in00 <= lit(1, width: 1)
    spare1_aoi22_4x_in01 <= lit(1, width: 1)
    spare1_buf_8x_in <= lit(1, width: 1)
    spare1_oai22_4x_in10 <= lit(1, width: 1)
    spare1_oai22_4x_in11 <= lit(1, width: 1)
    spare1_oai22_4x_in00 <= lit(1, width: 1)
    spare1_oai22_4x_in01 <= lit(1, width: 1)
    spare1_inv_16x_in <= lit(1, width: 1)
    spare1_nand2_16x_in0 <= lit(1, width: 1)
    spare1_nand2_16x_in1 <= lit(1, width: 1)
    spare1_nor3_4x_in0 <= lit(0, width: 1)
    spare1_nor3_4x_in1 <= lit(0, width: 1)
    spare1_nor3_4x_in2 <= lit(0, width: 1)
    spare1_nand2_8x_in0 <= lit(1, width: 1)
    spare1_nand2_8x_in1 <= lit(1, width: 1)
    spare1_buf_16x_in <= lit(1, width: 1)
    spare1_nor2_16x_in0 <= lit(0, width: 1)
    spare1_nor2_16x_in1 <= lit(0, width: 1)
    spare1_inv_32x_in <= lit(1, width: 1)
    spare2_flop_d <= lit(0, width: 1)
    spare2_buf_32x_in <= lit(1, width: 1)
    spare2_nand3_8x_in0 <= lit(1, width: 1)
    spare2_nand3_8x_in1 <= lit(1, width: 1)
    spare2_nand3_8x_in2 <= lit(1, width: 1)
    spare2_inv_8x_in <= lit(1, width: 1)
    spare2_aoi22_4x_in10 <= lit(1, width: 1)
    spare2_aoi22_4x_in11 <= lit(1, width: 1)
    spare2_aoi22_4x_in00 <= lit(1, width: 1)
    spare2_aoi22_4x_in01 <= lit(1, width: 1)
    spare2_buf_8x_in <= lit(1, width: 1)
    spare2_oai22_4x_in10 <= lit(1, width: 1)
    spare2_oai22_4x_in11 <= lit(1, width: 1)
    spare2_oai22_4x_in00 <= lit(1, width: 1)
    spare2_oai22_4x_in01 <= lit(1, width: 1)
    spare2_inv_16x_in <= lit(1, width: 1)
    spare2_nand2_16x_in0 <= lit(1, width: 1)
    spare2_nand2_16x_in1 <= lit(1, width: 1)
    spare2_nor3_4x_in0 <= lit(0, width: 1)
    spare2_nor3_4x_in1 <= lit(0, width: 1)
    spare2_nor3_4x_in2 <= lit(0, width: 1)
    spare2_nand2_8x_in0 <= lit(1, width: 1)
    spare2_nand2_8x_in1 <= lit(1, width: 1)
    spare2_buf_16x_in <= lit(1, width: 1)
    spare2_nor2_16x_in0 <= lit(0, width: 1)
    spare2_nor2_16x_in1 <= lit(0, width: 1)
    spare2_inv_32x_in <= lit(1, width: 1)
    spare3_flop_d <= lit(0, width: 1)
    spare3_buf_32x_in <= lit(1, width: 1)
    spare3_nand3_8x_in0 <= lit(1, width: 1)
    spare3_nand3_8x_in1 <= lit(1, width: 1)
    spare3_nand3_8x_in2 <= lit(1, width: 1)
    spare3_inv_8x_in <= lit(1, width: 1)
    spare3_aoi22_4x_in10 <= lit(1, width: 1)
    spare3_aoi22_4x_in11 <= lit(1, width: 1)
    spare3_aoi22_4x_in00 <= lit(1, width: 1)
    spare3_aoi22_4x_in01 <= lit(1, width: 1)
    spare3_buf_8x_in <= lit(1, width: 1)
    spare3_oai22_4x_in10 <= lit(1, width: 1)
    spare3_oai22_4x_in11 <= lit(1, width: 1)
    spare3_oai22_4x_in00 <= lit(1, width: 1)
    spare3_oai22_4x_in01 <= lit(1, width: 1)
    spare3_inv_16x_in <= lit(1, width: 1)
    spare3_nand2_16x_in0 <= lit(1, width: 1)
    spare3_nand2_16x_in1 <= lit(1, width: 1)
    spare3_nor3_4x_in0 <= lit(0, width: 1)
    spare3_nor3_4x_in1 <= lit(0, width: 1)
    spare3_nor3_4x_in2 <= lit(0, width: 1)
    spare3_nand2_8x_in0 <= lit(1, width: 1)
    spare3_nand2_8x_in1 <= lit(1, width: 1)
    spare3_buf_16x_in <= lit(1, width: 1)
    spare3_nor2_16x_in0 <= lit(0, width: 1)
    spare3_nor2_16x_in1 <= lit(0, width: 1)
    spare3_inv_32x_in <= lit(1, width: 1)
    spare4_flop_d <= lit(0, width: 1)
    spare4_buf_32x_in <= lit(1, width: 1)
    spare4_nand3_8x_in0 <= lit(1, width: 1)
    spare4_nand3_8x_in1 <= lit(1, width: 1)
    spare4_nand3_8x_in2 <= lit(1, width: 1)
    spare4_inv_8x_in <= lit(1, width: 1)
    spare4_aoi22_4x_in10 <= lit(1, width: 1)
    spare4_aoi22_4x_in11 <= lit(1, width: 1)
    spare4_aoi22_4x_in00 <= lit(1, width: 1)
    spare4_aoi22_4x_in01 <= lit(1, width: 1)
    spare4_buf_8x_in <= lit(1, width: 1)
    spare4_oai22_4x_in10 <= lit(1, width: 1)
    spare4_oai22_4x_in11 <= lit(1, width: 1)
    spare4_oai22_4x_in00 <= lit(1, width: 1)
    spare4_oai22_4x_in01 <= lit(1, width: 1)
    spare4_inv_16x_in <= lit(1, width: 1)
    spare4_nand2_16x_in0 <= lit(1, width: 1)
    spare4_nand2_16x_in1 <= lit(1, width: 1)
    spare4_nor3_4x_in0 <= lit(0, width: 1)
    spare4_nor3_4x_in1 <= lit(0, width: 1)
    spare4_nor3_4x_in2 <= lit(0, width: 1)
    spare4_nand2_8x_in0 <= lit(1, width: 1)
    spare4_nand2_8x_in1 <= lit(1, width: 1)
    spare4_buf_16x_in <= lit(1, width: 1)
    spare4_nor2_16x_in0 <= lit(0, width: 1)
    spare4_nor2_16x_in1 <= lit(0, width: 1)
    spare4_inv_32x_in <= lit(1, width: 1)
    spare5_flop_d <= lit(0, width: 1)
    spare5_buf_32x_in <= lit(1, width: 1)
    spare5_nand3_8x_in0 <= lit(1, width: 1)
    spare5_nand3_8x_in1 <= lit(1, width: 1)
    spare5_nand3_8x_in2 <= lit(1, width: 1)
    spare5_inv_8x_in <= lit(1, width: 1)
    spare5_aoi22_4x_in10 <= lit(1, width: 1)
    spare5_aoi22_4x_in11 <= lit(1, width: 1)
    spare5_aoi22_4x_in00 <= lit(1, width: 1)
    spare5_aoi22_4x_in01 <= lit(1, width: 1)
    spare5_buf_8x_in <= lit(1, width: 1)
    spare5_oai22_4x_in10 <= lit(1, width: 1)
    spare5_oai22_4x_in11 <= lit(1, width: 1)
    spare5_oai22_4x_in00 <= lit(1, width: 1)
    spare5_oai22_4x_in01 <= lit(1, width: 1)
    spare5_inv_16x_in <= lit(1, width: 1)
    spare5_nand2_16x_in0 <= lit(1, width: 1)
    spare5_nand2_16x_in1 <= lit(1, width: 1)
    spare5_nor3_4x_in0 <= lit(0, width: 1)
    spare5_nor3_4x_in1 <= lit(0, width: 1)
    spare5_nor3_4x_in2 <= lit(0, width: 1)
    spare5_nand2_8x_in0 <= lit(1, width: 1)
    spare5_nand2_8x_in1 <= lit(1, width: 1)
    spare5_buf_16x_in <= lit(1, width: 1)
    spare5_nor2_16x_in0 <= lit(0, width: 1)
    spare5_nor2_16x_in1 <= lit(0, width: 1)
    spare5_inv_32x_in <= lit(1, width: 1)
    spare6_flop_d <= lit(0, width: 1)
    spare6_buf_32x_in <= lit(1, width: 1)
    spare6_nand3_8x_in0 <= lit(1, width: 1)
    spare6_nand3_8x_in1 <= lit(1, width: 1)
    spare6_nand3_8x_in2 <= lit(1, width: 1)
    spare6_inv_8x_in <= lit(1, width: 1)
    spare6_aoi22_4x_in10 <= lit(1, width: 1)
    spare6_aoi22_4x_in11 <= lit(1, width: 1)
    spare6_aoi22_4x_in00 <= lit(1, width: 1)
    spare6_aoi22_4x_in01 <= lit(1, width: 1)
    spare6_buf_8x_in <= lit(1, width: 1)
    spare6_oai22_4x_in10 <= lit(1, width: 1)
    spare6_oai22_4x_in11 <= lit(1, width: 1)
    spare6_oai22_4x_in00 <= lit(1, width: 1)
    spare6_oai22_4x_in01 <= lit(1, width: 1)
    spare6_inv_16x_in <= lit(1, width: 1)
    spare6_nand2_16x_in0 <= lit(1, width: 1)
    spare6_nand2_16x_in1 <= lit(1, width: 1)
    spare6_nor3_4x_in0 <= lit(0, width: 1)
    spare6_nor3_4x_in1 <= lit(0, width: 1)
    spare6_nor3_4x_in2 <= lit(0, width: 1)
    spare6_nand2_8x_in0 <= lit(1, width: 1)
    spare6_nand2_8x_in1 <= lit(1, width: 1)
    spare6_buf_16x_in <= lit(1, width: 1)
    spare6_nor2_16x_in0 <= lit(0, width: 1)
    spare6_nor2_16x_in1 <= lit(0, width: 1)
    spare6_inv_32x_in <= lit(1, width: 1)
    spare7_flop_d <= lit(0, width: 1)
    spare7_buf_32x_in <= lit(1, width: 1)
    spare7_nand3_8x_in0 <= lit(1, width: 1)
    spare7_nand3_8x_in1 <= lit(1, width: 1)
    spare7_nand3_8x_in2 <= lit(1, width: 1)
    spare7_inv_8x_in <= lit(1, width: 1)
    spare7_aoi22_4x_in10 <= lit(1, width: 1)
    spare7_aoi22_4x_in11 <= lit(1, width: 1)
    spare7_aoi22_4x_in00 <= lit(1, width: 1)
    spare7_aoi22_4x_in01 <= lit(1, width: 1)
    spare7_buf_8x_in <= lit(1, width: 1)
    spare7_oai22_4x_in10 <= lit(1, width: 1)
    spare7_oai22_4x_in11 <= lit(1, width: 1)
    spare7_oai22_4x_in00 <= lit(1, width: 1)
    spare7_oai22_4x_in01 <= lit(1, width: 1)
    spare7_inv_16x_in <= lit(1, width: 1)
    spare7_nand2_16x_in0 <= lit(1, width: 1)
    spare7_nand2_16x_in1 <= lit(1, width: 1)
    spare7_nor3_4x_in0 <= lit(0, width: 1)
    spare7_nor3_4x_in1 <= lit(0, width: 1)
    spare7_nor3_4x_in2 <= lit(0, width: 1)
    spare7_nand2_8x_in0 <= lit(1, width: 1)
    spare7_nand2_8x_in1 <= lit(1, width: 1)
    spare7_buf_16x_in <= lit(1, width: 1)
    spare7_nor2_16x_in0 <= lit(0, width: 1)
    spare7_nor2_16x_in1 <= lit(0, width: 1)
    spare7_inv_32x_in <= lit(1, width: 1)
    spare8_flop_d <= lit(0, width: 1)
    spare8_buf_32x_in <= lit(1, width: 1)
    spare8_nand3_8x_in0 <= lit(1, width: 1)
    spare8_nand3_8x_in1 <= lit(1, width: 1)
    spare8_nand3_8x_in2 <= lit(1, width: 1)
    spare8_inv_8x_in <= lit(1, width: 1)
    spare8_aoi22_4x_in10 <= lit(1, width: 1)
    spare8_aoi22_4x_in11 <= lit(1, width: 1)
    spare8_aoi22_4x_in00 <= lit(1, width: 1)
    spare8_aoi22_4x_in01 <= lit(1, width: 1)
    spare8_buf_8x_in <= lit(1, width: 1)
    spare8_oai22_4x_in10 <= lit(1, width: 1)
    spare8_oai22_4x_in11 <= lit(1, width: 1)
    spare8_oai22_4x_in00 <= lit(1, width: 1)
    spare8_oai22_4x_in01 <= lit(1, width: 1)
    spare8_inv_16x_in <= lit(1, width: 1)
    spare8_nand2_16x_in0 <= lit(1, width: 1)
    spare8_nand2_16x_in1 <= lit(1, width: 1)
    spare8_nor3_4x_in0 <= lit(0, width: 1)
    spare8_nor3_4x_in1 <= lit(0, width: 1)
    spare8_nor3_4x_in2 <= lit(0, width: 1)
    spare8_nand2_8x_in0 <= lit(1, width: 1)
    spare8_nand2_8x_in1 <= lit(1, width: 1)
    spare8_buf_16x_in <= lit(1, width: 1)
    spare8_nor2_16x_in0 <= lit(0, width: 1)
    spare8_nor2_16x_in1 <= lit(0, width: 1)
    spare8_inv_32x_in <= lit(1, width: 1)
    spare9_flop_d <= lit(0, width: 1)
    spare9_buf_32x_in <= lit(1, width: 1)
    spare9_nand3_8x_in0 <= lit(1, width: 1)
    spare9_nand3_8x_in1 <= lit(1, width: 1)
    spare9_nand3_8x_in2 <= lit(1, width: 1)
    spare9_inv_8x_in <= lit(1, width: 1)
    spare9_aoi22_4x_in10 <= lit(1, width: 1)
    spare9_aoi22_4x_in11 <= lit(1, width: 1)
    spare9_aoi22_4x_in00 <= lit(1, width: 1)
    spare9_aoi22_4x_in01 <= lit(1, width: 1)
    spare9_buf_8x_in <= lit(1, width: 1)
    spare9_oai22_4x_in10 <= lit(1, width: 1)
    spare9_oai22_4x_in11 <= lit(1, width: 1)
    spare9_oai22_4x_in00 <= lit(1, width: 1)
    spare9_oai22_4x_in01 <= lit(1, width: 1)
    spare9_inv_16x_in <= lit(1, width: 1)
    spare9_nand2_16x_in0 <= lit(1, width: 1)
    spare9_nand2_16x_in1 <= lit(1, width: 1)
    spare9_nor3_4x_in0 <= lit(0, width: 1)
    spare9_nor3_4x_in1 <= lit(0, width: 1)
    spare9_nor3_4x_in2 <= lit(0, width: 1)
    spare9_nand2_8x_in0 <= lit(1, width: 1)
    spare9_nand2_8x_in1 <= lit(1, width: 1)
    spare9_buf_16x_in <= lit(1, width: 1)
    spare9_nor2_16x_in0 <= lit(0, width: 1)
    spare9_nor2_16x_in1 <= lit(0, width: 1)
    spare9_inv_32x_in <= lit(1, width: 1)
    spare10_flop_d <= lit(0, width: 1)
    spare10_buf_32x_in <= lit(1, width: 1)
    spare10_nand3_8x_in0 <= lit(1, width: 1)
    spare10_nand3_8x_in1 <= lit(1, width: 1)
    spare10_nand3_8x_in2 <= lit(1, width: 1)
    spare10_inv_8x_in <= lit(1, width: 1)
    spare10_aoi22_4x_in10 <= lit(1, width: 1)
    spare10_aoi22_4x_in11 <= lit(1, width: 1)
    spare10_aoi22_4x_in00 <= lit(1, width: 1)
    spare10_aoi22_4x_in01 <= lit(1, width: 1)
    spare10_buf_8x_in <= lit(1, width: 1)
    spare10_oai22_4x_in10 <= lit(1, width: 1)
    spare10_oai22_4x_in11 <= lit(1, width: 1)
    spare10_oai22_4x_in00 <= lit(1, width: 1)
    spare10_oai22_4x_in01 <= lit(1, width: 1)
    spare10_inv_16x_in <= lit(1, width: 1)
    spare10_nand2_16x_in0 <= lit(1, width: 1)
    spare10_nand2_16x_in1 <= lit(1, width: 1)
    spare10_nor3_4x_in0 <= lit(0, width: 1)
    spare10_nor3_4x_in1 <= lit(0, width: 1)
    spare10_nor3_4x_in2 <= lit(0, width: 1)
    spare10_nand2_8x_in0 <= lit(1, width: 1)
    spare10_nand2_8x_in1 <= lit(1, width: 1)
    spare10_buf_16x_in <= lit(1, width: 1)
    spare10_nor2_16x_in0 <= lit(0, width: 1)
    spare10_nor2_16x_in1 <= lit(0, width: 1)
    spare10_inv_32x_in <= lit(1, width: 1)
    spare11_flop_d <= lit(0, width: 1)
    spare11_buf_32x_in <= lit(1, width: 1)
    spare11_nand3_8x_in0 <= lit(1, width: 1)
    spare11_nand3_8x_in1 <= lit(1, width: 1)
    spare11_nand3_8x_in2 <= lit(1, width: 1)
    spare11_inv_8x_in <= lit(1, width: 1)
    spare11_aoi22_4x_in10 <= lit(1, width: 1)
    spare11_aoi22_4x_in11 <= lit(1, width: 1)
    spare11_aoi22_4x_in00 <= lit(1, width: 1)
    spare11_aoi22_4x_in01 <= lit(1, width: 1)
    spare11_buf_8x_in <= lit(1, width: 1)
    spare11_oai22_4x_in10 <= lit(1, width: 1)
    spare11_oai22_4x_in11 <= lit(1, width: 1)
    spare11_oai22_4x_in00 <= lit(1, width: 1)
    spare11_oai22_4x_in01 <= lit(1, width: 1)
    spare11_inv_16x_in <= lit(1, width: 1)
    spare11_nand2_16x_in0 <= lit(1, width: 1)
    spare11_nand2_16x_in1 <= lit(1, width: 1)
    spare11_nor3_4x_in0 <= lit(0, width: 1)
    spare11_nor3_4x_in1 <= lit(0, width: 1)
    spare11_nor3_4x_in2 <= lit(0, width: 1)
    spare11_nand2_8x_in0 <= lit(1, width: 1)
    spare11_nand2_8x_in1 <= lit(1, width: 1)
    spare11_buf_16x_in <= lit(1, width: 1)
    spare11_nor2_16x_in0 <= lit(0, width: 1)
    spare11_nor2_16x_in1 <= lit(0, width: 1)
    spare11_inv_32x_in <= lit(1, width: 1)
    spare12_flop_d <= lit(0, width: 1)
    spare12_buf_32x_in <= lit(1, width: 1)
    spare12_nand3_8x_in0 <= lit(1, width: 1)
    spare12_nand3_8x_in1 <= lit(1, width: 1)
    spare12_nand3_8x_in2 <= lit(1, width: 1)
    spare12_inv_8x_in <= lit(1, width: 1)
    spare12_aoi22_4x_in10 <= lit(1, width: 1)
    spare12_aoi22_4x_in11 <= lit(1, width: 1)
    spare12_aoi22_4x_in00 <= lit(1, width: 1)
    spare12_aoi22_4x_in01 <= lit(1, width: 1)
    spare12_buf_8x_in <= lit(1, width: 1)
    spare12_oai22_4x_in10 <= lit(1, width: 1)
    spare12_oai22_4x_in11 <= lit(1, width: 1)
    spare12_oai22_4x_in00 <= lit(1, width: 1)
    spare12_oai22_4x_in01 <= lit(1, width: 1)
    spare12_inv_16x_in <= lit(1, width: 1)
    spare12_nand2_16x_in0 <= lit(1, width: 1)
    spare12_nand2_16x_in1 <= lit(1, width: 1)
    spare12_nor3_4x_in0 <= lit(0, width: 1)
    spare12_nor3_4x_in1 <= lit(0, width: 1)
    spare12_nor3_4x_in2 <= lit(0, width: 1)
    spare12_nand2_8x_in0 <= lit(1, width: 1)
    spare12_nand2_8x_in1 <= lit(1, width: 1)
    spare12_buf_16x_in <= lit(1, width: 1)
    spare12_nor2_16x_in0 <= lit(0, width: 1)
    spare12_nor2_16x_in1 <= lit(0, width: 1)
    spare12_inv_32x_in <= lit(1, width: 1)
    spare13_flop_d <= lit(0, width: 1)
    spare13_buf_32x_in <= lit(1, width: 1)
    spare13_nand3_8x_in0 <= lit(1, width: 1)
    spare13_nand3_8x_in1 <= lit(1, width: 1)
    spare13_nand3_8x_in2 <= lit(1, width: 1)
    spare13_inv_8x_in <= lit(1, width: 1)
    spare13_aoi22_4x_in10 <= lit(1, width: 1)
    spare13_aoi22_4x_in11 <= lit(1, width: 1)
    spare13_aoi22_4x_in00 <= lit(1, width: 1)
    spare13_aoi22_4x_in01 <= lit(1, width: 1)
    spare13_buf_8x_in <= lit(1, width: 1)
    spare13_oai22_4x_in10 <= lit(1, width: 1)
    spare13_oai22_4x_in11 <= lit(1, width: 1)
    spare13_oai22_4x_in00 <= lit(1, width: 1)
    spare13_oai22_4x_in01 <= lit(1, width: 1)
    spare13_inv_16x_in <= lit(1, width: 1)
    spare13_nand2_16x_in0 <= lit(1, width: 1)
    spare13_nand2_16x_in1 <= lit(1, width: 1)
    spare13_nor3_4x_in0 <= lit(0, width: 1)
    spare13_nor3_4x_in1 <= lit(0, width: 1)
    spare13_nor3_4x_in2 <= lit(0, width: 1)
    spare13_nand2_8x_in0 <= lit(1, width: 1)
    spare13_nand2_8x_in1 <= lit(1, width: 1)
    spare13_buf_16x_in <= lit(1, width: 1)
    spare13_nor2_16x_in0 <= lit(0, width: 1)
    spare13_nor2_16x_in1 <= lit(0, width: 1)
    spare13_inv_32x_in <= lit(1, width: 1)
    spare14_flop_d <= lit(0, width: 1)
    spare14_buf_32x_in <= lit(1, width: 1)
    spare14_nand3_8x_in0 <= lit(1, width: 1)
    spare14_nand3_8x_in1 <= lit(1, width: 1)
    spare14_nand3_8x_in2 <= lit(1, width: 1)
    spare14_inv_8x_in <= lit(1, width: 1)
    spare14_aoi22_4x_in10 <= lit(1, width: 1)
    spare14_aoi22_4x_in11 <= lit(1, width: 1)
    spare14_aoi22_4x_in00 <= lit(1, width: 1)
    spare14_aoi22_4x_in01 <= lit(1, width: 1)
    spare14_buf_8x_in <= lit(1, width: 1)
    spare14_oai22_4x_in10 <= lit(1, width: 1)
    spare14_oai22_4x_in11 <= lit(1, width: 1)
    spare14_oai22_4x_in00 <= lit(1, width: 1)
    spare14_oai22_4x_in01 <= lit(1, width: 1)
    spare14_inv_16x_in <= lit(1, width: 1)
    spare14_nand2_16x_in0 <= lit(1, width: 1)
    spare14_nand2_16x_in1 <= lit(1, width: 1)
    spare14_nor3_4x_in0 <= lit(0, width: 1)
    spare14_nor3_4x_in1 <= lit(0, width: 1)
    spare14_nor3_4x_in2 <= lit(0, width: 1)
    spare14_nand2_8x_in0 <= lit(1, width: 1)
    spare14_nand2_8x_in1 <= lit(1, width: 1)
    spare14_buf_16x_in <= lit(1, width: 1)
    spare14_nor2_16x_in0 <= lit(0, width: 1)
    spare14_nor2_16x_in1 <= lit(0, width: 1)
    spare14_inv_32x_in <= lit(1, width: 1)
    spare15_flop_d <= lit(0, width: 1)
    spare15_buf_32x_in <= lit(1, width: 1)
    spare15_nand3_8x_in0 <= lit(1, width: 1)
    spare15_nand3_8x_in1 <= lit(1, width: 1)
    spare15_nand3_8x_in2 <= lit(1, width: 1)
    spare15_inv_8x_in <= lit(1, width: 1)
    spare15_aoi22_4x_in10 <= lit(1, width: 1)
    spare15_aoi22_4x_in11 <= lit(1, width: 1)
    spare15_aoi22_4x_in00 <= lit(1, width: 1)
    spare15_aoi22_4x_in01 <= lit(1, width: 1)
    spare15_buf_8x_in <= lit(1, width: 1)
    spare15_oai22_4x_in10 <= lit(1, width: 1)
    spare15_oai22_4x_in11 <= lit(1, width: 1)
    spare15_oai22_4x_in00 <= lit(1, width: 1)
    spare15_oai22_4x_in01 <= lit(1, width: 1)
    spare15_inv_16x_in <= lit(1, width: 1)
    spare15_nand2_16x_in0 <= lit(1, width: 1)
    spare15_nand2_16x_in1 <= lit(1, width: 1)
    spare15_nor3_4x_in0 <= lit(0, width: 1)
    spare15_nor3_4x_in1 <= lit(0, width: 1)
    spare15_nor3_4x_in2 <= lit(0, width: 1)
    spare15_nand2_8x_in0 <= lit(1, width: 1)
    spare15_nand2_8x_in1 <= lit(1, width: 1)
    spare15_buf_16x_in <= lit(1, width: 1)
    spare15_nor2_16x_in0 <= lit(0, width: 1)
    spare15_nor2_16x_in1 <= lit(0, width: 1)
    spare15_inv_32x_in <= lit(1, width: 1)
  end
end

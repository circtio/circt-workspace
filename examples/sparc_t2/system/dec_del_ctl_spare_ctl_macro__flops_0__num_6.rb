# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: dec_del_ctl.v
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

# design/sys/iop/spc/dec/rtl/dec_del_ctl.v:3062 (fixed configuration)
class DecDelCtlSpareCtlMacroFlops0Num6 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dec_del_ctl_spare_ctl_macro__flops_0__num_6"
  end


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

  behavior do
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
  end
end

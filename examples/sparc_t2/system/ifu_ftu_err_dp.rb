# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_ftu_err_dp.v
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

# design/sys/iop/spc/ifu/rtl/ifu_ftu_err_dp.v:35 (fixed configuration)
class IfuFtuErrDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_ftu_err_dp"
  end

  input :ict_itlb_way_0_tag_f, width: 30
  input :ict_itlb_way_1_tag_f, width: 30
  input :ict_itlb_way_2_tag_f, width: 30
  input :ict_itlb_way_3_tag_f, width: 30
  input :ict_itlb_way_4_tag_f, width: 30
  input :ict_itlb_way_5_tag_f, width: 30
  input :ict_itlb_way_6_tag_f, width: 30
  input :ict_itlb_way_7_tag_f, width: 30
  output :err_w0_8b_parity_f, width: 4
  output :err_w1_8b_parity_f, width: 4
  output :err_w2_8b_parity_f, width: 4
  output :err_w3_8b_parity_f, width: 4
  output :err_w4_8b_parity_f, width: 4
  output :err_w5_8b_parity_f, width: 4
  output :err_w6_8b_parity_f, width: 4
  output :err_w7_8b_parity_f, width: 4

  wire :err_w0_8b_parity_f_3_xor0
  wire :err_w0_8b_parity_f_3_xor1
  wire :err_w0_8b_parity_f_in, width: 4
  wire :err_w0_8b_parity_f_2_xor0
  wire :err_w0_8b_parity_f_2_xor1
  wire :err_w0_8b_parity_f_2_xor2
  wire :err_w0_8b_parity_f_1_xor0
  wire :err_w0_8b_parity_f_1_xor1
  wire :err_w0_8b_parity_f_1_xor2
  wire :err_w0_8b_parity_f_0_xor0
  wire :err_w0_8b_parity_f_0_xor1
  wire :err_w0_8b_parity_f_0_xor2
  wire :err_w1_8b_parity_f_3_xor0
  wire :err_w1_8b_parity_f_3_xor1
  wire :err_w1_8b_parity_f_in, width: 4
  wire :err_w1_8b_parity_f_2_xor0
  wire :err_w1_8b_parity_f_2_xor1
  wire :err_w1_8b_parity_f_2_xor2
  wire :err_w1_8b_parity_f_1_xor0
  wire :err_w1_8b_parity_f_1_xor1
  wire :err_w1_8b_parity_f_1_xor2
  wire :err_w1_8b_parity_f_0_xor0
  wire :err_w1_8b_parity_f_0_xor1
  wire :err_w1_8b_parity_f_0_xor2
  wire :err_w2_8b_parity_f_3_xor0
  wire :err_w2_8b_parity_f_3_xor1
  wire :err_w2_8b_parity_f_in, width: 4
  wire :err_w2_8b_parity_f_2_xor0
  wire :err_w2_8b_parity_f_2_xor1
  wire :err_w2_8b_parity_f_2_xor2
  wire :err_w2_8b_parity_f_1_xor0
  wire :err_w2_8b_parity_f_1_xor1
  wire :err_w2_8b_parity_f_1_xor2
  wire :err_w2_8b_parity_f_0_xor0
  wire :err_w2_8b_parity_f_0_xor1
  wire :err_w2_8b_parity_f_0_xor2
  wire :err_w3_8b_parity_f_3_xor0
  wire :err_w3_8b_parity_f_3_xor1
  wire :err_w3_8b_parity_f_in, width: 4
  wire :err_w3_8b_parity_f_2_xor0
  wire :err_w3_8b_parity_f_2_xor1
  wire :err_w3_8b_parity_f_2_xor2
  wire :err_w3_8b_parity_f_1_xor0
  wire :err_w3_8b_parity_f_1_xor1
  wire :err_w3_8b_parity_f_1_xor2
  wire :err_w3_8b_parity_f_0_xor0
  wire :err_w3_8b_parity_f_0_xor1
  wire :err_w3_8b_parity_f_0_xor2
  wire :err_w4_8b_parity_f_3_xor0
  wire :err_w4_8b_parity_f_3_xor1
  wire :err_w4_8b_parity_f_in, width: 4
  wire :err_w4_8b_parity_f_2_xor0
  wire :err_w4_8b_parity_f_2_xor1
  wire :err_w4_8b_parity_f_2_xor2
  wire :err_w4_8b_parity_f_1_xor0
  wire :err_w4_8b_parity_f_1_xor1
  wire :err_w4_8b_parity_f_1_xor2
  wire :err_w4_8b_parity_f_0_xor0
  wire :err_w4_8b_parity_f_0_xor1
  wire :err_w4_8b_parity_f_0_xor2
  wire :err_w5_8b_parity_f_3_xor0
  wire :err_w5_8b_parity_f_3_xor1
  wire :err_w5_8b_parity_f_in, width: 4
  wire :err_w5_8b_parity_f_2_xor0
  wire :err_w5_8b_parity_f_2_xor1
  wire :err_w5_8b_parity_f_2_xor2
  wire :err_w5_8b_parity_f_1_xor0
  wire :err_w5_8b_parity_f_1_xor1
  wire :err_w5_8b_parity_f_1_xor2
  wire :err_w5_8b_parity_f_0_xor0
  wire :err_w5_8b_parity_f_0_xor1
  wire :err_w5_8b_parity_f_0_xor2
  wire :err_w6_8b_parity_f_3_xor0
  wire :err_w6_8b_parity_f_3_xor1
  wire :err_w6_8b_parity_f_in, width: 4
  wire :err_w6_8b_parity_f_2_xor0
  wire :err_w6_8b_parity_f_2_xor1
  wire :err_w6_8b_parity_f_2_xor2
  wire :err_w6_8b_parity_f_1_xor0
  wire :err_w6_8b_parity_f_1_xor1
  wire :err_w6_8b_parity_f_1_xor2
  wire :err_w6_8b_parity_f_0_xor0
  wire :err_w6_8b_parity_f_0_xor1
  wire :err_w6_8b_parity_f_0_xor2
  wire :err_w7_8b_parity_f_3_xor0
  wire :err_w7_8b_parity_f_3_xor1
  wire :err_w7_8b_parity_f_in, width: 4
  wire :err_w7_8b_parity_f_2_xor0
  wire :err_w7_8b_parity_f_2_xor1
  wire :err_w7_8b_parity_f_2_xor2
  wire :err_w7_8b_parity_f_1_xor0
  wire :err_w7_8b_parity_f_1_xor1
  wire :err_w7_8b_parity_f_1_xor2
  wire :err_w7_8b_parity_f_0_xor0
  wire :err_w7_8b_parity_f_0_xor1
  wire :err_w7_8b_parity_f_0_xor2
  wire :w0_8b_p3_xor0_din0
  wire :w0_8b_p3_xor0_din1
  wire :w0_8b_p3_xor0_din2
  wire :w0_8b_p3_xor1_din0
  wire :w0_8b_p3_xor1_din1
  wire :w0_8b_p3_xor1_din2
  wire :w0_8b_p3_xor2_dout
  wire :w0_8b_p2_xor0_din0
  wire :w0_8b_p2_xor0_din1
  wire :w0_8b_p2_xor0_din2
  wire :w0_8b_p2_xor1_din0
  wire :w0_8b_p2_xor1_din1
  wire :w0_8b_p2_xor1_din2
  wire :w0_8b_p2_xor2_din0
  wire :w0_8b_p2_xor2_din1
  wire :w0_8b_p2_xor3_dout
  wire :w0_8b_p1_xor0_din0
  wire :w0_8b_p1_xor0_din1
  wire :w0_8b_p1_xor0_din2
  wire :w0_8b_p1_xor1_din0
  wire :w0_8b_p1_xor1_din1
  wire :w0_8b_p1_xor1_din2
  wire :w0_8b_p1_xor2_din0
  wire :w0_8b_p1_xor2_din1
  wire :w0_8b_p1_xor3_dout
  wire :w0_8b_p0_xor0_din0
  wire :w0_8b_p0_xor0_din1
  wire :w0_8b_p0_xor0_din2
  wire :w0_8b_p0_xor1_din0
  wire :w0_8b_p0_xor1_din1
  wire :w0_8b_p0_xor1_din2
  wire :w0_8b_p0_xor2_din0
  wire :w0_8b_p0_xor2_din1
  wire :w0_8b_p0_xor3_dout
  wire :w0_buff_dout, width: 4
  wire :w1_8b_p3_xor0_din0
  wire :w1_8b_p3_xor0_din1
  wire :w1_8b_p3_xor0_din2
  wire :w1_8b_p3_xor1_din0
  wire :w1_8b_p3_xor1_din1
  wire :w1_8b_p3_xor1_din2
  wire :w1_8b_p3_xor2_dout
  wire :w1_8b_p2_xor0_din0
  wire :w1_8b_p2_xor0_din1
  wire :w1_8b_p2_xor0_din2
  wire :w1_8b_p2_xor1_din0
  wire :w1_8b_p2_xor1_din1
  wire :w1_8b_p2_xor1_din2
  wire :w1_8b_p2_xor2_din0
  wire :w1_8b_p2_xor2_din1
  wire :w1_8b_p2_xor3_dout
  wire :w1_8b_p1_xor0_din0
  wire :w1_8b_p1_xor0_din1
  wire :w1_8b_p1_xor0_din2
  wire :w1_8b_p1_xor1_din0
  wire :w1_8b_p1_xor1_din1
  wire :w1_8b_p1_xor1_din2
  wire :w1_8b_p1_xor2_din0
  wire :w1_8b_p1_xor2_din1
  wire :w1_8b_p1_xor3_dout
  wire :w1_8b_p0_xor0_din0
  wire :w1_8b_p0_xor0_din1
  wire :w1_8b_p0_xor0_din2
  wire :w1_8b_p0_xor1_din0
  wire :w1_8b_p0_xor1_din1
  wire :w1_8b_p0_xor1_din2
  wire :w1_8b_p0_xor2_din0
  wire :w1_8b_p0_xor2_din1
  wire :w1_8b_p0_xor3_dout
  wire :w1_buff_dout, width: 4
  wire :w2_8b_p3_xor0_din0
  wire :w2_8b_p3_xor0_din1
  wire :w2_8b_p3_xor0_din2
  wire :w2_8b_p3_xor1_din0
  wire :w2_8b_p3_xor1_din1
  wire :w2_8b_p3_xor1_din2
  wire :w2_8b_p3_xor2_dout
  wire :w2_8b_p2_xor0_din0
  wire :w2_8b_p2_xor0_din1
  wire :w2_8b_p2_xor0_din2
  wire :w2_8b_p2_xor1_din0
  wire :w2_8b_p2_xor1_din1
  wire :w2_8b_p2_xor1_din2
  wire :w2_8b_p2_xor2_din0
  wire :w2_8b_p2_xor2_din1
  wire :w2_8b_p2_xor3_dout
  wire :w2_8b_p1_xor0_din0
  wire :w2_8b_p1_xor0_din1
  wire :w2_8b_p1_xor0_din2
  wire :w2_8b_p1_xor1_din0
  wire :w2_8b_p1_xor1_din1
  wire :w2_8b_p1_xor1_din2
  wire :w2_8b_p1_xor2_din0
  wire :w2_8b_p1_xor2_din1
  wire :w2_8b_p1_xor3_dout
  wire :w2_8b_p0_xor0_din0
  wire :w2_8b_p0_xor0_din1
  wire :w2_8b_p0_xor0_din2
  wire :w2_8b_p0_xor1_din0
  wire :w2_8b_p0_xor1_din1
  wire :w2_8b_p0_xor1_din2
  wire :w2_8b_p0_xor2_din0
  wire :w2_8b_p0_xor2_din1
  wire :w2_8b_p0_xor3_dout
  wire :w2_buff_dout, width: 4
  wire :w3_8b_p3_xor0_din0
  wire :w3_8b_p3_xor0_din1
  wire :w3_8b_p3_xor0_din2
  wire :w3_8b_p3_xor1_din0
  wire :w3_8b_p3_xor1_din1
  wire :w3_8b_p3_xor1_din2
  wire :w3_8b_p3_xor2_dout
  wire :w3_8b_p2_xor0_din0
  wire :w3_8b_p2_xor0_din1
  wire :w3_8b_p2_xor0_din2
  wire :w3_8b_p2_xor1_din0
  wire :w3_8b_p2_xor1_din1
  wire :w3_8b_p2_xor1_din2
  wire :w3_8b_p2_xor2_din0
  wire :w3_8b_p2_xor2_din1
  wire :w3_8b_p2_xor3_dout
  wire :w3_8b_p1_xor0_din0
  wire :w3_8b_p1_xor0_din1
  wire :w3_8b_p1_xor0_din2
  wire :w3_8b_p1_xor1_din0
  wire :w3_8b_p1_xor1_din1
  wire :w3_8b_p1_xor1_din2
  wire :w3_8b_p1_xor2_din0
  wire :w3_8b_p1_xor2_din1
  wire :w3_8b_p1_xor3_dout
  wire :w3_8b_p0_xor0_din0
  wire :w3_8b_p0_xor0_din1
  wire :w3_8b_p0_xor0_din2
  wire :w3_8b_p0_xor1_din0
  wire :w3_8b_p0_xor1_din1
  wire :w3_8b_p0_xor1_din2
  wire :w3_8b_p0_xor2_din0
  wire :w3_8b_p0_xor2_din1
  wire :w3_8b_p0_xor3_dout
  wire :w3_buff_dout, width: 4
  wire :w4_8b_p3_xor0_din0
  wire :w4_8b_p3_xor0_din1
  wire :w4_8b_p3_xor0_din2
  wire :w4_8b_p3_xor1_din0
  wire :w4_8b_p3_xor1_din1
  wire :w4_8b_p3_xor1_din2
  wire :w4_8b_p3_xor2_dout
  wire :w4_8b_p2_xor0_din0
  wire :w4_8b_p2_xor0_din1
  wire :w4_8b_p2_xor0_din2
  wire :w4_8b_p2_xor1_din0
  wire :w4_8b_p2_xor1_din1
  wire :w4_8b_p2_xor1_din2
  wire :w4_8b_p2_xor2_din0
  wire :w4_8b_p2_xor2_din1
  wire :w4_8b_p2_xor3_dout
  wire :w4_8b_p1_xor0_din0
  wire :w4_8b_p1_xor0_din1
  wire :w4_8b_p1_xor0_din2
  wire :w4_8b_p1_xor1_din0
  wire :w4_8b_p1_xor1_din1
  wire :w4_8b_p1_xor1_din2
  wire :w4_8b_p1_xor2_din0
  wire :w4_8b_p1_xor2_din1
  wire :w4_8b_p1_xor3_dout
  wire :w4_8b_p0_xor0_din0
  wire :w4_8b_p0_xor0_din1
  wire :w4_8b_p0_xor0_din2
  wire :w4_8b_p0_xor1_din0
  wire :w4_8b_p0_xor1_din1
  wire :w4_8b_p0_xor1_din2
  wire :w4_8b_p0_xor2_din0
  wire :w4_8b_p0_xor2_din1
  wire :w4_8b_p0_xor3_dout
  wire :w4_buff_dout, width: 4
  wire :w5_8b_p3_xor0_din0
  wire :w5_8b_p3_xor0_din1
  wire :w5_8b_p3_xor0_din2
  wire :w5_8b_p3_xor1_din0
  wire :w5_8b_p3_xor1_din1
  wire :w5_8b_p3_xor1_din2
  wire :w5_8b_p3_xor2_dout
  wire :w5_8b_p2_xor0_din0
  wire :w5_8b_p2_xor0_din1
  wire :w5_8b_p2_xor0_din2
  wire :w5_8b_p2_xor1_din0
  wire :w5_8b_p2_xor1_din1
  wire :w5_8b_p2_xor1_din2
  wire :w5_8b_p2_xor2_din0
  wire :w5_8b_p2_xor2_din1
  wire :w5_8b_p2_xor3_dout
  wire :w5_8b_p1_xor0_din0
  wire :w5_8b_p1_xor0_din1
  wire :w5_8b_p1_xor0_din2
  wire :w5_8b_p1_xor1_din0
  wire :w5_8b_p1_xor1_din1
  wire :w5_8b_p1_xor1_din2
  wire :w5_8b_p1_xor2_din0
  wire :w5_8b_p1_xor2_din1
  wire :w5_8b_p1_xor3_dout
  wire :w5_8b_p0_xor0_din0
  wire :w5_8b_p0_xor0_din1
  wire :w5_8b_p0_xor0_din2
  wire :w5_8b_p0_xor1_din0
  wire :w5_8b_p0_xor1_din1
  wire :w5_8b_p0_xor1_din2
  wire :w5_8b_p0_xor2_din0
  wire :w5_8b_p0_xor2_din1
  wire :w5_8b_p0_xor3_dout
  wire :w5_buff_dout, width: 4
  wire :w6_8b_p3_xor0_din0
  wire :w6_8b_p3_xor0_din1
  wire :w6_8b_p3_xor0_din2
  wire :w6_8b_p3_xor1_din0
  wire :w6_8b_p3_xor1_din1
  wire :w6_8b_p3_xor1_din2
  wire :w6_8b_p3_xor2_dout
  wire :w6_8b_p2_xor0_din0
  wire :w6_8b_p2_xor0_din1
  wire :w6_8b_p2_xor0_din2
  wire :w6_8b_p2_xor1_din0
  wire :w6_8b_p2_xor1_din1
  wire :w6_8b_p2_xor1_din2
  wire :w6_8b_p2_xor2_din0
  wire :w6_8b_p2_xor2_din1
  wire :w6_8b_p2_xor3_dout
  wire :w6_8b_p1_xor0_din0
  wire :w6_8b_p1_xor0_din1
  wire :w6_8b_p1_xor0_din2
  wire :w6_8b_p1_xor1_din0
  wire :w6_8b_p1_xor1_din1
  wire :w6_8b_p1_xor1_din2
  wire :w6_8b_p1_xor2_din0
  wire :w6_8b_p1_xor2_din1
  wire :w6_8b_p1_xor3_dout
  wire :w6_8b_p0_xor0_din0
  wire :w6_8b_p0_xor0_din1
  wire :w6_8b_p0_xor0_din2
  wire :w6_8b_p0_xor1_din0
  wire :w6_8b_p0_xor1_din1
  wire :w6_8b_p0_xor1_din2
  wire :w6_8b_p0_xor2_din0
  wire :w6_8b_p0_xor2_din1
  wire :w6_8b_p0_xor3_dout
  wire :w6_buff_dout, width: 4
  wire :w7_8b_p3_xor0_din0
  wire :w7_8b_p3_xor0_din1
  wire :w7_8b_p3_xor0_din2
  wire :w7_8b_p3_xor1_din0
  wire :w7_8b_p3_xor1_din1
  wire :w7_8b_p3_xor1_din2
  wire :w7_8b_p3_xor2_dout
  wire :w7_8b_p2_xor0_din0
  wire :w7_8b_p2_xor0_din1
  wire :w7_8b_p2_xor0_din2
  wire :w7_8b_p2_xor1_din0
  wire :w7_8b_p2_xor1_din1
  wire :w7_8b_p2_xor1_din2
  wire :w7_8b_p2_xor2_din0
  wire :w7_8b_p2_xor2_din1
  wire :w7_8b_p2_xor3_dout
  wire :w7_8b_p1_xor0_din0
  wire :w7_8b_p1_xor0_din1
  wire :w7_8b_p1_xor0_din2
  wire :w7_8b_p1_xor1_din0
  wire :w7_8b_p1_xor1_din1
  wire :w7_8b_p1_xor1_din2
  wire :w7_8b_p1_xor2_din0
  wire :w7_8b_p1_xor2_din1
  wire :w7_8b_p1_xor3_dout
  wire :w7_8b_p0_xor0_din0
  wire :w7_8b_p0_xor0_din1
  wire :w7_8b_p0_xor0_din2
  wire :w7_8b_p0_xor1_din0
  wire :w7_8b_p0_xor1_din1
  wire :w7_8b_p0_xor1_din2
  wire :w7_8b_p0_xor2_din0
  wire :w7_8b_p0_xor2_din1
  wire :w7_8b_p0_xor3_dout
  wire :w7_buff_dout, width: 4

  instance :w0_8b_p3_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w0_8b_p3_xor0_din0 => [:w0_8b_p3_xor0, :din0]
  port :w0_8b_p3_xor0_din1 => [:w0_8b_p3_xor0, :din1]
  port :w0_8b_p3_xor0_din2 => [:w0_8b_p3_xor0, :din2]
  port [:w0_8b_p3_xor0, :dout] => :err_w0_8b_parity_f_3_xor0

  instance :w0_8b_p3_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w0_8b_p3_xor1_din0 => [:w0_8b_p3_xor1, :din0]
  port :w0_8b_p3_xor1_din1 => [:w0_8b_p3_xor1, :din1]
  port :w0_8b_p3_xor1_din2 => [:w0_8b_p3_xor1, :din2]
  port [:w0_8b_p3_xor1, :dout] => :err_w0_8b_parity_f_3_xor1

  instance :w0_8b_p3_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :err_w0_8b_parity_f_3_xor1 => [:w0_8b_p3_xor2, :din0]
  port :err_w0_8b_parity_f_3_xor0 => [:w0_8b_p3_xor2, :din1]
  port [:w0_8b_p3_xor2, :dout] => :w0_8b_p3_xor2_dout

  instance :w0_8b_p2_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w0_8b_p2_xor0_din0 => [:w0_8b_p2_xor0, :din0]
  port :w0_8b_p2_xor0_din1 => [:w0_8b_p2_xor0, :din1]
  port :w0_8b_p2_xor0_din2 => [:w0_8b_p2_xor0, :din2]
  port [:w0_8b_p2_xor0, :dout] => :err_w0_8b_parity_f_2_xor0

  instance :w0_8b_p2_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w0_8b_p2_xor1_din0 => [:w0_8b_p2_xor1, :din0]
  port :w0_8b_p2_xor1_din1 => [:w0_8b_p2_xor1, :din1]
  port :w0_8b_p2_xor1_din2 => [:w0_8b_p2_xor1, :din2]
  port [:w0_8b_p2_xor1, :dout] => :err_w0_8b_parity_f_2_xor1

  instance :w0_8b_p2_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w0_8b_p2_xor2_din0 => [:w0_8b_p2_xor2, :din0]
  port :w0_8b_p2_xor2_din1 => [:w0_8b_p2_xor2, :din1]
  port [:w0_8b_p2_xor2, :dout] => :err_w0_8b_parity_f_2_xor2

  instance :w0_8b_p2_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w0_8b_parity_f_2_xor2 => [:w0_8b_p2_xor3, :din0]
  port :err_w0_8b_parity_f_2_xor1 => [:w0_8b_p2_xor3, :din1]
  port :err_w0_8b_parity_f_2_xor0 => [:w0_8b_p2_xor3, :din2]
  port [:w0_8b_p2_xor3, :dout] => :w0_8b_p2_xor3_dout

  instance :w0_8b_p1_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w0_8b_p1_xor0_din0 => [:w0_8b_p1_xor0, :din0]
  port :w0_8b_p1_xor0_din1 => [:w0_8b_p1_xor0, :din1]
  port :w0_8b_p1_xor0_din2 => [:w0_8b_p1_xor0, :din2]
  port [:w0_8b_p1_xor0, :dout] => :err_w0_8b_parity_f_1_xor0

  instance :w0_8b_p1_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w0_8b_p1_xor1_din0 => [:w0_8b_p1_xor1, :din0]
  port :w0_8b_p1_xor1_din1 => [:w0_8b_p1_xor1, :din1]
  port :w0_8b_p1_xor1_din2 => [:w0_8b_p1_xor1, :din2]
  port [:w0_8b_p1_xor1, :dout] => :err_w0_8b_parity_f_1_xor1

  instance :w0_8b_p1_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w0_8b_p1_xor2_din0 => [:w0_8b_p1_xor2, :din0]
  port :w0_8b_p1_xor2_din1 => [:w0_8b_p1_xor2, :din1]
  port [:w0_8b_p1_xor2, :dout] => :err_w0_8b_parity_f_1_xor2

  instance :w0_8b_p1_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w0_8b_parity_f_1_xor2 => [:w0_8b_p1_xor3, :din0]
  port :err_w0_8b_parity_f_1_xor1 => [:w0_8b_p1_xor3, :din1]
  port :err_w0_8b_parity_f_1_xor0 => [:w0_8b_p1_xor3, :din2]
  port [:w0_8b_p1_xor3, :dout] => :w0_8b_p1_xor3_dout

  instance :w0_8b_p0_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w0_8b_p0_xor0_din0 => [:w0_8b_p0_xor0, :din0]
  port :w0_8b_p0_xor0_din1 => [:w0_8b_p0_xor0, :din1]
  port :w0_8b_p0_xor0_din2 => [:w0_8b_p0_xor0, :din2]
  port [:w0_8b_p0_xor0, :dout] => :err_w0_8b_parity_f_0_xor0

  instance :w0_8b_p0_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w0_8b_p0_xor1_din0 => [:w0_8b_p0_xor1, :din0]
  port :w0_8b_p0_xor1_din1 => [:w0_8b_p0_xor1, :din1]
  port :w0_8b_p0_xor1_din2 => [:w0_8b_p0_xor1, :din2]
  port [:w0_8b_p0_xor1, :dout] => :err_w0_8b_parity_f_0_xor1

  instance :w0_8b_p0_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w0_8b_p0_xor2_din0 => [:w0_8b_p0_xor2, :din0]
  port :w0_8b_p0_xor2_din1 => [:w0_8b_p0_xor2, :din1]
  port [:w0_8b_p0_xor2, :dout] => :err_w0_8b_parity_f_0_xor2

  instance :w0_8b_p0_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w0_8b_parity_f_0_xor2 => [:w0_8b_p0_xor3, :din0]
  port :err_w0_8b_parity_f_0_xor1 => [:w0_8b_p0_xor3, :din1]
  port :err_w0_8b_parity_f_0_xor0 => [:w0_8b_p0_xor3, :din2]
  port [:w0_8b_p0_xor3, :dout] => :w0_8b_p0_xor3_dout

  instance :w0_buff, IfuFtuErrDpBuffMacroDbuff56xWidth4
  port :err_w0_8b_parity_f_in => [:w0_buff, :din]
  port [:w0_buff, :dout] => :w0_buff_dout

  instance :w1_8b_p3_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w1_8b_p3_xor0_din0 => [:w1_8b_p3_xor0, :din0]
  port :w1_8b_p3_xor0_din1 => [:w1_8b_p3_xor0, :din1]
  port :w1_8b_p3_xor0_din2 => [:w1_8b_p3_xor0, :din2]
  port [:w1_8b_p3_xor0, :dout] => :err_w1_8b_parity_f_3_xor0

  instance :w1_8b_p3_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w1_8b_p3_xor1_din0 => [:w1_8b_p3_xor1, :din0]
  port :w1_8b_p3_xor1_din1 => [:w1_8b_p3_xor1, :din1]
  port :w1_8b_p3_xor1_din2 => [:w1_8b_p3_xor1, :din2]
  port [:w1_8b_p3_xor1, :dout] => :err_w1_8b_parity_f_3_xor1

  instance :w1_8b_p3_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :err_w1_8b_parity_f_3_xor1 => [:w1_8b_p3_xor2, :din0]
  port :err_w1_8b_parity_f_3_xor0 => [:w1_8b_p3_xor2, :din1]
  port [:w1_8b_p3_xor2, :dout] => :w1_8b_p3_xor2_dout

  instance :w1_8b_p2_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w1_8b_p2_xor0_din0 => [:w1_8b_p2_xor0, :din0]
  port :w1_8b_p2_xor0_din1 => [:w1_8b_p2_xor0, :din1]
  port :w1_8b_p2_xor0_din2 => [:w1_8b_p2_xor0, :din2]
  port [:w1_8b_p2_xor0, :dout] => :err_w1_8b_parity_f_2_xor0

  instance :w1_8b_p2_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w1_8b_p2_xor1_din0 => [:w1_8b_p2_xor1, :din0]
  port :w1_8b_p2_xor1_din1 => [:w1_8b_p2_xor1, :din1]
  port :w1_8b_p2_xor1_din2 => [:w1_8b_p2_xor1, :din2]
  port [:w1_8b_p2_xor1, :dout] => :err_w1_8b_parity_f_2_xor1

  instance :w1_8b_p2_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w1_8b_p2_xor2_din0 => [:w1_8b_p2_xor2, :din0]
  port :w1_8b_p2_xor2_din1 => [:w1_8b_p2_xor2, :din1]
  port [:w1_8b_p2_xor2, :dout] => :err_w1_8b_parity_f_2_xor2

  instance :w1_8b_p2_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w1_8b_parity_f_2_xor2 => [:w1_8b_p2_xor3, :din0]
  port :err_w1_8b_parity_f_2_xor1 => [:w1_8b_p2_xor3, :din1]
  port :err_w1_8b_parity_f_2_xor0 => [:w1_8b_p2_xor3, :din2]
  port [:w1_8b_p2_xor3, :dout] => :w1_8b_p2_xor3_dout

  instance :w1_8b_p1_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w1_8b_p1_xor0_din0 => [:w1_8b_p1_xor0, :din0]
  port :w1_8b_p1_xor0_din1 => [:w1_8b_p1_xor0, :din1]
  port :w1_8b_p1_xor0_din2 => [:w1_8b_p1_xor0, :din2]
  port [:w1_8b_p1_xor0, :dout] => :err_w1_8b_parity_f_1_xor0

  instance :w1_8b_p1_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w1_8b_p1_xor1_din0 => [:w1_8b_p1_xor1, :din0]
  port :w1_8b_p1_xor1_din1 => [:w1_8b_p1_xor1, :din1]
  port :w1_8b_p1_xor1_din2 => [:w1_8b_p1_xor1, :din2]
  port [:w1_8b_p1_xor1, :dout] => :err_w1_8b_parity_f_1_xor1

  instance :w1_8b_p1_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w1_8b_p1_xor2_din0 => [:w1_8b_p1_xor2, :din0]
  port :w1_8b_p1_xor2_din1 => [:w1_8b_p1_xor2, :din1]
  port [:w1_8b_p1_xor2, :dout] => :err_w1_8b_parity_f_1_xor2

  instance :w1_8b_p1_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w1_8b_parity_f_1_xor2 => [:w1_8b_p1_xor3, :din0]
  port :err_w1_8b_parity_f_1_xor1 => [:w1_8b_p1_xor3, :din1]
  port :err_w1_8b_parity_f_1_xor0 => [:w1_8b_p1_xor3, :din2]
  port [:w1_8b_p1_xor3, :dout] => :w1_8b_p1_xor3_dout

  instance :w1_8b_p0_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w1_8b_p0_xor0_din0 => [:w1_8b_p0_xor0, :din0]
  port :w1_8b_p0_xor0_din1 => [:w1_8b_p0_xor0, :din1]
  port :w1_8b_p0_xor0_din2 => [:w1_8b_p0_xor0, :din2]
  port [:w1_8b_p0_xor0, :dout] => :err_w1_8b_parity_f_0_xor0

  instance :w1_8b_p0_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w1_8b_p0_xor1_din0 => [:w1_8b_p0_xor1, :din0]
  port :w1_8b_p0_xor1_din1 => [:w1_8b_p0_xor1, :din1]
  port :w1_8b_p0_xor1_din2 => [:w1_8b_p0_xor1, :din2]
  port [:w1_8b_p0_xor1, :dout] => :err_w1_8b_parity_f_0_xor1

  instance :w1_8b_p0_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w1_8b_p0_xor2_din0 => [:w1_8b_p0_xor2, :din0]
  port :w1_8b_p0_xor2_din1 => [:w1_8b_p0_xor2, :din1]
  port [:w1_8b_p0_xor2, :dout] => :err_w1_8b_parity_f_0_xor2

  instance :w1_8b_p0_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w1_8b_parity_f_0_xor2 => [:w1_8b_p0_xor3, :din0]
  port :err_w1_8b_parity_f_0_xor1 => [:w1_8b_p0_xor3, :din1]
  port :err_w1_8b_parity_f_0_xor0 => [:w1_8b_p0_xor3, :din2]
  port [:w1_8b_p0_xor3, :dout] => :w1_8b_p0_xor3_dout

  instance :w1_buff, IfuFtuErrDpBuffMacroDbuff56xWidth4
  port :err_w1_8b_parity_f_in => [:w1_buff, :din]
  port [:w1_buff, :dout] => :w1_buff_dout

  instance :w2_8b_p3_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w2_8b_p3_xor0_din0 => [:w2_8b_p3_xor0, :din0]
  port :w2_8b_p3_xor0_din1 => [:w2_8b_p3_xor0, :din1]
  port :w2_8b_p3_xor0_din2 => [:w2_8b_p3_xor0, :din2]
  port [:w2_8b_p3_xor0, :dout] => :err_w2_8b_parity_f_3_xor0

  instance :w2_8b_p3_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w2_8b_p3_xor1_din0 => [:w2_8b_p3_xor1, :din0]
  port :w2_8b_p3_xor1_din1 => [:w2_8b_p3_xor1, :din1]
  port :w2_8b_p3_xor1_din2 => [:w2_8b_p3_xor1, :din2]
  port [:w2_8b_p3_xor1, :dout] => :err_w2_8b_parity_f_3_xor1

  instance :w2_8b_p3_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :err_w2_8b_parity_f_3_xor1 => [:w2_8b_p3_xor2, :din0]
  port :err_w2_8b_parity_f_3_xor0 => [:w2_8b_p3_xor2, :din1]
  port [:w2_8b_p3_xor2, :dout] => :w2_8b_p3_xor2_dout

  instance :w2_8b_p2_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w2_8b_p2_xor0_din0 => [:w2_8b_p2_xor0, :din0]
  port :w2_8b_p2_xor0_din1 => [:w2_8b_p2_xor0, :din1]
  port :w2_8b_p2_xor0_din2 => [:w2_8b_p2_xor0, :din2]
  port [:w2_8b_p2_xor0, :dout] => :err_w2_8b_parity_f_2_xor0

  instance :w2_8b_p2_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w2_8b_p2_xor1_din0 => [:w2_8b_p2_xor1, :din0]
  port :w2_8b_p2_xor1_din1 => [:w2_8b_p2_xor1, :din1]
  port :w2_8b_p2_xor1_din2 => [:w2_8b_p2_xor1, :din2]
  port [:w2_8b_p2_xor1, :dout] => :err_w2_8b_parity_f_2_xor1

  instance :w2_8b_p2_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w2_8b_p2_xor2_din0 => [:w2_8b_p2_xor2, :din0]
  port :w2_8b_p2_xor2_din1 => [:w2_8b_p2_xor2, :din1]
  port [:w2_8b_p2_xor2, :dout] => :err_w2_8b_parity_f_2_xor2

  instance :w2_8b_p2_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w2_8b_parity_f_2_xor2 => [:w2_8b_p2_xor3, :din0]
  port :err_w2_8b_parity_f_2_xor1 => [:w2_8b_p2_xor3, :din1]
  port :err_w2_8b_parity_f_2_xor0 => [:w2_8b_p2_xor3, :din2]
  port [:w2_8b_p2_xor3, :dout] => :w2_8b_p2_xor3_dout

  instance :w2_8b_p1_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w2_8b_p1_xor0_din0 => [:w2_8b_p1_xor0, :din0]
  port :w2_8b_p1_xor0_din1 => [:w2_8b_p1_xor0, :din1]
  port :w2_8b_p1_xor0_din2 => [:w2_8b_p1_xor0, :din2]
  port [:w2_8b_p1_xor0, :dout] => :err_w2_8b_parity_f_1_xor0

  instance :w2_8b_p1_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w2_8b_p1_xor1_din0 => [:w2_8b_p1_xor1, :din0]
  port :w2_8b_p1_xor1_din1 => [:w2_8b_p1_xor1, :din1]
  port :w2_8b_p1_xor1_din2 => [:w2_8b_p1_xor1, :din2]
  port [:w2_8b_p1_xor1, :dout] => :err_w2_8b_parity_f_1_xor1

  instance :w2_8b_p1_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w2_8b_p1_xor2_din0 => [:w2_8b_p1_xor2, :din0]
  port :w2_8b_p1_xor2_din1 => [:w2_8b_p1_xor2, :din1]
  port [:w2_8b_p1_xor2, :dout] => :err_w2_8b_parity_f_1_xor2

  instance :w2_8b_p1_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w2_8b_parity_f_1_xor2 => [:w2_8b_p1_xor3, :din0]
  port :err_w2_8b_parity_f_1_xor1 => [:w2_8b_p1_xor3, :din1]
  port :err_w2_8b_parity_f_1_xor0 => [:w2_8b_p1_xor3, :din2]
  port [:w2_8b_p1_xor3, :dout] => :w2_8b_p1_xor3_dout

  instance :w2_8b_p0_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w2_8b_p0_xor0_din0 => [:w2_8b_p0_xor0, :din0]
  port :w2_8b_p0_xor0_din1 => [:w2_8b_p0_xor0, :din1]
  port :w2_8b_p0_xor0_din2 => [:w2_8b_p0_xor0, :din2]
  port [:w2_8b_p0_xor0, :dout] => :err_w2_8b_parity_f_0_xor0

  instance :w2_8b_p0_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w2_8b_p0_xor1_din0 => [:w2_8b_p0_xor1, :din0]
  port :w2_8b_p0_xor1_din1 => [:w2_8b_p0_xor1, :din1]
  port :w2_8b_p0_xor1_din2 => [:w2_8b_p0_xor1, :din2]
  port [:w2_8b_p0_xor1, :dout] => :err_w2_8b_parity_f_0_xor1

  instance :w2_8b_p0_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w2_8b_p0_xor2_din0 => [:w2_8b_p0_xor2, :din0]
  port :w2_8b_p0_xor2_din1 => [:w2_8b_p0_xor2, :din1]
  port [:w2_8b_p0_xor2, :dout] => :err_w2_8b_parity_f_0_xor2

  instance :w2_8b_p0_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w2_8b_parity_f_0_xor2 => [:w2_8b_p0_xor3, :din0]
  port :err_w2_8b_parity_f_0_xor1 => [:w2_8b_p0_xor3, :din1]
  port :err_w2_8b_parity_f_0_xor0 => [:w2_8b_p0_xor3, :din2]
  port [:w2_8b_p0_xor3, :dout] => :w2_8b_p0_xor3_dout

  instance :w2_buff, IfuFtuErrDpBuffMacroDbuff56xWidth4
  port :err_w2_8b_parity_f_in => [:w2_buff, :din]
  port [:w2_buff, :dout] => :w2_buff_dout

  instance :w3_8b_p3_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w3_8b_p3_xor0_din0 => [:w3_8b_p3_xor0, :din0]
  port :w3_8b_p3_xor0_din1 => [:w3_8b_p3_xor0, :din1]
  port :w3_8b_p3_xor0_din2 => [:w3_8b_p3_xor0, :din2]
  port [:w3_8b_p3_xor0, :dout] => :err_w3_8b_parity_f_3_xor0

  instance :w3_8b_p3_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w3_8b_p3_xor1_din0 => [:w3_8b_p3_xor1, :din0]
  port :w3_8b_p3_xor1_din1 => [:w3_8b_p3_xor1, :din1]
  port :w3_8b_p3_xor1_din2 => [:w3_8b_p3_xor1, :din2]
  port [:w3_8b_p3_xor1, :dout] => :err_w3_8b_parity_f_3_xor1

  instance :w3_8b_p3_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :err_w3_8b_parity_f_3_xor1 => [:w3_8b_p3_xor2, :din0]
  port :err_w3_8b_parity_f_3_xor0 => [:w3_8b_p3_xor2, :din1]
  port [:w3_8b_p3_xor2, :dout] => :w3_8b_p3_xor2_dout

  instance :w3_8b_p2_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w3_8b_p2_xor0_din0 => [:w3_8b_p2_xor0, :din0]
  port :w3_8b_p2_xor0_din1 => [:w3_8b_p2_xor0, :din1]
  port :w3_8b_p2_xor0_din2 => [:w3_8b_p2_xor0, :din2]
  port [:w3_8b_p2_xor0, :dout] => :err_w3_8b_parity_f_2_xor0

  instance :w3_8b_p2_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w3_8b_p2_xor1_din0 => [:w3_8b_p2_xor1, :din0]
  port :w3_8b_p2_xor1_din1 => [:w3_8b_p2_xor1, :din1]
  port :w3_8b_p2_xor1_din2 => [:w3_8b_p2_xor1, :din2]
  port [:w3_8b_p2_xor1, :dout] => :err_w3_8b_parity_f_2_xor1

  instance :w3_8b_p2_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w3_8b_p2_xor2_din0 => [:w3_8b_p2_xor2, :din0]
  port :w3_8b_p2_xor2_din1 => [:w3_8b_p2_xor2, :din1]
  port [:w3_8b_p2_xor2, :dout] => :err_w3_8b_parity_f_2_xor2

  instance :w3_8b_p2_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w3_8b_parity_f_2_xor2 => [:w3_8b_p2_xor3, :din0]
  port :err_w3_8b_parity_f_2_xor1 => [:w3_8b_p2_xor3, :din1]
  port :err_w3_8b_parity_f_2_xor0 => [:w3_8b_p2_xor3, :din2]
  port [:w3_8b_p2_xor3, :dout] => :w3_8b_p2_xor3_dout

  instance :w3_8b_p1_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w3_8b_p1_xor0_din0 => [:w3_8b_p1_xor0, :din0]
  port :w3_8b_p1_xor0_din1 => [:w3_8b_p1_xor0, :din1]
  port :w3_8b_p1_xor0_din2 => [:w3_8b_p1_xor0, :din2]
  port [:w3_8b_p1_xor0, :dout] => :err_w3_8b_parity_f_1_xor0

  instance :w3_8b_p1_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w3_8b_p1_xor1_din0 => [:w3_8b_p1_xor1, :din0]
  port :w3_8b_p1_xor1_din1 => [:w3_8b_p1_xor1, :din1]
  port :w3_8b_p1_xor1_din2 => [:w3_8b_p1_xor1, :din2]
  port [:w3_8b_p1_xor1, :dout] => :err_w3_8b_parity_f_1_xor1

  instance :w3_8b_p1_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w3_8b_p1_xor2_din0 => [:w3_8b_p1_xor2, :din0]
  port :w3_8b_p1_xor2_din1 => [:w3_8b_p1_xor2, :din1]
  port [:w3_8b_p1_xor2, :dout] => :err_w3_8b_parity_f_1_xor2

  instance :w3_8b_p1_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w3_8b_parity_f_1_xor2 => [:w3_8b_p1_xor3, :din0]
  port :err_w3_8b_parity_f_1_xor1 => [:w3_8b_p1_xor3, :din1]
  port :err_w3_8b_parity_f_1_xor0 => [:w3_8b_p1_xor3, :din2]
  port [:w3_8b_p1_xor3, :dout] => :w3_8b_p1_xor3_dout

  instance :w3_8b_p0_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w3_8b_p0_xor0_din0 => [:w3_8b_p0_xor0, :din0]
  port :w3_8b_p0_xor0_din1 => [:w3_8b_p0_xor0, :din1]
  port :w3_8b_p0_xor0_din2 => [:w3_8b_p0_xor0, :din2]
  port [:w3_8b_p0_xor0, :dout] => :err_w3_8b_parity_f_0_xor0

  instance :w3_8b_p0_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w3_8b_p0_xor1_din0 => [:w3_8b_p0_xor1, :din0]
  port :w3_8b_p0_xor1_din1 => [:w3_8b_p0_xor1, :din1]
  port :w3_8b_p0_xor1_din2 => [:w3_8b_p0_xor1, :din2]
  port [:w3_8b_p0_xor1, :dout] => :err_w3_8b_parity_f_0_xor1

  instance :w3_8b_p0_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w3_8b_p0_xor2_din0 => [:w3_8b_p0_xor2, :din0]
  port :w3_8b_p0_xor2_din1 => [:w3_8b_p0_xor2, :din1]
  port [:w3_8b_p0_xor2, :dout] => :err_w3_8b_parity_f_0_xor2

  instance :w3_8b_p0_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w3_8b_parity_f_0_xor2 => [:w3_8b_p0_xor3, :din0]
  port :err_w3_8b_parity_f_0_xor1 => [:w3_8b_p0_xor3, :din1]
  port :err_w3_8b_parity_f_0_xor0 => [:w3_8b_p0_xor3, :din2]
  port [:w3_8b_p0_xor3, :dout] => :w3_8b_p0_xor3_dout

  instance :w3_buff, IfuFtuErrDpBuffMacroDbuff56xWidth4
  port :err_w3_8b_parity_f_in => [:w3_buff, :din]
  port [:w3_buff, :dout] => :w3_buff_dout

  instance :w4_8b_p3_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w4_8b_p3_xor0_din0 => [:w4_8b_p3_xor0, :din0]
  port :w4_8b_p3_xor0_din1 => [:w4_8b_p3_xor0, :din1]
  port :w4_8b_p3_xor0_din2 => [:w4_8b_p3_xor0, :din2]
  port [:w4_8b_p3_xor0, :dout] => :err_w4_8b_parity_f_3_xor0

  instance :w4_8b_p3_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w4_8b_p3_xor1_din0 => [:w4_8b_p3_xor1, :din0]
  port :w4_8b_p3_xor1_din1 => [:w4_8b_p3_xor1, :din1]
  port :w4_8b_p3_xor1_din2 => [:w4_8b_p3_xor1, :din2]
  port [:w4_8b_p3_xor1, :dout] => :err_w4_8b_parity_f_3_xor1

  instance :w4_8b_p3_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :err_w4_8b_parity_f_3_xor1 => [:w4_8b_p3_xor2, :din0]
  port :err_w4_8b_parity_f_3_xor0 => [:w4_8b_p3_xor2, :din1]
  port [:w4_8b_p3_xor2, :dout] => :w4_8b_p3_xor2_dout

  instance :w4_8b_p2_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w4_8b_p2_xor0_din0 => [:w4_8b_p2_xor0, :din0]
  port :w4_8b_p2_xor0_din1 => [:w4_8b_p2_xor0, :din1]
  port :w4_8b_p2_xor0_din2 => [:w4_8b_p2_xor0, :din2]
  port [:w4_8b_p2_xor0, :dout] => :err_w4_8b_parity_f_2_xor0

  instance :w4_8b_p2_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w4_8b_p2_xor1_din0 => [:w4_8b_p2_xor1, :din0]
  port :w4_8b_p2_xor1_din1 => [:w4_8b_p2_xor1, :din1]
  port :w4_8b_p2_xor1_din2 => [:w4_8b_p2_xor1, :din2]
  port [:w4_8b_p2_xor1, :dout] => :err_w4_8b_parity_f_2_xor1

  instance :w4_8b_p2_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w4_8b_p2_xor2_din0 => [:w4_8b_p2_xor2, :din0]
  port :w4_8b_p2_xor2_din1 => [:w4_8b_p2_xor2, :din1]
  port [:w4_8b_p2_xor2, :dout] => :err_w4_8b_parity_f_2_xor2

  instance :w4_8b_p2_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w4_8b_parity_f_2_xor2 => [:w4_8b_p2_xor3, :din0]
  port :err_w4_8b_parity_f_2_xor1 => [:w4_8b_p2_xor3, :din1]
  port :err_w4_8b_parity_f_2_xor0 => [:w4_8b_p2_xor3, :din2]
  port [:w4_8b_p2_xor3, :dout] => :w4_8b_p2_xor3_dout

  instance :w4_8b_p1_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w4_8b_p1_xor0_din0 => [:w4_8b_p1_xor0, :din0]
  port :w4_8b_p1_xor0_din1 => [:w4_8b_p1_xor0, :din1]
  port :w4_8b_p1_xor0_din2 => [:w4_8b_p1_xor0, :din2]
  port [:w4_8b_p1_xor0, :dout] => :err_w4_8b_parity_f_1_xor0

  instance :w4_8b_p1_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w4_8b_p1_xor1_din0 => [:w4_8b_p1_xor1, :din0]
  port :w4_8b_p1_xor1_din1 => [:w4_8b_p1_xor1, :din1]
  port :w4_8b_p1_xor1_din2 => [:w4_8b_p1_xor1, :din2]
  port [:w4_8b_p1_xor1, :dout] => :err_w4_8b_parity_f_1_xor1

  instance :w4_8b_p1_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w4_8b_p1_xor2_din0 => [:w4_8b_p1_xor2, :din0]
  port :w4_8b_p1_xor2_din1 => [:w4_8b_p1_xor2, :din1]
  port [:w4_8b_p1_xor2, :dout] => :err_w4_8b_parity_f_1_xor2

  instance :w4_8b_p1_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w4_8b_parity_f_1_xor2 => [:w4_8b_p1_xor3, :din0]
  port :err_w4_8b_parity_f_1_xor1 => [:w4_8b_p1_xor3, :din1]
  port :err_w4_8b_parity_f_1_xor0 => [:w4_8b_p1_xor3, :din2]
  port [:w4_8b_p1_xor3, :dout] => :w4_8b_p1_xor3_dout

  instance :w4_8b_p0_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w4_8b_p0_xor0_din0 => [:w4_8b_p0_xor0, :din0]
  port :w4_8b_p0_xor0_din1 => [:w4_8b_p0_xor0, :din1]
  port :w4_8b_p0_xor0_din2 => [:w4_8b_p0_xor0, :din2]
  port [:w4_8b_p0_xor0, :dout] => :err_w4_8b_parity_f_0_xor0

  instance :w4_8b_p0_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w4_8b_p0_xor1_din0 => [:w4_8b_p0_xor1, :din0]
  port :w4_8b_p0_xor1_din1 => [:w4_8b_p0_xor1, :din1]
  port :w4_8b_p0_xor1_din2 => [:w4_8b_p0_xor1, :din2]
  port [:w4_8b_p0_xor1, :dout] => :err_w4_8b_parity_f_0_xor1

  instance :w4_8b_p0_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w4_8b_p0_xor2_din0 => [:w4_8b_p0_xor2, :din0]
  port :w4_8b_p0_xor2_din1 => [:w4_8b_p0_xor2, :din1]
  port [:w4_8b_p0_xor2, :dout] => :err_w4_8b_parity_f_0_xor2

  instance :w4_8b_p0_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w4_8b_parity_f_0_xor2 => [:w4_8b_p0_xor3, :din0]
  port :err_w4_8b_parity_f_0_xor1 => [:w4_8b_p0_xor3, :din1]
  port :err_w4_8b_parity_f_0_xor0 => [:w4_8b_p0_xor3, :din2]
  port [:w4_8b_p0_xor3, :dout] => :w4_8b_p0_xor3_dout

  instance :w4_buff, IfuFtuErrDpBuffMacroDbuff56xWidth4
  port :err_w4_8b_parity_f_in => [:w4_buff, :din]
  port [:w4_buff, :dout] => :w4_buff_dout

  instance :w5_8b_p3_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w5_8b_p3_xor0_din0 => [:w5_8b_p3_xor0, :din0]
  port :w5_8b_p3_xor0_din1 => [:w5_8b_p3_xor0, :din1]
  port :w5_8b_p3_xor0_din2 => [:w5_8b_p3_xor0, :din2]
  port [:w5_8b_p3_xor0, :dout] => :err_w5_8b_parity_f_3_xor0

  instance :w5_8b_p3_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w5_8b_p3_xor1_din0 => [:w5_8b_p3_xor1, :din0]
  port :w5_8b_p3_xor1_din1 => [:w5_8b_p3_xor1, :din1]
  port :w5_8b_p3_xor1_din2 => [:w5_8b_p3_xor1, :din2]
  port [:w5_8b_p3_xor1, :dout] => :err_w5_8b_parity_f_3_xor1

  instance :w5_8b_p3_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :err_w5_8b_parity_f_3_xor1 => [:w5_8b_p3_xor2, :din0]
  port :err_w5_8b_parity_f_3_xor0 => [:w5_8b_p3_xor2, :din1]
  port [:w5_8b_p3_xor2, :dout] => :w5_8b_p3_xor2_dout

  instance :w5_8b_p2_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w5_8b_p2_xor0_din0 => [:w5_8b_p2_xor0, :din0]
  port :w5_8b_p2_xor0_din1 => [:w5_8b_p2_xor0, :din1]
  port :w5_8b_p2_xor0_din2 => [:w5_8b_p2_xor0, :din2]
  port [:w5_8b_p2_xor0, :dout] => :err_w5_8b_parity_f_2_xor0

  instance :w5_8b_p2_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w5_8b_p2_xor1_din0 => [:w5_8b_p2_xor1, :din0]
  port :w5_8b_p2_xor1_din1 => [:w5_8b_p2_xor1, :din1]
  port :w5_8b_p2_xor1_din2 => [:w5_8b_p2_xor1, :din2]
  port [:w5_8b_p2_xor1, :dout] => :err_w5_8b_parity_f_2_xor1

  instance :w5_8b_p2_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w5_8b_p2_xor2_din0 => [:w5_8b_p2_xor2, :din0]
  port :w5_8b_p2_xor2_din1 => [:w5_8b_p2_xor2, :din1]
  port [:w5_8b_p2_xor2, :dout] => :err_w5_8b_parity_f_2_xor2

  instance :w5_8b_p2_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w5_8b_parity_f_2_xor2 => [:w5_8b_p2_xor3, :din0]
  port :err_w5_8b_parity_f_2_xor1 => [:w5_8b_p2_xor3, :din1]
  port :err_w5_8b_parity_f_2_xor0 => [:w5_8b_p2_xor3, :din2]
  port [:w5_8b_p2_xor3, :dout] => :w5_8b_p2_xor3_dout

  instance :w5_8b_p1_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w5_8b_p1_xor0_din0 => [:w5_8b_p1_xor0, :din0]
  port :w5_8b_p1_xor0_din1 => [:w5_8b_p1_xor0, :din1]
  port :w5_8b_p1_xor0_din2 => [:w5_8b_p1_xor0, :din2]
  port [:w5_8b_p1_xor0, :dout] => :err_w5_8b_parity_f_1_xor0

  instance :w5_8b_p1_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w5_8b_p1_xor1_din0 => [:w5_8b_p1_xor1, :din0]
  port :w5_8b_p1_xor1_din1 => [:w5_8b_p1_xor1, :din1]
  port :w5_8b_p1_xor1_din2 => [:w5_8b_p1_xor1, :din2]
  port [:w5_8b_p1_xor1, :dout] => :err_w5_8b_parity_f_1_xor1

  instance :w5_8b_p1_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w5_8b_p1_xor2_din0 => [:w5_8b_p1_xor2, :din0]
  port :w5_8b_p1_xor2_din1 => [:w5_8b_p1_xor2, :din1]
  port [:w5_8b_p1_xor2, :dout] => :err_w5_8b_parity_f_1_xor2

  instance :w5_8b_p1_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w5_8b_parity_f_1_xor2 => [:w5_8b_p1_xor3, :din0]
  port :err_w5_8b_parity_f_1_xor1 => [:w5_8b_p1_xor3, :din1]
  port :err_w5_8b_parity_f_1_xor0 => [:w5_8b_p1_xor3, :din2]
  port [:w5_8b_p1_xor3, :dout] => :w5_8b_p1_xor3_dout

  instance :w5_8b_p0_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w5_8b_p0_xor0_din0 => [:w5_8b_p0_xor0, :din0]
  port :w5_8b_p0_xor0_din1 => [:w5_8b_p0_xor0, :din1]
  port :w5_8b_p0_xor0_din2 => [:w5_8b_p0_xor0, :din2]
  port [:w5_8b_p0_xor0, :dout] => :err_w5_8b_parity_f_0_xor0

  instance :w5_8b_p0_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w5_8b_p0_xor1_din0 => [:w5_8b_p0_xor1, :din0]
  port :w5_8b_p0_xor1_din1 => [:w5_8b_p0_xor1, :din1]
  port :w5_8b_p0_xor1_din2 => [:w5_8b_p0_xor1, :din2]
  port [:w5_8b_p0_xor1, :dout] => :err_w5_8b_parity_f_0_xor1

  instance :w5_8b_p0_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w5_8b_p0_xor2_din0 => [:w5_8b_p0_xor2, :din0]
  port :w5_8b_p0_xor2_din1 => [:w5_8b_p0_xor2, :din1]
  port [:w5_8b_p0_xor2, :dout] => :err_w5_8b_parity_f_0_xor2

  instance :w5_8b_p0_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w5_8b_parity_f_0_xor2 => [:w5_8b_p0_xor3, :din0]
  port :err_w5_8b_parity_f_0_xor1 => [:w5_8b_p0_xor3, :din1]
  port :err_w5_8b_parity_f_0_xor0 => [:w5_8b_p0_xor3, :din2]
  port [:w5_8b_p0_xor3, :dout] => :w5_8b_p0_xor3_dout

  instance :w5_buff, IfuFtuErrDpBuffMacroDbuff56xWidth4
  port :err_w5_8b_parity_f_in => [:w5_buff, :din]
  port [:w5_buff, :dout] => :w5_buff_dout

  instance :w6_8b_p3_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w6_8b_p3_xor0_din0 => [:w6_8b_p3_xor0, :din0]
  port :w6_8b_p3_xor0_din1 => [:w6_8b_p3_xor0, :din1]
  port :w6_8b_p3_xor0_din2 => [:w6_8b_p3_xor0, :din2]
  port [:w6_8b_p3_xor0, :dout] => :err_w6_8b_parity_f_3_xor0

  instance :w6_8b_p3_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w6_8b_p3_xor1_din0 => [:w6_8b_p3_xor1, :din0]
  port :w6_8b_p3_xor1_din1 => [:w6_8b_p3_xor1, :din1]
  port :w6_8b_p3_xor1_din2 => [:w6_8b_p3_xor1, :din2]
  port [:w6_8b_p3_xor1, :dout] => :err_w6_8b_parity_f_3_xor1

  instance :w6_8b_p3_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :err_w6_8b_parity_f_3_xor1 => [:w6_8b_p3_xor2, :din0]
  port :err_w6_8b_parity_f_3_xor0 => [:w6_8b_p3_xor2, :din1]
  port [:w6_8b_p3_xor2, :dout] => :w6_8b_p3_xor2_dout

  instance :w6_8b_p2_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w6_8b_p2_xor0_din0 => [:w6_8b_p2_xor0, :din0]
  port :w6_8b_p2_xor0_din1 => [:w6_8b_p2_xor0, :din1]
  port :w6_8b_p2_xor0_din2 => [:w6_8b_p2_xor0, :din2]
  port [:w6_8b_p2_xor0, :dout] => :err_w6_8b_parity_f_2_xor0

  instance :w6_8b_p2_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w6_8b_p2_xor1_din0 => [:w6_8b_p2_xor1, :din0]
  port :w6_8b_p2_xor1_din1 => [:w6_8b_p2_xor1, :din1]
  port :w6_8b_p2_xor1_din2 => [:w6_8b_p2_xor1, :din2]
  port [:w6_8b_p2_xor1, :dout] => :err_w6_8b_parity_f_2_xor1

  instance :w6_8b_p2_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w6_8b_p2_xor2_din0 => [:w6_8b_p2_xor2, :din0]
  port :w6_8b_p2_xor2_din1 => [:w6_8b_p2_xor2, :din1]
  port [:w6_8b_p2_xor2, :dout] => :err_w6_8b_parity_f_2_xor2

  instance :w6_8b_p2_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w6_8b_parity_f_2_xor2 => [:w6_8b_p2_xor3, :din0]
  port :err_w6_8b_parity_f_2_xor1 => [:w6_8b_p2_xor3, :din1]
  port :err_w6_8b_parity_f_2_xor0 => [:w6_8b_p2_xor3, :din2]
  port [:w6_8b_p2_xor3, :dout] => :w6_8b_p2_xor3_dout

  instance :w6_8b_p1_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w6_8b_p1_xor0_din0 => [:w6_8b_p1_xor0, :din0]
  port :w6_8b_p1_xor0_din1 => [:w6_8b_p1_xor0, :din1]
  port :w6_8b_p1_xor0_din2 => [:w6_8b_p1_xor0, :din2]
  port [:w6_8b_p1_xor0, :dout] => :err_w6_8b_parity_f_1_xor0

  instance :w6_8b_p1_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w6_8b_p1_xor1_din0 => [:w6_8b_p1_xor1, :din0]
  port :w6_8b_p1_xor1_din1 => [:w6_8b_p1_xor1, :din1]
  port :w6_8b_p1_xor1_din2 => [:w6_8b_p1_xor1, :din2]
  port [:w6_8b_p1_xor1, :dout] => :err_w6_8b_parity_f_1_xor1

  instance :w6_8b_p1_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w6_8b_p1_xor2_din0 => [:w6_8b_p1_xor2, :din0]
  port :w6_8b_p1_xor2_din1 => [:w6_8b_p1_xor2, :din1]
  port [:w6_8b_p1_xor2, :dout] => :err_w6_8b_parity_f_1_xor2

  instance :w6_8b_p1_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w6_8b_parity_f_1_xor2 => [:w6_8b_p1_xor3, :din0]
  port :err_w6_8b_parity_f_1_xor1 => [:w6_8b_p1_xor3, :din1]
  port :err_w6_8b_parity_f_1_xor0 => [:w6_8b_p1_xor3, :din2]
  port [:w6_8b_p1_xor3, :dout] => :w6_8b_p1_xor3_dout

  instance :w6_8b_p0_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w6_8b_p0_xor0_din0 => [:w6_8b_p0_xor0, :din0]
  port :w6_8b_p0_xor0_din1 => [:w6_8b_p0_xor0, :din1]
  port :w6_8b_p0_xor0_din2 => [:w6_8b_p0_xor0, :din2]
  port [:w6_8b_p0_xor0, :dout] => :err_w6_8b_parity_f_0_xor0

  instance :w6_8b_p0_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w6_8b_p0_xor1_din0 => [:w6_8b_p0_xor1, :din0]
  port :w6_8b_p0_xor1_din1 => [:w6_8b_p0_xor1, :din1]
  port :w6_8b_p0_xor1_din2 => [:w6_8b_p0_xor1, :din2]
  port [:w6_8b_p0_xor1, :dout] => :err_w6_8b_parity_f_0_xor1

  instance :w6_8b_p0_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w6_8b_p0_xor2_din0 => [:w6_8b_p0_xor2, :din0]
  port :w6_8b_p0_xor2_din1 => [:w6_8b_p0_xor2, :din1]
  port [:w6_8b_p0_xor2, :dout] => :err_w6_8b_parity_f_0_xor2

  instance :w6_8b_p0_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w6_8b_parity_f_0_xor2 => [:w6_8b_p0_xor3, :din0]
  port :err_w6_8b_parity_f_0_xor1 => [:w6_8b_p0_xor3, :din1]
  port :err_w6_8b_parity_f_0_xor0 => [:w6_8b_p0_xor3, :din2]
  port [:w6_8b_p0_xor3, :dout] => :w6_8b_p0_xor3_dout

  instance :w6_buff, IfuFtuErrDpBuffMacroDbuff56xWidth4
  port :err_w6_8b_parity_f_in => [:w6_buff, :din]
  port [:w6_buff, :dout] => :w6_buff_dout

  instance :w7_8b_p3_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w7_8b_p3_xor0_din0 => [:w7_8b_p3_xor0, :din0]
  port :w7_8b_p3_xor0_din1 => [:w7_8b_p3_xor0, :din1]
  port :w7_8b_p3_xor0_din2 => [:w7_8b_p3_xor0, :din2]
  port [:w7_8b_p3_xor0, :dout] => :err_w7_8b_parity_f_3_xor0

  instance :w7_8b_p3_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w7_8b_p3_xor1_din0 => [:w7_8b_p3_xor1, :din0]
  port :w7_8b_p3_xor1_din1 => [:w7_8b_p3_xor1, :din1]
  port :w7_8b_p3_xor1_din2 => [:w7_8b_p3_xor1, :din2]
  port [:w7_8b_p3_xor1, :dout] => :err_w7_8b_parity_f_3_xor1

  instance :w7_8b_p3_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :err_w7_8b_parity_f_3_xor1 => [:w7_8b_p3_xor2, :din0]
  port :err_w7_8b_parity_f_3_xor0 => [:w7_8b_p3_xor2, :din1]
  port [:w7_8b_p3_xor2, :dout] => :w7_8b_p3_xor2_dout

  instance :w7_8b_p2_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w7_8b_p2_xor0_din0 => [:w7_8b_p2_xor0, :din0]
  port :w7_8b_p2_xor0_din1 => [:w7_8b_p2_xor0, :din1]
  port :w7_8b_p2_xor0_din2 => [:w7_8b_p2_xor0, :din2]
  port [:w7_8b_p2_xor0, :dout] => :err_w7_8b_parity_f_2_xor0

  instance :w7_8b_p2_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w7_8b_p2_xor1_din0 => [:w7_8b_p2_xor1, :din0]
  port :w7_8b_p2_xor1_din1 => [:w7_8b_p2_xor1, :din1]
  port :w7_8b_p2_xor1_din2 => [:w7_8b_p2_xor1, :din2]
  port [:w7_8b_p2_xor1, :dout] => :err_w7_8b_parity_f_2_xor1

  instance :w7_8b_p2_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w7_8b_p2_xor2_din0 => [:w7_8b_p2_xor2, :din0]
  port :w7_8b_p2_xor2_din1 => [:w7_8b_p2_xor2, :din1]
  port [:w7_8b_p2_xor2, :dout] => :err_w7_8b_parity_f_2_xor2

  instance :w7_8b_p2_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w7_8b_parity_f_2_xor2 => [:w7_8b_p2_xor3, :din0]
  port :err_w7_8b_parity_f_2_xor1 => [:w7_8b_p2_xor3, :din1]
  port :err_w7_8b_parity_f_2_xor0 => [:w7_8b_p2_xor3, :din2]
  port [:w7_8b_p2_xor3, :dout] => :w7_8b_p2_xor3_dout

  instance :w7_8b_p1_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w7_8b_p1_xor0_din0 => [:w7_8b_p1_xor0, :din0]
  port :w7_8b_p1_xor0_din1 => [:w7_8b_p1_xor0, :din1]
  port :w7_8b_p1_xor0_din2 => [:w7_8b_p1_xor0, :din2]
  port [:w7_8b_p1_xor0, :dout] => :err_w7_8b_parity_f_1_xor0

  instance :w7_8b_p1_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w7_8b_p1_xor1_din0 => [:w7_8b_p1_xor1, :din0]
  port :w7_8b_p1_xor1_din1 => [:w7_8b_p1_xor1, :din1]
  port :w7_8b_p1_xor1_din2 => [:w7_8b_p1_xor1, :din2]
  port [:w7_8b_p1_xor1, :dout] => :err_w7_8b_parity_f_1_xor1

  instance :w7_8b_p1_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w7_8b_p1_xor2_din0 => [:w7_8b_p1_xor2, :din0]
  port :w7_8b_p1_xor2_din1 => [:w7_8b_p1_xor2, :din1]
  port [:w7_8b_p1_xor2, :dout] => :err_w7_8b_parity_f_1_xor2

  instance :w7_8b_p1_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w7_8b_parity_f_1_xor2 => [:w7_8b_p1_xor3, :din0]
  port :err_w7_8b_parity_f_1_xor1 => [:w7_8b_p1_xor3, :din1]
  port :err_w7_8b_parity_f_1_xor0 => [:w7_8b_p1_xor3, :din2]
  port [:w7_8b_p1_xor3, :dout] => :w7_8b_p1_xor3_dout

  instance :w7_8b_p0_xor0, IfuFtuErrDpXorMacroPorts3Width1
  port :w7_8b_p0_xor0_din0 => [:w7_8b_p0_xor0, :din0]
  port :w7_8b_p0_xor0_din1 => [:w7_8b_p0_xor0, :din1]
  port :w7_8b_p0_xor0_din2 => [:w7_8b_p0_xor0, :din2]
  port [:w7_8b_p0_xor0, :dout] => :err_w7_8b_parity_f_0_xor0

  instance :w7_8b_p0_xor1, IfuFtuErrDpXorMacroPorts3Width1
  port :w7_8b_p0_xor1_din0 => [:w7_8b_p0_xor1, :din0]
  port :w7_8b_p0_xor1_din1 => [:w7_8b_p0_xor1, :din1]
  port :w7_8b_p0_xor1_din2 => [:w7_8b_p0_xor1, :din2]
  port [:w7_8b_p0_xor1, :dout] => :err_w7_8b_parity_f_0_xor1

  instance :w7_8b_p0_xor2, IfuFtuErrDpXorMacroPorts2Width1
  port :w7_8b_p0_xor2_din0 => [:w7_8b_p0_xor2, :din0]
  port :w7_8b_p0_xor2_din1 => [:w7_8b_p0_xor2, :din1]
  port [:w7_8b_p0_xor2, :dout] => :err_w7_8b_parity_f_0_xor2

  instance :w7_8b_p0_xor3, IfuFtuErrDpXorMacroPorts3Width1
  port :err_w7_8b_parity_f_0_xor2 => [:w7_8b_p0_xor3, :din0]
  port :err_w7_8b_parity_f_0_xor1 => [:w7_8b_p0_xor3, :din1]
  port :err_w7_8b_parity_f_0_xor0 => [:w7_8b_p0_xor3, :din2]
  port [:w7_8b_p0_xor3, :dout] => :w7_8b_p0_xor3_dout

  instance :w7_buff, IfuFtuErrDpBuffMacroDbuff56xWidth4
  port :err_w7_8b_parity_f_in => [:w7_buff, :din]
  port [:w7_buff, :dout] => :w7_buff_dout

  behavior do
    w0_8b_p3_xor0_din0 <= ict_itlb_way_0_tag_f[29]
    w0_8b_p3_xor0_din1 <= ict_itlb_way_0_tag_f[28]
    w0_8b_p3_xor0_din2 <= ict_itlb_way_0_tag_f[27]
    w0_8b_p3_xor1_din0 <= ict_itlb_way_0_tag_f[26]
    w0_8b_p3_xor1_din1 <= ict_itlb_way_0_tag_f[25]
    w0_8b_p3_xor1_din2 <= ict_itlb_way_0_tag_f[24]
    w0_8b_p2_xor0_din0 <= ict_itlb_way_0_tag_f[23]
    w0_8b_p2_xor0_din1 <= ict_itlb_way_0_tag_f[22]
    w0_8b_p2_xor0_din2 <= ict_itlb_way_0_tag_f[21]
    w0_8b_p2_xor1_din0 <= ict_itlb_way_0_tag_f[20]
    w0_8b_p2_xor1_din1 <= ict_itlb_way_0_tag_f[19]
    w0_8b_p2_xor1_din2 <= ict_itlb_way_0_tag_f[18]
    w0_8b_p2_xor2_din0 <= ict_itlb_way_0_tag_f[17]
    w0_8b_p2_xor2_din1 <= ict_itlb_way_0_tag_f[16]
    w0_8b_p1_xor0_din0 <= ict_itlb_way_0_tag_f[15]
    w0_8b_p1_xor0_din1 <= ict_itlb_way_0_tag_f[14]
    w0_8b_p1_xor0_din2 <= ict_itlb_way_0_tag_f[13]
    w0_8b_p1_xor1_din0 <= ict_itlb_way_0_tag_f[12]
    w0_8b_p1_xor1_din1 <= ict_itlb_way_0_tag_f[11]
    w0_8b_p1_xor1_din2 <= ict_itlb_way_0_tag_f[10]
    w0_8b_p1_xor2_din0 <= ict_itlb_way_0_tag_f[9]
    w0_8b_p1_xor2_din1 <= ict_itlb_way_0_tag_f[8]
    w0_8b_p0_xor0_din0 <= ict_itlb_way_0_tag_f[7]
    w0_8b_p0_xor0_din1 <= ict_itlb_way_0_tag_f[6]
    w0_8b_p0_xor0_din2 <= ict_itlb_way_0_tag_f[5]
    w0_8b_p0_xor1_din0 <= ict_itlb_way_0_tag_f[4]
    w0_8b_p0_xor1_din1 <= ict_itlb_way_0_tag_f[3]
    w0_8b_p0_xor1_din2 <= ict_itlb_way_0_tag_f[2]
    w0_8b_p0_xor2_din0 <= ict_itlb_way_0_tag_f[1]
    w0_8b_p0_xor2_din1 <= ict_itlb_way_0_tag_f[0]
    err_w0_8b_parity_f <= w0_buff_dout
    w1_8b_p3_xor0_din0 <= ict_itlb_way_1_tag_f[29]
    w1_8b_p3_xor0_din1 <= ict_itlb_way_1_tag_f[28]
    w1_8b_p3_xor0_din2 <= ict_itlb_way_1_tag_f[27]
    w1_8b_p3_xor1_din0 <= ict_itlb_way_1_tag_f[26]
    w1_8b_p3_xor1_din1 <= ict_itlb_way_1_tag_f[25]
    w1_8b_p3_xor1_din2 <= ict_itlb_way_1_tag_f[24]
    w1_8b_p2_xor0_din0 <= ict_itlb_way_1_tag_f[23]
    w1_8b_p2_xor0_din1 <= ict_itlb_way_1_tag_f[22]
    w1_8b_p2_xor0_din2 <= ict_itlb_way_1_tag_f[21]
    w1_8b_p2_xor1_din0 <= ict_itlb_way_1_tag_f[20]
    w1_8b_p2_xor1_din1 <= ict_itlb_way_1_tag_f[19]
    w1_8b_p2_xor1_din2 <= ict_itlb_way_1_tag_f[18]
    w1_8b_p2_xor2_din0 <= ict_itlb_way_1_tag_f[17]
    w1_8b_p2_xor2_din1 <= ict_itlb_way_1_tag_f[16]
    w1_8b_p1_xor0_din0 <= ict_itlb_way_1_tag_f[15]
    w1_8b_p1_xor0_din1 <= ict_itlb_way_1_tag_f[14]
    w1_8b_p1_xor0_din2 <= ict_itlb_way_1_tag_f[13]
    w1_8b_p1_xor1_din0 <= ict_itlb_way_1_tag_f[12]
    w1_8b_p1_xor1_din1 <= ict_itlb_way_1_tag_f[11]
    w1_8b_p1_xor1_din2 <= ict_itlb_way_1_tag_f[10]
    w1_8b_p1_xor2_din0 <= ict_itlb_way_1_tag_f[9]
    w1_8b_p1_xor2_din1 <= ict_itlb_way_1_tag_f[8]
    w1_8b_p0_xor0_din0 <= ict_itlb_way_1_tag_f[7]
    w1_8b_p0_xor0_din1 <= ict_itlb_way_1_tag_f[6]
    w1_8b_p0_xor0_din2 <= ict_itlb_way_1_tag_f[5]
    w1_8b_p0_xor1_din0 <= ict_itlb_way_1_tag_f[4]
    w1_8b_p0_xor1_din1 <= ict_itlb_way_1_tag_f[3]
    w1_8b_p0_xor1_din2 <= ict_itlb_way_1_tag_f[2]
    w1_8b_p0_xor2_din0 <= ict_itlb_way_1_tag_f[1]
    w1_8b_p0_xor2_din1 <= ict_itlb_way_1_tag_f[0]
    err_w1_8b_parity_f <= w1_buff_dout
    w2_8b_p3_xor0_din0 <= ict_itlb_way_2_tag_f[29]
    w2_8b_p3_xor0_din1 <= ict_itlb_way_2_tag_f[28]
    w2_8b_p3_xor0_din2 <= ict_itlb_way_2_tag_f[27]
    w2_8b_p3_xor1_din0 <= ict_itlb_way_2_tag_f[26]
    w2_8b_p3_xor1_din1 <= ict_itlb_way_2_tag_f[25]
    w2_8b_p3_xor1_din2 <= ict_itlb_way_2_tag_f[24]
    w2_8b_p2_xor0_din0 <= ict_itlb_way_2_tag_f[23]
    w2_8b_p2_xor0_din1 <= ict_itlb_way_2_tag_f[22]
    w2_8b_p2_xor0_din2 <= ict_itlb_way_2_tag_f[21]
    w2_8b_p2_xor1_din0 <= ict_itlb_way_2_tag_f[20]
    w2_8b_p2_xor1_din1 <= ict_itlb_way_2_tag_f[19]
    w2_8b_p2_xor1_din2 <= ict_itlb_way_2_tag_f[18]
    w2_8b_p2_xor2_din0 <= ict_itlb_way_2_tag_f[17]
    w2_8b_p2_xor2_din1 <= ict_itlb_way_2_tag_f[16]
    w2_8b_p1_xor0_din0 <= ict_itlb_way_2_tag_f[15]
    w2_8b_p1_xor0_din1 <= ict_itlb_way_2_tag_f[14]
    w2_8b_p1_xor0_din2 <= ict_itlb_way_2_tag_f[13]
    w2_8b_p1_xor1_din0 <= ict_itlb_way_2_tag_f[12]
    w2_8b_p1_xor1_din1 <= ict_itlb_way_2_tag_f[11]
    w2_8b_p1_xor1_din2 <= ict_itlb_way_2_tag_f[10]
    w2_8b_p1_xor2_din0 <= ict_itlb_way_2_tag_f[9]
    w2_8b_p1_xor2_din1 <= ict_itlb_way_2_tag_f[8]
    w2_8b_p0_xor0_din0 <= ict_itlb_way_2_tag_f[7]
    w2_8b_p0_xor0_din1 <= ict_itlb_way_2_tag_f[6]
    w2_8b_p0_xor0_din2 <= ict_itlb_way_2_tag_f[5]
    w2_8b_p0_xor1_din0 <= ict_itlb_way_2_tag_f[4]
    w2_8b_p0_xor1_din1 <= ict_itlb_way_2_tag_f[3]
    w2_8b_p0_xor1_din2 <= ict_itlb_way_2_tag_f[2]
    w2_8b_p0_xor2_din0 <= ict_itlb_way_2_tag_f[1]
    w2_8b_p0_xor2_din1 <= ict_itlb_way_2_tag_f[0]
    err_w2_8b_parity_f <= w2_buff_dout
    w3_8b_p3_xor0_din0 <= ict_itlb_way_3_tag_f[29]
    w3_8b_p3_xor0_din1 <= ict_itlb_way_3_tag_f[28]
    w3_8b_p3_xor0_din2 <= ict_itlb_way_3_tag_f[27]
    w3_8b_p3_xor1_din0 <= ict_itlb_way_3_tag_f[26]
    w3_8b_p3_xor1_din1 <= ict_itlb_way_3_tag_f[25]
    w3_8b_p3_xor1_din2 <= ict_itlb_way_3_tag_f[24]
    w3_8b_p2_xor0_din0 <= ict_itlb_way_3_tag_f[23]
    w3_8b_p2_xor0_din1 <= ict_itlb_way_3_tag_f[22]
    w3_8b_p2_xor0_din2 <= ict_itlb_way_3_tag_f[21]
    w3_8b_p2_xor1_din0 <= ict_itlb_way_3_tag_f[20]
    w3_8b_p2_xor1_din1 <= ict_itlb_way_3_tag_f[19]
    w3_8b_p2_xor1_din2 <= ict_itlb_way_3_tag_f[18]
    w3_8b_p2_xor2_din0 <= ict_itlb_way_3_tag_f[17]
    w3_8b_p2_xor2_din1 <= ict_itlb_way_3_tag_f[16]
    w3_8b_p1_xor0_din0 <= ict_itlb_way_3_tag_f[15]
    w3_8b_p1_xor0_din1 <= ict_itlb_way_3_tag_f[14]
    w3_8b_p1_xor0_din2 <= ict_itlb_way_3_tag_f[13]
    w3_8b_p1_xor1_din0 <= ict_itlb_way_3_tag_f[12]
    w3_8b_p1_xor1_din1 <= ict_itlb_way_3_tag_f[11]
    w3_8b_p1_xor1_din2 <= ict_itlb_way_3_tag_f[10]
    w3_8b_p1_xor2_din0 <= ict_itlb_way_3_tag_f[9]
    w3_8b_p1_xor2_din1 <= ict_itlb_way_3_tag_f[8]
    w3_8b_p0_xor0_din0 <= ict_itlb_way_3_tag_f[7]
    w3_8b_p0_xor0_din1 <= ict_itlb_way_3_tag_f[6]
    w3_8b_p0_xor0_din2 <= ict_itlb_way_3_tag_f[5]
    w3_8b_p0_xor1_din0 <= ict_itlb_way_3_tag_f[4]
    w3_8b_p0_xor1_din1 <= ict_itlb_way_3_tag_f[3]
    w3_8b_p0_xor1_din2 <= ict_itlb_way_3_tag_f[2]
    w3_8b_p0_xor2_din0 <= ict_itlb_way_3_tag_f[1]
    w3_8b_p0_xor2_din1 <= ict_itlb_way_3_tag_f[0]
    err_w3_8b_parity_f <= w3_buff_dout
    w4_8b_p3_xor0_din0 <= ict_itlb_way_4_tag_f[29]
    w4_8b_p3_xor0_din1 <= ict_itlb_way_4_tag_f[28]
    w4_8b_p3_xor0_din2 <= ict_itlb_way_4_tag_f[27]
    w4_8b_p3_xor1_din0 <= ict_itlb_way_4_tag_f[26]
    w4_8b_p3_xor1_din1 <= ict_itlb_way_4_tag_f[25]
    w4_8b_p3_xor1_din2 <= ict_itlb_way_4_tag_f[24]
    w4_8b_p2_xor0_din0 <= ict_itlb_way_4_tag_f[23]
    w4_8b_p2_xor0_din1 <= ict_itlb_way_4_tag_f[22]
    w4_8b_p2_xor0_din2 <= ict_itlb_way_4_tag_f[21]
    w4_8b_p2_xor1_din0 <= ict_itlb_way_4_tag_f[20]
    w4_8b_p2_xor1_din1 <= ict_itlb_way_4_tag_f[19]
    w4_8b_p2_xor1_din2 <= ict_itlb_way_4_tag_f[18]
    w4_8b_p2_xor2_din0 <= ict_itlb_way_4_tag_f[17]
    w4_8b_p2_xor2_din1 <= ict_itlb_way_4_tag_f[16]
    w4_8b_p1_xor0_din0 <= ict_itlb_way_4_tag_f[15]
    w4_8b_p1_xor0_din1 <= ict_itlb_way_4_tag_f[14]
    w4_8b_p1_xor0_din2 <= ict_itlb_way_4_tag_f[13]
    w4_8b_p1_xor1_din0 <= ict_itlb_way_4_tag_f[12]
    w4_8b_p1_xor1_din1 <= ict_itlb_way_4_tag_f[11]
    w4_8b_p1_xor1_din2 <= ict_itlb_way_4_tag_f[10]
    w4_8b_p1_xor2_din0 <= ict_itlb_way_4_tag_f[9]
    w4_8b_p1_xor2_din1 <= ict_itlb_way_4_tag_f[8]
    w4_8b_p0_xor0_din0 <= ict_itlb_way_4_tag_f[7]
    w4_8b_p0_xor0_din1 <= ict_itlb_way_4_tag_f[6]
    w4_8b_p0_xor0_din2 <= ict_itlb_way_4_tag_f[5]
    w4_8b_p0_xor1_din0 <= ict_itlb_way_4_tag_f[4]
    w4_8b_p0_xor1_din1 <= ict_itlb_way_4_tag_f[3]
    w4_8b_p0_xor1_din2 <= ict_itlb_way_4_tag_f[2]
    w4_8b_p0_xor2_din0 <= ict_itlb_way_4_tag_f[1]
    w4_8b_p0_xor2_din1 <= ict_itlb_way_4_tag_f[0]
    err_w4_8b_parity_f <= w4_buff_dout
    w5_8b_p3_xor0_din0 <= ict_itlb_way_5_tag_f[29]
    w5_8b_p3_xor0_din1 <= ict_itlb_way_5_tag_f[28]
    w5_8b_p3_xor0_din2 <= ict_itlb_way_5_tag_f[27]
    w5_8b_p3_xor1_din0 <= ict_itlb_way_5_tag_f[26]
    w5_8b_p3_xor1_din1 <= ict_itlb_way_5_tag_f[25]
    w5_8b_p3_xor1_din2 <= ict_itlb_way_5_tag_f[24]
    w5_8b_p2_xor0_din0 <= ict_itlb_way_5_tag_f[23]
    w5_8b_p2_xor0_din1 <= ict_itlb_way_5_tag_f[22]
    w5_8b_p2_xor0_din2 <= ict_itlb_way_5_tag_f[21]
    w5_8b_p2_xor1_din0 <= ict_itlb_way_5_tag_f[20]
    w5_8b_p2_xor1_din1 <= ict_itlb_way_5_tag_f[19]
    w5_8b_p2_xor1_din2 <= ict_itlb_way_5_tag_f[18]
    w5_8b_p2_xor2_din0 <= ict_itlb_way_5_tag_f[17]
    w5_8b_p2_xor2_din1 <= ict_itlb_way_5_tag_f[16]
    w5_8b_p1_xor0_din0 <= ict_itlb_way_5_tag_f[15]
    w5_8b_p1_xor0_din1 <= ict_itlb_way_5_tag_f[14]
    w5_8b_p1_xor0_din2 <= ict_itlb_way_5_tag_f[13]
    w5_8b_p1_xor1_din0 <= ict_itlb_way_5_tag_f[12]
    w5_8b_p1_xor1_din1 <= ict_itlb_way_5_tag_f[11]
    w5_8b_p1_xor1_din2 <= ict_itlb_way_5_tag_f[10]
    w5_8b_p1_xor2_din0 <= ict_itlb_way_5_tag_f[9]
    w5_8b_p1_xor2_din1 <= ict_itlb_way_5_tag_f[8]
    w5_8b_p0_xor0_din0 <= ict_itlb_way_5_tag_f[7]
    w5_8b_p0_xor0_din1 <= ict_itlb_way_5_tag_f[6]
    w5_8b_p0_xor0_din2 <= ict_itlb_way_5_tag_f[5]
    w5_8b_p0_xor1_din0 <= ict_itlb_way_5_tag_f[4]
    w5_8b_p0_xor1_din1 <= ict_itlb_way_5_tag_f[3]
    w5_8b_p0_xor1_din2 <= ict_itlb_way_5_tag_f[2]
    w5_8b_p0_xor2_din0 <= ict_itlb_way_5_tag_f[1]
    w5_8b_p0_xor2_din1 <= ict_itlb_way_5_tag_f[0]
    err_w5_8b_parity_f <= w5_buff_dout
    w6_8b_p3_xor0_din0 <= ict_itlb_way_6_tag_f[29]
    w6_8b_p3_xor0_din1 <= ict_itlb_way_6_tag_f[28]
    w6_8b_p3_xor0_din2 <= ict_itlb_way_6_tag_f[27]
    w6_8b_p3_xor1_din0 <= ict_itlb_way_6_tag_f[26]
    w6_8b_p3_xor1_din1 <= ict_itlb_way_6_tag_f[25]
    w6_8b_p3_xor1_din2 <= ict_itlb_way_6_tag_f[24]
    w6_8b_p2_xor0_din0 <= ict_itlb_way_6_tag_f[23]
    w6_8b_p2_xor0_din1 <= ict_itlb_way_6_tag_f[22]
    w6_8b_p2_xor0_din2 <= ict_itlb_way_6_tag_f[21]
    w6_8b_p2_xor1_din0 <= ict_itlb_way_6_tag_f[20]
    w6_8b_p2_xor1_din1 <= ict_itlb_way_6_tag_f[19]
    w6_8b_p2_xor1_din2 <= ict_itlb_way_6_tag_f[18]
    w6_8b_p2_xor2_din0 <= ict_itlb_way_6_tag_f[17]
    w6_8b_p2_xor2_din1 <= ict_itlb_way_6_tag_f[16]
    w6_8b_p1_xor0_din0 <= ict_itlb_way_6_tag_f[15]
    w6_8b_p1_xor0_din1 <= ict_itlb_way_6_tag_f[14]
    w6_8b_p1_xor0_din2 <= ict_itlb_way_6_tag_f[13]
    w6_8b_p1_xor1_din0 <= ict_itlb_way_6_tag_f[12]
    w6_8b_p1_xor1_din1 <= ict_itlb_way_6_tag_f[11]
    w6_8b_p1_xor1_din2 <= ict_itlb_way_6_tag_f[10]
    w6_8b_p1_xor2_din0 <= ict_itlb_way_6_tag_f[9]
    w6_8b_p1_xor2_din1 <= ict_itlb_way_6_tag_f[8]
    w6_8b_p0_xor0_din0 <= ict_itlb_way_6_tag_f[7]
    w6_8b_p0_xor0_din1 <= ict_itlb_way_6_tag_f[6]
    w6_8b_p0_xor0_din2 <= ict_itlb_way_6_tag_f[5]
    w6_8b_p0_xor1_din0 <= ict_itlb_way_6_tag_f[4]
    w6_8b_p0_xor1_din1 <= ict_itlb_way_6_tag_f[3]
    w6_8b_p0_xor1_din2 <= ict_itlb_way_6_tag_f[2]
    w6_8b_p0_xor2_din0 <= ict_itlb_way_6_tag_f[1]
    w6_8b_p0_xor2_din1 <= ict_itlb_way_6_tag_f[0]
    err_w6_8b_parity_f <= w6_buff_dout
    w7_8b_p3_xor0_din0 <= ict_itlb_way_7_tag_f[29]
    w7_8b_p3_xor0_din1 <= ict_itlb_way_7_tag_f[28]
    w7_8b_p3_xor0_din2 <= ict_itlb_way_7_tag_f[27]
    w7_8b_p3_xor1_din0 <= ict_itlb_way_7_tag_f[26]
    w7_8b_p3_xor1_din1 <= ict_itlb_way_7_tag_f[25]
    w7_8b_p3_xor1_din2 <= ict_itlb_way_7_tag_f[24]
    w7_8b_p2_xor0_din0 <= ict_itlb_way_7_tag_f[23]
    w7_8b_p2_xor0_din1 <= ict_itlb_way_7_tag_f[22]
    w7_8b_p2_xor0_din2 <= ict_itlb_way_7_tag_f[21]
    w7_8b_p2_xor1_din0 <= ict_itlb_way_7_tag_f[20]
    w7_8b_p2_xor1_din1 <= ict_itlb_way_7_tag_f[19]
    w7_8b_p2_xor1_din2 <= ict_itlb_way_7_tag_f[18]
    w7_8b_p2_xor2_din0 <= ict_itlb_way_7_tag_f[17]
    w7_8b_p2_xor2_din1 <= ict_itlb_way_7_tag_f[16]
    w7_8b_p1_xor0_din0 <= ict_itlb_way_7_tag_f[15]
    w7_8b_p1_xor0_din1 <= ict_itlb_way_7_tag_f[14]
    w7_8b_p1_xor0_din2 <= ict_itlb_way_7_tag_f[13]
    w7_8b_p1_xor1_din0 <= ict_itlb_way_7_tag_f[12]
    w7_8b_p1_xor1_din1 <= ict_itlb_way_7_tag_f[11]
    w7_8b_p1_xor1_din2 <= ict_itlb_way_7_tag_f[10]
    w7_8b_p1_xor2_din0 <= ict_itlb_way_7_tag_f[9]
    w7_8b_p1_xor2_din1 <= ict_itlb_way_7_tag_f[8]
    w7_8b_p0_xor0_din0 <= ict_itlb_way_7_tag_f[7]
    w7_8b_p0_xor0_din1 <= ict_itlb_way_7_tag_f[6]
    w7_8b_p0_xor0_din2 <= ict_itlb_way_7_tag_f[5]
    w7_8b_p0_xor1_din0 <= ict_itlb_way_7_tag_f[4]
    w7_8b_p0_xor1_din1 <= ict_itlb_way_7_tag_f[3]
    w7_8b_p0_xor1_din2 <= ict_itlb_way_7_tag_f[2]
    w7_8b_p0_xor2_din0 <= ict_itlb_way_7_tag_f[1]
    w7_8b_p0_xor2_din1 <= ict_itlb_way_7_tag_f[0]
    err_w7_8b_parity_f <= w7_buff_dout
    err_w0_8b_parity_f_in <= cat(w0_8b_p3_xor2_dout, w0_8b_p2_xor3_dout, w0_8b_p1_xor3_dout, w0_8b_p0_xor3_dout)
    err_w1_8b_parity_f_in <= cat(w1_8b_p3_xor2_dout, w1_8b_p2_xor3_dout, w1_8b_p1_xor3_dout, w1_8b_p0_xor3_dout)
    err_w2_8b_parity_f_in <= cat(w2_8b_p3_xor2_dout, w2_8b_p2_xor3_dout, w2_8b_p1_xor3_dout, w2_8b_p0_xor3_dout)
    err_w3_8b_parity_f_in <= cat(w3_8b_p3_xor2_dout, w3_8b_p2_xor3_dout, w3_8b_p1_xor3_dout, w3_8b_p0_xor3_dout)
    err_w4_8b_parity_f_in <= cat(w4_8b_p3_xor2_dout, w4_8b_p2_xor3_dout, w4_8b_p1_xor3_dout, w4_8b_p0_xor3_dout)
    err_w5_8b_parity_f_in <= cat(w5_8b_p3_xor2_dout, w5_8b_p2_xor3_dout, w5_8b_p1_xor3_dout, w5_8b_p0_xor3_dout)
    err_w6_8b_parity_f_in <= cat(w6_8b_p3_xor2_dout, w6_8b_p2_xor3_dout, w6_8b_p1_xor3_dout, w6_8b_p0_xor3_dout)
    err_w7_8b_parity_f_in <= cat(w7_8b_p3_xor2_dout, w7_8b_p2_xor3_dout, w7_8b_p1_xor3_dout, w7_8b_p0_xor3_dout)
  end
end

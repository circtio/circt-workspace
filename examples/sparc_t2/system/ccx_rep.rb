# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ccx_rep.v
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

# design/sys/iop/ccx/rtl/ccx_rep.v:35 (fixed configuration)
class CcxRep < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_rep"
  end

  output :rep_out, width: 12
  input :rep_in, width: 12

  wire :i0_in
  wire :i0_out
  wire :i1_in
  wire :i1_out
  wire :i2_in
  wire :i2_out
  wire :i3_in
  wire :i3_out
  wire :i4_in
  wire :i4_out
  wire :i5_in
  wire :i5_out
  wire :i6_in
  wire :i6_out
  wire :i7_in
  wire :i7_out
  wire :i8_in
  wire :i8_out
  wire :i9_in
  wire :i9_out
  wire :i10_in
  wire :i10_out
  wire :i11_in
  wire :i11_out

  instance :i0, ClDp1RepM632x
  port :i0_in => [:i0, :_in]
  port [:i0, :out] => :i0_out

  instance :i1, ClDp1RepM632x
  port :i1_in => [:i1, :_in]
  port [:i1, :out] => :i1_out

  instance :i2, ClDp1RepM632x
  port :i2_in => [:i2, :_in]
  port [:i2, :out] => :i2_out

  instance :i3, ClDp1RepM632x
  port :i3_in => [:i3, :_in]
  port [:i3, :out] => :i3_out

  instance :i4, ClDp1RepM632x
  port :i4_in => [:i4, :_in]
  port [:i4, :out] => :i4_out

  instance :i5, ClDp1RepM632x
  port :i5_in => [:i5, :_in]
  port [:i5, :out] => :i5_out

  instance :i6, ClDp1RepM632x
  port :i6_in => [:i6, :_in]
  port [:i6, :out] => :i6_out

  instance :i7, ClDp1RepM632x
  port :i7_in => [:i7, :_in]
  port [:i7, :out] => :i7_out

  instance :i8, ClDp1RepM632x
  port :i8_in => [:i8, :_in]
  port [:i8, :out] => :i8_out

  instance :i9, ClDp1RepM632x
  port :i9_in => [:i9, :_in]
  port [:i9, :out] => :i9_out

  instance :i10, ClDp1RepM632x
  port :i10_in => [:i10, :_in]
  port [:i10, :out] => :i10_out

  instance :i11, ClDp1RepM632x
  port :i11_in => [:i11, :_in]
  port [:i11, :out] => :i11_out

  behavior do
    i0_in <= rep_in[0]
    i1_in <= rep_in[1]
    i2_in <= rep_in[2]
    i3_in <= rep_in[3]
    i4_in <= rep_in[4]
    i5_in <= rep_in[5]
    i6_in <= rep_in[6]
    i7_in <= rep_in[7]
    i8_in <= rep_in[8]
    i9_in <= rep_in[9]
    i10_in <= rep_in[10]
    i11_in <= rep_in[11]
    rep_out <= cat(
      i11_out, i10_out, i9_out, i8_out, i7_out, i6_out, i5_out, i4_out, i3_out, i2_out, i1_out,
      i0_out
    )
  end
end

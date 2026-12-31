# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ccx_trep.v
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

# design/sys/iop/ccx/rtl/ccx_trep.v:35 (fixed configuration)
class CcxTrep < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_trep"
  end

  output :cpu_rep_out, width: 192
  input :cpu_rep_in, width: 192

  wire :i0_rep_out, width: 12
  wire :i0_rep_in, width: 12
  wire :i1_rep_out, width: 12
  wire :i1_rep_in, width: 12
  wire :i2_rep_out, width: 12
  wire :i2_rep_in, width: 12
  wire :i3_rep_out, width: 12
  wire :i3_rep_in, width: 12
  wire :i4_rep_out, width: 12
  wire :i4_rep_in, width: 12
  wire :i5_rep_out, width: 12
  wire :i5_rep_in, width: 12
  wire :i6_rep_out, width: 12
  wire :i6_rep_in, width: 12
  wire :i7_rep_out, width: 12
  wire :i7_rep_in, width: 12
  wire :i8_rep_out, width: 12
  wire :i8_rep_in, width: 12
  wire :i9_rep_out, width: 12
  wire :i9_rep_in, width: 12
  wire :i10_rep_out, width: 12
  wire :i10_rep_in, width: 12
  wire :i11_rep_out, width: 12
  wire :i11_rep_in, width: 12
  wire :i12_rep_out, width: 12
  wire :i12_rep_in, width: 12
  wire :i13_rep_out, width: 12
  wire :i13_rep_in, width: 12
  wire :i14_rep_out, width: 12
  wire :i14_rep_in, width: 12
  wire :i15_rep_out, width: 12
  wire :i15_rep_in, width: 12

  instance :i0, CcxRep
  port [:i0, :rep_out] => :i0_rep_out
  port :i0_rep_in => [:i0, :rep_in]

  instance :i1, CcxRep
  port [:i1, :rep_out] => :i1_rep_out
  port :i1_rep_in => [:i1, :rep_in]

  instance :i2, CcxRep
  port [:i2, :rep_out] => :i2_rep_out
  port :i2_rep_in => [:i2, :rep_in]

  instance :i3, CcxRep
  port [:i3, :rep_out] => :i3_rep_out
  port :i3_rep_in => [:i3, :rep_in]

  instance :i4, CcxRep
  port [:i4, :rep_out] => :i4_rep_out
  port :i4_rep_in => [:i4, :rep_in]

  instance :i5, CcxRep
  port [:i5, :rep_out] => :i5_rep_out
  port :i5_rep_in => [:i5, :rep_in]

  instance :i6, CcxRep
  port [:i6, :rep_out] => :i6_rep_out
  port :i6_rep_in => [:i6, :rep_in]

  instance :i7, CcxRep
  port [:i7, :rep_out] => :i7_rep_out
  port :i7_rep_in => [:i7, :rep_in]

  instance :i8, CcxRep
  port [:i8, :rep_out] => :i8_rep_out
  port :i8_rep_in => [:i8, :rep_in]

  instance :i9, CcxRep
  port [:i9, :rep_out] => :i9_rep_out
  port :i9_rep_in => [:i9, :rep_in]

  instance :i10, CcxRep
  port [:i10, :rep_out] => :i10_rep_out
  port :i10_rep_in => [:i10, :rep_in]

  instance :i11, CcxRep
  port [:i11, :rep_out] => :i11_rep_out
  port :i11_rep_in => [:i11, :rep_in]

  instance :i12, CcxRep
  port [:i12, :rep_out] => :i12_rep_out
  port :i12_rep_in => [:i12, :rep_in]

  instance :i13, CcxRep
  port [:i13, :rep_out] => :i13_rep_out
  port :i13_rep_in => [:i13, :rep_in]

  instance :i14, CcxRep
  port [:i14, :rep_out] => :i14_rep_out
  port :i14_rep_in => [:i14, :rep_in]

  instance :i15, CcxRep
  port [:i15, :rep_out] => :i15_rep_out
  port :i15_rep_in => [:i15, :rep_in]

  behavior do
    i0_rep_in <= cpu_rep_in[11..0]
    i1_rep_in <= cpu_rep_in[23..12]
    i2_rep_in <= cpu_rep_in[35..24]
    i3_rep_in <= cpu_rep_in[47..36]
    i4_rep_in <= cpu_rep_in[59..48]
    i5_rep_in <= cpu_rep_in[71..60]
    i6_rep_in <= cpu_rep_in[83..72]
    i7_rep_in <= cpu_rep_in[95..84]
    i8_rep_in <= cpu_rep_in[107..96]
    i9_rep_in <= cpu_rep_in[119..108]
    i10_rep_in <= cpu_rep_in[131..120]
    i11_rep_in <= cpu_rep_in[143..132]
    i12_rep_in <= cpu_rep_in[155..144]
    i13_rep_in <= cpu_rep_in[167..156]
    i14_rep_in <= cpu_rep_in[179..168]
    i15_rep_in <= cpu_rep_in[191..180]
    cpu_rep_out <= cat(
      i15_rep_out, i14_rep_out, i13_rep_out, i12_rep_out, i11_rep_out, i10_rep_out, i9_rep_out,
      i8_rep_out, i7_rep_out, i6_rep_out, i5_rep_out, i4_rep_out, i3_rep_out, i2_rep_out, i1_rep_out,
      i0_rep_out
    )
  end
end

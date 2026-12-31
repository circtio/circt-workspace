# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cl_rtl_ext.v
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

# libs/cl/cl_rtl_ext.v:2014 (fixed configuration)
class Csa42109 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "csa42_109"
  end

  output :sum, width: 96
  output :carry, width: 96
  output :cout
  input :cin
  input :in0, width: 96
  input :in1, width: 96
  input :in2, width: 96
  input :in3, width: 96

  wire :i0_xor_i1, width: 96
  wire :co, width: 96
  wire :cint, width: 97
  wire :cint_unused

  behavior do
    i0_xor_i1 <= (in0 ^ in1)
    co <= (((in0 & in1) | (in0 & in2)) | (in1 & in2))
    cout <= co[95]
    cint <= cat(co, cin)
    cint_unused <= cint[96]
    _carry_1 = (((((~i0_xor_i1) & (~in2)) & in3) & cint[95..0]) | ((((~i0_xor_i1) & in2) & (~in3)) & cint[95..0]))
    _carry_2 = (((_carry_1 | (((~i0_xor_i1) & in2) & in3)) | (((i0_xor_i1 & (~in2)) & (~in3)) & cint[95..0])) | ((i0_xor_i1 & (~in2)) & in3))
    carry <= (_carry_2 | (((i0_xor_i1 & in2) & in3) & cint[95..0]))
    _sum_3 = (((((~i0_xor_i1) & (~in2)) & (~in3)) & cint[95..0]) | ((((~i0_xor_i1) & (~in2)) & in3) & (~cint[95..0])))
    _sum_4 = ((_sum_3 | ((((~i0_xor_i1) & in2) & (~in3)) & (~cint[95..0]))) | ((((~i0_xor_i1) & in2) & in3) & cint[95..0]))
    _sum_5 = ((_sum_4 | (((i0_xor_i1 & (~in2)) & (~in3)) & (~cint[95..0]))) | (((i0_xor_i1 & (~in2)) & in3) & cint[95..0]))
    sum <= ((_sum_5 | (((i0_xor_i1 & in2) & (~in3)) & cint[95..0])) | (((i0_xor_i1 & in2) & in3) & (~cint[95..0])))
  end
end

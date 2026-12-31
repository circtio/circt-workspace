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

# libs/cl/cl_rtl_ext.v:96 (reusable configuration)
class Mux4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mux4"
  end

  parameter :SIZE, default: 64

  output :dout, width: :SIZE
  input :in0, width: :SIZE
  input :in1, width: :SIZE
  input :in2, width: :SIZE
  input :in3, width: :SIZE
  input :sel0
  input :sel1
  input :sel2
  input :sel3
  input :muxtst

  wire :sel, width: 5

  def self.define_logic
    behavior do
      sel <= cat(muxtst, sel3, sel2, sel1, sel0)
      _dout_1 = mux((sel == lit(0, width: 5)), lit(1, width: 1).replicate(param(:SIZE)), lit(0, width: param(:SIZE)))
      _dout_2 = mux(((sel == lit(4, width: 5)) | (sel == lit(20, width: 5))), in2, mux(((sel == lit(8, width: 5)) | (sel == lit(24, width: 5))), in3, _dout_1))
      dout <= mux(((sel == lit(1, width: 5)) | (sel == lit(17, width: 5))), in0, mux(((sel == lit(2, width: 5)) | (sel == lit(18, width: 5))), in1, _dout_2))
    end
  end

  define_logic
end

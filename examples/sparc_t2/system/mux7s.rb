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

# libs/cl/cl_rtl_ext.v:447 (reusable configuration)
class Mux7s < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mux7s"
  end

  parameter :SIZE, default: 68

  output :dout, width: :SIZE
  input :in0, width: :SIZE
  input :in1, width: :SIZE
  input :in2, width: :SIZE
  input :in3, width: :SIZE
  input :in4, width: :SIZE
  input :in5, width: :SIZE
  input :in6, width: :SIZE
  input :sel0
  input :sel1
  input :sel2
  input :sel3
  input :sel4
  input :sel5
  input :sel6

  def self.define_logic
    behavior do
      _dout_1 = (((in0 & sel0.replicate(param(:SIZE))) | (in1 & sel1.replicate(param(:SIZE)))) | (in2 & sel2.replicate(param(:SIZE))))
      _dout_2 = (((_dout_1 | (in3 & sel3.replicate(param(:SIZE)))) | (in4 & sel4.replicate(param(:SIZE)))) | (in5 & sel5.replicate(param(:SIZE))))
      dout <= (_dout_2 | (in6 & sel6.replicate(param(:SIZE))))
    end
  end

  define_logic
end

# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: cl_dp1.v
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

# libs/cl/cl_dp1/cl_dp1.v:10520 (fixed configuration)
class ClDp1Zdt648x < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cl_dp1_zdt64_8x"
  end

  input :din0, width: 64
  input :din1, width: 64
  input :cin
  output :zdt_z64_
  output :zdt_z32_

  wire :p, width: 64
  wire :k, width: 63
  wire :z, width: 64
  wire :zero_detect32
  wire :zero_detect64
  wire :z_0_0
  wire :z_63_1, width: 63

  behavior do
    p <= (din0 ^ din1)
    k <= ((~din0[62..0]) & (~din1[62..0]))
    zero_detect32 <= reduce_and(cat((p[31..1] ^ k[30..0]), z_0_0))
    zero_detect64 <= reduce_and(z)
    zdt_z32_ <= (~zero_detect32)
    zdt_z64_ <= (~zero_detect64)
    z_0_0 <= (p[0] ^ (~cin))
    z_63_1 <= (p[63..1] ^ k)
    z <= cat(z_63_1, z_0_0)
  end
end

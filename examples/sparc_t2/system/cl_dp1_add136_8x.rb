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

# libs/cl/cl_dp1/cl_dp1.v:888 (fixed configuration)
class ClDp1Add1368x < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cl_dp1_add136_8x"
  end

  input :din0, width: 136
  input :din1, width: 133
  input :din2, width: 136
  input :sel_din2, width: 4
  output :sum, width: 136
  output :fya_sticky_dp
  output :fya_sticky_sp
  output :fya_xicc_z, width: 2

  wire :p, width: 102
  wire :k, width: 101
  wire :z, width: 102
  wire :z_0_0
  wire :z_101_1, width: 101
  wire :fya_xicc_z_0_0
  wire :fya_xicc_z_1_1

  behavior do
    _sum_1 = cat(
      (sel_din2[3].replicate(40) & din2[135..96]), (sel_din2[2].replicate(32) & din2[95..64]),
      (sel_din2[1].replicate(32) & din2[63..32]), (sel_din2[0].replicate(32) & din2[31..0])
    )
    sum <= ((din0 + cat(lit(0, width: 3), din1)).resize(136) + _sum_1).resize(136)
    p <= (din0[101..0] ^ cat(din1[101..4], lit(0, width: 1).replicate(4)))
    k <= ((~din0[100..0]) & (~cat(din1[100..4], lit(0, width: 1).replicate(4))))
    fya_sticky_sp <= (~reduce_and(z))
    fya_sticky_dp <= (~reduce_and(cat((p[72..1] ^ k[71..0]), z_0_0)))
    z_0_0 <= (~p[0])
    z_101_1 <= (p[101..1] ^ k)
    z <= cat(z_101_1, z_0_0)
    fya_xicc_z_0_0 <= reduce_and(cat((p[31..1] ^ k[30..0]), z_0_0))
    fya_xicc_z_1_1 <= reduce_and(cat((p[63..1] ^ k[62..0]), z_0_0))
    fya_xicc_z <= cat(fya_xicc_z_1_1, fya_xicc_z_0_0)
  end
end

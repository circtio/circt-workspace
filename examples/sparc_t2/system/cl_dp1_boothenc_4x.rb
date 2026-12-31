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

# libs/cl/cl_dp1/cl_dp1.v:2243 (fixed configuration)
class ClDp1Boothenc4x < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "cl_dp1_boothenc_4x"
  end

  input :din, width: 3
  input :xr_mode
  output :dout, width: 5
  output :pout
  output :hout

  wire :dout_0_0
  wire :dout_1_1
  wire :dout_2_2
  wire :dout_3_3
  wire :dout_4_4

  behavior do
    pout <= (((~xr_mode) & (~din[2])) | (((~xr_mode) & din[1]) & din[0]))
    hout <= ((((~xr_mode) & din[2]) & (~din[1])) | (((~xr_mode) & din[2]) & (~din[0])))
    _dout_0_0_1 = (((((~xr_mode) & (~din[2])) & (~din[1])) & din[0]) | ((((~xr_mode) & (~din[2])) & din[1]) & (~din[0])))
    dout_0_0 <= (_dout_0_0_1 | ((xr_mode & (~din[2])) & din[1]))
    dout_1_1 <= (((((~xr_mode) & (~din[2])) & din[1]) & din[0]) | ((xr_mode & din[2]) & (~din[1])))
    dout_2_2 <= ((((~xr_mode) & din[2]) & (~din[1])) & (~din[0]))
    dout_3_3 <= (((((~xr_mode) & din[2]) & (~din[1])) & din[0]) | ((((~xr_mode) & din[2]) & din[1]) & (~din[0])))
    dout_4_4 <= ((xr_mode & din[2]) & din[1])
    dout <= cat(dout_4_4, dout_3_3, dout_2_2, dout_1_1, dout_0_0)
  end
end

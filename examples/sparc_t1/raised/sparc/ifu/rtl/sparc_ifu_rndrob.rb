# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_rndrob.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/sparc/ifu/rtl/sparc_ifu_rndrob.v:32 (fixed configuration)
class SparcIfuRndrob < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_rndrob"
  end

  output :grant_vec, width: 4
  output :so
  input :clk
  input :reset
  input :se
  input :si
  input :req_vec, width: 4
  input :advance
  input :rst_tri_enable

  wire :next_pv, width: 4
  wire :pv, width: 4
  wire :gv, width: 4
  wire :park_vec, width: 4
  wire :park_reg_si, width: 4
  wire :next_pv_0_0
  wire :next_pv_3_1, width: 3
  wire :gv_0_0
  wire :gv_1_1
  wire :gv_2_2
  wire :gv_3_3
  wire :grant_vec_0_0
  wire :grant_vec_3_1, width: 3

  instance :park_reg, DffS73, SIZE: 4
  port :next_pv => [:park_reg, :din]
  port :clk => [:park_reg, :clk]
  port [:park_reg, :q] => :park_vec
  port :se => [:park_reg, :se]
  port :park_reg_si => [:park_reg, :si]

  behavior do
    pv <= mux(advance, grant_vec, park_vec)
    park_reg_si <= lit(0, width: 4)
    next_pv_0_0 <= (pv[0] | reset)
    next_pv_3_1 <= (pv[3..1] & (~reset).replicate(3))
    next_pv <= cat(next_pv_3_1, next_pv_0_0)
    _gv_0_0_1 = (((park_vec[3] & req_vec[0]) | ((park_vec[2] & (~req_vec[3])) & req_vec[0])) | (((park_vec[1] & (~req_vec[2])) & (~req_vec[3])) & req_vec[0]))
    gv_0_0 <= (_gv_0_0_1 | (((~req_vec[1]) & (~req_vec[2])) & (~req_vec[3])))
    _gv_1_1_2 = (((park_vec[0] & req_vec[1]) | ((park_vec[3] & (~req_vec[0])) & req_vec[1])) | (((park_vec[2] & (~req_vec[3])) & (~req_vec[0])) & req_vec[1]))
    gv_1_1 <= (_gv_1_1_2 | (((req_vec[1] & (~req_vec[2])) & (~req_vec[3])) & (~req_vec[0])))
    _gv_2_2_3 = (((park_vec[1] & req_vec[2]) | ((park_vec[0] & (~req_vec[1])) & req_vec[2])) | (((park_vec[3] & (~req_vec[0])) & (~req_vec[1])) & req_vec[2]))
    gv_2_2 <= (_gv_2_2_3 | (((req_vec[2] & (~req_vec[3])) & (~req_vec[0])) & (~req_vec[1])))
    _gv_3_3_4 = (((park_vec[2] & req_vec[3]) | ((park_vec[1] & (~req_vec[2])) & req_vec[3])) | (((park_vec[0] & (~req_vec[1])) & (~req_vec[2])) & req_vec[3]))
    gv_3_3 <= (_gv_3_3_4 | (((req_vec[3] & (~req_vec[0])) & (~req_vec[1])) & (~req_vec[2])))
    gv <= cat(gv_3_3, gv_2_2, gv_1_1, gv_0_0)
    grant_vec_0_0 <= (gv_0_0 | rst_tri_enable)
    grant_vec_3_1 <= (cat(gv_3_3, gv_2_2, gv_1_1) & (~rst_tri_enable).replicate(3))
    grant_vec <= cat(grant_vec_3_1, grant_vec_0_0)
    so <= lit(0, width: 1)
  end
end

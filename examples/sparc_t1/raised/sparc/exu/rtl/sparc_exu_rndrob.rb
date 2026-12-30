# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_rndrob.v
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

# design/sys/iop/sparc/exu/rtl/sparc_exu_rndrob.v:31 (fixed configuration)
class SparcExuRndrob < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_rndrob"
  end

  output :grant_vec, width: 4
  input :clk
  input :reset
  input :se
  input :req_vec, width: 4
  input :advance

  wire :pv, width: 4
  wire :next_pv, width: 4
  wire :park_vec, width: 4
  wire :park_reg_q, width: 4
  wire :park_reg_si, width: 4
  wire :grant_vec_0_0
  wire :grant_vec_1_1
  wire :grant_vec_2_2
  wire :grant_vec_3_3

  instance :park_reg, DffrS247, SIZE: 4
  port :next_pv => [:park_reg, :din]
  port :clk => [:park_reg, :clk]
  port :reset => [:park_reg, :rst]
  port [:park_reg, :q] => :park_reg_q
  port :se => [:park_reg, :se]
  port :park_reg_si => [:park_reg, :si]

  behavior do
    next_pv <= mux(advance, grant_vec, park_vec)
    park_vec <= pv
    pv <= park_reg_q
    park_reg_si <= lit(0, width: 4)
    _grant_vec_0_0_1 = (((park_vec[3] & req_vec[0]) | ((park_vec[2] & (~req_vec[3])) & req_vec[0])) | (((park_vec[1] & (~req_vec[2])) & (~req_vec[3])) & req_vec[0]))
    grant_vec_0_0 <= (_grant_vec_0_0_1 | (((~req_vec[1]) & (~req_vec[2])) & (~req_vec[3])))
    _grant_vec_1_1_2 = (((park_vec[0] & req_vec[1]) | ((park_vec[3] & (~req_vec[0])) & req_vec[1])) | (((park_vec[2] & (~req_vec[3])) & (~req_vec[0])) & req_vec[1]))
    grant_vec_1_1 <= (_grant_vec_1_1_2 | (((req_vec[1] & (~req_vec[2])) & (~req_vec[3])) & (~req_vec[0])))
    _grant_vec_2_2_3 = (((park_vec[1] & req_vec[2]) | ((park_vec[0] & (~req_vec[1])) & req_vec[2])) | (((park_vec[3] & (~req_vec[0])) & (~req_vec[1])) & req_vec[2]))
    grant_vec_2_2 <= (_grant_vec_2_2_3 | (((req_vec[2] & (~req_vec[3])) & (~req_vec[0])) & (~req_vec[1])))
    _grant_vec_3_3_4 = (((park_vec[2] & req_vec[3]) | ((park_vec[1] & (~req_vec[2])) & req_vec[3])) | (((park_vec[0] & (~req_vec[1])) & (~req_vec[2])) & req_vec[3]))
    grant_vec_3_3 <= (_grant_vec_3_3_4 | (((req_vec[3] & (~req_vec[0])) & (~req_vec[1])) & (~req_vec[2])))
    grant_vec <= cat(grant_vec_3_3, grant_vec_2_2, grant_vec_1_1, grant_vec_0_0)
  end
end

# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_j_par_chk.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_j_par_chk.v:50 (fixed configuration)
class JbiJParChk < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_j_par_chk"
  end

  output :mout_csr_err_cpar
  output :mout_csr_jbi_log_par_jpar
  output :mout_csr_jbi_log_par_jpack0, width: 3
  output :mout_csr_jbi_log_par_jpack1, width: 3
  output :mout_csr_jbi_log_par_jpack4, width: 3
  output :mout_csr_jbi_log_par_jpack5, width: 3
  output :mout_csr_jbi_log_par_jreq, width: 7
  output :mout_port_4_present
  output :mout_port_5_present
  input :j_par_p1
  input :j_req4_in_l_p1
  input :j_req5_in_l_p1
  input :j_req0_out_l_m1
  input :j_pack0_m1, width: 3
  input :j_pack1_m1, width: 3
  input :j_pack4_p1, width: 3
  input :j_pack5_p1, width: 3
  input :clk
  input :rst_l

  wire :j_pack0, width: 3
  wire :j_pack0_p1, width: 3
  wire :j_pack0_p2, width: 3
  wire :j_pack0_p3, width: 3
  wire :j_pack0_p4, width: 3
  wire :j_pack0_p5, width: 3
  wire :j_pack1, width: 3
  wire :j_pack1_p1, width: 3
  wire :j_pack1_p2, width: 3
  wire :j_pack1_p3, width: 3
  wire :j_pack1_p4, width: 3
  wire :j_pack1_p5, width: 3
  wire :j_pack4_p2, width: 3
  wire :j_pack4_p3, width: 3
  wire :j_pack4_p4, width: 3
  wire :j_pack4_p5, width: 3
  wire :j_pack5_p2, width: 3
  wire :j_pack5_p3, width: 3
  wire :j_pack5_p4, width: 3
  wire :j_pack5_p5, width: 3
  wire :next_j_par_p2
  wire :j_par_p2
  wire :next_j_req4_in_l_p2
  wire :j_req4_in_l_p2
  wire :next_j_req4_in_l_p3
  wire :j_req4_in_l_p3
  wire :next_j_req4_in_l_p4
  wire :j_req4_in_l_p4
  wire :next_j_req5_in_l_p2
  wire :j_req5_in_l_p2
  wire :next_j_req5_in_l_p3
  wire :j_req5_in_l_p3
  wire :next_j_req5_in_l_p4
  wire :j_req5_in_l_p4
  wire :next_j_pack4_p2, width: 3
  wire :next_j_pack4_p3, width: 3
  wire :next_j_pack4_p4, width: 3
  wire :next_j_pack4_p5, width: 3
  wire :next_j_pack5_p2, width: 3
  wire :next_j_pack5_p3, width: 3
  wire :next_j_pack5_p4, width: 3
  wire :next_j_pack5_p5, width: 3
  wire :next_j_req0_out_l
  wire :j_req0_out_l
  wire :next_j_req0_out_l_p1
  wire :j_req0_out_l_p1
  wire :next_j_req0_out_l_p2
  wire :j_req0_out_l_p2
  wire :next_j_req0_out_l_p3
  wire :j_req0_out_l_p3
  wire :next_j_req0_out_l_p4
  wire :j_req0_out_l_p4
  wire :next_j_pack0, width: 3
  wire :next_j_pack0_p1, width: 3
  wire :next_j_pack0_p2, width: 3
  wire :next_j_pack0_p3, width: 3
  wire :next_j_pack0_p4, width: 3
  wire :next_j_pack0_p5, width: 3
  wire :next_j_pack1, width: 3
  wire :next_j_pack1_p1, width: 3
  wire :next_j_pack1_p2, width: 3
  wire :next_j_pack1_p3, width: 3
  wire :next_j_pack1_p4, width: 3
  wire :next_j_pack1_p5, width: 3
  wire :j_req1_in_l_p2
  wire :j_req1_in_l_p4
  wire :j_req2_in_l_p2
  wire :j_req2_in_l_p4
  wire :j_req3_in_l_p2
  wire :j_req3_in_l_p4
  wire :j_req6_in_l_p2
  wire :j_req6_in_l_p4
  wire :j_pack2_p3, width: 3
  wire :j_pack3_p3, width: 3
  wire :j_pack6_p3, width: 3
  wire :j_par_internal
  wire :next_j_par_internal_p1
  wire :j_par_internal_p1
  wire :next_j_par_internal_p2
  wire :j_par_internal_p2

  instance :j_par_p2_reg, DffNs, SIZE: 1
  port :next_j_par_p2 => [:j_par_p2_reg, :din]
  port :clk => [:j_par_p2_reg, :clk]
  port [:j_par_p2_reg, :q] => :j_par_p2

  instance :j_req4_in_l_p2_reg, DffNs, SIZE: 1
  port :next_j_req4_in_l_p2 => [:j_req4_in_l_p2_reg, :din]
  port :clk => [:j_req4_in_l_p2_reg, :clk]
  port [:j_req4_in_l_p2_reg, :q] => :j_req4_in_l_p2

  instance :j_req4_in_l_p3_reg, DffNs, SIZE: 1
  port :next_j_req4_in_l_p3 => [:j_req4_in_l_p3_reg, :din]
  port :clk => [:j_req4_in_l_p3_reg, :clk]
  port [:j_req4_in_l_p3_reg, :q] => :j_req4_in_l_p3

  instance :j_req4_in_l_p4_reg, DffNs, SIZE: 1
  port :next_j_req4_in_l_p4 => [:j_req4_in_l_p4_reg, :din]
  port :clk => [:j_req4_in_l_p4_reg, :clk]
  port [:j_req4_in_l_p4_reg, :q] => :j_req4_in_l_p4

  instance :j_req5_in_l_p2_reg, DffNs, SIZE: 1
  port :next_j_req5_in_l_p2 => [:j_req5_in_l_p2_reg, :din]
  port :clk => [:j_req5_in_l_p2_reg, :clk]
  port [:j_req5_in_l_p2_reg, :q] => :j_req5_in_l_p2

  instance :j_req5_in_l_p3_reg, DffNs, SIZE: 1
  port :next_j_req5_in_l_p3 => [:j_req5_in_l_p3_reg, :din]
  port :clk => [:j_req5_in_l_p3_reg, :clk]
  port [:j_req5_in_l_p3_reg, :q] => :j_req5_in_l_p3

  instance :j_req5_in_l_p4_reg, DffNs, SIZE: 1
  port :next_j_req5_in_l_p4 => [:j_req5_in_l_p4_reg, :din]
  port :clk => [:j_req5_in_l_p4_reg, :clk]
  port [:j_req5_in_l_p4_reg, :q] => :j_req5_in_l_p4

  instance :j_pack4_p2_reg, DffNs200, SIZE: 3
  port :next_j_pack4_p2 => [:j_pack4_p2_reg, :din]
  port :clk => [:j_pack4_p2_reg, :clk]
  port [:j_pack4_p2_reg, :q] => :j_pack4_p2

  instance :j_pack4_p3_reg, DffNs200, SIZE: 3
  port :next_j_pack4_p3 => [:j_pack4_p3_reg, :din]
  port :clk => [:j_pack4_p3_reg, :clk]
  port [:j_pack4_p3_reg, :q] => :j_pack4_p3

  instance :j_pack4_p4_reg, DffNs200, SIZE: 3
  port :next_j_pack4_p4 => [:j_pack4_p4_reg, :din]
  port :clk => [:j_pack4_p4_reg, :clk]
  port [:j_pack4_p4_reg, :q] => :j_pack4_p4

  instance :j_pack4_p5_reg, DffNs200, SIZE: 3
  port :next_j_pack4_p5 => [:j_pack4_p5_reg, :din]
  port :clk => [:j_pack4_p5_reg, :clk]
  port [:j_pack4_p5_reg, :q] => :j_pack4_p5

  instance :j_pack5_p2_reg, DffNs200, SIZE: 3
  port :next_j_pack5_p2 => [:j_pack5_p2_reg, :din]
  port :clk => [:j_pack5_p2_reg, :clk]
  port [:j_pack5_p2_reg, :q] => :j_pack5_p2

  instance :j_pack5_p3_reg, DffNs200, SIZE: 3
  port :next_j_pack5_p3 => [:j_pack5_p3_reg, :din]
  port :clk => [:j_pack5_p3_reg, :clk]
  port [:j_pack5_p3_reg, :q] => :j_pack5_p3

  instance :j_pack5_p4_reg, DffNs200, SIZE: 3
  port :next_j_pack5_p4 => [:j_pack5_p4_reg, :din]
  port :clk => [:j_pack5_p4_reg, :clk]
  port [:j_pack5_p4_reg, :q] => :j_pack5_p4

  instance :j_pack5_p5_reg, DffNs200, SIZE: 3
  port :next_j_pack5_p5 => [:j_pack5_p5_reg, :din]
  port :clk => [:j_pack5_p5_reg, :clk]
  port [:j_pack5_p5_reg, :q] => :j_pack5_p5

  instance :j_req0_out_l_reg, DffNs, SIZE: 1
  port :next_j_req0_out_l => [:j_req0_out_l_reg, :din]
  port :clk => [:j_req0_out_l_reg, :clk]
  port [:j_req0_out_l_reg, :q] => :j_req0_out_l

  instance :j_req0_out_l_p1_reg, DffNs, SIZE: 1
  port :next_j_req0_out_l_p1 => [:j_req0_out_l_p1_reg, :din]
  port :clk => [:j_req0_out_l_p1_reg, :clk]
  port [:j_req0_out_l_p1_reg, :q] => :j_req0_out_l_p1

  instance :j_req0_out_l_p2_reg, DffNs, SIZE: 1
  port :next_j_req0_out_l_p2 => [:j_req0_out_l_p2_reg, :din]
  port :clk => [:j_req0_out_l_p2_reg, :clk]
  port [:j_req0_out_l_p2_reg, :q] => :j_req0_out_l_p2

  instance :j_req0_out_l_p3_reg, DffNs, SIZE: 1
  port :next_j_req0_out_l_p3 => [:j_req0_out_l_p3_reg, :din]
  port :clk => [:j_req0_out_l_p3_reg, :clk]
  port [:j_req0_out_l_p3_reg, :q] => :j_req0_out_l_p3

  instance :j_req0_out_l_p4_reg, DffNs, SIZE: 1
  port :next_j_req0_out_l_p4 => [:j_req0_out_l_p4_reg, :din]
  port :clk => [:j_req0_out_l_p4_reg, :clk]
  port [:j_req0_out_l_p4_reg, :q] => :j_req0_out_l_p4

  instance :j_pack0_reg, DffNs200, SIZE: 3
  port :next_j_pack0 => [:j_pack0_reg, :din]
  port :clk => [:j_pack0_reg, :clk]
  port [:j_pack0_reg, :q] => :j_pack0

  instance :j_pack0_p1_reg, DffNs200, SIZE: 3
  port :next_j_pack0_p1 => [:j_pack0_p1_reg, :din]
  port :clk => [:j_pack0_p1_reg, :clk]
  port [:j_pack0_p1_reg, :q] => :j_pack0_p1

  instance :j_pack0_p2_reg, DffNs200, SIZE: 3
  port :next_j_pack0_p2 => [:j_pack0_p2_reg, :din]
  port :clk => [:j_pack0_p2_reg, :clk]
  port [:j_pack0_p2_reg, :q] => :j_pack0_p2

  instance :j_pack0_p3_reg, DffNs200, SIZE: 3
  port :next_j_pack0_p3 => [:j_pack0_p3_reg, :din]
  port :clk => [:j_pack0_p3_reg, :clk]
  port [:j_pack0_p3_reg, :q] => :j_pack0_p3

  instance :j_pack0_p4_reg, DffNs200, SIZE: 3
  port :next_j_pack0_p4 => [:j_pack0_p4_reg, :din]
  port :clk => [:j_pack0_p4_reg, :clk]
  port [:j_pack0_p4_reg, :q] => :j_pack0_p4

  instance :j_pack0_p5_reg, DffNs200, SIZE: 3
  port :next_j_pack0_p5 => [:j_pack0_p5_reg, :din]
  port :clk => [:j_pack0_p5_reg, :clk]
  port [:j_pack0_p5_reg, :q] => :j_pack0_p5

  instance :j_pack1_reg, DffNs200, SIZE: 3
  port :next_j_pack1 => [:j_pack1_reg, :din]
  port :clk => [:j_pack1_reg, :clk]
  port [:j_pack1_reg, :q] => :j_pack1

  instance :j_pack1_p1_reg, DffNs200, SIZE: 3
  port :next_j_pack1_p1 => [:j_pack1_p1_reg, :din]
  port :clk => [:j_pack1_p1_reg, :clk]
  port [:j_pack1_p1_reg, :q] => :j_pack1_p1

  instance :j_pack1_p2_reg, DffNs200, SIZE: 3
  port :next_j_pack1_p2 => [:j_pack1_p2_reg, :din]
  port :clk => [:j_pack1_p2_reg, :clk]
  port [:j_pack1_p2_reg, :q] => :j_pack1_p2

  instance :j_pack1_p3_reg, DffNs200, SIZE: 3
  port :next_j_pack1_p3 => [:j_pack1_p3_reg, :din]
  port :clk => [:j_pack1_p3_reg, :clk]
  port [:j_pack1_p3_reg, :q] => :j_pack1_p3

  instance :j_pack1_p4_reg, DffNs200, SIZE: 3
  port :next_j_pack1_p4 => [:j_pack1_p4_reg, :din]
  port :clk => [:j_pack1_p4_reg, :clk]
  port [:j_pack1_p4_reg, :q] => :j_pack1_p4

  instance :j_pack1_p5_reg, DffNs200, SIZE: 3
  port :next_j_pack1_p5 => [:j_pack1_p5_reg, :din]
  port :clk => [:j_pack1_p5_reg, :clk]
  port [:j_pack1_p5_reg, :q] => :j_pack1_p5

  instance :j_par_internal_p1_reg, DffNs, SIZE: 1
  port :next_j_par_internal_p1 => [:j_par_internal_p1_reg, :din]
  port :clk => [:j_par_internal_p1_reg, :clk]
  port [:j_par_internal_p1_reg, :q] => :j_par_internal_p1

  instance :j_par_internal_p2_reg, DffNs, SIZE: 1
  port :next_j_par_internal_p2 => [:j_par_internal_p2_reg, :din]
  port :clk => [:j_par_internal_p2_reg, :clk]
  port [:j_par_internal_p2_reg, :q] => :j_par_internal_p2

  behavior do
    next_j_par_p2 <= j_par_p1
    next_j_req4_in_l_p2 <= j_req4_in_l_p1
    next_j_req4_in_l_p3 <= j_req4_in_l_p2
    next_j_req4_in_l_p4 <= j_req4_in_l_p3
    next_j_req5_in_l_p2 <= j_req5_in_l_p1
    next_j_req5_in_l_p3 <= j_req5_in_l_p2
    next_j_req5_in_l_p4 <= j_req5_in_l_p3
    next_j_pack4_p2 <= j_pack4_p1
    next_j_pack4_p3 <= j_pack4_p2
    next_j_pack4_p4 <= j_pack4_p3
    next_j_pack4_p5 <= j_pack4_p4
    next_j_pack5_p2 <= j_pack5_p1
    next_j_pack5_p3 <= j_pack5_p2
    next_j_pack5_p4 <= j_pack5_p3
    next_j_pack5_p5 <= j_pack5_p4
    next_j_req0_out_l <= j_req0_out_l_m1
    next_j_req0_out_l_p1 <= j_req0_out_l
    next_j_req0_out_l_p2 <= j_req0_out_l_p1
    next_j_req0_out_l_p3 <= j_req0_out_l_p2
    next_j_req0_out_l_p4 <= j_req0_out_l_p3
    next_j_pack0 <= j_pack0_m1
    next_j_pack0_p1 <= j_pack0
    next_j_pack0_p2 <= j_pack0_p1
    next_j_pack0_p3 <= j_pack0_p2
    next_j_pack0_p4 <= j_pack0_p3
    next_j_pack0_p5 <= j_pack0_p4
    next_j_pack1 <= j_pack1_m1
    next_j_pack1_p1 <= j_pack1
    next_j_pack1_p2 <= j_pack1_p1
    next_j_pack1_p3 <= j_pack1_p2
    next_j_pack1_p4 <= j_pack1_p3
    next_j_pack1_p5 <= j_pack1_p4
    j_req1_in_l_p2 <= lit(1, width: 1)
    j_req1_in_l_p4 <= lit(1, width: 1)
    j_req2_in_l_p2 <= lit(1, width: 1)
    j_req2_in_l_p4 <= lit(1, width: 1)
    j_req3_in_l_p2 <= lit(1, width: 1)
    j_req3_in_l_p4 <= lit(1, width: 1)
    j_req6_in_l_p2 <= lit(1, width: 1)
    j_req6_in_l_p4 <= lit(1, width: 1)
    j_pack2_p3 <= lit(7, width: 3)
    j_pack3_p3 <= lit(7, width: 3)
    j_pack6_p3 <= lit(7, width: 3)
    _j_par_internal_1 = cat(
      j_req0_out_l_p2, j_req1_in_l_p2, j_req2_in_l_p2, j_req3_in_l_p2, j_req4_in_l_p2, j_req5_in_l_p2,
      j_req6_in_l_p2, j_pack0_p3, j_pack1_p3, j_pack2_p3, j_pack3_p3, j_pack4_p3, j_pack5_p3,
      j_pack6_p3
    )
    j_par_internal <= (~reduce_xor(_j_par_internal_1))
    next_j_par_internal_p1 <= j_par_internal
    next_j_par_internal_p2 <= j_par_internal_p1
    mout_csr_err_cpar <= ((j_par_p2 != j_par_internal_p2) & rst_l)
    mout_csr_jbi_log_par_jpar <= j_par_p2
    mout_csr_jbi_log_par_jpack0 <= j_pack0_p5
    mout_csr_jbi_log_par_jpack1 <= j_pack1_p5
    mout_csr_jbi_log_par_jpack4 <= j_pack4_p5
    mout_csr_jbi_log_par_jpack5 <= j_pack5_p5
    mout_csr_jbi_log_par_jreq <= cat(
      j_req6_in_l_p4, j_req5_in_l_p4, j_req4_in_l_p4, j_req3_in_l_p4, j_req2_in_l_p4, j_req1_in_l_p4,
      j_req0_out_l_p4
    )
    mout_port_4_present <= (j_pack4_p2 == lit(0, width: 3))
    mout_port_5_present <= (j_pack5_p2 == lit(0, width: 3))
  end
end

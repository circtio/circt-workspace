# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_min_wrtrk_ptag_sum.v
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

# design/sys/iop/jbi/jbi_min/rtl/jbi_min_wrtrk_ptag_sum.v:37 (fixed configuration)
class JbiMinWrtrkPtagSum < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_min_wrtrk_ptag_sum"
  end

  output :pre_tag_incr, width: 6
  input :io_jbi_j_ad_ff, width: 64

  wire :or_s0_b0_0
  wire :or_s0_b0_1
  wire :or_s0_b0_2
  wire :or_s0_b0_3
  wire :or_s0_b0_4
  wire :or_s0_b0_5
  wire :or_s0_b1_0
  wire :or_s0_b1_1
  wire :or_s0_b1_2
  wire :or_s0_b1_3
  wire :or_s0_b1_4
  wire :or_s0_b1_5
  wire :or_s0_b2_0
  wire :or_s0_b2_1
  wire :or_s0_b2_2
  wire :or_s0_b2_3
  wire :or_s0_b2_4
  wire :or_s0_b2_5
  wire :or_s0_b3_0
  wire :or_s0_b3_1
  wire :or_s0_b3_2
  wire :or_s0_b3_3
  wire :or_s0_b3_4
  wire :or_s0_b3_5
  wire :or_s0_b4_0
  wire :or_s0_b4_1
  wire :or_s0_b4_2
  wire :or_s0_b4_3
  wire :or_s0_b4_4
  wire :or_s0_b4_5
  wire :or_s0_b5_0
  wire :or_s0_b5_1
  wire :or_s0_b5_2
  wire :or_s0_b5_3
  wire :or_s0_b5_4
  wire :or_s0_b5_5
  wire :or_s0_b6_0
  wire :or_s0_b6_1
  wire :or_s0_b6_2
  wire :or_s0_b6_3
  wire :or_s0_b6_4
  wire :or_s0_b6_5
  wire :or_s0_b7_0
  wire :or_s0_b7_1
  wire :or_s0_b7_2
  wire :or_s0_b7_3
  wire :or_s0_b7_4
  wire :or_s0_b7_5
  wire :s1_b0_ci
  wire :s1_b1_ci
  wire :s1_b2_ci
  wire :s1_b3_ci
  wire :s1_b4_ci
  wire :s1_b5_ci
  wire :s1_b6_ci
  wire :s1_b7_ci
  wire :s0_b0_0
  wire :s0_b0_1
  wire :s0_b1_0
  wire :s0_b1_1
  wire :s0_b2_0
  wire :s0_b2_1
  wire :s0_b3_0
  wire :s0_b3_1
  wire :s0_b4_0
  wire :s0_b4_1
  wire :s0_b5_0
  wire :s0_b5_1
  wire :s0_b6_0
  wire :s0_b6_1
  wire :s0_b7_0
  wire :s0_b7_1
  wire :s0_b0_0_co
  wire :s0_b0_1_co
  wire :s0_b1_0_co
  wire :s0_b1_1_co
  wire :s0_b2_0_co
  wire :s0_b2_1_co
  wire :s0_b3_0_co
  wire :s0_b3_1_co
  wire :s0_b4_0_co
  wire :s0_b4_1_co
  wire :s0_b5_0_co
  wire :s0_b5_1_co
  wire :s0_b6_0_co
  wire :s0_b6_1_co
  wire :s0_b7_0_co
  wire :s0_b7_1_co
  wire :s1_b0, width: 2
  wire :s1_b1, width: 2
  wire :s1_b2, width: 2
  wire :s1_b3, width: 2
  wire :s1_b4, width: 2
  wire :s1_b5, width: 2
  wire :s1_b6, width: 2
  wire :s1_b7, width: 2
  wire :s1_b0_co
  wire :s1_b1_co
  wire :s1_b2_co
  wire :s1_b3_co
  wire :s1_b4_co
  wire :s1_b5_co
  wire :s1_b6_co
  wire :s1_b7_co
  wire :s2_b0, width: 3
  wire :s2_b1, width: 3
  wire :s2_b2, width: 3
  wire :s2_b3, width: 3
  wire :s2_b0_co
  wire :s2_b1_co
  wire :s2_b2_co
  wire :s2_b3_co
  wire :s3_b0, width: 4
  wire :s3_b1, width: 4
  wire :s3_b0_co
  wire :s3_b1_co
  wire :s4, width: 5
  wire :s4_co
  wire :u_add_pre_tag_incr_s1_b0_oper1, width: 2
  wire :u_add_pre_tag_incr_s1_b0_oper2, width: 2
  wire :u_add_pre_tag_incr_s1_b1_oper1, width: 2
  wire :u_add_pre_tag_incr_s1_b1_oper2, width: 2
  wire :u_add_pre_tag_incr_s1_b2_oper1, width: 2
  wire :u_add_pre_tag_incr_s1_b2_oper2, width: 2
  wire :u_add_pre_tag_incr_s1_b3_oper1, width: 2
  wire :u_add_pre_tag_incr_s1_b3_oper2, width: 2
  wire :u_add_pre_tag_incr_s1_b4_oper1, width: 2
  wire :u_add_pre_tag_incr_s1_b4_oper2, width: 2
  wire :u_add_pre_tag_incr_s1_b5_oper1, width: 2
  wire :u_add_pre_tag_incr_s1_b5_oper2, width: 2
  wire :u_add_pre_tag_incr_s1_b6_oper1, width: 2
  wire :u_add_pre_tag_incr_s1_b6_oper2, width: 2
  wire :u_add_pre_tag_incr_s1_b7_oper1, width: 2
  wire :u_add_pre_tag_incr_s1_b7_oper2, width: 2
  wire :u_add_pre_tag_incr_s2_b0_oper1, width: 3
  wire :u_add_pre_tag_incr_s2_b0_oper2, width: 3
  wire :u_add_pre_tag_incr_s2_b0_cin
  wire :u_add_pre_tag_incr_s2_b1_oper1, width: 3
  wire :u_add_pre_tag_incr_s2_b1_oper2, width: 3
  wire :u_add_pre_tag_incr_s2_b1_cin
  wire :u_add_pre_tag_incr_s2_b2_oper1, width: 3
  wire :u_add_pre_tag_incr_s2_b2_oper2, width: 3
  wire :u_add_pre_tag_incr_s2_b2_cin
  wire :u_add_pre_tag_incr_s2_b3_oper1, width: 3
  wire :u_add_pre_tag_incr_s2_b3_oper2, width: 3
  wire :u_add_pre_tag_incr_s2_b3_cin
  wire :u_add_pre_tag_incr_s3_b0_oper1, width: 4
  wire :u_add_pre_tag_incr_s3_b0_oper2, width: 4
  wire :u_add_pre_tag_incr_s3_b0_cin
  wire :u_add_pre_tag_incr_s3_b1_oper1, width: 4
  wire :u_add_pre_tag_incr_s3_b1_oper2, width: 4
  wire :u_add_pre_tag_incr_s3_b1_cin
  wire :u_add_pre_tag_incr_s4_oper1, width: 5
  wire :u_add_pre_tag_incr_s4_oper2, width: 5
  wire :u_add_pre_tag_incr_s4_cin

  instance :u_add_pre_tag_incr_s0_b0_0, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b0_0, :cout] => :s0_b0_0_co
  port [:u_add_pre_tag_incr_s0_b0_0, :sum] => :s0_b0_0
  port :or_s0_b0_0 => [:u_add_pre_tag_incr_s0_b0_0, :oper1]
  port :or_s0_b0_1 => [:u_add_pre_tag_incr_s0_b0_0, :oper2]
  port :or_s0_b0_2 => [:u_add_pre_tag_incr_s0_b0_0, :cin]

  instance :u_add_pre_tag_incr_s0_b0_1, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b0_1, :cout] => :s0_b0_1_co
  port [:u_add_pre_tag_incr_s0_b0_1, :sum] => :s0_b0_1
  port :or_s0_b0_3 => [:u_add_pre_tag_incr_s0_b0_1, :oper1]
  port :or_s0_b0_4 => [:u_add_pre_tag_incr_s0_b0_1, :oper2]
  port :or_s0_b0_5 => [:u_add_pre_tag_incr_s0_b0_1, :cin]

  instance :u_add_pre_tag_incr_s0_b1_0, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b1_0, :cout] => :s0_b1_0_co
  port [:u_add_pre_tag_incr_s0_b1_0, :sum] => :s0_b1_0
  port :or_s0_b1_0 => [:u_add_pre_tag_incr_s0_b1_0, :oper1]
  port :or_s0_b1_1 => [:u_add_pre_tag_incr_s0_b1_0, :oper2]
  port :or_s0_b1_2 => [:u_add_pre_tag_incr_s0_b1_0, :cin]

  instance :u_add_pre_tag_incr_s0_b1_1, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b1_1, :cout] => :s0_b1_1_co
  port [:u_add_pre_tag_incr_s0_b1_1, :sum] => :s0_b1_1
  port :or_s0_b1_3 => [:u_add_pre_tag_incr_s0_b1_1, :oper1]
  port :or_s0_b1_4 => [:u_add_pre_tag_incr_s0_b1_1, :oper2]
  port :or_s0_b1_5 => [:u_add_pre_tag_incr_s0_b1_1, :cin]

  instance :u_add_pre_tag_incr_s0_b2_0, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b2_0, :cout] => :s0_b2_0_co
  port [:u_add_pre_tag_incr_s0_b2_0, :sum] => :s0_b2_0
  port :or_s0_b2_0 => [:u_add_pre_tag_incr_s0_b2_0, :oper1]
  port :or_s0_b2_1 => [:u_add_pre_tag_incr_s0_b2_0, :oper2]
  port :or_s0_b2_2 => [:u_add_pre_tag_incr_s0_b2_0, :cin]

  instance :u_add_pre_tag_incr_s0_b2_1, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b2_1, :cout] => :s0_b2_1_co
  port [:u_add_pre_tag_incr_s0_b2_1, :sum] => :s0_b2_1
  port :or_s0_b2_3 => [:u_add_pre_tag_incr_s0_b2_1, :oper1]
  port :or_s0_b2_4 => [:u_add_pre_tag_incr_s0_b2_1, :oper2]
  port :or_s0_b2_5 => [:u_add_pre_tag_incr_s0_b2_1, :cin]

  instance :u_add_pre_tag_incr_s0_b3_0, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b3_0, :cout] => :s0_b3_0_co
  port [:u_add_pre_tag_incr_s0_b3_0, :sum] => :s0_b3_0
  port :or_s0_b3_0 => [:u_add_pre_tag_incr_s0_b3_0, :oper1]
  port :or_s0_b3_1 => [:u_add_pre_tag_incr_s0_b3_0, :oper2]
  port :or_s0_b3_2 => [:u_add_pre_tag_incr_s0_b3_0, :cin]

  instance :u_add_pre_tag_incr_s0_b3_1, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b3_1, :cout] => :s0_b3_1_co
  port [:u_add_pre_tag_incr_s0_b3_1, :sum] => :s0_b3_1
  port :or_s0_b3_3 => [:u_add_pre_tag_incr_s0_b3_1, :oper1]
  port :or_s0_b3_4 => [:u_add_pre_tag_incr_s0_b3_1, :oper2]
  port :or_s0_b3_5 => [:u_add_pre_tag_incr_s0_b3_1, :cin]

  instance :u_add_pre_tag_incr_s0_b4_0, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b4_0, :cout] => :s0_b4_0_co
  port [:u_add_pre_tag_incr_s0_b4_0, :sum] => :s0_b4_0
  port :or_s0_b4_0 => [:u_add_pre_tag_incr_s0_b4_0, :oper1]
  port :or_s0_b4_1 => [:u_add_pre_tag_incr_s0_b4_0, :oper2]
  port :or_s0_b4_2 => [:u_add_pre_tag_incr_s0_b4_0, :cin]

  instance :u_add_pre_tag_incr_s0_b4_1, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b4_1, :cout] => :s0_b4_1_co
  port [:u_add_pre_tag_incr_s0_b4_1, :sum] => :s0_b4_1
  port :or_s0_b4_3 => [:u_add_pre_tag_incr_s0_b4_1, :oper1]
  port :or_s0_b4_4 => [:u_add_pre_tag_incr_s0_b4_1, :oper2]
  port :or_s0_b4_5 => [:u_add_pre_tag_incr_s0_b4_1, :cin]

  instance :u_add_pre_tag_incr_s0_b5_0, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b5_0, :cout] => :s0_b5_0_co
  port [:u_add_pre_tag_incr_s0_b5_0, :sum] => :s0_b5_0
  port :or_s0_b5_0 => [:u_add_pre_tag_incr_s0_b5_0, :oper1]
  port :or_s0_b5_1 => [:u_add_pre_tag_incr_s0_b5_0, :oper2]
  port :or_s0_b5_2 => [:u_add_pre_tag_incr_s0_b5_0, :cin]

  instance :u_add_pre_tag_incr_s0_b5_1, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b5_1, :cout] => :s0_b5_1_co
  port [:u_add_pre_tag_incr_s0_b5_1, :sum] => :s0_b5_1
  port :or_s0_b5_3 => [:u_add_pre_tag_incr_s0_b5_1, :oper1]
  port :or_s0_b5_4 => [:u_add_pre_tag_incr_s0_b5_1, :oper2]
  port :or_s0_b5_5 => [:u_add_pre_tag_incr_s0_b5_1, :cin]

  instance :u_add_pre_tag_incr_s0_b6_0, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b6_0, :cout] => :s0_b6_0_co
  port [:u_add_pre_tag_incr_s0_b6_0, :sum] => :s0_b6_0
  port :or_s0_b6_0 => [:u_add_pre_tag_incr_s0_b6_0, :oper1]
  port :or_s0_b6_1 => [:u_add_pre_tag_incr_s0_b6_0, :oper2]
  port :or_s0_b6_2 => [:u_add_pre_tag_incr_s0_b6_0, :cin]

  instance :u_add_pre_tag_incr_s0_b6_1, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b6_1, :cout] => :s0_b6_1_co
  port [:u_add_pre_tag_incr_s0_b6_1, :sum] => :s0_b6_1
  port :or_s0_b6_3 => [:u_add_pre_tag_incr_s0_b6_1, :oper1]
  port :or_s0_b6_4 => [:u_add_pre_tag_incr_s0_b6_1, :oper2]
  port :or_s0_b6_5 => [:u_add_pre_tag_incr_s0_b6_1, :cin]

  instance :u_add_pre_tag_incr_s0_b7_0, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b7_0, :cout] => :s0_b7_0_co
  port [:u_add_pre_tag_incr_s0_b7_0, :sum] => :s0_b7_0
  port :or_s0_b7_0 => [:u_add_pre_tag_incr_s0_b7_0, :oper1]
  port :or_s0_b7_1 => [:u_add_pre_tag_incr_s0_b7_0, :oper2]
  port :or_s0_b7_2 => [:u_add_pre_tag_incr_s0_b7_0, :cin]

  instance :u_add_pre_tag_incr_s0_b7_1, JbiAdder1b
  port [:u_add_pre_tag_incr_s0_b7_1, :cout] => :s0_b7_1_co
  port [:u_add_pre_tag_incr_s0_b7_1, :sum] => :s0_b7_1
  port :or_s0_b7_3 => [:u_add_pre_tag_incr_s0_b7_1, :oper1]
  port :or_s0_b7_4 => [:u_add_pre_tag_incr_s0_b7_1, :oper2]
  port :or_s0_b7_5 => [:u_add_pre_tag_incr_s0_b7_1, :cin]

  instance :u_add_pre_tag_incr_s1_b0, JbiAdder2b
  port [:u_add_pre_tag_incr_s1_b0, :sum] => :s1_b0
  port [:u_add_pre_tag_incr_s1_b0, :cout] => :s1_b0_co
  port :u_add_pre_tag_incr_s1_b0_oper1 => [:u_add_pre_tag_incr_s1_b0, :oper1]
  port :u_add_pre_tag_incr_s1_b0_oper2 => [:u_add_pre_tag_incr_s1_b0, :oper2]
  port :s1_b0_ci => [:u_add_pre_tag_incr_s1_b0, :cin]

  instance :u_add_pre_tag_incr_s1_b1, JbiAdder2b
  port [:u_add_pre_tag_incr_s1_b1, :sum] => :s1_b1
  port [:u_add_pre_tag_incr_s1_b1, :cout] => :s1_b1_co
  port :u_add_pre_tag_incr_s1_b1_oper1 => [:u_add_pre_tag_incr_s1_b1, :oper1]
  port :u_add_pre_tag_incr_s1_b1_oper2 => [:u_add_pre_tag_incr_s1_b1, :oper2]
  port :s1_b1_ci => [:u_add_pre_tag_incr_s1_b1, :cin]

  instance :u_add_pre_tag_incr_s1_b2, JbiAdder2b
  port [:u_add_pre_tag_incr_s1_b2, :sum] => :s1_b2
  port [:u_add_pre_tag_incr_s1_b2, :cout] => :s1_b2_co
  port :u_add_pre_tag_incr_s1_b2_oper1 => [:u_add_pre_tag_incr_s1_b2, :oper1]
  port :u_add_pre_tag_incr_s1_b2_oper2 => [:u_add_pre_tag_incr_s1_b2, :oper2]
  port :s1_b2_ci => [:u_add_pre_tag_incr_s1_b2, :cin]

  instance :u_add_pre_tag_incr_s1_b3, JbiAdder2b
  port [:u_add_pre_tag_incr_s1_b3, :sum] => :s1_b3
  port [:u_add_pre_tag_incr_s1_b3, :cout] => :s1_b3_co
  port :u_add_pre_tag_incr_s1_b3_oper1 => [:u_add_pre_tag_incr_s1_b3, :oper1]
  port :u_add_pre_tag_incr_s1_b3_oper2 => [:u_add_pre_tag_incr_s1_b3, :oper2]
  port :s1_b3_ci => [:u_add_pre_tag_incr_s1_b3, :cin]

  instance :u_add_pre_tag_incr_s1_b4, JbiAdder2b
  port [:u_add_pre_tag_incr_s1_b4, :sum] => :s1_b4
  port [:u_add_pre_tag_incr_s1_b4, :cout] => :s1_b4_co
  port :u_add_pre_tag_incr_s1_b4_oper1 => [:u_add_pre_tag_incr_s1_b4, :oper1]
  port :u_add_pre_tag_incr_s1_b4_oper2 => [:u_add_pre_tag_incr_s1_b4, :oper2]
  port :s1_b4_ci => [:u_add_pre_tag_incr_s1_b4, :cin]

  instance :u_add_pre_tag_incr_s1_b5, JbiAdder2b
  port [:u_add_pre_tag_incr_s1_b5, :sum] => :s1_b5
  port [:u_add_pre_tag_incr_s1_b5, :cout] => :s1_b5_co
  port :u_add_pre_tag_incr_s1_b5_oper1 => [:u_add_pre_tag_incr_s1_b5, :oper1]
  port :u_add_pre_tag_incr_s1_b5_oper2 => [:u_add_pre_tag_incr_s1_b5, :oper2]
  port :s1_b5_ci => [:u_add_pre_tag_incr_s1_b5, :cin]

  instance :u_add_pre_tag_incr_s1_b6, JbiAdder2b
  port [:u_add_pre_tag_incr_s1_b6, :sum] => :s1_b6
  port [:u_add_pre_tag_incr_s1_b6, :cout] => :s1_b6_co
  port :u_add_pre_tag_incr_s1_b6_oper1 => [:u_add_pre_tag_incr_s1_b6, :oper1]
  port :u_add_pre_tag_incr_s1_b6_oper2 => [:u_add_pre_tag_incr_s1_b6, :oper2]
  port :s1_b6_ci => [:u_add_pre_tag_incr_s1_b6, :cin]

  instance :u_add_pre_tag_incr_s1_b7, JbiAdder2b
  port [:u_add_pre_tag_incr_s1_b7, :sum] => :s1_b7
  port [:u_add_pre_tag_incr_s1_b7, :cout] => :s1_b7_co
  port :u_add_pre_tag_incr_s1_b7_oper1 => [:u_add_pre_tag_incr_s1_b7, :oper1]
  port :u_add_pre_tag_incr_s1_b7_oper2 => [:u_add_pre_tag_incr_s1_b7, :oper2]
  port :s1_b7_ci => [:u_add_pre_tag_incr_s1_b7, :cin]

  instance :u_add_pre_tag_incr_s2_b0, JbiAdder3b
  port [:u_add_pre_tag_incr_s2_b0, :sum] => :s2_b0
  port [:u_add_pre_tag_incr_s2_b0, :cout] => :s2_b0_co
  port :u_add_pre_tag_incr_s2_b0_oper1 => [:u_add_pre_tag_incr_s2_b0, :oper1]
  port :u_add_pre_tag_incr_s2_b0_oper2 => [:u_add_pre_tag_incr_s2_b0, :oper2]
  port :u_add_pre_tag_incr_s2_b0_cin => [:u_add_pre_tag_incr_s2_b0, :cin]

  instance :u_add_pre_tag_incr_s2_b1, JbiAdder3b
  port [:u_add_pre_tag_incr_s2_b1, :sum] => :s2_b1
  port [:u_add_pre_tag_incr_s2_b1, :cout] => :s2_b1_co
  port :u_add_pre_tag_incr_s2_b1_oper1 => [:u_add_pre_tag_incr_s2_b1, :oper1]
  port :u_add_pre_tag_incr_s2_b1_oper2 => [:u_add_pre_tag_incr_s2_b1, :oper2]
  port :u_add_pre_tag_incr_s2_b1_cin => [:u_add_pre_tag_incr_s2_b1, :cin]

  instance :u_add_pre_tag_incr_s2_b2, JbiAdder3b
  port [:u_add_pre_tag_incr_s2_b2, :sum] => :s2_b2
  port [:u_add_pre_tag_incr_s2_b2, :cout] => :s2_b2_co
  port :u_add_pre_tag_incr_s2_b2_oper1 => [:u_add_pre_tag_incr_s2_b2, :oper1]
  port :u_add_pre_tag_incr_s2_b2_oper2 => [:u_add_pre_tag_incr_s2_b2, :oper2]
  port :u_add_pre_tag_incr_s2_b2_cin => [:u_add_pre_tag_incr_s2_b2, :cin]

  instance :u_add_pre_tag_incr_s2_b3, JbiAdder3b
  port [:u_add_pre_tag_incr_s2_b3, :sum] => :s2_b3
  port [:u_add_pre_tag_incr_s2_b3, :cout] => :s2_b3_co
  port :u_add_pre_tag_incr_s2_b3_oper1 => [:u_add_pre_tag_incr_s2_b3, :oper1]
  port :u_add_pre_tag_incr_s2_b3_oper2 => [:u_add_pre_tag_incr_s2_b3, :oper2]
  port :u_add_pre_tag_incr_s2_b3_cin => [:u_add_pre_tag_incr_s2_b3, :cin]

  instance :u_add_pre_tag_incr_s3_b0, JbiAdder4b
  port [:u_add_pre_tag_incr_s3_b0, :sum] => :s3_b0
  port [:u_add_pre_tag_incr_s3_b0, :cout] => :s3_b0_co
  port :u_add_pre_tag_incr_s3_b0_oper1 => [:u_add_pre_tag_incr_s3_b0, :oper1]
  port :u_add_pre_tag_incr_s3_b0_oper2 => [:u_add_pre_tag_incr_s3_b0, :oper2]
  port :u_add_pre_tag_incr_s3_b0_cin => [:u_add_pre_tag_incr_s3_b0, :cin]

  instance :u_add_pre_tag_incr_s3_b1, JbiAdder4b
  port [:u_add_pre_tag_incr_s3_b1, :sum] => :s3_b1
  port [:u_add_pre_tag_incr_s3_b1, :cout] => :s3_b1_co
  port :u_add_pre_tag_incr_s3_b1_oper1 => [:u_add_pre_tag_incr_s3_b1, :oper1]
  port :u_add_pre_tag_incr_s3_b1_oper2 => [:u_add_pre_tag_incr_s3_b1, :oper2]
  port :u_add_pre_tag_incr_s3_b1_cin => [:u_add_pre_tag_incr_s3_b1, :cin]

  instance :u_add_pre_tag_incr_s4, JbiAdder5b
  port [:u_add_pre_tag_incr_s4, :sum] => :s4
  port [:u_add_pre_tag_incr_s4, :cout] => :s4_co
  port :u_add_pre_tag_incr_s4_oper1 => [:u_add_pre_tag_incr_s4, :oper1]
  port :u_add_pre_tag_incr_s4_oper2 => [:u_add_pre_tag_incr_s4, :oper2]
  port :u_add_pre_tag_incr_s4_cin => [:u_add_pre_tag_incr_s4, :cin]

  behavior do
    or_s0_b0_0 <= ((~io_jbi_j_ad_ff[1]) & io_jbi_j_ad_ff[0])
    or_s0_b0_1 <= ((~io_jbi_j_ad_ff[2]) & io_jbi_j_ad_ff[1])
    or_s0_b0_2 <= ((~io_jbi_j_ad_ff[3]) & io_jbi_j_ad_ff[2])
    or_s0_b0_3 <= ((~io_jbi_j_ad_ff[4]) & io_jbi_j_ad_ff[3])
    or_s0_b0_4 <= ((~io_jbi_j_ad_ff[5]) & io_jbi_j_ad_ff[4])
    or_s0_b0_5 <= ((~io_jbi_j_ad_ff[6]) & io_jbi_j_ad_ff[5])
    s1_b0_ci <= (io_jbi_j_ad_ff[7] | ((~io_jbi_j_ad_ff[7]) & io_jbi_j_ad_ff[6]))
    or_s0_b1_0 <= ((~io_jbi_j_ad_ff[9]) & io_jbi_j_ad_ff[8])
    or_s0_b1_1 <= ((~io_jbi_j_ad_ff[10]) & io_jbi_j_ad_ff[9])
    or_s0_b1_2 <= ((~io_jbi_j_ad_ff[11]) & io_jbi_j_ad_ff[10])
    or_s0_b1_3 <= ((~io_jbi_j_ad_ff[12]) & io_jbi_j_ad_ff[11])
    or_s0_b1_4 <= ((~io_jbi_j_ad_ff[13]) & io_jbi_j_ad_ff[12])
    or_s0_b1_5 <= ((~io_jbi_j_ad_ff[14]) & io_jbi_j_ad_ff[13])
    s1_b1_ci <= (io_jbi_j_ad_ff[15] | ((~io_jbi_j_ad_ff[15]) & io_jbi_j_ad_ff[14]))
    or_s0_b2_0 <= ((~io_jbi_j_ad_ff[17]) & io_jbi_j_ad_ff[16])
    or_s0_b2_1 <= ((~io_jbi_j_ad_ff[18]) & io_jbi_j_ad_ff[17])
    or_s0_b2_2 <= ((~io_jbi_j_ad_ff[19]) & io_jbi_j_ad_ff[18])
    or_s0_b2_3 <= ((~io_jbi_j_ad_ff[20]) & io_jbi_j_ad_ff[19])
    or_s0_b2_4 <= ((~io_jbi_j_ad_ff[21]) & io_jbi_j_ad_ff[20])
    or_s0_b2_5 <= ((~io_jbi_j_ad_ff[22]) & io_jbi_j_ad_ff[21])
    s1_b2_ci <= (io_jbi_j_ad_ff[23] | ((~io_jbi_j_ad_ff[23]) & io_jbi_j_ad_ff[22]))
    or_s0_b3_0 <= ((~io_jbi_j_ad_ff[25]) & io_jbi_j_ad_ff[24])
    or_s0_b3_1 <= ((~io_jbi_j_ad_ff[26]) & io_jbi_j_ad_ff[25])
    or_s0_b3_2 <= ((~io_jbi_j_ad_ff[27]) & io_jbi_j_ad_ff[26])
    or_s0_b3_3 <= ((~io_jbi_j_ad_ff[28]) & io_jbi_j_ad_ff[27])
    or_s0_b3_4 <= ((~io_jbi_j_ad_ff[29]) & io_jbi_j_ad_ff[28])
    or_s0_b3_5 <= ((~io_jbi_j_ad_ff[30]) & io_jbi_j_ad_ff[29])
    s1_b3_ci <= (io_jbi_j_ad_ff[31] | ((~io_jbi_j_ad_ff[31]) & io_jbi_j_ad_ff[30]))
    or_s0_b4_0 <= ((~io_jbi_j_ad_ff[33]) & io_jbi_j_ad_ff[32])
    or_s0_b4_1 <= ((~io_jbi_j_ad_ff[34]) & io_jbi_j_ad_ff[33])
    or_s0_b4_2 <= ((~io_jbi_j_ad_ff[35]) & io_jbi_j_ad_ff[34])
    or_s0_b4_3 <= ((~io_jbi_j_ad_ff[36]) & io_jbi_j_ad_ff[35])
    or_s0_b4_4 <= ((~io_jbi_j_ad_ff[37]) & io_jbi_j_ad_ff[36])
    or_s0_b4_5 <= ((~io_jbi_j_ad_ff[38]) & io_jbi_j_ad_ff[37])
    s1_b4_ci <= (io_jbi_j_ad_ff[39] | ((~io_jbi_j_ad_ff[39]) & io_jbi_j_ad_ff[38]))
    or_s0_b5_0 <= ((~io_jbi_j_ad_ff[41]) & io_jbi_j_ad_ff[40])
    or_s0_b5_1 <= ((~io_jbi_j_ad_ff[42]) & io_jbi_j_ad_ff[41])
    or_s0_b5_2 <= ((~io_jbi_j_ad_ff[43]) & io_jbi_j_ad_ff[42])
    or_s0_b5_3 <= ((~io_jbi_j_ad_ff[44]) & io_jbi_j_ad_ff[43])
    or_s0_b5_4 <= ((~io_jbi_j_ad_ff[45]) & io_jbi_j_ad_ff[44])
    or_s0_b5_5 <= ((~io_jbi_j_ad_ff[46]) & io_jbi_j_ad_ff[45])
    s1_b5_ci <= (io_jbi_j_ad_ff[47] | ((~io_jbi_j_ad_ff[47]) & io_jbi_j_ad_ff[46]))
    or_s0_b6_0 <= ((~io_jbi_j_ad_ff[49]) & io_jbi_j_ad_ff[48])
    or_s0_b6_1 <= ((~io_jbi_j_ad_ff[50]) & io_jbi_j_ad_ff[49])
    or_s0_b6_2 <= ((~io_jbi_j_ad_ff[51]) & io_jbi_j_ad_ff[50])
    or_s0_b6_3 <= ((~io_jbi_j_ad_ff[52]) & io_jbi_j_ad_ff[51])
    or_s0_b6_4 <= ((~io_jbi_j_ad_ff[53]) & io_jbi_j_ad_ff[52])
    or_s0_b6_5 <= ((~io_jbi_j_ad_ff[54]) & io_jbi_j_ad_ff[53])
    s1_b6_ci <= (io_jbi_j_ad_ff[55] | ((~io_jbi_j_ad_ff[55]) & io_jbi_j_ad_ff[54]))
    or_s0_b7_0 <= ((~io_jbi_j_ad_ff[57]) & io_jbi_j_ad_ff[56])
    or_s0_b7_1 <= ((~io_jbi_j_ad_ff[58]) & io_jbi_j_ad_ff[57])
    or_s0_b7_2 <= ((~io_jbi_j_ad_ff[59]) & io_jbi_j_ad_ff[58])
    or_s0_b7_3 <= ((~io_jbi_j_ad_ff[60]) & io_jbi_j_ad_ff[59])
    or_s0_b7_4 <= ((~io_jbi_j_ad_ff[61]) & io_jbi_j_ad_ff[60])
    or_s0_b7_5 <= ((~io_jbi_j_ad_ff[62]) & io_jbi_j_ad_ff[61])
    s1_b7_ci <= (io_jbi_j_ad_ff[63] | ((~io_jbi_j_ad_ff[63]) & io_jbi_j_ad_ff[62]))
    pre_tag_incr <= cat(s4_co, s4)
    u_add_pre_tag_incr_s1_b0_oper1 <= cat(s0_b0_0_co, s0_b0_0)
    u_add_pre_tag_incr_s1_b0_oper2 <= cat(s0_b0_1_co, s0_b0_1)
    u_add_pre_tag_incr_s1_b1_oper1 <= cat(s0_b1_0_co, s0_b1_0)
    u_add_pre_tag_incr_s1_b1_oper2 <= cat(s0_b1_1_co, s0_b1_1)
    u_add_pre_tag_incr_s1_b2_oper1 <= cat(s0_b2_0_co, s0_b2_0)
    u_add_pre_tag_incr_s1_b2_oper2 <= cat(s0_b2_1_co, s0_b2_1)
    u_add_pre_tag_incr_s1_b3_oper1 <= cat(s0_b3_0_co, s0_b3_0)
    u_add_pre_tag_incr_s1_b3_oper2 <= cat(s0_b3_1_co, s0_b3_1)
    u_add_pre_tag_incr_s1_b4_oper1 <= cat(s0_b4_0_co, s0_b4_0)
    u_add_pre_tag_incr_s1_b4_oper2 <= cat(s0_b4_1_co, s0_b4_1)
    u_add_pre_tag_incr_s1_b5_oper1 <= cat(s0_b5_0_co, s0_b5_0)
    u_add_pre_tag_incr_s1_b5_oper2 <= cat(s0_b5_1_co, s0_b5_1)
    u_add_pre_tag_incr_s1_b6_oper1 <= cat(s0_b6_0_co, s0_b6_0)
    u_add_pre_tag_incr_s1_b6_oper2 <= cat(s0_b6_1_co, s0_b6_1)
    u_add_pre_tag_incr_s1_b7_oper1 <= cat(s0_b7_0_co, s0_b7_0)
    u_add_pre_tag_incr_s1_b7_oper2 <= cat(s0_b7_1_co, s0_b7_1)
    u_add_pre_tag_incr_s2_b0_oper1 <= cat(s1_b0_co, s1_b0)
    u_add_pre_tag_incr_s2_b0_oper2 <= cat(s1_b1_co, s1_b1)
    u_add_pre_tag_incr_s2_b0_cin <= lit(0, width: 1)
    u_add_pre_tag_incr_s2_b1_oper1 <= cat(s1_b2_co, s1_b2)
    u_add_pre_tag_incr_s2_b1_oper2 <= cat(s1_b3_co, s1_b3)
    u_add_pre_tag_incr_s2_b1_cin <= lit(0, width: 1)
    u_add_pre_tag_incr_s2_b2_oper1 <= cat(s1_b4_co, s1_b4)
    u_add_pre_tag_incr_s2_b2_oper2 <= cat(s1_b5_co, s1_b5)
    u_add_pre_tag_incr_s2_b2_cin <= lit(0, width: 1)
    u_add_pre_tag_incr_s2_b3_oper1 <= cat(s1_b6_co, s1_b6)
    u_add_pre_tag_incr_s2_b3_oper2 <= cat(s1_b7_co, s1_b7)
    u_add_pre_tag_incr_s2_b3_cin <= lit(0, width: 1)
    u_add_pre_tag_incr_s3_b0_oper1 <= cat(s2_b0_co, s2_b0)
    u_add_pre_tag_incr_s3_b0_oper2 <= cat(s2_b1_co, s2_b1)
    u_add_pre_tag_incr_s3_b0_cin <= lit(0, width: 1)
    u_add_pre_tag_incr_s3_b1_oper1 <= cat(s2_b2_co, s2_b2)
    u_add_pre_tag_incr_s3_b1_oper2 <= cat(s2_b3_co, s2_b3)
    u_add_pre_tag_incr_s3_b1_cin <= lit(0, width: 1)
    u_add_pre_tag_incr_s4_oper1 <= cat(s3_b0_co, s3_b0)
    u_add_pre_tag_incr_s4_oper2 <= cat(s3_b1_co, s3_b1)
    u_add_pre_tag_incr_s4_cin <= lit(0, width: 1)
  end
end

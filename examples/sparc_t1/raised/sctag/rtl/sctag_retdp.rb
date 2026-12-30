# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_retdp.v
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

# design/sys/iop/sctag/rtl/sctag_retdp.v:22 (fixed configuration)
class SctagRetdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_retdp"
  end

  output :retdp_data_c7_buf, width: 128
  output :retdp_ecc_c7_buf, width: 28
  output :so
  input :scdata_sctag_decc_c6, width: 156
  input :rclk
  input :si
  input :se

  wire :retdp_data_c6, width: 128
  wire :retdp_ecc_c6, width: 28
  wire :ff_data_rtn_c7_q, width: 128
  wire :ff_data_rtn_c7_si, width: 128
  wire :ff_ecc_rtn_c7_q, width: 28
  wire :ff_ecc_rtn_c7_si, width: 28
  wire :retdp_ecc_c6_6_0, width: 7
  wire :retdp_ecc_c6_13_7, width: 7
  wire :retdp_ecc_c6_20_14, width: 7
  wire :retdp_ecc_c6_27_21, width: 7
  wire :retdp_data_c6_31_0, width: 32
  wire :retdp_data_c6_63_32, width: 32
  wire :retdp_data_c6_95_64, width: 32
  wire :retdp_data_c6_127_96, width: 32

  instance :ff_data_rtn_c7, DffS150, SIZE: 128
  port :retdp_data_c6 => [:ff_data_rtn_c7, :din]
  port :rclk => [:ff_data_rtn_c7, :clk]
  port [:ff_data_rtn_c7, :q] => :ff_data_rtn_c7_q
  port :se => [:ff_data_rtn_c7, :se]
  port :ff_data_rtn_c7_si => [:ff_data_rtn_c7, :si]

  instance :ff_ecc_rtn_c7, DffS89, SIZE: 28
  port :retdp_ecc_c6 => [:ff_ecc_rtn_c7, :din]
  port :rclk => [:ff_ecc_rtn_c7, :clk]
  port [:ff_ecc_rtn_c7, :q] => :ff_ecc_rtn_c7_q
  port :se => [:ff_ecc_rtn_c7, :se]
  port :ff_ecc_rtn_c7_si => [:ff_ecc_rtn_c7, :si]

  behavior do
    retdp_data_c7_buf <= ff_data_rtn_c7_q
    ff_data_rtn_c7_si <= lit(0, width: 128)
    retdp_ecc_c7_buf <= ff_ecc_rtn_c7_q
    ff_ecc_rtn_c7_si <= lit(0, width: 28)
    retdp_ecc_c6_6_0 <= scdata_sctag_decc_c6[6..0]
    retdp_ecc_c6_13_7 <= scdata_sctag_decc_c6[45..39]
    retdp_ecc_c6_20_14 <= scdata_sctag_decc_c6[84..78]
    retdp_ecc_c6_27_21 <= scdata_sctag_decc_c6[123..117]
    retdp_ecc_c6 <= cat(retdp_ecc_c6_27_21, retdp_ecc_c6_20_14, retdp_ecc_c6_13_7, retdp_ecc_c6_6_0)
    retdp_data_c6_31_0 <= scdata_sctag_decc_c6[38..7]
    retdp_data_c6_63_32 <= scdata_sctag_decc_c6[77..46]
    retdp_data_c6_95_64 <= scdata_sctag_decc_c6[116..85]
    retdp_data_c6_127_96 <= scdata_sctag_decc_c6[155..124]
    retdp_data_c6 <= cat(retdp_data_c6_127_96, retdp_data_c6_95_64, retdp_data_c6_63_32, retdp_data_c6_31_0)
    so <= lit(0, width: 1)
  end
end

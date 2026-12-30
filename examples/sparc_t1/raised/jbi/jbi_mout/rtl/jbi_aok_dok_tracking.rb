# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_aok_dok_tracking.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_aok_dok_tracking.v:36 (fixed configuration)
class JbiAokDokTracking < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_aok_dok_tracking"
  end

  output :ok_send_data_pkt_to_4
  output :ok_send_data_pkt_to_5
  output :ok_send_address_pkt
  output :jbi_log_arb_aok, width: 7
  output :jbi_log_arb_dok, width: 7
  output :mout_csr_err_fatal, width: 2
  output :mout_perf_aok_off
  output :mout_perf_dok_off
  input :j_pack0_m1, width: 3
  input :j_pack1_m1, width: 3
  input :j_pack4_p1, width: 3
  input :j_pack5_p1, width: 3
  input :clk
  input :rst_l

  wire :next_j_pack0, width: 3
  wire :next_j_pack0_p1, width: 3
  wire :next_j_pack1, width: 3
  wire :next_j_pack1_p1, width: 3
  wire :j_pack0, width: 3
  wire :j_pack1, width: 3
  wire :j_pack0_p1, width: 3
  wire :j_pack1_p1, width: 3
  wire :set_aok_off_0_p1
  wire :clr_aok_off_0_p1
  wire :set_aok_off_1_p1
  wire :clr_aok_off_1_p1
  wire :set_aok_off_4_p1
  wire :clr_aok_off_4_p1
  wire :set_aok_off_5_p1
  wire :clr_aok_off_5_p1
  wire :set_dok_off_4_p1
  wire :clr_dok_off_4_p1
  wire :set_dok_off_5_p1
  wire :clr_dok_off_5_p1
  wire :aok_off_0_p1
  wire :aok_off_0
  wire :dok_off_0
  wire :aok_off_1_p1
  wire :aok_off_1
  wire :dok_off_1
  wire :aok_off_2
  wire :dok_off_2
  wire :aok_off_3
  wire :dok_off_3
  wire :aok_off_4_p1
  wire :aok_off_4
  wire :dok_off_4_p1
  wire :dok_off_4
  wire :dok4_on_cnt, width: 3
  wire :next_dok4_on_cnt, width: 3
  wire :dok4_fatal
  wire :aok_off_5_p1
  wire :aok_off_5
  wire :dok_off_5_p1
  wire :dok_off_5
  wire :dok5_on_cnt, width: 3
  wire :next_dok5_on_cnt, width: 3
  wire :dok5_fatal
  wire :aok_off_6
  wire :dok_off_6

  instance :j_pack0_reg, DffNs200, SIZE: 3
  port :next_j_pack0 => [:j_pack0_reg, :din]
  port :clk => [:j_pack0_reg, :clk]
  port [:j_pack0_reg, :q] => :j_pack0

  instance :j_pack0_p1_reg, DffNs200, SIZE: 3
  port :next_j_pack0_p1 => [:j_pack0_p1_reg, :din]
  port :clk => [:j_pack0_p1_reg, :clk]
  port [:j_pack0_p1_reg, :q] => :j_pack0_p1

  instance :j_pack1_reg, DffNs200, SIZE: 3
  port :next_j_pack1 => [:j_pack1_reg, :din]
  port :clk => [:j_pack1_reg, :clk]
  port [:j_pack1_reg, :q] => :j_pack1

  instance :j_pack1_p1_reg, DffNs200, SIZE: 3
  port :next_j_pack1_p1 => [:j_pack1_p1_reg, :din]
  port :clk => [:j_pack1_p1_reg, :clk]
  port [:j_pack1_p1_reg, :q] => :j_pack1_p1

  instance :aok_off_0_p1_reg, SrffrlNs
  port [:aok_off_0_p1_reg, :q] => :aok_off_0_p1
  port :set_aok_off_0_p1 => [:aok_off_0_p1_reg, :set]
  port :clr_aok_off_0_p1 => [:aok_off_0_p1_reg, :clr]
  port :rst_l => [:aok_off_0_p1_reg, :rst_l]
  port :clk => [:aok_off_0_p1_reg, :clk]

  instance :aok_off_1_p1_reg, SrffrlNs
  port [:aok_off_1_p1_reg, :q] => :aok_off_1_p1
  port :set_aok_off_1_p1 => [:aok_off_1_p1_reg, :set]
  port :clr_aok_off_1_p1 => [:aok_off_1_p1_reg, :clr]
  port :rst_l => [:aok_off_1_p1_reg, :rst_l]
  port :clk => [:aok_off_1_p1_reg, :clk]

  instance :aok_off_4_p1_reg, SrffrlNs
  port [:aok_off_4_p1_reg, :q] => :aok_off_4_p1
  port :set_aok_off_4_p1 => [:aok_off_4_p1_reg, :set]
  port :clr_aok_off_4_p1 => [:aok_off_4_p1_reg, :clr]
  port :rst_l => [:aok_off_4_p1_reg, :rst_l]
  port :clk => [:aok_off_4_p1_reg, :clk]

  instance :dok_off_4_p1_reg, SrffrlNs
  port [:dok_off_4_p1_reg, :q] => :dok_off_4_p1
  port :set_dok_off_4_p1 => [:dok_off_4_p1_reg, :set]
  port :clr_dok_off_4_p1 => [:dok_off_4_p1_reg, :clr]
  port :rst_l => [:dok_off_4_p1_reg, :rst_l]
  port :clk => [:dok_off_4_p1_reg, :clk]

  instance :dok4_on_cnt_reg, DffrlNs9, SIZE: 3
  port :next_dok4_on_cnt => [:dok4_on_cnt_reg, :din]
  port :clk => [:dok4_on_cnt_reg, :clk]
  port :rst_l => [:dok4_on_cnt_reg, :rst_l]
  port [:dok4_on_cnt_reg, :q] => :dok4_on_cnt

  instance :aok_off_5_p1_reg, SrffrlNs
  port [:aok_off_5_p1_reg, :q] => :aok_off_5_p1
  port :set_aok_off_5_p1 => [:aok_off_5_p1_reg, :set]
  port :clr_aok_off_5_p1 => [:aok_off_5_p1_reg, :clr]
  port :rst_l => [:aok_off_5_p1_reg, :rst_l]
  port :clk => [:aok_off_5_p1_reg, :clk]

  instance :dok_off_5_p1_reg, SrffrlNs
  port [:dok_off_5_p1_reg, :q] => :dok_off_5_p1
  port :set_dok_off_5_p1 => [:dok_off_5_p1_reg, :set]
  port :clr_dok_off_5_p1 => [:dok_off_5_p1_reg, :clr]
  port :rst_l => [:dok_off_5_p1_reg, :rst_l]
  port :clk => [:dok_off_5_p1_reg, :clk]

  instance :dok5_on_cnt_reg, DffrlNs9, SIZE: 3
  port :next_dok5_on_cnt => [:dok5_on_cnt_reg, :din]
  port :clk => [:dok5_on_cnt_reg, :clk]
  port :rst_l => [:dok5_on_cnt_reg, :rst_l]
  port [:dok5_on_cnt_reg, :q] => :dok5_on_cnt

  behavior do
    next_j_pack0 <= j_pack0_m1
    next_j_pack0_p1 <= j_pack0
    next_j_pack1 <= j_pack1_m1
    next_j_pack1_p1 <= j_pack1
    set_aok_off_0_p1 <= (j_pack0_p1 == lit(4, width: 3))
    clr_aok_off_0_p1 <= (j_pack0_p1 == lit(5, width: 3))
    aok_off_0 <= (set_aok_off_0_p1 | aok_off_0_p1)
    dok_off_0 <= lit(0, width: 1)
    set_aok_off_1_p1 <= (j_pack1_p1 == lit(4, width: 3))
    clr_aok_off_1_p1 <= (j_pack1_p1 == lit(5, width: 3))
    aok_off_1 <= (set_aok_off_1_p1 | aok_off_1_p1)
    dok_off_1 <= lit(0, width: 1)
    aok_off_2 <= lit(0, width: 1)
    dok_off_2 <= lit(0, width: 1)
    aok_off_3 <= lit(0, width: 1)
    dok_off_3 <= lit(0, width: 1)
    set_aok_off_4_p1 <= (j_pack4_p1 == lit(4, width: 3))
    clr_aok_off_4_p1 <= (j_pack4_p1 == lit(5, width: 3))
    aok_off_4 <= (set_aok_off_4_p1 | aok_off_4_p1)
    set_dok_off_4_p1 <= (j_pack4_p1 == lit(6, width: 3))
    clr_dok_off_4_p1 <= (j_pack4_p1 == lit(7, width: 3))
    dok_off_4 <= (set_dok_off_4_p1 | dok_off_4_p1)
    next_dok4_on_cnt <= mux((j_pack4_p1 != lit(7, width: 3)), lit(0, width: 3), mux((dok4_on_cnt != lit(7, width: 3)), (dok4_on_cnt + lit(1, width: 3)).resize(3), dok4_on_cnt))
    dok4_fatal <= (dok4_on_cnt == lit(4, width: 3))
    set_aok_off_5_p1 <= (j_pack5_p1 == lit(4, width: 3))
    clr_aok_off_5_p1 <= (j_pack5_p1 == lit(5, width: 3))
    aok_off_5 <= (set_aok_off_5_p1 | aok_off_5_p1)
    set_dok_off_5_p1 <= (j_pack5_p1 == lit(6, width: 3))
    clr_dok_off_5_p1 <= (j_pack5_p1 == lit(7, width: 3))
    dok_off_5 <= (set_dok_off_5_p1 | dok_off_5_p1)
    next_dok5_on_cnt <= mux((j_pack5_p1 != lit(7, width: 3)), lit(0, width: 3), mux((dok5_on_cnt != lit(7, width: 3)), (dok5_on_cnt + lit(1, width: 3)).resize(3), dok5_on_cnt))
    dok5_fatal <= (dok5_on_cnt == lit(4, width: 3))
    aok_off_6 <= lit(0, width: 1)
    dok_off_6 <= lit(0, width: 1)
    ok_send_address_pkt <= (~(((aok_off_0 | aok_off_1) | aok_off_4) | aok_off_5))
    ok_send_data_pkt_to_4 <= (~dok_off_4)
    ok_send_data_pkt_to_5 <= (~dok_off_5)
    jbi_log_arb_aok <= (~cat(aok_off_6, aok_off_5, aok_off_4, aok_off_3, aok_off_2, aok_off_1, aok_off_0))
    jbi_log_arb_dok <= (~cat(dok_off_6, dok_off_5, dok_off_4, dok_off_3, dok_off_2, dok_off_1, dok_off_0))
    mout_csr_err_fatal <= cat(dok5_fatal, dok4_fatal)
    mout_perf_aok_off <= ((((((aok_off_6 | aok_off_5) | aok_off_4) | aok_off_3) | aok_off_2) | aok_off_1) | aok_off_0)
    mout_perf_dok_off <= ((((((dok_off_6 | dok_off_5) | dok_off_4) | dok_off_3) | dok_off_2) | dok_off_1) | dok_off_0)
  end
end

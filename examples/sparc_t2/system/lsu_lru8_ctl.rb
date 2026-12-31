# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_lru8_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_lru8_ctl.v:35 (fixed configuration)
class LsuLru8Ctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_lru8_ctl"
  end

  input :l1clk
  input :scan_in
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :request, width: 8
  input :enable, width: 8
  output :select, width: 8

  wire :siclk
  wire :soclk
  wire :dff_lru_scanin
  wire :dff_lru_scanout
  wire :nlru0_7
  wire :nlru0_3
  wire :nlru4_7
  wire :nlru0_1
  wire :nlru2_3
  wire :nlru4_5
  wire :nlru6_7
  wire :lru0_7
  wire :lru0_3
  wire :lru4_7
  wire :lru0_1
  wire :lru2_3
  wire :lru4_5
  wire :lru6_7
  wire :pick_0123
  wire :pick_4567
  wire :pick_01
  wire :pick_23
  wire :pick_45
  wire :pick_67
  wire :pick_0
  wire :pick_1
  wire :pick_2
  wire :pick_3
  wire :pick_4
  wire :pick_5
  wire :pick_6
  wire :pick_7
  wire :vss
  wire :vdd
  wire :dff_lru_din, width: 7
  wire :dff_lru_dout, width: 7
  wire :select_0_0
  wire :select_1_1
  wire :select_2_2
  wire :select_3_3
  wire :select_4_4
  wire :select_5_5
  wire :select_6_6
  wire :select_7_7

  instance :dff_lru, LsuLru8CtlMsffCtlMacroWidth7
  port :dff_lru_din => [:dff_lru, :din]
  port :l1clk => [:dff_lru, :l1clk]
  port :dff_lru_scanin => [:dff_lru, :scan_in]
  port :siclk => [:dff_lru, :siclk]
  port :soclk => [:dff_lru, :soclk]
  port [:dff_lru, :dout] => :dff_lru_dout
  port [:dff_lru, :scan_out] => :dff_lru_scanout

  behavior do
    siclk <= spc_aclk
    soclk <= spc_bclk
    pick_0123 <= (reduce_or(request[3..0]) & (lru0_7 | (~reduce_or(request[7..4]))))
    pick_4567 <= (reduce_or(request[7..4]) & ((~lru0_7) | (~reduce_or(request[3..0]))))
    pick_01 <= (reduce_or(request[1..0]) & (lru0_3 | (~reduce_or(request[3..2]))))
    pick_23 <= (reduce_or(request[3..2]) & ((~lru0_3) | (~reduce_or(request[1..0]))))
    pick_45 <= (reduce_or(request[5..4]) & (lru4_7 | (~reduce_or(request[7..6]))))
    pick_67 <= (reduce_or(request[7..6]) & ((~lru4_7) | (~reduce_or(request[5..4]))))
    pick_0 <= (request[0] & (lru0_1 | (~request[1])))
    pick_1 <= (request[1] & ((~lru0_1) | (~request[0])))
    pick_2 <= (request[2] & (lru2_3 | (~request[3])))
    pick_3 <= (request[3] & ((~lru2_3) | (~request[2])))
    pick_4 <= (request[4] & (lru4_5 | (~request[5])))
    pick_5 <= (request[5] & ((~lru4_5) | (~request[4])))
    pick_6 <= (request[6] & (lru6_7 | (~request[7])))
    pick_7 <= (request[7] & ((~lru6_7) | (~request[6])))
    nlru0_1 <= (enable[1] | ((~enable[0]) & lru0_1))
    nlru2_3 <= (enable[3] | ((~enable[2]) & lru2_3))
    nlru4_5 <= (enable[5] | ((~enable[4]) & lru4_5))
    nlru6_7 <= (enable[7] | ((~enable[6]) & lru6_7))
    nlru0_3 <= ((enable[2] | enable[3]) | ((~(enable[0] | enable[1])) & lru0_3))
    nlru4_7 <= ((enable[6] | enable[7]) | ((~(enable[4] | enable[5])) & lru4_7))
    nlru0_7 <= ((((enable[4] | enable[5]) | enable[6]) | enable[7]) | ((~(((enable[0] | enable[1]) | enable[2]) | enable[3])) & lru0_7))
    dff_lru_scanin <= scan_in
    scan_out <= dff_lru_scanout
    dff_lru_din <= cat(nlru0_7, nlru0_3, nlru4_7, nlru0_1, nlru2_3, nlru4_5, nlru6_7)
    lru6_7 <= dff_lru_dout[0]
    lru4_5 <= dff_lru_dout[1]
    lru2_3 <= dff_lru_dout[2]
    lru0_1 <= dff_lru_dout[3]
    lru4_7 <= dff_lru_dout[4]
    lru0_3 <= dff_lru_dout[5]
    lru0_7 <= dff_lru_dout[6]
    select_0_0 <= ((pick_0123 & pick_01) & pick_0)
    select_1_1 <= ((pick_0123 & pick_01) & pick_1)
    select_2_2 <= ((pick_0123 & pick_23) & pick_2)
    select_3_3 <= ((pick_0123 & pick_23) & pick_3)
    select_4_4 <= ((pick_4567 & pick_45) & pick_4)
    select_5_5 <= ((pick_4567 & pick_45) & pick_5)
    select_6_6 <= ((pick_4567 & pick_67) & pick_6)
    select_7_7 <= ((pick_4567 & pick_67) & pick_7)
    select <= cat(
      select_7_7, select_6_6, select_5_5, select_4_4, select_3_3, select_2_2, select_1_1, select_0_0
    )
  end
end

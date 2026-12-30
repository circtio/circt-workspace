# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: efc_saed.v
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

# design/sys/iop/efc/rtl/efc_saed.v:31 (fixed configuration)
class EfcSaed < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "efc_saed"
  end

  output :rise_det
  output :fall_det
  input :async_in
  input :clk

  wire :snc1_ff
  wire :snc2_ff
  wire :hist_ff
  wire :snc1_reg_se
  wire :snc1_reg_sd

  instance :snc1_reg, BwU1Syncff4x
  port [:snc1_reg, :q] => :snc1_ff
  port :clk => [:snc1_reg, :ck]
  port :async_in => [:snc1_reg, :d]
  port :snc1_reg_se => [:snc1_reg, :se]
  port :snc1_reg_sd => [:snc1_reg, :sd]

  instance :snc2_reg, DffNs, SIZE: 1
  port :snc1_ff => [:snc2_reg, :din]
  port :clk => [:snc2_reg, :clk]
  port [:snc2_reg, :q] => :snc2_ff

  instance :hist_reg, DffNs, SIZE: 1
  port :snc2_ff => [:hist_reg, :din]
  port :clk => [:hist_reg, :clk]
  port [:hist_reg, :q] => :hist_ff

  behavior do
    rise_det <= ((~hist_ff) & snc2_ff)
    fall_det <= (hist_ff & (~snc2_ff))
    snc1_reg_se <= lit(0, width: 1)
    snc1_reg_sd <= lit(0, width: 1)
  end
end

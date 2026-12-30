# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: iobdg_efuse_reg.v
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

# design/sys/iop/iobdg/common/rtl/iobdg_efuse_reg.v:41 (fixed configuration)
class IobdgEfuseReg27 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iobdg_efuse_reg_27"
  end

  output :fuse_reg, width: 64
  input :arst_l
  input :fuse_clk
  input :data_in
  input :shift_en

  wire :fuse_reg_next, width: 64

  instance :fuse_reg_ff, DffslAsyncNs231, SIZE: 64
  port :fuse_reg_next => [:fuse_reg_ff, :din]
  port :fuse_clk => [:fuse_reg_ff, :clk]
  port :arst_l => [:fuse_reg_ff, :set_l]
  port [:fuse_reg_ff, :q] => :fuse_reg

  behavior do
    fuse_reg_next <= mux(shift_en, cat(fuse_reg[62..0], data_in), fuse_reg)
  end
end

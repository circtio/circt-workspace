# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_lib.v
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

# design/sys/iop/ctu/common/rtl/ctu_lib.v:227 (fixed configuration)
class CtuSynchronizer177 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_synchronizer_177"
  end

  output :syncdata
  input :clk
  input :presyncdata

  wire :presyncdata_tmp
  wire :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_q
  wire :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_se
  wire :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_sd
  wire :gen_u_synchronizer_ff_0_u_synchronizer_ff_q
  wire :gen_u_synchronizer_ff_0_u_synchronizer_ff_se
  wire :gen_u_synchronizer_ff_0_u_synchronizer_ff_sd

  instance :gen_u_synchronizer_syncff_0_u_synchronizer_syncff, BwU1Syncff4x
  port [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :q] => :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_q
  port :clk => [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :ck]
  port :presyncdata => [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :d]
  port :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_se => [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :se]
  port :gen_u_synchronizer_syncff_0_u_synchronizer_syncff_sd => [:gen_u_synchronizer_syncff_0_u_synchronizer_syncff, :sd]

  instance :gen_u_synchronizer_ff_0_u_synchronizer_ff, BwU1Soff2x
  port [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :q] => :gen_u_synchronizer_ff_0_u_synchronizer_ff_q
  port :clk => [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :ck]
  port :presyncdata_tmp => [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :d]
  port :gen_u_synchronizer_ff_0_u_synchronizer_ff_se => [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :se]
  port :gen_u_synchronizer_ff_0_u_synchronizer_ff_sd => [:gen_u_synchronizer_ff_0_u_synchronizer_ff, :sd]

  behavior do
    presyncdata_tmp <= gen_u_synchronizer_syncff_0_u_synchronizer_syncff_q
    gen_u_synchronizer_syncff_0_u_synchronizer_syncff_se <= lit(0, width: 1)
    gen_u_synchronizer_syncff_0_u_synchronizer_syncff_sd <= lit(0, width: 1)
    syncdata <= gen_u_synchronizer_ff_0_u_synchronizer_ff_q
    gen_u_synchronizer_ff_0_u_synchronizer_ff_se <= lit(0, width: 1)
    gen_u_synchronizer_ff_0_u_synchronizer_ff_sd <= lit(0, width: 1)
  end
end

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

# design/sys/iop/ctu/common/rtl/ctu_lib.v:277 (fixed configuration)
class CtuClkselAsyncSynchronizer < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clksel_async_synchronizer"
  end

  output :syncdata
  input :clk
  input :presyncdata
  input :arst_l
  input :aset_l

  wire :presyncdata_in0
  wire :presyncdata_in1
  wire :gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr_q
  wire :gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr_se
  wire :gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr_sd
  wire :gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr_q
  wire :gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr_se
  wire :gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr_sd
  wire :gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_q
  wire :gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_ck
  wire :gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_se
  wire :gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_sd

  instance :gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr, BwU1Soffasr2x
  port [:gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr, :q] => :gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr_q
  port :clk => [:gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr, :ck]
  port :presyncdata => [:gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr, :d]
  port :arst_l => [:gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr, :r_l]
  port :aset_l => [:gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr, :s_l]
  port :gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr_se => [:gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr, :se]
  port :gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr_sd => [:gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr, :sd]

  instance :gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr, BwU1Soffasr2x
  port [:gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr, :q] => :gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr_q
  port :clk => [:gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr, :ck]
  port :presyncdata_in0 => [:gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr, :d]
  port :arst_l => [:gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr, :r_l]
  port :aset_l => [:gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr, :s_l]
  port :gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr_se => [:gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr, :se]
  port :gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr_sd => [:gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr, :sd]

  instance :gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr, BwU1Soffasr2x
  port [:gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr, :q] => :gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_q
  port :gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_ck => [:gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr, :ck]
  port :presyncdata_in1 => [:gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr, :d]
  port :arst_l => [:gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr, :r_l]
  port :aset_l => [:gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr, :s_l]
  port :gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_se => [:gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr, :se]
  port :gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_sd => [:gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr, :sd]

  behavior do
    presyncdata_in0 <= gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr_q
    gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr_se <= lit(0, width: 1)
    gen_u_synchronizer_ff0_nsr_0_u_synchronizer_ff0_nsr_sd <= lit(0, width: 1)
    presyncdata_in1 <= gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr_q
    gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr_se <= lit(0, width: 1)
    gen_u_synchronizer_ff1_nsr_0_u_synchronizer_ff1_nsr_sd <= lit(0, width: 1)
    syncdata <= gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_q
    gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_ck <= (~clk)
    gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_se <= lit(0, width: 1)
    gen_u_synchronizer_neg_ff_nsr_0_u_synchronizer_neg_ff_nsr_sd <= lit(0, width: 1)
  end
end

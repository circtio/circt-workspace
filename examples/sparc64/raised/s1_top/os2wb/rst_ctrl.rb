# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# /*
#  * Reset Controller
#  *
#  * (C) Copyleft 2007 Simply RISC LLP
#  * AUTHOR: Fabrizio Fazzino <fabrizio.fazzino@srisc.com>
#  *
#  * LICENSE:
#  * This is a Free Hardware Design; you can redistribute it and/or
#  * modify it under the terms of the GNU General Public License
#  * version 2 as published by the Free Software Foundation.
#  * The above named program is distributed in the hope that it will
#  * be useful, but WITHOUT ANY WARRANTY; without even the implied
#  * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#  * See the GNU General Public License for more details.
#  *
#  * DESCRIPTION:
#  * This block implements the Reset Controller used by the S1 Core
#  * to wake up the SPARC Core of the OpenSPARC T1; its behavior was
#  * reverse-engineered from the OpenSPARC waveforms.
#  */

# os2wb/rst_ctrl.v:22 (fixed configuration)
class RstCtrl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "rst_ctrl"
  end

  input :sys_clock_i
  input :sys_reset_i
  output :cluster_cken_o
  output :gclk_o
  output :cmp_grst_o
  output :cmp_arst_o
  output :ctu_tst_pre_grst_o
  output :adbginit_o
  output :gdbginit_o
  output :sys_reset_final_o

  wire :cycle_counter, width: 13
  wire :rst_sync
  wire :sys_reset

  sequential clock: :sys_clock_i do
    rst_sync <= sys_reset_i
    sys_reset <= rst_sync
    _cycle_counter_1 = mux((cycle_counter[12] == lit(0, width: 1)), (cycle_counter.resize(32) + lit(1, width: 32)).resize(32).resize(13), cycle_counter)
    cycle_counter <= mux((sys_reset == lit(1, width: 1)), lit(0, width: 13), _cycle_counter_1)
  end

  behavior do
    cmp_arst_o <= (~sys_reset)
    adbginit_o <= (~sys_reset)
    cluster_cken_o <= mux((cycle_counter.resize(32) < lit(20, width: 32)), lit(0, width: 32), lit(1, width: 32)).resize(1)
    ctu_tst_pre_grst_o <= mux((cycle_counter.resize(32) < lit(60, width: 32)), lit(0, width: 32), lit(1, width: 32)).resize(1)
    gdbginit_o <= mux((cycle_counter.resize(32) < lit(120, width: 32)), lit(0, width: 32), lit(1, width: 32)).resize(1)
    cmp_grst_o <= mux((cycle_counter.resize(32) < lit(120, width: 32)), lit(0, width: 32), lit(1, width: 32)).resize(1)
    sys_reset_final_o <= mux((cycle_counter.resize(32) < lit(126, width: 32)), lit(1, width: 32), lit(0, width: 32)).resize(1)
    gclk_o <= sys_clock_i
  end
end

# frozen_string_literal: true

# /*
#  * Copyright (c) 2014, Aleksander Osman
#  * All rights reserved.
#  *
#  * Redistribution and use in source and binary forms, with or without
#  * modification, are permitted provided that the following conditions are met:
#  *
#  * * Redistributions of source code must retain the above copyright notice, this
#  *   list of conditions and the following disclaimer.
#  *
#  * * Redistributions in binary form must reproduce the above copyright notice,
#  *   this list of conditions and the following disclaimer in the documentation
#  *   and/or other materials provided with the distribution.
#  *
#  * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
#  * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
#  * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
#  * DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
#  * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
#  * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
#  * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
#  * CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
#  * OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
#  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#  */

# ao486/pipeline/write_debug.v:29 (fixed configuration)
class WriteDebug < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "write_debug"
  end

  input :clk
  input :rst_n
  input :dr0, width: 32
  input :dr1, width: 32
  input :dr2, width: 32
  input :dr3, width: 32
  input :dr7, width: 32
  input :debug_len0, width: 3
  input :debug_len1, width: 3
  input :debug_len2, width: 3
  input :debug_len3, width: 3
  input :rflag_to_reg
  input :tflag_to_reg
  input :wr_eip, width: 32
  input :cs_base, width: 32
  input :cs_limit, width: 32
  input :write_address, width: 32
  input :write_length, width: 3
  input :write_for_wr_ready
  input :w_load
  input :wr_finished
  input :wr_inhibit_interrupts_and_debug
  input :wr_debug_task_trigger
  input :wr_debug_trap_clear
  input :wr_string_in_progress
  input :exe_debug_read, width: 4
  output :wr_debug_prepare
  output :wr_debug_code_reg, width: 4
  output :wr_debug_write_reg, width: 4
  output :wr_debug_read_reg, width: 4
  output :wr_debug_step_reg
  output :wr_debug_task_reg

  wire :wr_debug_breakpoints_disabled
  wire :wr_debug_read_active
  wire :wr_debug_read_current, width: 4
  wire :wr_debug_linear_last, width: 32
  wire :wr_debug_b0_write_trigger
  wire :wr_debug_b1_write_trigger
  wire :wr_debug_b2_write_trigger
  wire :wr_debug_b3_write_trigger
  wire :wr_debug_linear_last_reg, width: 32
  wire :write_address_last, width: 32
  wire :wr_debug_write, width: 4
  wire :wr_debug_write_active
  wire :wr_debug_write_current, width: 4
  wire :wr_debug_code_trigger
  wire :wr_debug_b0_code_trigger
  wire :wr_debug_b1_code_trigger
  wire :wr_debug_b2_code_trigger
  wire :wr_debug_b3_code_trigger
  wire :wr_debug_code_active
  wire :wr_debug_code, width: 4
  wire :wr_code_linear, width: 32
  wire :wr_debug_step
  wire :_unused_ok

  sequential clock: :clk do
    _wr_debug_read_reg_1 = mux((wr_finished & (~w_load)), lit(0, width: 4), mux(w_load, (wr_debug_read_reg | wr_debug_read_current), wr_debug_read_reg))
    _wr_debug_read_reg_2 = mux(wr_debug_trap_clear, lit(0, width: 4), mux((wr_finished & w_load), wr_debug_read_current, _wr_debug_read_reg_1))
    _wr_debug_read_reg_3 = mux((wr_inhibit_interrupts_and_debug | wr_debug_prepare), wr_debug_read_reg, _wr_debug_read_reg_2)
    wr_debug_read_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), _wr_debug_read_reg_3)
  end

  sequential clock: :clk do
    wr_debug_linear_last_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), wr_debug_linear_last)
  end

  sequential clock: :clk do
    write_address_last <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), write_address)
  end

  sequential clock: :clk do
    _wr_debug_b0_write_trigger_4 = ((write_for_wr_ready & (dr7[16] == lit(1, width: 1))) & write_address_last.ule(cat(dr0[31..3], (dr0[2..0] | (~debug_len0)))))
    _wr_debug_b0_write_trigger_5 = (_wr_debug_b0_write_trigger_4 & wr_debug_linear_last_reg.uge(cat(dr0[31..3], (dr0[2..0] & debug_len0))))
    wr_debug_b0_write_trigger <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _wr_debug_b0_write_trigger_5)
  end

  sequential clock: :clk do
    _wr_debug_b1_write_trigger_6 = ((write_for_wr_ready & (dr7[20] == lit(1, width: 1))) & write_address_last.ule(cat(dr1[31..3], (dr1[2..0] | (~debug_len1)))))
    _wr_debug_b1_write_trigger_7 = (_wr_debug_b1_write_trigger_6 & wr_debug_linear_last_reg.uge(cat(dr1[31..3], (dr1[2..0] & debug_len1))))
    wr_debug_b1_write_trigger <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _wr_debug_b1_write_trigger_7)
  end

  sequential clock: :clk do
    _wr_debug_b2_write_trigger_8 = ((write_for_wr_ready & (dr7[24] == lit(1, width: 1))) & write_address_last.ule(cat(dr2[31..3], (dr2[2..0] | (~debug_len2)))))
    _wr_debug_b2_write_trigger_9 = (_wr_debug_b2_write_trigger_8 & wr_debug_linear_last_reg.uge(cat(dr2[31..3], (dr2[2..0] & debug_len2))))
    wr_debug_b2_write_trigger <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _wr_debug_b2_write_trigger_9)
  end

  sequential clock: :clk do
    _wr_debug_b3_write_trigger_10 = ((write_for_wr_ready & (dr7[28] == lit(1, width: 1))) & write_address_last.ule(cat(dr3[31..3], (dr3[2..0] | (~debug_len3)))))
    _wr_debug_b3_write_trigger_11 = (_wr_debug_b3_write_trigger_10 & wr_debug_linear_last_reg.uge(cat(dr3[31..3], (dr3[2..0] & debug_len3))))
    wr_debug_b3_write_trigger <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _wr_debug_b3_write_trigger_11)
  end

  sequential clock: :clk do
    _wr_debug_write_reg_12 = mux((write_for_wr_ready | wr_debug_prepare), wr_debug_write, mux(wr_finished, lit(0, width: 4), wr_debug_write_reg))
    _wr_debug_write_reg_13 = mux(wr_inhibit_interrupts_and_debug, wr_debug_write_reg, mux(wr_debug_trap_clear, lit(0, width: 4), _wr_debug_write_reg_12))
    wr_debug_write_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), _wr_debug_write_reg_13)
  end

  sequential clock: :clk do
    wr_debug_code_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(wr_debug_prepare, wr_debug_code, wr_debug_code_reg))
  end

  sequential clock: :clk do
    wr_debug_step_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(wr_debug_prepare, wr_debug_step, wr_debug_step_reg))
  end

  sequential clock: :clk do
    wr_debug_step <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(wr_debug_trap_clear, lit(0, width: 1), mux(wr_finished, tflag_to_reg, wr_debug_step)))
  end

  sequential clock: :clk do
    wr_debug_task_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(wr_debug_prepare, wr_debug_task_trigger, wr_debug_task_reg))
  end

  behavior do
    wr_debug_breakpoints_disabled <= (dr7[7..0] == lit(0, width: 8))
    wr_debug_read_current <= mux(wr_debug_breakpoints_disabled, lit(0, width: 4), exe_debug_read)
    _wr_debug_read_active_14 = ((wr_debug_read_reg[3] & (dr7[7..6] != lit(0, width: 2))) | (wr_debug_read_reg[2] & (dr7[5..4] != lit(0, width: 2))))
    wr_debug_read_active <= ((_wr_debug_read_active_14 | (wr_debug_read_reg[1] & (dr7[3..2] != lit(0, width: 2)))) | (wr_debug_read_reg[0] & (dr7[1..0] != lit(0, width: 2))))
    wr_debug_linear_last <= ((write_address + cat(lit(0, width: 29), write_length)).resize(32) - lit(1, width: 32))
    _wr_debug_write_current_15 = cat(
      wr_debug_b3_write_trigger, wr_debug_b2_write_trigger, wr_debug_b1_write_trigger,
      wr_debug_b0_write_trigger
    )
    wr_debug_write_current <= mux(wr_debug_breakpoints_disabled, lit(0, width: 4), _wr_debug_write_current_15)
    wr_debug_write <= (wr_debug_write_current | wr_debug_write_reg)
    _wr_debug_write_active_16 = ((wr_debug_write[3] & (dr7[7..6] != lit(0, width: 2))) | (wr_debug_write[2] & (dr7[5..4] != lit(0, width: 2))))
    wr_debug_write_active <= ((_wr_debug_write_active_16 | (wr_debug_write[1] & (dr7[3..2] != lit(0, width: 2)))) | (wr_debug_write[0] & (dr7[1..0] != lit(0, width: 2))))
    wr_code_linear <= (cs_base + wr_eip).resize(32)
    _wr_debug_code_trigger_17 = (((wr_finished & wr_eip.ule(cs_limit)) & (rflag_to_reg == lit(0, width: 1))) & (~wr_debug_breakpoints_disabled))
    wr_debug_code_trigger <= (_wr_debug_code_trigger_17 & (~wr_string_in_progress))
    _wr_debug_b0_code_trigger_18 = (cat(dr0[31..3], (dr0[2..0] & debug_len0)) == cat(wr_code_linear[31..3], (wr_code_linear[2..0] & debug_len0)))
    wr_debug_b0_code_trigger <= ((wr_debug_code_trigger & (dr7[17..16] == lit(0, width: 2))) & _wr_debug_b0_code_trigger_18)
    _wr_debug_b1_code_trigger_19 = (cat(dr1[31..3], (dr1[2..0] & debug_len1)) == cat(wr_code_linear[31..3], (wr_code_linear[2..0] & debug_len1)))
    wr_debug_b1_code_trigger <= ((wr_debug_code_trigger & (dr7[21..20] == lit(0, width: 2))) & _wr_debug_b1_code_trigger_19)
    _wr_debug_b2_code_trigger_20 = (cat(dr2[31..3], (dr2[2..0] & debug_len2)) == cat(wr_code_linear[31..3], (wr_code_linear[2..0] & debug_len2)))
    wr_debug_b2_code_trigger <= ((wr_debug_code_trigger & (dr7[25..24] == lit(0, width: 2))) & _wr_debug_b2_code_trigger_20)
    _wr_debug_b3_code_trigger_21 = (cat(dr3[31..3], (dr3[2..0] & debug_len3)) == cat(wr_code_linear[31..3], (wr_code_linear[2..0] & debug_len3)))
    wr_debug_b3_code_trigger <= ((wr_debug_code_trigger & (dr7[29..28] == lit(0, width: 2))) & _wr_debug_b3_code_trigger_21)
    _wr_debug_code_active_22 = ((wr_debug_b3_code_trigger & (dr7[7..6] != lit(0, width: 2))) | (wr_debug_b2_code_trigger & (dr7[5..4] != lit(0, width: 2))))
    wr_debug_code_active <= ((_wr_debug_code_active_22 | (wr_debug_b1_code_trigger & (dr7[3..2] != lit(0, width: 2)))) | (wr_debug_b0_code_trigger & (dr7[1..0] != lit(0, width: 2))))
    _wr_debug_code_23 = cat(
      wr_debug_b3_code_trigger, wr_debug_b2_code_trigger, wr_debug_b1_code_trigger,
      wr_debug_b0_code_trigger
    )
    wr_debug_code <= mux(wr_debug_code_active, _wr_debug_code_23, lit(0, width: 4))
    _wr_debug_prepare_24 = ((((wr_debug_task_trigger | wr_debug_step) | wr_debug_code_active) | wr_debug_read_active) | wr_debug_write_active)
    wr_debug_prepare <= ((wr_finished & (~wr_inhibit_interrupts_and_debug)) & _wr_debug_prepare_24)
    __unused_ok_25 = cat(
      lit(0, width: 1), dr7[31..30], dr7[27..26], dr7[23..22], dr7[19..18], dr7[15..8],
      lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_25)
  end
end

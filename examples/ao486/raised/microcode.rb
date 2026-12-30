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

# ao486/pipeline/microcode.v:29 (fixed configuration)
class Microcode < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "microcode"
  end

  input :clk
  input :rst_n
  input :micro_reset
  input :exc_init
  input :exc_load
  input :exc_eip, width: 32
  input :task_eip, width: 32
  input :real_mode
  input :v8086_mode
  input :protected_mode
  input :io_allow_check_needed
  input :exc_push_error
  input :cr0_pg
  input :oflag
  input :ntflag
  input :cpl, width: 2
  input :glob_param_1, width: 32
  input :glob_param_3, width: 32
  input :glob_descriptor, width: 64
  output :micro_busy
  input :dec_ready
  input :decoder, width: 96
  input :dec_eip, width: 32
  input :dec_operand_32bit
  input :dec_address_32bit
  input :dec_prefix_group_1_rep, width: 2
  input :dec_prefix_group_1_lock
  input :dec_prefix_group_2_seg, width: 3
  input :dec_prefix_2byte
  input :dec_consumed, width: 4
  input :dec_modregrm_len, width: 3
  input :dec_is_8bit
  input :dec_cmd, width: 7
  input :dec_cmdex, width: 4
  input :dec_is_complex
  input :rd_busy
  output :micro_ready
  output :micro_decoder, width: 88
  output :micro_eip, width: 32
  output :micro_operand_32bit
  output :micro_address_32bit
  output :micro_prefix_group_1_rep, width: 2
  output :micro_prefix_group_1_lock
  output :micro_prefix_group_2_seg, width: 3
  output :micro_prefix_2byte
  output :micro_consumed, width: 4
  output :micro_modregrm_len, width: 3
  output :micro_is_8bit
  output :micro_cmd, width: 7
  output :micro_cmdex, width: 4

  wire :task_start
  wire :m_overlay
  wire :m_load
  wire :mc_operand_32bit
  wire :mc_address_32bit
  wire :mc_prefix_group_1_rep, width: 2
  wire :mc_prefix_group_1_lock
  wire :mc_prefix_group_2_seg, width: 3
  wire :mc_prefix_2byte
  wire :mc_decoder, width: 88
  wire :mc_modregrm_len, width: 3
  wire :mc_is_8bit
  wire :mc_cmd, width: 7
  wire :mc_cmdex, width: 4
  wire :mc_consumed, width: 4
  wire :mc_eip, width: 32
  wire :mc_step, width: 6
  wire :mc_cmdex_last, width: 4
  wire :mc_cmd_next, width: 7
  wire :mc_cmd_current, width: 7
  wire :mc_cmdex_current, width: 4
  wire :_unused_ok

  instance :microcode_commands_inst, MicrocodeCommands
  port :clk => [:microcode_commands_inst, :clk]
  port :rst_n => [:microcode_commands_inst, :rst_n]
  port :protected_mode => [:microcode_commands_inst, :protected_mode]
  port :real_mode => [:microcode_commands_inst, :real_mode]
  port :v8086_mode => [:microcode_commands_inst, :v8086_mode]
  port :io_allow_check_needed => [:microcode_commands_inst, :io_allow_check_needed]
  port :exc_push_error => [:microcode_commands_inst, :exc_push_error]
  port :cr0_pg => [:microcode_commands_inst, :cr0_pg]
  port :oflag => [:microcode_commands_inst, :oflag]
  port :ntflag => [:microcode_commands_inst, :ntflag]
  port :cpl => [:microcode_commands_inst, :cpl]
  port :glob_param_1 => [:microcode_commands_inst, :glob_param_1]
  port :glob_param_3 => [:microcode_commands_inst, :glob_param_3]
  port :glob_descriptor => [:microcode_commands_inst, :glob_descriptor]
  port :mc_operand_32bit => [:microcode_commands_inst, :mc_operand_32bit]
  port :mc_cmd => [:microcode_commands_inst, :mc_cmd]
  port :mc_decoder => [:microcode_commands_inst, :mc_decoder]
  port :mc_step => [:microcode_commands_inst, :mc_step]
  port :mc_cmdex_last => [:microcode_commands_inst, :mc_cmdex_last]
  port [:microcode_commands_inst, :mc_cmd_next] => :mc_cmd_next
  port [:microcode_commands_inst, :mc_cmd_current] => :mc_cmd_current
  port [:microcode_commands_inst, :mc_cmdex_current] => :mc_cmdex_current

  sequential clock: :clk do
    mc_operand_32bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(m_load, dec_operand_32bit, mux(exc_init, lit(0, width: 1), mc_operand_32bit)))
  end

  sequential clock: :clk do
    mc_address_32bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(m_load, dec_address_32bit, mux(exc_init, lit(0, width: 1), mc_address_32bit)))
  end

  sequential clock: :clk do
    mc_prefix_group_1_rep <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux(m_load, dec_prefix_group_1_rep, mux(exc_init, lit(0, width: 2), mc_prefix_group_1_rep)))
  end

  sequential clock: :clk do
    mc_prefix_group_1_lock <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(m_load, dec_prefix_group_1_lock, mux(exc_init, lit(0, width: 1), mc_prefix_group_1_lock)))
  end

  sequential clock: :clk do
    mc_prefix_group_2_seg <= mux((rst_n == lit(0, width: 1)), lit(3, width: 3), mux(m_load, dec_prefix_group_2_seg, mux(exc_init, lit(3, width: 3), mc_prefix_group_2_seg)))
  end

  sequential clock: :clk do
    mc_prefix_2byte <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(m_load, dec_prefix_2byte, mux(exc_init, lit(0, width: 1), mc_prefix_2byte)))
  end

  sequential clock: :clk do
    mc_decoder <= mux((rst_n == lit(0, width: 1)), lit(0, width: 88), mux(m_load, decoder[87..0], mux(exc_init, lit(0, width: 88), mc_decoder)))
  end

  sequential clock: :clk do
    mc_modregrm_len <= mux((rst_n == lit(0, width: 1)), lit(0, width: 3), mux(m_load, dec_modregrm_len, mux(exc_init, lit(0, width: 3), mc_modregrm_len)))
  end

  sequential clock: :clk do
    mc_is_8bit <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(m_load, dec_is_8bit, mux(exc_init, lit(0, width: 1), mc_is_8bit)))
  end

  sequential clock: :clk do
    _mc_cmd_1 = mux(exc_init, lit(28, width: 7), mux(micro_reset, lit(0, width: 7), mux(m_load, dec_cmd, mux(micro_ready, mc_cmd_next, mc_cmd))))
    mc_cmd <= mux((rst_n == lit(0, width: 1)), lit(0, width: 7), _mc_cmd_1)
  end

  sequential clock: :clk do
    mc_cmdex <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(m_load, dec_cmdex, mux(exc_init, lit(0, width: 4), mc_cmdex)))
  end

  sequential clock: :clk do
    _mc_consumed_2 = mux(m_load, dec_consumed, mux(task_start, lit(0, width: 4), mux(exc_load, lit(0, width: 4), mc_consumed)))
    mc_consumed <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), _mc_consumed_2)
  end

  sequential clock: :clk do
    mc_eip <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(m_load, dec_eip, mux(task_start, task_eip, mux(exc_load, exc_eip, mc_eip))))
  end

  sequential clock: :clk do
    _mc_step_3 = mux(micro_ready, (mc_step + lit(1, width: 6)).resize(6), mux(exc_init, lit(1, width: 6), mc_step))
    mc_step <= mux((rst_n == lit(0, width: 1)), lit(0, width: 6), mux(m_load, lit(1, width: 6), _mc_step_3))
  end

  sequential clock: :clk do
    mc_cmdex_last <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(micro_ready, micro_cmdex, mux(exc_init, lit(0, width: 4), mc_cmdex_last)))
  end

  behavior do
    micro_busy <= (rd_busy | m_overlay)
    micro_ready <= ((~micro_reset) & (((~m_overlay) & dec_ready) | (m_overlay & (~rd_busy))))
    m_load <= (dec_ready & dec_is_complex)
    m_overlay <= (mc_cmd != lit(0, width: 7))
    task_start <= (((micro_cmd == lit(102, width: 7)) & (micro_cmdex == lit(1, width: 4))) & micro_ready)
    micro_operand_32bit <= mux(m_overlay, mc_operand_32bit, dec_operand_32bit)
    micro_address_32bit <= mux(m_overlay, mc_address_32bit, dec_address_32bit)
    micro_prefix_group_1_rep <= mux(m_overlay, mc_prefix_group_1_rep, dec_prefix_group_1_rep)
    micro_prefix_group_1_lock <= mux(m_overlay, mc_prefix_group_1_lock, dec_prefix_group_1_lock)
    micro_prefix_group_2_seg <= mux(m_overlay, mc_prefix_group_2_seg, dec_prefix_group_2_seg)
    micro_prefix_2byte <= mux(m_overlay, mc_prefix_2byte, dec_prefix_2byte)
    micro_decoder <= mux(m_overlay, mc_decoder, decoder[87..0])
    micro_modregrm_len <= mux(m_overlay, mc_modregrm_len, dec_modregrm_len)
    micro_is_8bit <= mux(m_overlay, mc_is_8bit, dec_is_8bit)
    micro_cmd <= mux(exc_load, mc_cmd, mux(m_overlay, mc_cmd_current, dec_cmd))
    micro_cmdex <= mux(exc_load, mc_cmdex, mux(m_overlay, mc_cmdex_current, dec_cmdex))
    micro_consumed <= mux(task_start, lit(0, width: 4), mux(exc_load, lit(0, width: 4), mux(m_overlay, mc_consumed, dec_consumed)))
    micro_eip <= mux(task_start, task_eip, mux(exc_load, exc_eip, mux(m_overlay, mc_eip, dec_eip)))
    _unused_ok <= reduce_and(cat(lit(0, width: 1), decoder[95..88], lit(0, width: 1)))
  end
end

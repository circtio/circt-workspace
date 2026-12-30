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

# ao486/pipeline/decode.v:29 (fixed configuration)
class Decode < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "decode"
  end

  input :clk
  input :rst_n
  input :dec_reset
  input :cs_cache, width: 64
  input :protected_mode
  input :pr_reset
  input :prefetch_eip, width: 32
  output :eip, width: 32
  input :fetch_valid, width: 4
  input :fetch, width: 64
  input :fetch_limit
  input :fetch_page_fault
  output :dec_acceptable, width: 4
  output :dec_gp_fault
  output :dec_ud_fault
  output :dec_pf_fault
  input :micro_busy
  output :dec_ready
  output :decoder, width: 96
  output :dec_eip, width: 32
  output :dec_operand_32bit
  output :dec_address_32bit
  output :dec_prefix_group_1_rep, width: 2
  output :dec_prefix_group_1_lock
  output :dec_prefix_group_2_seg, width: 3
  output :dec_prefix_2byte
  output :dec_consumed, width: 4
  output :dec_modregrm_len, width: 3
  output :dec_is_8bit
  output :dec_cmd, width: 7
  output :dec_cmdex, width: 4
  output :dec_is_complex

  wire :enable
  wire :instr_prefix
  wire :instr_finished
  wire :stop
  wire :consume_count, width: 4
  wire :gp_fault
  wire :pf_fault
  wire :is_prefix
  wire :decoder_count, width: 4
  wire :consume_one
  wire :consume_one_one
  wire :consume_one_two
  wire :consume_one_three
  wire :consume_call_jmp_imm
  wire :consume_modregrm_one
  wire :consume_one_imm
  wire :consume_modregrm_imm
  wire :consume_mem_offset
  wire :gp_fault_last
  wire :pf_fault_last
  wire :dec_ready_one
  wire :dec_ready_one_one
  wire :dec_ready_one_two
  wire :dec_ready_one_three
  wire :dec_ready_2byte_one
  wire :dec_ready_modregrm_one
  wire :dec_ready_2byte_modregrm
  wire :dec_ready_call_jmp_imm
  wire :dec_ready_one_imm
  wire :dec_ready_2byte_imm
  wire :dec_ready_mem_offset
  wire :dec_ready_modregrm_imm
  wire :dec_ready_2byte_modregrm_imm
  wire :consume_count_local, width: 4
  wire :dec_is_modregrm
  wire :prefix_count, width: 4
  wire :prefix_group_1_lock
  wire :dec_exception_ud

  instance :decode_ready_inst, DecodeReady
  port :enable => [:decode_ready_inst, :enable]
  port :is_prefix => [:decode_ready_inst, :is_prefix]
  port :decoder_count => [:decode_ready_inst, :decoder_count]
  port :decoder => [:decode_ready_inst, :decoder]
  port :dec_operand_32bit => [:decode_ready_inst, :dec_operand_32bit]
  port :dec_address_32bit => [:decode_ready_inst, :dec_address_32bit]
  port :dec_prefix_2byte => [:decode_ready_inst, :dec_prefix_2byte]
  port :dec_modregrm_len => [:decode_ready_inst, :dec_modregrm_len]
  port [:decode_ready_inst, :dec_ready_one] => :dec_ready_one
  port [:decode_ready_inst, :dec_ready_one_one] => :dec_ready_one_one
  port [:decode_ready_inst, :dec_ready_one_two] => :dec_ready_one_two
  port [:decode_ready_inst, :dec_ready_one_three] => :dec_ready_one_three
  port [:decode_ready_inst, :dec_ready_2byte_one] => :dec_ready_2byte_one
  port [:decode_ready_inst, :dec_ready_modregrm_one] => :dec_ready_modregrm_one
  port [:decode_ready_inst, :dec_ready_2byte_modregrm] => :dec_ready_2byte_modregrm
  port [:decode_ready_inst, :dec_ready_call_jmp_imm] => :dec_ready_call_jmp_imm
  port [:decode_ready_inst, :dec_ready_one_imm] => :dec_ready_one_imm
  port [:decode_ready_inst, :dec_ready_2byte_imm] => :dec_ready_2byte_imm
  port [:decode_ready_inst, :dec_ready_mem_offset] => :dec_ready_mem_offset
  port [:decode_ready_inst, :dec_ready_modregrm_imm] => :dec_ready_modregrm_imm
  port [:decode_ready_inst, :dec_ready_2byte_modregrm_imm] => :dec_ready_2byte_modregrm_imm
  port :consume_one => [:decode_ready_inst, :consume_one]
  port :consume_one_one => [:decode_ready_inst, :consume_one_one]
  port :consume_one_two => [:decode_ready_inst, :consume_one_two]
  port :consume_one_three => [:decode_ready_inst, :consume_one_three]
  port :consume_call_jmp_imm => [:decode_ready_inst, :consume_call_jmp_imm]
  port :consume_modregrm_one => [:decode_ready_inst, :consume_modregrm_one]
  port :consume_one_imm => [:decode_ready_inst, :consume_one_imm]
  port :consume_modregrm_imm => [:decode_ready_inst, :consume_modregrm_imm]
  port :consume_mem_offset => [:decode_ready_inst, :consume_mem_offset]
  port [:decode_ready_inst, :consume_count_local] => :consume_count_local
  port [:decode_ready_inst, :dec_is_modregrm] => :dec_is_modregrm

  instance :decode_prefix_inst, DecodePrefix
  port :clk => [:decode_prefix_inst, :clk]
  port :rst_n => [:decode_prefix_inst, :rst_n]
  port :cs_cache => [:decode_prefix_inst, :cs_cache]
  port :dec_is_modregrm => [:decode_prefix_inst, :dec_is_modregrm]
  port :decoder => [:decode_prefix_inst, :decoder]
  port :instr_prefix => [:decode_prefix_inst, :instr_prefix]
  port :instr_finished => [:decode_prefix_inst, :instr_finished]
  port [:decode_prefix_inst, :dec_operand_32bit] => :dec_operand_32bit
  port [:decode_prefix_inst, :dec_address_32bit] => :dec_address_32bit
  port [:decode_prefix_inst, :dec_prefix_group_1_rep] => :dec_prefix_group_1_rep
  port [:decode_prefix_inst, :dec_prefix_group_1_lock] => :dec_prefix_group_1_lock
  port [:decode_prefix_inst, :dec_prefix_group_2_seg] => :dec_prefix_group_2_seg
  port [:decode_prefix_inst, :dec_prefix_2byte] => :dec_prefix_2byte
  port [:decode_prefix_inst, :dec_modregrm_len] => :dec_modregrm_len
  port [:decode_prefix_inst, :prefix_count] => :prefix_count
  port [:decode_prefix_inst, :is_prefix] => :is_prefix
  port [:decode_prefix_inst, :prefix_group_1_lock] => :prefix_group_1_lock

  instance :decode_regs_inst, DecodeRegs
  port :clk => [:decode_regs_inst, :clk]
  port :rst_n => [:decode_regs_inst, :rst_n]
  port :dec_reset => [:decode_regs_inst, :dec_reset]
  port :fetch_valid => [:decode_regs_inst, :fetch_valid]
  port :fetch => [:decode_regs_inst, :fetch]
  port :prefix_count => [:decode_regs_inst, :prefix_count]
  port :consume_count => [:decode_regs_inst, :consume_count]
  port [:decode_regs_inst, :dec_acceptable] => :dec_acceptable
  port [:decode_regs_inst, :decoder] => :decoder
  port [:decode_regs_inst, :decoder_count] => :decoder_count

  instance :decode_commands_inst, DecodeCommands
  port :protected_mode => [:decode_commands_inst, :protected_mode]
  port :dec_ready_one => [:decode_commands_inst, :dec_ready_one]
  port :dec_ready_one_one => [:decode_commands_inst, :dec_ready_one_one]
  port :dec_ready_one_two => [:decode_commands_inst, :dec_ready_one_two]
  port :dec_ready_one_three => [:decode_commands_inst, :dec_ready_one_three]
  port :dec_ready_2byte_one => [:decode_commands_inst, :dec_ready_2byte_one]
  port :dec_ready_modregrm_one => [:decode_commands_inst, :dec_ready_modregrm_one]
  port :dec_ready_2byte_modregrm => [:decode_commands_inst, :dec_ready_2byte_modregrm]
  port :dec_ready_call_jmp_imm => [:decode_commands_inst, :dec_ready_call_jmp_imm]
  port :dec_ready_one_imm => [:decode_commands_inst, :dec_ready_one_imm]
  port :dec_ready_2byte_imm => [:decode_commands_inst, :dec_ready_2byte_imm]
  port :dec_ready_mem_offset => [:decode_commands_inst, :dec_ready_mem_offset]
  port :dec_ready_modregrm_imm => [:decode_commands_inst, :dec_ready_modregrm_imm]
  port :dec_ready_2byte_modregrm_imm => [:decode_commands_inst, :dec_ready_2byte_modregrm_imm]
  port :decoder => [:decode_commands_inst, :decoder]
  port :prefix_group_1_lock => [:decode_commands_inst, :prefix_group_1_lock]
  port :dec_prefix_group_1_rep => [:decode_commands_inst, :dec_prefix_group_1_rep]
  port :dec_prefix_2byte => [:decode_commands_inst, :dec_prefix_2byte]
  port [:decode_commands_inst, :consume_one] => :consume_one
  port [:decode_commands_inst, :consume_one_one] => :consume_one_one
  port [:decode_commands_inst, :consume_one_two] => :consume_one_two
  port [:decode_commands_inst, :consume_one_three] => :consume_one_three
  port [:decode_commands_inst, :consume_call_jmp_imm] => :consume_call_jmp_imm
  port [:decode_commands_inst, :consume_modregrm_one] => :consume_modregrm_one
  port [:decode_commands_inst, :consume_one_imm] => :consume_one_imm
  port [:decode_commands_inst, :consume_modregrm_imm] => :consume_modregrm_imm
  port [:decode_commands_inst, :consume_mem_offset] => :consume_mem_offset
  port [:decode_commands_inst, :dec_exception_ud] => :dec_exception_ud
  port [:decode_commands_inst, :dec_is_8bit] => :dec_is_8bit
  port [:decode_commands_inst, :dec_cmd] => :dec_cmd
  port [:decode_commands_inst, :dec_cmdex] => :dec_cmdex
  port [:decode_commands_inst, :dec_is_complex] => :dec_is_complex

  sequential clock: :clk do
    gp_fault_last <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), gp_fault)
  end

  sequential clock: :clk do
    _dec_gp_fault_1 = mux(dec_reset, lit(0, width: 1), mux((gp_fault & gp_fault_last), lit(1, width: 1), dec_gp_fault))
    dec_gp_fault <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _dec_gp_fault_1)
  end

  sequential clock: :clk do
    dec_ud_fault <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(dec_reset, lit(0, width: 1), mux(dec_exception_ud, lit(1, width: 1), dec_ud_fault)))
  end

  sequential clock: :clk do
    pf_fault_last <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), pf_fault)
  end

  sequential clock: :clk do
    _dec_pf_fault_2 = mux(dec_reset, lit(0, width: 1), mux((pf_fault & pf_fault_last), lit(1, width: 1), dec_pf_fault))
    dec_pf_fault <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _dec_pf_fault_2)
  end

  sequential clock: :clk do
    eip <= mux((rst_n == lit(0, width: 1)), lit(0xfff0, width: 32), mux(pr_reset, prefetch_eip, mux(dec_ready, dec_eip, eip)))
  end

  behavior do
    enable <= (~stop)
    instr_prefix <= (((enable & (~dec_prefix_2byte)) & is_prefix) & (decoder_count > lit(0, width: 4)))
    dec_ready <= (((((~dec_reset) & enable) & (~instr_prefix)) & (consume_count_local > lit(0, width: 4))) & (~micro_busy))
    instr_finished <= (dec_ready | dec_reset)
    stop <= ((dec_ud_fault | dec_gp_fault) | dec_pf_fault)
    consume_count <= mux(instr_prefix, lit(1, width: 4), mux(dec_reset, lit(0, width: 4), mux(micro_busy, lit(0, width: 4), consume_count_local)))
    dec_consumed <= mux(dec_ready, (consume_count_local + prefix_count).resize(4), lit(0, width: 4))
    gp_fault <= (((enable & (~instr_prefix)) & (consume_count_local == lit(0, width: 4))) & (((fetch_valid == lit(0, width: 4)) & fetch_limit) | (dec_acceptable == lit(0, width: 4))))
    pf_fault <= (((enable & (~instr_prefix)) & (consume_count_local == lit(0, width: 4))) & ((fetch_valid == lit(0, width: 4)) & fetch_page_fault))
    dec_eip <= (eip + cat(lit(0, width: 28), dec_consumed)).resize(32)
  end
end

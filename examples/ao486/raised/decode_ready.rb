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

# ao486/pipeline/decode_ready.v:27 (fixed configuration)
class DecodeReady < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "decode_ready"
  end

  input :enable
  input :is_prefix
  input :decoder_count, width: 4
  input :decoder, width: 96
  input :dec_operand_32bit
  input :dec_address_32bit
  input :dec_prefix_2byte
  input :dec_modregrm_len, width: 3
  output :dec_ready_one
  output :dec_ready_one_one
  output :dec_ready_one_two
  output :dec_ready_one_three
  output :dec_ready_2byte_one
  output :dec_ready_modregrm_one
  output :dec_ready_2byte_modregrm
  output :dec_ready_call_jmp_imm
  output :dec_ready_one_imm
  output :dec_ready_2byte_imm
  output :dec_ready_mem_offset
  output :dec_ready_modregrm_imm
  output :dec_ready_2byte_modregrm_imm
  input :consume_one
  input :consume_one_one
  input :consume_one_two
  input :consume_one_three
  input :consume_call_jmp_imm
  input :consume_modregrm_one
  input :consume_one_imm
  input :consume_modregrm_imm
  input :consume_mem_offset
  output :consume_count_local, width: 4
  output :dec_is_modregrm

  wire :call_jmp_imm_len, width: 3
  wire :one_imm_len, width: 3
  wire :mem_offset_len, width: 3
  wire :modregrm_imm_only_len, width: 3
  wire :modregrm_imm_len, width: 4
  wire :_unused_ok

  behavior do
    dec_is_modregrm <= (consume_modregrm_one | consume_modregrm_imm)
    _call_jmp_imm_len_1 = mux(((decoder[1] == lit(0, width: 1)) & (~dec_operand_32bit)), lit(3, width: 3), lit(5, width: 3))
    _call_jmp_imm_len_2 = mux(((decoder[1] == lit(1, width: 1)) & dec_operand_32bit), lit(7, width: 3), _call_jmp_imm_len_1)
    call_jmp_imm_len <= mux((decoder[1..0] == lit(3, width: 2)), lit(2, width: 3), _call_jmp_imm_len_2)
    _one_imm_len_3 = ((cat(decoder[7..3], lit(0, width: 3)) == lit(176, width: 8)) | (decoder[7..0] == lit(168, width: 8)))
    _one_imm_len_4 = ((_one_imm_len_3 | (decoder[7..0] == lit(106, width: 8))) | (cat(decoder[7..6], decoder[0]) == lit(0, width: 3)))
    one_imm_len <= mux(((~dec_prefix_2byte) & _one_imm_len_4), lit(2, width: 3), mux(dec_operand_32bit, lit(5, width: 3), lit(3, width: 3)))
    mem_offset_len <= mux(dec_address_32bit, lit(5, width: 3), lit(3, width: 3))
    _modregrm_imm_only_len_5 = ((dec_prefix_2byte | (cat(decoder[7..1], lit(0, width: 1)) == lit(192, width: 8))) | (decoder[1..0] == lit(0, width: 2)))
    _modregrm_imm_only_len_6 = ((_modregrm_imm_only_len_5 | (decoder[1..0] == lit(2, width: 2))) | (decoder[2..0] == lit(3, width: 3)))
    modregrm_imm_only_len <= mux(_modregrm_imm_only_len_6, lit(1, width: 3), mux(dec_operand_32bit, lit(4, width: 3), lit(2, width: 3)))
    modregrm_imm_len <= (cat(lit(0, width: 1), dec_modregrm_len) + cat(lit(0, width: 1), modregrm_imm_only_len)).resize(4)
    _consume_count_local_7 = mux(consume_modregrm_imm, modregrm_imm_len, mux(consume_mem_offset, cat(lit(0, width: 1), mem_offset_len), lit(0, width: 4)))
    _consume_count_local_8 = mux(consume_modregrm_one, cat(lit(0, width: 1), dec_modregrm_len), mux(consume_one_imm, cat(lit(0, width: 1), one_imm_len), _consume_count_local_7))
    _consume_count_local_9 = mux(consume_one_three, lit(4, width: 4), mux(consume_call_jmp_imm, cat(lit(0, width: 1), call_jmp_imm_len), _consume_count_local_8))
    _consume_count_local_10 = mux(consume_one_one, lit(2, width: 4), mux(consume_one_two, lit(3, width: 4), _consume_count_local_9))
    consume_count_local <= mux(consume_one, lit(1, width: 4), _consume_count_local_10)
    dec_ready_one <= (((enable & (~is_prefix)) & (~dec_prefix_2byte)) & decoder_count.uge(lit(1, width: 4)))
    dec_ready_one_one <= (((enable & (~is_prefix)) & (~dec_prefix_2byte)) & decoder_count.uge(lit(2, width: 4)))
    dec_ready_one_two <= (((enable & (~is_prefix)) & (~dec_prefix_2byte)) & decoder_count.uge(lit(3, width: 4)))
    dec_ready_one_three <= (((enable & (~is_prefix)) & (~dec_prefix_2byte)) & decoder_count.uge(lit(4, width: 4)))
    dec_ready_2byte_one <= ((enable & dec_prefix_2byte) & decoder_count.uge(lit(1, width: 4)))
    dec_ready_modregrm_one <= (((enable & (~is_prefix)) & (~dec_prefix_2byte)) & decoder_count.uge(cat(lit(0, width: 1), dec_modregrm_len)))
    dec_ready_2byte_modregrm <= ((enable & dec_prefix_2byte) & decoder_count.uge(cat(lit(0, width: 1), dec_modregrm_len)))
    dec_ready_call_jmp_imm <= (((enable & (~is_prefix)) & (~dec_prefix_2byte)) & decoder_count.uge(cat(lit(0, width: 1), call_jmp_imm_len)))
    dec_ready_one_imm <= (((enable & (~is_prefix)) & (~dec_prefix_2byte)) & decoder_count.uge(cat(lit(0, width: 1), one_imm_len)))
    dec_ready_2byte_imm <= ((enable & dec_prefix_2byte) & decoder_count.uge(cat(lit(0, width: 1), one_imm_len)))
    dec_ready_mem_offset <= (((enable & (~is_prefix)) & (~dec_prefix_2byte)) & decoder_count.uge(cat(lit(0, width: 1), mem_offset_len)))
    dec_ready_modregrm_imm <= (((enable & (~is_prefix)) & (~dec_prefix_2byte)) & decoder_count.uge(modregrm_imm_len))
    dec_ready_2byte_modregrm_imm <= ((enable & dec_prefix_2byte) & decoder_count.uge(modregrm_imm_len))
    _unused_ok <= reduce_and(cat(lit(0, width: 1), decoder[95..8], lit(0, width: 1)))
  end
end

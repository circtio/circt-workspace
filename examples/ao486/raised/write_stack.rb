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

# ao486/pipeline/write_stack.v:29 (fixed configuration)
class WriteStack < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "write_stack"
  end

  input :glob_descriptor, width: 64
  input :esp, width: 32
  input :ss_cache, width: 64
  input :ss_base, width: 32
  input :ss_limit, width: 32
  input :glob_desc_base, width: 32
  input :glob_desc_limit, width: 32
  input :wr_operand_16bit
  input :wr_stack_offset, width: 32
  input :wr_new_push_ss_fault_check
  input :wr_push_length_word
  input :wr_push_length_dword
  input :wr_push_ss_fault_check
  output :wr_stack_esp, width: 32
  output :wr_push_linear, width: 32
  output :wr_new_stack_esp, width: 32
  output :wr_new_push_linear, width: 32
  output :wr_push_length, width: 3
  output :wr_push_ss_fault
  output :wr_new_push_ss_fault

  wire :wr_push_length_minus_1, width: 3
  wire :w_new_upper_limit, width: 32
  wire :w_new_push_not_fit
  wire :w_new_push_limit_overflow
  wire :w_upper_limit, width: 32
  wire :w_push_not_fit
  wire :w_push_limit_overflow
  wire :_unused_ok

  behavior do
    wr_stack_esp <= mux(ss_cache[54], wr_stack_offset, cat(esp[31..16], wr_stack_offset[15..0]))
    wr_push_linear <= (ss_base + wr_stack_offset).resize(32)
    wr_push_length <= mux((wr_push_length_word | ((~wr_push_length_dword) & wr_operand_16bit)), lit(2, width: 3), lit(4, width: 3))
    wr_push_length_minus_1 <= (wr_push_length - lit(1, width: 3))
    wr_new_stack_esp <= mux(glob_descriptor[54], wr_stack_offset, cat(esp[31..16], wr_stack_offset[15..0]))
    wr_new_push_linear <= (glob_desc_base + wr_stack_offset).resize(32)
    w_new_upper_limit <= mux(glob_descriptor[54], lit(0xffffffff, width: 32), lit(0xffff, width: 32))
    w_new_push_not_fit <= mux((glob_descriptor[43] | (~glob_descriptor[42])), ((glob_desc_limit - wr_stack_offset) < cat(lit(0, width: 29), wr_push_length_minus_1)), ((w_new_upper_limit - wr_stack_offset) < cat(lit(0, width: 29), wr_push_length_minus_1)))
    _w_new_push_limit_overflow_1 = (((~glob_descriptor[43]) & glob_descriptor[42]) & (wr_stack_offset.ule(glob_desc_limit) | (wr_stack_offset > w_new_upper_limit)))
    w_new_push_limit_overflow <= (((glob_descriptor[43] | (~glob_descriptor[42])) & (wr_stack_offset > glob_desc_limit)) | _w_new_push_limit_overflow_1)
    _wr_new_push_ss_fault_2 = (((glob_descriptor[43] | (~glob_descriptor[41])) | w_new_push_not_fit) | w_new_push_limit_overflow)
    wr_new_push_ss_fault <= (wr_new_push_ss_fault_check & _wr_new_push_ss_fault_2)
    w_upper_limit <= mux(ss_cache[54], lit(0xffffffff, width: 32), lit(0xffff, width: 32))
    w_push_not_fit <= mux((ss_cache[43] | (~ss_cache[42])), ((ss_limit - wr_stack_offset) < cat(lit(0, width: 29), wr_push_length_minus_1)), ((w_upper_limit - wr_stack_offset) < cat(lit(0, width: 29), wr_push_length_minus_1)))
    _w_push_limit_overflow_3 = (((~ss_cache[43]) & ss_cache[42]) & (wr_stack_offset.ule(ss_limit) | (wr_stack_offset > w_upper_limit)))
    w_push_limit_overflow <= (((ss_cache[43] | (~ss_cache[42])) & (wr_stack_offset > ss_limit)) | _w_push_limit_overflow_3)
    wr_push_ss_fault <= (wr_push_ss_fault_check & (w_push_not_fit | w_push_limit_overflow))
    __unused_ok_4 = cat(
      lit(0, width: 1), glob_descriptor[63..55], glob_descriptor[53..44], glob_descriptor[40..0],
      esp[15..0], ss_cache[63..55], ss_cache[53..44], ss_cache[41..0], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_4)
  end
end

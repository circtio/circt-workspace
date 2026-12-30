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

# ao486/pipeline/execute_offset.v:29 (fixed configuration)
class ExecuteOffset < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "execute_offset"
  end

  input :exe_operand_16bit
  input :exe_decoder, width: 40
  input :ebp, width: 32
  input :esp, width: 32
  input :ss_cache, width: 64
  input :glob_descriptor, width: 64
  input :glob_param_1, width: 32
  input :glob_param_3, width: 32
  input :glob_param_4, width: 32
  input :exe_address_effective, width: 32
  input :wr_stack_offset, width: 32
  input :offset_ret_far_se
  input :offset_new_stack
  input :offset_new_stack_minus
  input :offset_new_stack_continue
  input :offset_leave
  input :offset_pop
  input :offset_enter_last
  input :offset_ret
  input :offset_iret_glob_param_4
  input :offset_iret
  input :offset_ret_imm
  input :offset_esp
  input :offset_call
  input :offset_call_keep
  input :offset_call_int_same_first
  input :offset_call_int_same_next
  input :offset_int_real
  input :offset_int_real_next
  input :offset_task
  output :exe_stack_offset, width: 32
  output :exe_enter_offset, width: 32

  wire :e_pop_offset, width: 32
  wire :e_push_offset, width: 32
  wire :e_task_switch_error_push, width: 32
  wire :e_push_real_int_offset, width: 32
  wire :e_leave_offset, width: 32
  wire :e_ret_offset, width: 32
  wire :e_iret_offset, width: 32
  wire :e_push_offset_for_call_int, width: 32
  wire :e_temp_esp_real_int, width: 32
  wire :e_temp_esp, width: 32
  wire :e_push_offset_for_call_2_int, width: 32
  wire :e_final_offset, width: 32
  wire :e_new_stack_final_offset, width: 32
  wire :_unused_ok

  behavior do
    e_pop_offset <= mux(exe_operand_16bit, (esp + lit(2, width: 32)).resize(32), (esp + lit(4, width: 32)).resize(32))
    e_push_offset <= mux(exe_operand_16bit, (esp - lit(2, width: 32)), (esp - lit(4, width: 32)))
    e_task_switch_error_push <= mux((~glob_param_3[17]), (esp - lit(2, width: 32)), (esp - lit(4, width: 32)))
    e_push_real_int_offset <= (esp - lit(2, width: 32))
    e_leave_offset <= mux(exe_operand_16bit, (ebp + lit(2, width: 32)).resize(32), (ebp + lit(4, width: 32)).resize(32))
    _e_ret_offset_1 = ((esp + lit(2, width: 32)).resize(32) + cat((exe_decoder[23] & offset_ret_far_se).replicate(16), exe_decoder[23..8])).resize(32)
    e_ret_offset <= mux(exe_operand_16bit, _e_ret_offset_1, ((esp + lit(4, width: 32)).resize(32) + cat(lit(0, width: 16), exe_decoder[23..8])).resize(32))
    e_iret_offset <= mux(exe_operand_16bit, (esp + lit(6, width: 32)).resize(32), (esp + lit(12, width: 32)).resize(32))
    e_push_offset_for_call_int <= mux((~glob_param_1[19]), (esp - lit(2, width: 32)), (esp - lit(4, width: 32)))
    e_temp_esp_real_int <= (wr_stack_offset - lit(2, width: 32))
    e_temp_esp <= mux(exe_operand_16bit, (wr_stack_offset - lit(2, width: 32)), (wr_stack_offset - lit(4, width: 32)))
    e_push_offset_for_call_2_int <= mux((~glob_param_1[19]), (wr_stack_offset - lit(2, width: 32)), (wr_stack_offset - lit(4, width: 32)))
    _e_final_offset_2 = mux(offset_int_real_next, e_temp_esp_real_int, mux(offset_task, e_task_switch_error_push, e_push_offset))
    _e_final_offset_3 = mux(offset_call_int_same_next, e_push_offset_for_call_2_int, mux(offset_int_real, e_push_real_int_offset, _e_final_offset_2))
    _e_final_offset_4 = mux(offset_call_keep, wr_stack_offset, mux(offset_call_int_same_first, e_push_offset_for_call_int, _e_final_offset_3))
    _e_final_offset_5 = mux(offset_ret_imm, (glob_param_4 + cat(lit(0, width: 16), exe_decoder[23..8])).resize(32), mux(offset_esp, esp, mux(offset_call, e_temp_esp, _e_final_offset_4)))
    _e_final_offset_6 = mux(offset_ret, e_ret_offset, mux(offset_iret, e_iret_offset, mux(offset_iret_glob_param_4, glob_param_4, _e_final_offset_5)))
    e_final_offset <= mux(offset_leave, e_leave_offset, mux(offset_pop, e_pop_offset, mux(offset_enter_last, exe_address_effective, _e_final_offset_6)))
    _e_new_stack_final_offset_7 = mux((~glob_param_3[19]), (wr_stack_offset - lit(2, width: 32)), (wr_stack_offset - lit(4, width: 32)))
    _e_new_stack_final_offset_8 = mux((offset_new_stack_minus & (~glob_param_3[19])), (glob_param_4 - lit(2, width: 32)), mux(offset_new_stack_minus, (glob_param_4 - lit(4, width: 32)), _e_new_stack_final_offset_7))
    e_new_stack_final_offset <= mux(offset_new_stack, glob_param_4, _e_new_stack_final_offset_8)
    _exe_stack_offset_9 = (((offset_new_stack | offset_new_stack_minus) | offset_new_stack_continue) & glob_descriptor[54])
    _exe_stack_offset_10 = mux(((offset_new_stack | offset_new_stack_minus) | offset_new_stack_continue), cat(lit(0, width: 16), e_new_stack_final_offset[15..0]), mux(ss_cache[54], e_final_offset, cat(lit(0, width: 16), e_final_offset[15..0])))
    exe_stack_offset <= mux(_exe_stack_offset_9, e_new_stack_final_offset, _exe_stack_offset_10)
    exe_enter_offset <= mux(ss_cache[54], e_push_offset, cat(esp[31..16], e_push_offset[15..0]))
    __unused_ok_11 = cat(
      lit(0, width: 1), exe_decoder[39..24], exe_decoder[7..0], ss_cache[63..55], ss_cache[53..0],
      glob_descriptor[63..55], glob_descriptor[53..0], glob_param_1[31..20], glob_param_1[18..0],
      glob_param_3[31..20], glob_param_3[18], glob_param_3[16..0], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_11)
  end
end

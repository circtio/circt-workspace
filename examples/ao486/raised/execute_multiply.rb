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

# ao486/pipeline/execute_multiply.v:29 (fixed configuration)
class ExecuteMultiply < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "execute_multiply"
  end

  input :clk
  input :rst_n
  input :exe_reset
  input :exe_cmd, width: 7
  input :exe_is_8bit
  input :exe_operand_16bit
  input :exe_operand_32bit
  input :src, width: 32
  input :dst, width: 32
  output :mult_result, width: 66
  output :mult_busy
  output :exe_mult_overflow

  wire :mult_start
  wire :mult_counter, width: 2
  wire :mult_a, width: 33
  wire :mult_b, width: 33

  instance :mult_inst, SimpleMult, widtha: 33, widthb: 33, widthp: 66
  port :clk => [:mult_inst, :clk]
  port :mult_a => [:mult_inst, :a]
  port :mult_b => [:mult_inst, :b]
  port [:mult_inst, :out] => :mult_result

  sequential clock: :clk do
    _mult_counter_1 = mux(mult_start, lit(2, width: 2), mux((mult_counter != lit(0, width: 2)), (mult_counter - lit(1, width: 2)), mult_counter))
    mult_counter <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), mux(exe_reset, lit(0, width: 2), _mult_counter_1))
  end

  behavior do
    _mult_start_2 = (((exe_cmd == lit(54, width: 7)) | (exe_cmd == lit(59, width: 7))) | (exe_cmd == lit(31, width: 7)))
    mult_start <= ((mult_counter == lit(0, width: 2)) & _mult_start_2)
    mult_busy <= (mult_counter != lit(1, width: 2))
    _mult_a_3 = mux(exe_operand_16bit, cat(((exe_cmd == lit(54, width: 7)) & src[15]).replicate(17), src[15..0]), cat(((exe_cmd == lit(54, width: 7)) & src[31]), src))
    mult_a <= mux(exe_is_8bit, cat(((exe_cmd == lit(54, width: 7)) & src[7]).replicate(25), src[7..0]), _mult_a_3)
    _mult_b_4 = mux(exe_operand_16bit, cat(((exe_cmd == lit(54, width: 7)) & dst[15]).replicate(17), dst[15..0]), cat(((exe_cmd == lit(54, width: 7)) & dst[31]), dst))
    _mult_b_5 = mux(exe_is_8bit, cat(((exe_cmd == lit(54, width: 7)) & dst[7]).replicate(25), dst[7..0]), _mult_b_4)
    mult_b <= mux((exe_cmd == lit(31, width: 7)), cat(lit(0, width: 25), dst[15..8]), _mult_b_5)
    _exe_mult_overflow_6 = (exe_is_8bit & (mult_result[65..8] != ((exe_cmd == lit(54, width: 7)) & mult_result[7]).replicate(58)))
    _exe_mult_overflow_7 = (exe_operand_16bit & (mult_result[65..16] != ((exe_cmd == lit(54, width: 7)) & mult_result[15]).replicate(50)))
    _exe_mult_overflow_8 = (exe_operand_32bit & (mult_result[65..32] != ((exe_cmd == lit(54, width: 7)) & mult_result[31]).replicate(34)))
    exe_mult_overflow <= ((_exe_mult_overflow_6 | _exe_mult_overflow_7) | _exe_mult_overflow_8)
  end
end

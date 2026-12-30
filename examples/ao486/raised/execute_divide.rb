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

# ao486/pipeline/execute_divide.v:29 (fixed configuration)
class ExecuteDivide < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "execute_divide"
  end

  input :clk
  input :rst_n
  input :exe_reset
  input :exe_ready
  input :exe_is_8bit
  input :exe_operand_16bit
  input :exe_operand_32bit
  input :exe_cmd, width: 7
  input :eax, width: 32
  input :edx, width: 32
  input :src, width: 32
  output :div_busy
  output :exe_div_exception
  output :div_result_quotient, width: 32
  output :div_result_remainder, width: 32

  wire :div_start
  wire :div_working
  wire :div_exception_min_int
  wire :div_exception_zero
  wire :div_overflow_waiting
  wire :div_counter, width: 6
  wire :div_one_time
  wire :div_numer, width: 65
  wire :div_denom, width: 33
  wire :div_denom_neg, width: 33
  wire :div_diff, width: 65
  wire :div_dividend, width: 64
  wire :div_divisor, width: 64
  wire :div_quotient, width: 33
  wire :div_quotient_neg
  wire :div_remainder_neg
  wire :div_overflow_8bit
  wire :div_overflow_16bit
  wire :div_overflow_32bit
  wire :div_overflow
  wire :_unused_ok

  sequential clock: :clk do
    _div_one_time_1 = mux(exe_ready, lit(0, width: 1), mux((div_counter > lit(1, width: 6)), lit(1, width: 1), div_one_time))
    div_one_time <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(exe_reset, lit(0, width: 1), _div_one_time_1))
  end

  sequential clock: :clk do
    _div_overflow_waiting_2 = mux(exe_reset, lit(0, width: 1), mux(((div_counter == lit(1, width: 6)) & div_overflow), lit(1, width: 1), div_overflow_waiting))
    div_overflow_waiting <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _div_overflow_waiting_2)
  end

  sequential clock: :clk do
    _div_counter_3 = mux((div_start & exe_operand_32bit), lit(34, width: 6), mux((div_counter != lit(0, width: 6)), (div_counter - lit(1, width: 6)), div_counter))
    _div_counter_4 = mux((div_start & exe_is_8bit), lit(10, width: 6), mux((div_start & exe_operand_16bit), lit(18, width: 6), _div_counter_3))
    div_counter <= mux((rst_n == lit(0, width: 1)), lit(0, width: 6), mux(exe_reset, lit(0, width: 6), _div_counter_4))
  end

  sequential clock: :clk do
    _div_dividend_5 = mux((div_start & (div_numer[64] == lit(1, width: 1))), (lit(0, width: 64) - div_numer[63..0]), mux((div_working & (div_diff[64] == lit(0, width: 1))), div_diff[63..0], div_dividend))
    div_dividend <= mux((rst_n == lit(0, width: 1)), lit(0, width: 64), mux((div_start & (div_numer[64] == lit(0, width: 1))), div_numer[63..0], _div_dividend_5))
  end

  sequential clock: :clk do
    _div_divisor_6 = mux(((div_start & (div_denom[32] == lit(1, width: 1))) & exe_operand_32bit), cat(div_denom_neg[31..0], lit(0, width: 32)), mux(div_working, cat(lit(0, width: 1), div_divisor[63..1]), div_divisor))
    _div_divisor_7 = mux(((div_start & (div_denom[32] == lit(0, width: 1))) & exe_operand_32bit), cat(div_denom[31..0], lit(0, width: 32)), _div_divisor_6)
    _div_divisor_8 = mux(((div_start & (div_denom[32] == lit(1, width: 1))) & exe_operand_16bit), cat(lit(0, width: 32), div_denom_neg[15..0], lit(0, width: 16)), _div_divisor_7)
    _div_divisor_9 = mux(((div_start & (div_denom[32] == lit(0, width: 1))) & exe_operand_16bit), cat(lit(0, width: 32), div_denom[15..0], lit(0, width: 16)), _div_divisor_8)
    _div_divisor_10 = mux(((div_start & (div_denom[32] == lit(1, width: 1))) & exe_is_8bit), cat(lit(0, width: 48), div_denom_neg[7..0], lit(0, width: 8)), _div_divisor_9)
    _div_divisor_11 = mux(((div_start & (div_denom[32] == lit(0, width: 1))) & exe_is_8bit), cat(lit(0, width: 48), div_denom[7..0], lit(0, width: 8)), _div_divisor_10)
    div_divisor <= mux((rst_n == lit(0, width: 1)), lit(0, width: 64), _div_divisor_11)
  end

  sequential clock: :clk do
    _div_quotient_12 = mux((div_working & (div_diff[64] == lit(1, width: 1))), cat(div_quotient[31..0], lit(0, width: 1)), div_quotient)
    _div_quotient_13 = mux((div_working & (div_diff[64] == lit(0, width: 1))), cat(div_quotient[31..0], lit(1, width: 1)), _div_quotient_12)
    div_quotient <= mux((rst_n == lit(0, width: 1)), lit(0, width: 33), mux(div_start, lit(0, width: 33), _div_quotient_13))
  end

  behavior do
    exe_div_exception <= ((div_exception_zero | div_exception_min_int) | div_overflow_waiting)
    _div_start_14 = (((exe_cmd == lit(43, width: 7)) | (exe_cmd == lit(42, width: 7))) | (exe_cmd == lit(32, width: 7)))
    div_start <= ((((~exe_div_exception) & (~div_one_time)) & (div_counter == lit(0, width: 6))) & _div_start_14)
    div_working <= (div_counter > lit(1, width: 6))
    div_busy <= ((div_counter != lit(0, width: 6)) | (~div_one_time))
    _div_exception_min_int_15 = ((((~exe_is_8bit) & exe_operand_16bit) & (edx[15..0] == lit(0x8000, width: 16))) & (eax[15..0] == lit(0, width: 16)))
    _div_exception_min_int_16 = ((((~exe_is_8bit) & exe_operand_32bit) & (edx == lit(0x80000000, width: 32))) & (eax == lit(0, width: 32)))
    _div_exception_min_int_17 = (((exe_is_8bit & (eax[15..0] == lit(0x8000, width: 16))) | _div_exception_min_int_15) | _div_exception_min_int_16)
    div_exception_min_int <= (((div_counter == lit(0, width: 6)) & (exe_cmd == lit(43, width: 7))) & _div_exception_min_int_17)
    _div_exception_zero_18 = ((exe_is_8bit & (src[7..0] == lit(0, width: 8))) | (exe_operand_16bit & (src[15..0] == lit(0, width: 16))))
    div_exception_zero <= (((div_counter == lit(0, width: 6)) & _div_start_14) & (_div_exception_zero_18 | (exe_operand_32bit & (src == lit(0, width: 32)))))
    _div_numer_19 = mux(exe_operand_16bit, cat(((exe_cmd == lit(43, width: 7)) & edx[15]).replicate(33), edx[15..0], eax[15..0]), cat(((exe_cmd == lit(43, width: 7)) & edx[31]), edx, eax))
    _div_numer_20 = mux(exe_is_8bit, cat(((exe_cmd == lit(43, width: 7)) & eax[15]).replicate(49), eax[15..0]), _div_numer_19)
    div_numer <= mux((exe_cmd == lit(32, width: 7)), cat(lit(0, width: 57), eax[7..0]), _div_numer_20)
    _div_denom_21 = mux(exe_operand_16bit, cat(((exe_cmd == lit(43, width: 7)) & src[15]).replicate(17), src[15..0]), cat(((exe_cmd == lit(43, width: 7)) & src[31]), src))
    div_denom <= mux(exe_is_8bit, cat(((exe_cmd == lit(43, width: 7)) & src[7]).replicate(25), src[7..0]), _div_denom_21)
    div_denom_neg <= (lit(0, width: 33) - div_denom)
    div_diff <= (div_dividend.resize(65) - div_divisor.resize(65))
    div_quotient_neg <= (div_numer[64] ^ div_denom[32])
    div_remainder_neg <= div_numer[64]
    _div_overflow_8bit_22 = (((~div_quotient_neg) & (div_quotient[8..7] != lit(0, width: 2))) | (div_quotient_neg & (div_quotient[8..0] > lit(128, width: 9))))
    div_overflow_8bit <= (((exe_cmd == lit(43, width: 7)) & _div_overflow_8bit_22) | ((exe_cmd != lit(43, width: 7)) & div_quotient[8]))
    _div_overflow_16bit_23 = (((~div_quotient_neg) & (div_quotient[16..15] != lit(0, width: 2))) | (div_quotient_neg & (div_quotient[16..0] > lit(0x8000, width: 17))))
    div_overflow_16bit <= (((exe_cmd == lit(43, width: 7)) & _div_overflow_16bit_23) | ((exe_cmd != lit(43, width: 7)) & div_quotient[16]))
    _div_overflow_32bit_24 = (((~div_quotient_neg) & (div_quotient[32..31] != lit(0, width: 2))) | (div_quotient_neg & (div_quotient > lit(0x80000000, width: 33))))
    div_overflow_32bit <= (((exe_cmd == lit(43, width: 7)) & _div_overflow_32bit_24) | ((exe_cmd != lit(43, width: 7)) & div_quotient[32]))
    _div_overflow_25 = (((exe_is_8bit & div_overflow_8bit) | (exe_operand_16bit & div_overflow_16bit)) | (exe_operand_32bit & div_overflow_32bit))
    div_overflow <= (((exe_cmd == lit(43, width: 7)) | (exe_cmd == lit(42, width: 7))) & _div_overflow_25)
    div_result_quotient <= mux(div_quotient_neg, (lit(0, width: 32) - div_quotient[31..0]), div_quotient[31..0])
    div_result_remainder <= mux(div_remainder_neg, (lit(0, width: 32) - div_dividend[31..0]), div_dividend[31..0])
    _unused_ok <= reduce_and(cat(lit(0, width: 1), div_denom_neg[32], lit(0, width: 1)))
  end
end

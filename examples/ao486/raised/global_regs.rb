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

# ao486/global_regs.v:29 (fixed configuration)
class GlobalRegs < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "global_regs"
  end

  input :clk
  input :rst_n
  input :glob_param_1_set
  input :glob_param_1_value, width: 32
  input :glob_param_2_set
  input :glob_param_2_value, width: 32
  input :glob_param_3_set
  input :glob_param_3_value, width: 32
  input :glob_param_4_set
  input :glob_param_4_value, width: 32
  input :glob_param_5_set
  input :glob_param_5_value, width: 32
  input :glob_descriptor_set
  input :glob_descriptor_value, width: 64
  input :glob_descriptor_2_set
  input :glob_descriptor_2_value, width: 64
  output :glob_param_1, width: 32
  output :glob_param_2, width: 32
  output :glob_param_3, width: 32
  output :glob_param_4, width: 32
  output :glob_param_5, width: 32
  output :glob_descriptor, width: 64
  output :glob_descriptor_2, width: 64
  output :glob_desc_base, width: 32
  output :glob_desc_limit, width: 32
  output :glob_desc_2_limit, width: 32

  sequential clock: :clk do
    glob_param_1 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(glob_param_1_set, glob_param_1_value, glob_param_1))
  end

  sequential clock: :clk do
    glob_param_2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(glob_param_2_set, glob_param_2_value, glob_param_2))
  end

  sequential clock: :clk do
    glob_param_3 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(glob_param_3_set, glob_param_3_value, glob_param_3))
  end

  sequential clock: :clk do
    glob_param_4 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(glob_param_4_set, glob_param_4_value, glob_param_4))
  end

  sequential clock: :clk do
    glob_param_5 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(glob_param_5_set, glob_param_5_value, glob_param_5))
  end

  sequential clock: :clk do
    glob_descriptor <= mux((rst_n == lit(0, width: 1)), lit(0, width: 64), mux(glob_descriptor_set, glob_descriptor_value, glob_descriptor))
  end

  sequential clock: :clk do
    glob_descriptor_2 <= mux((rst_n == lit(0, width: 1)), lit(0, width: 64), mux(glob_descriptor_2_set, glob_descriptor_2_value, glob_descriptor_2))
  end

  behavior do
    glob_desc_limit <= mux(glob_descriptor[55], cat(glob_descriptor[51..48], glob_descriptor[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), glob_descriptor[51..48], glob_descriptor[15..0]))
    glob_desc_base <= cat(glob_descriptor[63..56], glob_descriptor[39..16])
    glob_desc_2_limit <= mux(glob_descriptor_2[55], cat(glob_descriptor_2[51..48], glob_descriptor_2[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), glob_descriptor_2[51..48], glob_descriptor_2[15..0]))
  end
end

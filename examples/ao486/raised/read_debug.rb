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

# ao486/pipeline/read_debug.v:29 (fixed configuration)
class ReadDebug < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "read_debug"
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
  input :rd_ready
  input :read_do
  input :read_address, width: 32
  input :read_length, width: 4
  output :rd_debug_read, width: 4

  wire :rd_debug_trigger
  wire :rd_debug_linear, width: 32
  wire :rd_debug_length, width: 4
  wire :rd_debug_linear_last, width: 32
  wire :rd_debug_b0_trigger
  wire :rd_debug_b1_trigger
  wire :rd_debug_b2_trigger
  wire :rd_debug_b3_trigger
  wire :rd_debug_b0_reg
  wire :rd_debug_b1_reg
  wire :rd_debug_b2_reg
  wire :rd_debug_b3_reg
  wire :_unused_ok

  sequential clock: :clk do
    rd_debug_trigger <= read_do
  end

  sequential clock: :clk do
    rd_debug_linear <= read_address
  end

  sequential clock: :clk do
    rd_debug_length <= read_length
  end

  sequential clock: :clk do
    rd_debug_b0_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(rd_ready, lit(0, width: 1), mux(rd_debug_b0_trigger, lit(1, width: 1), rd_debug_b0_reg)))
  end

  sequential clock: :clk do
    rd_debug_b1_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(rd_ready, lit(0, width: 1), mux(rd_debug_b1_trigger, lit(1, width: 1), rd_debug_b1_reg)))
  end

  sequential clock: :clk do
    rd_debug_b2_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(rd_ready, lit(0, width: 1), mux(rd_debug_b2_trigger, lit(1, width: 1), rd_debug_b2_reg)))
  end

  sequential clock: :clk do
    rd_debug_b3_reg <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(rd_ready, lit(0, width: 1), mux(rd_debug_b3_trigger, lit(1, width: 1), rd_debug_b3_reg)))
  end

  behavior do
    rd_debug_linear_last <= ((rd_debug_linear + cat(lit(0, width: 28), rd_debug_length)).resize(32) - lit(1, width: 32))
    rd_debug_read <= cat(
      (rd_debug_b3_trigger | rd_debug_b3_reg), (rd_debug_b2_trigger | rd_debug_b2_reg),
      (rd_debug_b1_trigger | rd_debug_b1_reg), (rd_debug_b0_trigger | rd_debug_b0_reg)
    )
    _rd_debug_b0_trigger_1 = ((rd_debug_trigger & (dr7[17..16] == lit(3, width: 2))) & rd_debug_linear.ule(cat(dr0[31..3], (dr0[2..0] | (~debug_len0)))))
    rd_debug_b0_trigger <= (_rd_debug_b0_trigger_1 & rd_debug_linear_last.uge(cat(dr0[31..3], (dr0[2..0] & debug_len0))))
    _rd_debug_b1_trigger_2 = ((rd_debug_trigger & (dr7[21..20] == lit(3, width: 2))) & rd_debug_linear.ule(cat(dr1[31..3], (dr1[2..0] | (~debug_len1)))))
    rd_debug_b1_trigger <= (_rd_debug_b1_trigger_2 & rd_debug_linear_last.uge(cat(dr1[31..3], (dr1[2..0] & debug_len1))))
    _rd_debug_b2_trigger_3 = ((rd_debug_trigger & (dr7[25..24] == lit(3, width: 2))) & rd_debug_linear.ule(cat(dr2[31..3], (dr2[2..0] | (~debug_len2)))))
    rd_debug_b2_trigger <= (_rd_debug_b2_trigger_3 & rd_debug_linear_last.uge(cat(dr2[31..3], (dr2[2..0] & debug_len2))))
    _rd_debug_b3_trigger_4 = ((rd_debug_trigger & (dr7[29..28] == lit(3, width: 2))) & rd_debug_linear.ule(cat(dr3[31..3], (dr3[2..0] | (~debug_len3)))))
    rd_debug_b3_trigger <= (_rd_debug_b3_trigger_4 & rd_debug_linear_last.uge(cat(dr3[31..3], (dr3[2..0] & debug_len3))))
    __unused_ok_5 = cat(
      lit(0, width: 1), dr7[31..30], dr7[27..26], dr7[23..22], dr7[19..18], dr7[15..0],
      lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_5)
  end
end

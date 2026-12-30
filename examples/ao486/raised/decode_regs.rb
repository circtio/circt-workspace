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

# ao486/pipeline/decode_regs.v:27 (fixed configuration)
class DecodeRegs < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "decode_regs"
  end

  input :clk
  input :rst_n
  input :dec_reset
  input :fetch_valid, width: 4
  input :fetch, width: 64
  input :prefix_count, width: 4
  input :consume_count, width: 4
  output :dec_acceptable, width: 4
  output :decoder, width: 96
  output :decoder_count, width: 4

  wire :after_consume_count, width: 4
  wire :total_count, width: 5
  wire :acceptable_1, width: 4
  wire :acceptable_2, width: 4
  wire :accepted, width: 4
  wire :after_consume, width: 96
  wire :decoder_next, width: 96

  sequential clock: :clk do
    decoder <= mux((rst_n == lit(0, width: 1)), lit(0, width: 96), decoder_next)
  end

  sequential clock: :clk do
    decoder_count <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(dec_reset, lit(0, width: 4), (after_consume_count + accepted).resize(4)))
  end

  behavior do
    after_consume_count <= (decoder_count - consume_count)
    total_count <= (prefix_count.resize(5) + decoder_count.resize(5)).resize(5)
    acceptable_1 <= ((lit(12, width: 4) - decoder_count) + consume_count).resize(4)
    acceptable_2 <= mux((total_count < lit(15, width: 5)), (lit(15, width: 4) - total_count[3..0]), lit(0, width: 4))
    dec_acceptable <= mux(dec_reset, lit(0, width: 4), mux((acceptable_1 < acceptable_2), acceptable_1, acceptable_2))
    accepted <= mux((dec_acceptable > fetch_valid), fetch_valid, dec_acceptable)
    after_consume <= case_expr(consume_count, {
      0 => decoder,
      1 => cat(lit(0, width: 8), decoder[95..8]),
      2 => cat(lit(0, width: 16), decoder[95..16]),
      3 => cat(lit(0, width: 24), decoder[95..24]),
      4 => cat(lit(0, width: 32), decoder[95..32]),
      5 => cat(lit(0, width: 40), decoder[95..40]),
      6 => cat(lit(0, width: 48), decoder[95..48]),
      7 => cat(lit(0, width: 56), decoder[95..56]),
      8 => cat(lit(0, width: 64), decoder[95..64]),
      9 => cat(lit(0, width: 72), decoder[95..72]),
      10 => cat(lit(0, width: 80), decoder[95..80])
    }, default: cat(lit(0, width: 88), decoder[95..88]), width: 96)
    decoder_next <= case_expr(after_consume_count, {
      0 => cat(lit(0, width: 32), fetch),
      1 => cat(lit(0, width: 24), fetch, after_consume[7..0]),
      2 => cat(lit(0, width: 16), fetch, after_consume[15..0]),
      3 => cat(lit(0, width: 8), fetch, after_consume[23..0]),
      4 => cat(fetch, after_consume[31..0]),
      5 => cat(fetch[55..0], after_consume[39..0]),
      6 => cat(fetch[47..0], after_consume[47..0]),
      7 => cat(fetch[39..0], after_consume[55..0]),
      8 => cat(fetch[31..0], after_consume[63..0]),
      9 => cat(fetch[23..0], after_consume[71..0]),
      10 => cat(fetch[15..0], after_consume[79..0]),
      11 => cat(fetch[7..0], after_consume[87..0])
    }, default: after_consume, width: 96)
  end
end

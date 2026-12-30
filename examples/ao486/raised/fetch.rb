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

# ao486/pipeline/fetch.v:29 (fixed configuration)
class Fetch < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "fetch"
  end

  input :clk
  input :rst_n
  input :pr_reset
  input :wr_eip, width: 32
  output :prefetch_eip, width: 32
  output :prefetchfifo_accept_do
  input :prefetchfifo_accept_data, width: 68
  input :prefetchfifo_accept_empty
  output :fetch_valid, width: 4
  output :fetch, width: 64
  output :fetch_limit
  output :fetch_page_fault
  input :dec_acceptable, width: 4

  wire :partial
  wire :fetch_count, width: 4

  sequential clock: :clk do
    _fetch_count_1 = mux(prefetchfifo_accept_do, lit(0, width: 4), mux(partial, (fetch_count + dec_acceptable).resize(4), fetch_count))
    fetch_count <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(pr_reset, lit(0, width: 4), _fetch_count_1))
  end

  behavior do
    prefetch_eip <= wr_eip
    fetch_valid <= mux((prefetchfifo_accept_empty | prefetchfifo_accept_data[67..64].uge(lit(9, width: 4))), lit(0, width: 4), (prefetchfifo_accept_data[67..64] - fetch_count))
    fetch_limit <= ((prefetchfifo_accept_empty == lit(0, width: 1)) & (prefetchfifo_accept_data[67..64] == lit(15, width: 4)))
    fetch_page_fault <= ((prefetchfifo_accept_empty == lit(0, width: 1)) & (prefetchfifo_accept_data[67..64] == lit(14, width: 4)))
    _fetch_2 = case_expr(fetch_count, {
      0 => prefetchfifo_accept_data[63..0],
      1 => cat(lit(0, width: 8), prefetchfifo_accept_data[63..8]),
      2 => cat(lit(0, width: 16), prefetchfifo_accept_data[63..16]),
      3 => cat(lit(0, width: 24), prefetchfifo_accept_data[63..24]),
      4 => cat(lit(0, width: 32), prefetchfifo_accept_data[63..32]),
      5 => cat(lit(0, width: 40), prefetchfifo_accept_data[63..40]),
      6 => cat(lit(0, width: 48), prefetchfifo_accept_data[63..48])
    }, default: cat(lit(0, width: 56), prefetchfifo_accept_data[63..56]), width: 64)
    fetch <= mux(prefetchfifo_accept_empty, lit(0, width: 64), _fetch_2)
    prefetchfifo_accept_do <= ((dec_acceptable.uge(fetch_valid) & (prefetchfifo_accept_empty == lit(0, width: 1))) & (prefetchfifo_accept_data[67..64] < lit(9, width: 4)))
    partial <= (((dec_acceptable < fetch_valid) & (prefetchfifo_accept_empty == lit(0, width: 1))) & (prefetchfifo_accept_data[67..64] < lit(9, width: 4)))
  end
end

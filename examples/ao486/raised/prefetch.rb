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

# ao486/memory/prefetch.v:29 (fixed configuration)
class Prefetch < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "prefetch"
  end

  input :clk
  input :rst_n
  input :pr_reset
  input :reset_prefetch
  input :prefetch_cpl, width: 2
  input :prefetch_eip, width: 32
  input :cs_cache, width: 64
  output :prefetch_address, width: 32
  output :prefetch_length, width: 5
  output :prefetch_su
  input :prefetched_do
  input :prefetched_length, width: 5
  input :prefetched_accept_do
  input :prefetched_accept_length, width: 4
  output :prefetchfifo_signal_limit_do
  output :delivered_eip, width: 32

  wire :linear, width: 32
  wire :limit, width: 32
  wire :limit_signaled
  wire :prefetched_accept_do_1
  wire :prefetched_accept_length_1, width: 4
  wire :length, width: 5
  wire :cs_base, width: 32
  wire :cs_limit, width: 32
  wire :_unused_ok

  sequential clock: :clk do
    _limit_1 = mux(cs_limit.uge(prefetch_eip), ((cs_limit - prefetch_eip) + lit(1, width: 32)).resize(32), lit(0, width: 32))
    _limit_2 = mux(reset_prefetch, _limit_1, mux(prefetched_do, (limit - cat(lit(0, width: 27), length)), limit))
    limit <= mux((rst_n == lit(0, width: 1)), lit(16, width: 32), mux(pr_reset, _limit_1, _limit_2))
  end

  sequential clock: :clk do
    prefetched_accept_do_1 <= prefetched_accept_do
    prefetched_accept_length_1 <= prefetched_accept_length
    _linear_3 = mux(prefetched_accept_do_1, (delivered_eip + prefetched_accept_length_1.resize(32)).resize(32), delivered_eip)
    _linear_4 = mux(reset_prefetch, _linear_3, mux(prefetched_do, (linear + cat(lit(0, width: 27), length)).resize(32), linear))
    linear <= mux((rst_n == lit(0, width: 1)), lit(0xffff0, width: 32), mux(pr_reset, (cs_base + prefetch_eip).resize(32), _linear_4))
    delivered_eip <= mux((rst_n == lit(0, width: 1)), delivered_eip, mux(pr_reset, (cs_base + prefetch_eip).resize(32), _linear_3))
  end

  sequential clock: :clk do
    _limit_signaled_5 = mux(pr_reset, lit(0, width: 1), mux(prefetchfifo_signal_limit_do, lit(1, width: 1), limit_signaled))
    limit_signaled <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _limit_signaled_5)
  end

  behavior do
    cs_base <= cat(cs_cache[63..56], cs_cache[39..16])
    cs_limit <= mux(cs_cache[55], cat(cs_cache[51..48], cs_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), cs_cache[51..48], cs_cache[15..0]))
    prefetch_su <= (prefetch_cpl == lit(3, width: 2))
    prefetch_address <= linear
    prefetch_length <= mux((limit > lit(16, width: 32)), lit(16, width: 5), limit[4..0])
    length <= mux((limit < cat(lit(0, width: 27), prefetched_length)), limit[4..0], prefetched_length)
    prefetchfifo_signal_limit_do <= ((limit == lit(0, width: 32)) & (limit_signaled == lit(0, width: 1)))
    _unused_ok <= reduce_and(cat(lit(0, width: 1), cs_cache[54..52], cs_cache[47..40], lit(0, width: 1)))
  end
end

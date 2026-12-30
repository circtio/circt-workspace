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

# ao486/memory/prefetch_control.v:31 (fixed configuration)
class PrefetchControl < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "prefetch_control"
  end

  STATE_TLB_REQUEST = 0
  STATE_ICACHE = 1

  input :clk
  input :rst_n
  input :pr_reset
  input :prefetch_address, width: 32
  input :prefetch_length, width: 5
  input :prefetch_su
  input :prefetchfifo_used, width: 5
  output :tlbcoderequest_do
  output :tlbcoderequest_address, width: 32
  output :tlbcoderequest_su
  input :tlbcode_do
  input :tlbcode_linear, width: 32
  input :tlbcode_physical, width: 32
  input :tlbcode_cache_disable
  output :icacheread_do
  output :icacheread_address, width: 32
  output :icacheread_length, width: 5
  output :icacheread_cache_disable

  wire :state, width: 2
  wire :linear, width: 32
  wire :physical, width: 32
  wire :cache_disable
  wire :left_in_page, width: 13
  wire :length, width: 5
  wire :offset_update
  wire :page_cross
  wire :cond_0
  wire :cond_1
  wire :cond_2
  wire :cond_3
  wire :cond_4
  wire :cond_5
  wire :physical_to_reg, width: 32
  wire :linear_to_reg, width: 32
  wire :state_to_reg, width: 2
  wire :cache_disable_to_reg

  sequential clock: :clk do
    physical <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), physical_to_reg)
  end

  sequential clock: :clk do
    linear <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), linear_to_reg)
  end

  sequential clock: :clk do
    state <= mux((rst_n == lit(0, width: 1)), lit(0, width: 2), state_to_reg)
  end

  sequential clock: :clk do
    cache_disable <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), cache_disable_to_reg)
  end

  behavior do
    tlbcoderequest_address <= prefetch_address
    tlbcoderequest_su <= prefetch_su
    left_in_page <= (lit(0x1000, width: 13) - cat(lit(0, width: 1), prefetch_address[11..0]))
    length <= mux((left_in_page < cat(lit(0, width: 8), prefetch_length)), left_in_page[4..0], prefetch_length)
    offset_update <= ((prefetch_address[31..12] == linear[31..12]) & (prefetch_address[11..0] != linear[11..0]))
    page_cross <= (prefetch_address[31..12] != linear[31..12])
    cond_0 <= (state == lit(STATE_TLB_REQUEST, width: 2))
    cond_1 <= (((~pr_reset) & (prefetch_length > lit(0, width: 5))) & (prefetchfifo_used < lit(3, width: 5)))
    cond_2 <= tlbcode_do
    cond_3 <= (state == lit(STATE_ICACHE, width: 2))
    cond_4 <= ((page_cross | pr_reset) | prefetchfifo_used.uge(lit(8, width: 5)))
    cond_5 <= offset_update
    physical_to_reg <= mux(((cond_0 & cond_1) & cond_2), tlbcode_physical, mux((cond_3 & cond_5), cat(physical[31..12], prefetch_address[11..0]), physical))
    linear_to_reg <= mux(((cond_0 & cond_1) & cond_2), tlbcode_linear, mux((cond_3 & cond_5), cat(linear[31..12], prefetch_address[11..0]), linear))
    state_to_reg <= mux(((cond_0 & cond_1) & cond_2), lit(STATE_ICACHE, width: 2), mux((cond_3 & cond_4), lit(STATE_TLB_REQUEST, width: 2), state))
    cache_disable_to_reg <= mux(((cond_0 & cond_1) & cond_2), tlbcode_cache_disable, cache_disable)
    icacheread_length <= mux(((cond_0 & cond_1) & cond_2), length, mux(cond_3, length, lit(0, width: 5)))
    tlbcoderequest_do <= (cond_0 & cond_1)
    icacheread_do <= mux(((cond_0 & cond_1) & cond_2), lit(1, width: 1), (cond_3 & (~cond_4)))
    icacheread_cache_disable <= mux(((cond_0 & cond_1) & cond_2), tlbcode_cache_disable, mux(cond_3, cache_disable, lit(0, width: 1)))
    _icacheread_address_1 = mux(cond_3, mux(offset_update, cat(physical[31..12], prefetch_address[11..0]), physical), lit(0, width: 32))
    icacheread_address <= mux(((cond_0 & cond_1) & cond_2), tlbcode_physical, _icacheread_address_1)
  end
end

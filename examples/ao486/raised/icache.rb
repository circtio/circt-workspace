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

# ao486/memory/icache.v:29 (fixed configuration)
class Icache < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "icache"
  end

  STATE_IDLE = 0
  STATE_READ = 1

  input :clk
  input :rst_n
  input :cache_disable
  input :pr_reset
  input :prefetch_address, width: 32
  input :delivered_eip, width: 32
  output :reset_prefetch
  input :icacheread_do
  input :icacheread_address, width: 32
  input :icacheread_length, width: 5
  output :readcode_do
  input :readcode_done
  output :readcode_address, width: 32
  input :readcode_partial, width: 32
  output :prefetchfifo_write_do
  output :prefetchfifo_write_data, width: 36
  output :prefetched_do
  output :prefetched_length, width: 5
  input :snoop_addr, width: 26
  input :snoop_data, width: 32
  input :snoop_be, width: 4
  input :snoop_we

  wire :state
  wire :length, width: 5
  wire :partial_length, width: 12
  wire :reset_waiting
  wire :partial_length_current, width: 5
  wire :length_burst, width: 12
  wire :readcode_cache_do
  wire :readcode_cache_address, width: 32
  wire :readcode_cache_valid
  wire :readcode_cache_done
  wire :readcode_cache_data, width: 32
  wire :prefetch_checknext
  wire :prefetch_checkaddr, width: 32
  wire :min_check, width: 32
  wire :max_check, width: 32
  wire :reset_prefetch_count, width: 2
  wire :reset_combined
  wire :l1_icache_inst_RESET

  instance :l1_icache_inst, L1Icache
  port :clk => [:l1_icache_inst, :CLK]
  port :l1_icache_inst_RESET => [:l1_icache_inst, :RESET]
  port :reset_combined => [:l1_icache_inst, :pr_reset]
  port :cache_disable => [:l1_icache_inst, :DISABLE]
  port :readcode_cache_do => [:l1_icache_inst, :CPU_REQ]
  port :readcode_cache_address => [:l1_icache_inst, :CPU_ADDR]
  port [:l1_icache_inst, :CPU_VALID] => :readcode_cache_valid
  port [:l1_icache_inst, :CPU_DONE] => :readcode_cache_done
  port [:l1_icache_inst, :CPU_DATA] => :readcode_cache_data
  port [:l1_icache_inst, :MEM_REQ] => :readcode_do
  port [:l1_icache_inst, :MEM_ADDR] => :readcode_address
  port :readcode_done => [:l1_icache_inst, :MEM_DONE]
  port :readcode_partial => [:l1_icache_inst, :MEM_DATA]
  port :snoop_addr => [:l1_icache_inst, :snoop_addr]
  port :snoop_data => [:l1_icache_inst, :snoop_data]
  port :snoop_be => [:l1_icache_inst, :snoop_be]
  port :snoop_we => [:l1_icache_inst, :snoop_we]

  sequential clock: :clk,
             initial_values: { reset_prefetch: 0, reset_prefetch_count: 0 } do
    prefetch_checknext <= snoop_we
    prefetch_checkaddr <= cat(lit(0, width: 4), snoop_addr, lit(0, width: 2))
    min_check <= delivered_eip
    max_check <= (prefetch_address + lit(20, width: 32)).resize(32)
    _reset_prefetch_1 = mux(((prefetch_checknext & prefetch_checkaddr.uge(min_check)) & prefetch_checkaddr.ule(max_check)), lit(1, width: 1), reset_prefetch)
    reset_prefetch <= mux((reset_prefetch_count > lit(0, width: 2)), mux((reset_prefetch_count == lit(1, width: 2)), lit(0, width: 1), _reset_prefetch_1), _reset_prefetch_1)
    _reset_prefetch_count_2 = mux(((prefetch_checknext & prefetch_checkaddr.uge(min_check)) & prefetch_checkaddr.ule(max_check)), lit(2, width: 2), reset_prefetch_count)
    reset_prefetch_count <= mux((reset_prefetch_count > lit(0, width: 2)), (reset_prefetch_count - lit(1, width: 2)), _reset_prefetch_count_2)
  end

  sequential clock: :clk do
    _reset_waiting_3 = mux((reset_combined & (state != lit(STATE_IDLE, width: 1))), lit(1, width: 1), mux((state == lit(STATE_IDLE, width: 1)), lit(0, width: 1), reset_waiting))
    reset_waiting <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), _reset_waiting_3)
  end

  sequential clock: :clk do
    _state_4 = ((((state == lit(STATE_IDLE, width: 1)) & (~reset_combined)) & icacheread_do) & (icacheread_length > lit(0, width: 5)))
    _state_5 = mux((state == lit(STATE_READ, width: 1)), mux(readcode_cache_done, lit(STATE_IDLE, width: 1), state), state)
    state <= mux((rst_n == lit(0, width: 1)), lit(STATE_IDLE, width: 1), mux(_state_4, lit(STATE_READ, width: 1), _state_5))
    _length_6 = mux(((partial_length[2..0] > lit(0, width: 3)) & (length > lit(0, width: 5))), (length - partial_length_current), length)
    _length_7 = mux(((reset_combined == lit(0, width: 1)) & (reset_waiting == lit(0, width: 1))), mux(readcode_cache_valid, _length_6, length), length)
    length <= mux((rst_n == lit(0, width: 1)), lit(0, width: 5), mux(_state_4, icacheread_length, mux((state == lit(STATE_READ, width: 1)), _length_7, length)))
    _partial_length_8 = mux(((partial_length[2..0] > lit(0, width: 3)) & (length > lit(0, width: 5))), cat(lit(0, width: 3), partial_length[11..3]), partial_length)
    _partial_length_9 = mux(((reset_combined == lit(0, width: 1)) & (reset_waiting == lit(0, width: 1))), mux(readcode_cache_valid, _partial_length_8, partial_length), partial_length)
    _partial_length_10 = mux(_state_4, length_burst, mux((state == lit(STATE_READ, width: 1)), _partial_length_9, partial_length))
    partial_length <= mux((rst_n == lit(0, width: 1)), lit(0, width: 12), _partial_length_10)
  end

  behavior do
    reset_combined <= (reset_prefetch | pr_reset)
    partial_length_current <= mux((cat(lit(0, width: 2), partial_length[2..0]) > length), length, cat(lit(0, width: 2), partial_length[2..0]))
    length_burst <= case_expr(icacheread_address[1..0], {
      0 => lit(0x924, width: 12),
      1 => lit(0x923, width: 12),
      2 => lit(0x922, width: 12)
    }, default: lit(0x921, width: 12), width: 12)
    _prefetchfifo_write_data_11 = cat(
      mux((length > lit(2, width: 5)), lit(2, width: 4), length[3..0]), lit(0, width: 16),
      readcode_cache_data[31..16]
    )
    _prefetchfifo_write_data_12 = cat(
      mux((length > lit(3, width: 5)), lit(3, width: 4), length[3..0]), lit(0, width: 8),
      readcode_cache_data[31..8]
    )
    prefetchfifo_write_data <= case_expr(partial_length[2..0], {
      1 => cat(lit(1, width: 4), lit(0, width: 24), readcode_cache_data[31..24]),
      2 => _prefetchfifo_write_data_11,
      3 => _prefetchfifo_write_data_12
    }, default: cat(mux((length > lit(4, width: 5)), lit(4, width: 4), length[3..0]), readcode_cache_data), width: 36)
    _readcode_cache_do_13 = ((((state == lit(STATE_IDLE, width: 1)) & (~reset_combined)) & icacheread_do) & (icacheread_length > lit(0, width: 5)))
    readcode_cache_do <= mux((~rst_n), lit(0, width: 1), _readcode_cache_do_13)
    readcode_cache_address <= cat(icacheread_address[31..2], lit(0, width: 2))
    _prefetchfifo_write_do_14 = (((state == lit(STATE_READ, width: 1)) & (reset_combined == lit(0, width: 1))) & (reset_waiting == lit(0, width: 1)))
    prefetchfifo_write_do <= mux((~rst_n), lit(0, width: 1), (_prefetchfifo_write_do_14 & readcode_cache_valid))
    prefetched_length <= partial_length_current
    prefetched_do <= mux((~rst_n), lit(0, width: 1), (_prefetchfifo_write_do_14 & readcode_cache_valid))
    l1_icache_inst_RESET <= (~rst_n)
  end
end

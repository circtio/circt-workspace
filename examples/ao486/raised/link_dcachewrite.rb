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

# ao486/memory/link_dcachewrite.v:32 (fixed configuration)
class LinkDcachewrite < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "link_dcachewrite"
  end

  input :clk
  input :rst_n
  input :req_dcachewrite_do
  output :req_dcachewrite_done
  input :req_dcachewrite_length, width: 3
  input :req_dcachewrite_cache_disable
  input :req_dcachewrite_address, width: 32
  input :req_dcachewrite_write_through
  input :req_dcachewrite_data, width: 32
  output :resp_dcachewrite_do
  input :resp_dcachewrite_done
  output :resp_dcachewrite_length, width: 3
  output :resp_dcachewrite_cache_disable
  output :resp_dcachewrite_address, width: 32
  output :resp_dcachewrite_write_through
  output :resp_dcachewrite_data, width: 32

  wire :current_do
  wire :length, width: 3
  wire :cache_disable
  wire :address, width: 32
  wire :write_through
  wire :data, width: 32
  wire :done_delayed
  wire :save

  sequential clock: :clk do
    current_do <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(save, req_dcachewrite_do, mux(resp_dcachewrite_done, lit(0, width: 1), current_do)))
  end

  sequential clock: :clk do
    length <= mux((rst_n == lit(0, width: 1)), lit(0, width: 3), mux(save, req_dcachewrite_length, length))
  end

  sequential clock: :clk do
    cache_disable <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(save, req_dcachewrite_cache_disable, cache_disable))
  end

  sequential clock: :clk do
    address <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(save, req_dcachewrite_address, address))
  end

  sequential clock: :clk do
    write_through <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(save, req_dcachewrite_write_through, write_through))
  end

  sequential clock: :clk do
    data <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(save, req_dcachewrite_data, data))
  end

  sequential clock: :clk do
    done_delayed <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), resp_dcachewrite_done)
  end

  behavior do
    save <= ((req_dcachewrite_do & (~resp_dcachewrite_done)) & (~req_dcachewrite_done))
    req_dcachewrite_done <= done_delayed
    resp_dcachewrite_do <= mux(req_dcachewrite_do, req_dcachewrite_do, current_do)
    resp_dcachewrite_length <= mux(req_dcachewrite_do, req_dcachewrite_length, length)
    resp_dcachewrite_cache_disable <= mux(req_dcachewrite_do, req_dcachewrite_cache_disable, cache_disable)
    resp_dcachewrite_address <= mux(req_dcachewrite_do, req_dcachewrite_address, address)
    resp_dcachewrite_write_through <= mux(req_dcachewrite_do, req_dcachewrite_write_through, write_through)
    resp_dcachewrite_data <= mux(req_dcachewrite_do, req_dcachewrite_data, data)
  end
end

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

# ao486/memory/link_dcacheread.v:31 (fixed configuration)
class LinkDcacheread < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "link_dcacheread"
  end

  input :clk
  input :rst_n
  input :req_dcacheread_do
  output :req_dcacheread_done
  input :req_dcacheread_length, width: 4
  input :req_dcacheread_cache_disable
  input :req_dcacheread_address, width: 32
  output :req_dcacheread_data, width: 64
  output :resp_dcacheread_do
  input :resp_dcacheread_done
  output :resp_dcacheread_length, width: 4
  output :resp_dcacheread_cache_disable
  output :resp_dcacheread_address, width: 32
  input :resp_dcacheread_data, width: 64

  wire :current_do
  wire :length, width: 4
  wire :cache_disable
  wire :address, width: 32
  wire :save

  sequential clock: :clk do
    current_do <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(save, req_dcacheread_do, mux(resp_dcacheread_done, lit(0, width: 1), current_do)))
  end

  sequential clock: :clk do
    length <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), mux(save, req_dcacheread_length, length))
  end

  sequential clock: :clk do
    cache_disable <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(save, req_dcacheread_cache_disable, cache_disable))
  end

  sequential clock: :clk do
    address <= mux((rst_n == lit(0, width: 1)), lit(0, width: 32), mux(save, req_dcacheread_address, address))
  end

  behavior do
    save <= (req_dcacheread_do & (~resp_dcacheread_done))
    req_dcacheread_done <= resp_dcacheread_done
    req_dcacheread_data <= resp_dcacheread_data
    resp_dcacheread_do <= mux(req_dcacheread_do, req_dcacheread_do, current_do)
    resp_dcacheread_length <= mux(req_dcacheread_do, req_dcacheread_length, length)
    resp_dcacheread_cache_disable <= mux(req_dcacheread_do, req_dcacheread_cache_disable, cache_disable)
    resp_dcacheread_address <= mux(req_dcacheread_do, req_dcacheread_address, address)
  end
end

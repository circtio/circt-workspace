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

# common/simple_fifo_mlab.v:27 (fixed configuration)
class SimpleFifoMlab0 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "simple_fifo_mlab_0"
  end

  input :clk
  input :rst_n
  input :sclr
  input :rdreq
  input :wrreq
  input :data, width: 62
  output :empty
  output :full
  output :q, width: 62
  output :usedw, width: 4

  wire :rd_index, width: 4
  wire :wr_index, width: 4
  wire :altdpram_component_wren
  wire :altdpram_component_aclr
  wire :altdpram_component_byteena
  wire :altdpram_component_inclocken
  wire :altdpram_component_outclocken
  wire :altdpram_component_rdaddressstall
  wire :altdpram_component_rden
  wire :altdpram_component_sclr
  wire :altdpram_component_wraddressstall

  memory :mem, depth: 16, width: 62

  instance :altdpram_component, Altdpram4
  port :clk => [:altdpram_component, :inclock]
  port :clk => [:altdpram_component, :outclock]
  port :data => [:altdpram_component, :data]
  port :rd_index => [:altdpram_component, :rdaddress]
  port :wr_index => [:altdpram_component, :wraddress]
  port :altdpram_component_wren => [:altdpram_component, :wren]
  port [:altdpram_component, :q] => :q
  port :altdpram_component_aclr => [:altdpram_component, :aclr]
  port :altdpram_component_byteena => [:altdpram_component, :byteena]
  port :altdpram_component_inclocken => [:altdpram_component, :inclocken]
  port :altdpram_component_outclocken => [:altdpram_component, :outclocken]
  port :altdpram_component_rdaddressstall => [:altdpram_component, :rdaddressstall]
  port :altdpram_component_rden => [:altdpram_component, :rden]
  port :altdpram_component_sclr => [:altdpram_component, :sclr]
  port :altdpram_component_wraddressstall => [:altdpram_component, :wraddressstall]

  sequential clock: :clk,
             initial_values: { rd_index: 0 } do
    _rd_index_1 = mux(sclr, lit(0, width: 4), mux((rdreq & (~empty)), (rd_index + lit(1, width: 4)).resize(4), rd_index))
    rd_index <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), _rd_index_1)
  end

  sequential clock: :clk,
             initial_values: { wr_index: 0 } do
    _wr_index_2 = mux(sclr, lit(0, width: 4), mux((wrreq & ((~full) | rdreq)), (wr_index + lit(1, width: 4)).resize(4), wr_index))
    wr_index <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), _wr_index_2)
  end

  sequential clock: :clk do
    _full_3 = mux(((((~rdreq) & wrreq) & (~full)) & (usedw.resize(32) == lit(15, width: 32))), lit(1, width: 1), full)
    full <= mux((rst_n == lit(0, width: 1)), lit(0, width: 1), mux(sclr, lit(0, width: 1), mux(((rdreq & (~wrreq)) & full), lit(0, width: 1), _full_3)))
  end

  sequential clock: :clk do
    _usedw_4 = mux((((~rdreq) & wrreq) & (~full)), (usedw + lit(1, width: 4)).resize(4), mux(((rdreq & wrreq) & empty), lit(1, width: 4), usedw))
    _usedw_5 = mux(sclr, lit(0, width: 4), mux(((rdreq & (~wrreq)) & (~empty)), (usedw - lit(1, width: 4)), _usedw_4))
    usedw <= mux((rst_n == lit(0, width: 1)), lit(0, width: 4), _usedw_5)
  end

  behavior do
    empty <= ((usedw.resize(32) == lit(0, width: 32)) & (~full))
    altdpram_component_wren <= (wrreq & ((~full) | rdreq))
    altdpram_component_aclr <= lit(0, width: 1)
    altdpram_component_byteena <= lit(1, width: 1)
    altdpram_component_inclocken <= lit(1, width: 1)
    altdpram_component_outclocken <= lit(1, width: 1)
    altdpram_component_rdaddressstall <= lit(0, width: 1)
    altdpram_component_rden <= lit(1, width: 1)
    altdpram_component_sclr <= lit(0, width: 1)
    altdpram_component_wraddressstall <= lit(0, width: 1)
  end
end

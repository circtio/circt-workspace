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

# ao486/memory/prefetch_fifo.v:29 (fixed configuration)
class PrefetchFifo < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "prefetch_fifo"
  end

  input :clk
  input :rst_n
  input :pr_reset
  input :prefetchfifo_signal_limit_do
  input :prefetchfifo_signal_pf_do
  input :prefetchfifo_write_do
  input :prefetchfifo_write_data, width: 36
  output :prefetchfifo_used, width: 5
  input :prefetchfifo_accept_do
  output :prefetchfifo_accept_data, width: 68
  output :prefetchfifo_accept_empty

  wire :q, width: 36
  wire :empty
  wire :bypass
  wire :prefetch_fifo_inst_wrreq
  wire :prefetch_fifo_inst_data, width: 36
  wire :prefetch_fifo_inst_full
  wire :prefetch_fifo_inst_usedw, width: 4

  instance :prefetch_fifo_inst, SimpleFifoMlab
  port :clk => [:prefetch_fifo_inst, :clk]
  port :rst_n => [:prefetch_fifo_inst, :rst_n]
  port :pr_reset => [:prefetch_fifo_inst, :sclr]
  port :prefetchfifo_accept_do => [:prefetch_fifo_inst, :rdreq]
  port :prefetch_fifo_inst_wrreq => [:prefetch_fifo_inst, :wrreq]
  port :prefetch_fifo_inst_data => [:prefetch_fifo_inst, :data]
  port [:prefetch_fifo_inst, :empty] => :empty
  port [:prefetch_fifo_inst, :full] => :prefetch_fifo_inst_full
  port [:prefetch_fifo_inst, :q] => :q
  port [:prefetch_fifo_inst, :usedw] => :prefetch_fifo_inst_usedw

  behavior do
    bypass <= (prefetchfifo_write_do & empty)
    prefetchfifo_accept_data <= mux(bypass, cat(prefetchfifo_write_data[35..32], lit(0, width: 32), prefetchfifo_write_data[31..0]), cat(q[35..32], lit(0, width: 32), q[31..0]))
    prefetchfifo_accept_empty <= (empty & (~bypass))
    _prefetch_fifo_inst_wrreq_1 = ((prefetchfifo_write_do & ((~empty) | (~prefetchfifo_accept_do))) | prefetchfifo_signal_limit_do)
    prefetch_fifo_inst_wrreq <= (_prefetch_fifo_inst_wrreq_1 | prefetchfifo_signal_pf_do)
    prefetch_fifo_inst_data <= mux(prefetchfifo_signal_limit_do, lit(0xf00000000, width: 36), mux(prefetchfifo_signal_pf_do, lit(0xe00000000, width: 36), prefetchfifo_write_data))
    prefetchfifo_used <= cat(prefetch_fifo_inst_full, prefetch_fifo_inst_usedw)
  end
end

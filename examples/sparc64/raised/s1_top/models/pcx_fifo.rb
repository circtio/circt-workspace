# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# models/pcx_fifo.v:4 (fixed configuration)
class PcxFifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "pcx_fifo"
  end

  input :aclr
  input :clock
  input :data, width: 130
  input :rdreq
  input :wrreq
  output :empty
  output :q, width: 130

  wire :rd_ptr, width: 5
  wire :wr_ptr, width: 5
  wire :count, width: 6
  wire :pop
  wire :push
  wire :words_write_en

  memory :words, depth: 32, width: 130
  sync_write :words, clock: :clock, enable: :words_write_en,
             addr: :wr_ptr, data: :data

  sequential clock: :clock, reset: :aclr, reset_active_low: false,
             reset_values: { rd_ptr: 0, wr_ptr: 0, count: 0 } do
    rd_ptr <= mux(pop, (rd_ptr + lit(1, width: 5)).resize(5), rd_ptr)
    wr_ptr <= mux(push, (wr_ptr + lit(1, width: 5)).resize(5), wr_ptr)
    count <= mux(((~push) & pop), (count - lit(1, width: 6)), mux((push & (~pop)), (count + lit(1, width: 6)).resize(6), count))
  end

  behavior do
    pop <= (rdreq & (~empty))
    push <= (wrreq & (pop | (count < lit(32, width: 6))))
    empty <= (count.resize(32) == lit(0, width: 32))
    q <= mux(empty, lit(0, width: 130), mem_read_expr(:words, rd_ptr, width: 130))
    words_write_en <= ((~aclr) & push)
  end
end

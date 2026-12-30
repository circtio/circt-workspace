# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/RegFile.scala:17:7
class RegFile < RHDL::Sim::Component
  def self.verilog_module_name = "RegFile"

  include RHDL::DSL::Memory
  input :clock
  input :reset
  class IoFields < RHDL::Sim::Bundle
    field :raddr1, width: 5, direction: :input
    field :raddr2, width: 5, direction: :input
    field :rdata1, width: 32, direction: :output
    field :rdata2, width: 32, direction: :output
    field :wen, direction: :input
    field :waddr, width: 5, direction: :input
    field :wdata, width: 32, direction: :input
  end
  output_bundle :io, IoFields, flipped: false

  wire :regs_MPORT_en
  wire :regs_io_rdata1_MPORT_data, width: 32
  wire :regs_io_rdata2_MPORT_data, width: 32
  memory :regs, depth: 32, width: 32
  sync_write :regs, clock: :clock, enable: :regs_MPORT_en, addr: :io_waddr, data: :io_wdata

  behavior do
    regs_io_rdata1_MPORT_data <= mem_read_expr(:regs, io_raddr1, width: 32)
    regs_io_rdata2_MPORT_data <= mem_read_expr(:regs, io_raddr2, width: 32)
    regs_MPORT_en <= (io_wen & reduce_or(io_waddr))
    io_rdata1 <= mux(reduce_or(io_raddr1), regs_io_rdata1_MPORT_data, lit(0, width: 32))
    io_rdata2 <= mux(reduce_or(io_raddr2), regs_io_rdata2_MPORT_data, lit(0, width: 32))
  end
end

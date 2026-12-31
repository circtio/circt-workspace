# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# dev/verilog/unisims/bram_model.v:3 (fixed configuration)
class BramModel364 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bram_model_364"
  end

  input :DIA, width: 9
  input :DIB, width: 9
  input :ENA
  input :ENB
  input :WEA
  input :WEB
  input :SSRA
  input :SSRB
  input :CLKA
  input :CLKB
  input :ADDRA, width: 10
  input :ADDRB, width: 10
  output :DOA, width: 9
  output :DOB, width: 9

  wire :DOA_q, width: 9
  wire :DOB_q, width: 9
  wire :MEM_write_en
  wire :MEM_write_en_2

  memory :MEM, depth: 1024, width: 9
  sync_write :MEM, clock: :CLKA, enable: :MEM_write_en,
             addr: :ADDRA, data: :DIA
  sync_write :MEM, clock: :CLKB, enable: :MEM_write_en_2,
             addr: :ADDRB, data: :DIB

  sequential clock: :CLKA do
    self.DOA_q <= mux(self.SSRA, lit(0, width: 9), mem_read_expr(:MEM, self.ADDRA, width: 9))
  end

  sequential clock: :CLKB do
    self.DOB_q <= mux(self.SSRB, lit(0, width: 9), mem_read_expr(:MEM, self.ADDRB, width: 9))
  end

  behavior do
    self.MEM_write_en <= (self.ENA & self.WEA)
    self.MEM_write_en_2 <= (self.ENB & self.WEB)
    self.DOA <= self.DOA_q
    self.DOB <= self.DOB_q
  end
end

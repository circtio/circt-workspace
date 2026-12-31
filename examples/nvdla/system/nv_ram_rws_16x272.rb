# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/rams/fpga/model/nv_ram_rws_16x272.v:2 (fixed configuration)
class NvRamRws16x272 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "nv_ram_rws_16x272"
  end

  input :clk
  input :ra, width: 4
  input :re
  output :dout, width: 272
  input :wa, width: 4
  input :we
  input :di, width: 272
  input :pwrbus_ram_pd, width: 32

  wire :ra_d, width: 4

  memory :M, depth: 16, width: 272
  sync_write :M, clock: :clk, enable: :we,
             addr: :wa, data: :di

  sequential clock: :clk do
    ra_d <= mux(re, ra, ra_d)
  end

  behavior do
    dout <= mem_read_expr(:M, ra_d, width: 272)
  end
end

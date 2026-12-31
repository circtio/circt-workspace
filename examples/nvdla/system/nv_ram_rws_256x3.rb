# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/rams/fpga/model/nv_ram_rws_256x3.v:2 (fixed configuration)
class NvRamRws256x3 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "nv_ram_rws_256x3"
  end

  input :clk
  input :ra, width: 8
  input :re
  output :dout, width: 3
  input :wa, width: 8
  input :we
  input :di, width: 3
  input :pwrbus_ram_pd, width: 32

  wire :ra_d, width: 8

  memory :M, depth: 256, width: 3
  sync_write :M, clock: :clk, enable: :we,
             addr: :wa, data: :di

  sequential clock: :clk do
    ra_d <= mux(re, ra, ra_d)
  end

  behavior do
    dout <= mem_read_expr(:M, ra_d, width: 3)
  end
end

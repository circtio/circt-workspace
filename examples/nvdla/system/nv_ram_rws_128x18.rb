# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/rams/fpga/model/nv_ram_rws_128x18.v:2 (fixed configuration)
class NvRamRws128x18 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "nv_ram_rws_128x18"
  end

  input :clk
  input :ra, width: 7
  input :re
  output :dout, width: 18
  input :wa, width: 7
  input :we
  input :di, width: 18
  input :pwrbus_ram_pd, width: 32

  wire :ra_d, width: 7

  memory :M, depth: 128, width: 18
  sync_write :M, clock: :clk, enable: :we,
             addr: :wa, data: :di

  sequential clock: :clk do
    ra_d <= mux(re, ra, ra_d)
  end

  behavior do
    dout <= mem_read_expr(:M, ra_d, width: 18)
  end
end

# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/rams/fpga/model/nv_ram_rwsp_128x11.v:2 (fixed configuration)
class NvRamRwsp128x11 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "nv_ram_rwsp_128x11"
  end

  input :clk
  input :ra, width: 7
  input :re
  input :ore
  output :dout, width: 11
  input :wa, width: 7
  input :we
  input :di, width: 11
  input :pwrbus_ram_pd, width: 32

  wire :ra_d, width: 7
  wire :dout_ram, width: 11
  wire :dout_r, width: 11

  memory :M, depth: 128, width: 11
  sync_write :M, clock: :clk, enable: :we,
             addr: :wa, data: :di

  sequential clock: :clk do
    ra_d <= mux(re, ra, ra_d)
  end

  sequential clock: :clk do
    dout_r <= mux(ore, dout_ram, dout_r)
  end

  behavior do
    dout_ram <= mem_read_expr(:M, ra_d, width: 11)
    dout <= dout_r
  end
end

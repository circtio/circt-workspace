# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/rams/fpga/model/nv_ram_rwsp_16x14.v:2 (fixed configuration)
class NvRamRwsp16x14 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "nv_ram_rwsp_16x14"
  end

  input :clk
  input :ra, width: 4
  input :re
  input :ore
  output :dout, width: 14
  input :wa, width: 4
  input :we
  input :di, width: 14
  input :pwrbus_ram_pd, width: 32

  wire :ra_d, width: 4
  wire :dout_ram, width: 14
  wire :dout_r, width: 14

  memory :M, depth: 16, width: 14
  sync_write :M, clock: :clk, enable: :we,
             addr: :wa, data: :di

  sequential clock: :clk do
    ra_d <= mux(re, ra, ra_d)
  end

  sequential clock: :clk do
    dout_r <= mux(ore, dout_ram, dout_r)
  end

  behavior do
    dout_ram <= mem_read_expr(:M, ra_d, width: 14)
    dout <= dout_r
  end
end

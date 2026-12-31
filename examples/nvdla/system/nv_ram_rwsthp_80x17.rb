# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/rams/fpga/model/nv_ram_rwsthp_80x17.v:2 (fixed configuration)
class NvRamRwsthp80x17 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "nv_ram_rwsthp_80x17"
  end

  input :clk
  input :ra, width: 7
  input :re
  input :ore
  output :dout, width: 17
  input :wa, width: 7
  input :we
  input :di, width: 17
  input :byp_sel
  input :dbyp, width: 17
  input :pwrbus_ram_pd, width: 32

  wire :ra_d, width: 7
  wire :dout_ram, width: 17
  wire :fbypass_dout_ram, width: 17
  wire :dout_r, width: 17

  memory :M, depth: 80, width: 17
  sync_write :M, clock: :clk, enable: :we,
             addr: :wa, data: :di

  sequential clock: :clk do
    ra_d <= mux(re, ra, ra_d)
  end

  sequential clock: :clk do
    dout_r <= mux(ore, fbypass_dout_ram, dout_r)
  end

  behavior do
    dout_ram <= mem_read_expr(:M, ra_d, width: 17)
    fbypass_dout_ram <= mux(byp_sel, dbyp, dout_ram)
    dout <= dout_r
  end
end

# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/sync3d_s_ppp.v:2 (fixed configuration)
class Sync3dSPpp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sync3d_s_ppp"
  end

  input :d
  input :clk
  input :set_
  output :q

  instance :NV_GENERIC_CELL, PSsync3doSPpp
  port :clk => [:NV_GENERIC_CELL, :clk]
  port :d => [:NV_GENERIC_CELL, :d]
  port :set_ => [:NV_GENERIC_CELL, :set_]
  port [:NV_GENERIC_CELL, :q] => :q
end

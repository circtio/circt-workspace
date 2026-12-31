# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/sync_reset.v:2 (fixed configuration)
class SyncReset < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sync_reset"
  end

  input :clk
  input :inreset_
  input :direct_reset_
  input :test_mode
  output :outreset_

  wire :reset_
  wire :inreset_tm_
  wire :inreset_xclamp_
  wire :dft_xclamp_ctrl_cdc_sync_reset

  instance :UJ_dft_xclamp_ctrl_cdc_sync_reset, NvBlkboxSrc0
  port [:UJ_dft_xclamp_ctrl_cdc_sync_reset, :Y] => :dft_xclamp_ctrl_cdc_sync_reset

  instance :UJ_inreset_x_clamp, Or2d1
  port :inreset_ => [:UJ_inreset_x_clamp, :A1]
  port :dft_xclamp_ctrl_cdc_sync_reset => [:UJ_inreset_x_clamp, :A2]
  port [:UJ_inreset_x_clamp, :Z] => :inreset_xclamp_

  instance :UI_test_mode_inmux, Mux2d4
  port :inreset_ => [:UI_test_mode_inmux, :I0]
  port :direct_reset_ => [:UI_test_mode_inmux, :I1]
  port :test_mode => [:UI_test_mode_inmux, :S]
  port [:UI_test_mode_inmux, :Z] => :inreset_tm_

  instance :NV_GENERIC_CELL, PSsync2doCPp
  port :clk => [:NV_GENERIC_CELL, :clk]
  port :inreset_xclamp_ => [:NV_GENERIC_CELL, :d]
  port :inreset_tm_ => [:NV_GENERIC_CELL, :clr_]
  port [:NV_GENERIC_CELL, :q] => :reset_

  instance :UI_test_mode_outmux, Mux2d4
  port :reset_ => [:UI_test_mode_outmux, :I0]
  port :direct_reset_ => [:UI_test_mode_outmux, :I1]
  port :test_mode => [:UI_test_mode_outmux, :S]
  port [:UI_test_mode_outmux, :Z] => :outreset_
end

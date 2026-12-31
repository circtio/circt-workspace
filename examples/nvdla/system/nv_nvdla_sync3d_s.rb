# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/car/NV_NVDLA_sync3d_s.v:2 (fixed configuration)
class NvNvdlaSync3dS < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "NV_NVDLA_sync3d_s"
  end

  input :clk
  input :prst
  input :sync_i
  output :sync_o

  wire :sync_ibus
  wire :sync_rbus
  wire :sync_bbus
  wire :sync_sbus
  wire :sync_ibus_preDFTxclamp
  wire :dft_xclamp_hold_mux_s_sync_i
  wire :dft_xclamp_hold_mux_i1_sync_i
  wire :sync_0_q

  instance :UJ_dft_xclamp_ctrl_hold_sync_i, NvBlkboxSrc0
  port [:UJ_dft_xclamp_ctrl_hold_sync_i, :Y] => :dft_xclamp_hold_mux_s_sync_i

  instance :UJ_dft_xclamp_scan_hold_sync_i, NvBlkboxSrc0
  port [:UJ_dft_xclamp_scan_hold_sync_i, :Y] => :dft_xclamp_hold_mux_i1_sync_i

  instance :UJ_FP_MUX_sync_i_dft_xclamp_before_sync, Mux2hdd2
  port :sync_ibus_preDFTxclamp => [:UJ_FP_MUX_sync_i_dft_xclamp_before_sync, :I0]
  port :dft_xclamp_hold_mux_i1_sync_i => [:UJ_FP_MUX_sync_i_dft_xclamp_before_sync, :I1]
  port :dft_xclamp_hold_mux_s_sync_i => [:UJ_FP_MUX_sync_i_dft_xclamp_before_sync, :S]
  port [:UJ_FP_MUX_sync_i_dft_xclamp_before_sync, :Z] => :sync_ibus

  instance :sync_0, Sync3dSPpp
  port :sync_bbus => [:sync_0, :d]
  port :clk => [:sync_0, :clk]
  port :prst => [:sync_0, :set_]
  port [:sync_0, :q] => :sync_0_q

  behavior do
    sync_ibus_preDFTxclamp <= sync_i
    sync_rbus <= sync_ibus
    sync_bbus <= sync_rbus
    sync_o <= sync_sbus
    sync_sbus <= sync_0_q
  end
end

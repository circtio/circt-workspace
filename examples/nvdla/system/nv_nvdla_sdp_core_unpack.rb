# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_CORE_unpack.v:2 (fixed configuration)
class NvNvdlaSdpCoreUnpack < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_CORE_unpack"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :inp_pvld
  input :inp_data, width: 32
  output :inp_prdy
  output :out_pvld
  output :out_data, width: 32
  input :out_prdy

  wire :pack_cnt, width: 4
  wire :pack_pvld
  wire :pack_prdy
  wire :inp_acc
  wire :is_pack_last
  wire :pack_seg0, width: 32
  wire :pack_seg1, width: 32
  wire :pack_seg2, width: 32
  wire :pack_seg3, width: 32
  wire :pack_seg4, width: 32
  wire :pack_seg5, width: 32
  wire :pack_seg6, width: 32
  wire :pack_seg7, width: 32
  wire :pack_seg8, width: 32
  wire :pack_seg9, width: 32
  wire :pack_sega, width: 32
  wire :pack_segb, width: 32
  wire :pack_segc, width: 32
  wire :pack_segd, width: 32
  wire :pack_sege, width: 32
  wire :pack_segf, width: 32
  wire :pack_total, width: 512

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pack_pvld: 0 } do
    pack_pvld <= mux((inp_prdy == lit(1, width: 1)), (inp_pvld & is_pack_last), pack_pvld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pack_cnt: 0 } do
    _pack_cnt_1 = mux(is_pack_last, lit(0, width: 4), (pack_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(4))
    pack_cnt <= mux(inp_acc, _pack_cnt_1, pack_cnt)
  end

  sequential clock: :nvdla_core_clk do
    pack_seg0 <= mux(inp_acc, inp_data, pack_seg0)
  end

  behavior do
    pack_prdy <= out_prdy
    out_pvld <= pack_pvld
    inp_prdy <= ((~pack_pvld) | pack_prdy)
    inp_acc <= (inp_pvld & inp_prdy)
    is_pack_last <= (pack_cnt.resize(32) == lit(0, width: 32))
    out_data <= pack_seg0
  end
end

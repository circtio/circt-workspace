# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_CORE_unpack.v:2 (fixed configuration)
class NvNvdlaSdpCoreUnpack1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_CORE_unpack_1"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :inp_pvld
  input :inp_data, width: 8
  output :inp_prdy
  output :out_pvld
  output :out_data, width: 64
  input :out_prdy

  wire :pack_cnt, width: 4
  wire :pack_pvld
  wire :pack_prdy
  wire :inp_acc
  wire :is_pack_last
  wire :pack_seg0, width: 8
  wire :pack_seg1, width: 8
  wire :pack_seg2, width: 8
  wire :pack_seg3, width: 8
  wire :pack_seg4, width: 8
  wire :pack_seg5, width: 8
  wire :pack_seg6, width: 8
  wire :pack_seg7, width: 8
  wire :pack_seg8, width: 8
  wire :pack_seg9, width: 8
  wire :pack_sega, width: 8
  wire :pack_segb, width: 8
  wire :pack_segc, width: 8
  wire :pack_segd, width: 8
  wire :pack_sege, width: 8
  wire :pack_segf, width: 8
  wire :pack_total, width: 128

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
    pack_seg0 <= mux(inp_acc, mux((pack_cnt == lit(0, width: 4)), inp_data, pack_seg0), pack_seg0)
    pack_seg1 <= mux(inp_acc, mux((pack_cnt == lit(1, width: 4)), inp_data, pack_seg1), pack_seg1)
    pack_seg2 <= mux(inp_acc, mux((pack_cnt == lit(2, width: 4)), inp_data, pack_seg2), pack_seg2)
    pack_seg3 <= mux(inp_acc, mux((pack_cnt == lit(3, width: 4)), inp_data, pack_seg3), pack_seg3)
    pack_seg4 <= mux(inp_acc, mux((pack_cnt == lit(4, width: 4)), inp_data, pack_seg4), pack_seg4)
    pack_seg5 <= mux(inp_acc, mux((pack_cnt == lit(5, width: 4)), inp_data, pack_seg5), pack_seg5)
    pack_seg6 <= mux(inp_acc, mux((pack_cnt == lit(6, width: 4)), inp_data, pack_seg6), pack_seg6)
    pack_seg7 <= mux(inp_acc, mux((pack_cnt == lit(7, width: 4)), inp_data, pack_seg7), pack_seg7)
  end

  behavior do
    pack_prdy <= out_prdy
    out_pvld <= pack_pvld
    inp_prdy <= ((~pack_pvld) | pack_prdy)
    inp_acc <= (inp_pvld & inp_prdy)
    is_pack_last <= (pack_cnt.resize(32) == lit(7, width: 32))
    out_data <= cat(pack_seg7, pack_seg6, pack_seg5, pack_seg4, pack_seg3, pack_seg2, pack_seg1, pack_seg0)
  end
end

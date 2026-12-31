# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_unpack.v:2 (fixed configuration)
class NvNvdlaSdpRdmaUnpack < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_unpack"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :inp_data, width: 65
  input :inp_pvld
  output :inp_prdy
  input :inp_end
  output :out_pvld
  output :out_data, width: 260
  input :out_prdy

  wire :pack_cnt, width: 2
  wire :pack_cnt_nxt, width: 3
  wire :mon_pack_cnt
  wire :pack_pvld
  wire :pack_prdy
  wire :inp_acc
  wire :is_pack_last
  wire :pack_mask, width: 4
  wire :pack_seq0, width: 64
  wire :pack_seq1, width: 64
  wire :pack_seq2, width: 64
  wire :pack_seq3, width: 64
  wire :pack_total, width: 256
  wire :data_mask, width: 4
  wire :data_size, width: 2

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pack_pvld: 0 } do
    pack_pvld <= mux(inp_prdy, (inp_pvld & is_pack_last), pack_pvld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pack_cnt: 0, mon_pack_cnt: 0 } do
    pack_cnt <= mux(inp_acc, mux(is_pack_last, lit(0, width: 2), pack_cnt_nxt[1..0]), pack_cnt)
    mon_pack_cnt <= mux(inp_acc, mux(is_pack_last, lit(0, width: 1), pack_cnt_nxt[2]), mon_pack_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pack_mask: 0 } do
    _pack_mask_1 = case_expr(pack_cnt_nxt, {
      4 => lit(15, width: 4),
      3 => lit(7, width: 4),
      2 => lit(3, width: 4)
    }, default: pack_cnt_nxt.resize(4), width: 4)
    pack_mask <= mux((inp_acc & is_pack_last), _pack_mask_1, pack_mask)
  end

  sequential clock: :nvdla_core_clk do
    pack_seq0 <= mux(inp_acc, mux((pack_cnt.resize(3) == lit(0, width: 3)), inp_data[63..0], pack_seq0), pack_seq0)
    pack_seq1 <= mux(inp_acc, mux((pack_cnt.resize(3) == lit(1, width: 3)), inp_data[63..0], pack_seq1), pack_seq1)
    pack_seq2 <= mux(inp_acc, mux((pack_cnt.resize(3) == lit(2, width: 3)), inp_data[63..0], pack_seq2), pack_seq2)
    pack_seq3 <= mux(inp_acc, mux((pack_cnt.resize(3) == lit(3, width: 3)), inp_data[63..0], pack_seq3), pack_seq3)
  end

  behavior do
    pack_prdy <= out_prdy
    out_pvld <= pack_pvld
    inp_prdy <= ((~pack_pvld) | pack_prdy)
    inp_acc <= (inp_pvld & inp_prdy)
    data_mask <= cat(lit(0, width: 1).replicate(3), inp_data[64])
    _data_size_2 = ((data_mask[0].resize(2) + data_mask[1].resize(2)).resize(2) + data_mask[2].resize(2)).resize(2)
    data_size <= (_data_size_2 + data_mask[3].resize(2)).resize(2)
    pack_cnt_nxt <= (pack_cnt.resize(3) + data_size.resize(3)).resize(3)
    is_pack_last <= ((pack_cnt_nxt == lit(4, width: 3)) | inp_end)
    pack_total <= cat(pack_seq3, pack_seq2, pack_seq1, pack_seq0)
    out_data <= cat(pack_mask, pack_total)
  end
end

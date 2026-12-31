# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_pack.v:2 (fixed configuration)
class NvNvdlaSdpRdmaPack < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_pack"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cfg_dp_8
  input :inp_pvld
  input :inp_data, width: 258
  output :inp_prdy
  output :out_pvld
  output :out_data, width: 34
  input :out_prdy

  wire :ctrl_done, width: 2
  wire :ctrl_end, width: 2
  wire :pack_data, width: 256
  wire :pack_pvld
  wire :pack_prdy
  wire :inp_acc
  wire :out_acc
  wire :is_pack_last
  wire :mux_data, width: 32
  wire :pack_data_ext, width: 512
  wire :pack_cnt, width: 4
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
  wire :pack_seg10, width: 32
  wire :pack_seg11, width: 32
  wire :pack_seg12, width: 32
  wire :pack_seg13, width: 32
  wire :pack_seg14, width: 32
  wire :pack_seg15, width: 32

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pack_pvld: 0 } do
    pack_pvld <= mux(inp_prdy, inp_pvld, pack_pvld)
  end

  sequential clock: :nvdla_core_clk do
    ctrl_done <= mux(inp_acc, inp_data[257..256], mux((out_acc & is_pack_last), lit(0, width: 2), ctrl_done))
  end

  sequential clock: :nvdla_core_clk do
    pack_data <= mux(inp_acc, inp_data[255..0], pack_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pack_cnt: 0 } do
    _pack_cnt_1 = mux(is_pack_last, lit(0, width: 4), (pack_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(4))
    pack_cnt <= mux(out_acc, _pack_cnt_1, pack_cnt)
  end

  behavior do
    out_data <= cat(ctrl_end, mux_data)
    pack_prdy <= out_prdy
    out_pvld <= pack_pvld
    inp_prdy <= ((~pack_pvld) | (pack_prdy & is_pack_last))
    inp_acc <= (inp_pvld & inp_prdy)
    out_acc <= (out_pvld & out_prdy)
    ctrl_end <= (ctrl_done & is_pack_last.replicate(2))
    pack_data_ext <= cat(lit(0, width: 1).replicate(256), pack_data)
    is_pack_last <= mux((~cfg_dp_8), (pack_cnt.resize(32) == lit(3, width: 32)), (pack_cnt.resize(32) == lit(7, width: 32)))
    pack_seg0 <= pack_data_ext[31..0]
    pack_seg1 <= pack_data_ext[63..32]
    pack_seg2 <= pack_data_ext[95..64]
    pack_seg3 <= pack_data_ext[127..96]
    pack_seg4 <= pack_data_ext[159..128]
    pack_seg5 <= pack_data_ext[191..160]
    pack_seg6 <= pack_data_ext[223..192]
    pack_seg7 <= pack_data_ext[255..224]
    pack_seg8 <= pack_data_ext[287..256]
    pack_seg9 <= pack_data_ext[319..288]
    pack_seg10 <= pack_data_ext[351..320]
    pack_seg11 <= pack_data_ext[383..352]
    pack_seg12 <= pack_data_ext[415..384]
    pack_seg13 <= pack_data_ext[447..416]
    pack_seg14 <= pack_data_ext[479..448]
    pack_seg15 <= pack_data_ext[511..480]
    mux_data <= case_expr(pack_cnt.resize(32), {
      0 => pack_seg0,
      1 => pack_seg1,
      2 => pack_seg2,
      3 => pack_seg3,
      4 => pack_seg4,
      5 => pack_seg5,
      6 => pack_seg6,
      7 => pack_seg7
    }, default: lit(0, width: 32), width: 32)
  end
end

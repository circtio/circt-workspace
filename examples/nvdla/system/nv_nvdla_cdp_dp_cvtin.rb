# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_cvtin.v:2 (fixed configuration)
class NvNvdlaCdpDpCvtin < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_cvtin"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cdp_rdma2dp_pd, width: 33
  input :cdp_rdma2dp_valid
  input :cvt2buf_prdy
  input :cvt2sync_prdy
  input :reg2dp_datin_offset, width: 16
  input :reg2dp_datin_scale, width: 16
  input :reg2dp_datin_shifter, width: 5
  output :cdp_rdma2dp_ready
  output :cvt2buf_pd, width: 26
  output :cvt2buf_pvld
  output :cvt2sync_pd, width: 26
  output :cvt2sync_pvld

  wire :reg2dp_datin_offset_use, width: 16
  wire :reg2dp_datin_scale_use, width: 16
  wire :reg2dp_datin_shifter_use, width: 5
  wire :cdp_cvtin_input_pd_0, width: 8
  wire :cdp_cvtin_output_pd_0, width: 9
  wire :cdp_cvtin_input_rdy
  wire :cdp_cvtin_input_vld
  wire :cdp_cvtin_output_rdy
  wire :cdp_cvtin_output_vld
  wire :cdp_cvtin_output_pd, width: 9
  wire :icvt_out_pd, width: 9
  wire :cdp_cvtin_input_rdy_f
  wire :cdp_cvtin_input_vld_f
  wire :cdp_cvtin_output_rdy_f
  wire :cdp_cvtin_output_vld_f
  wire :cvtin_o_prdy
  wire :cvtin_o_pvld
  wire :data_info_in_pd, width: 25
  wire :data_info_in_pd_d0, width: 25
  wire :data_info_in_rdy
  wire :data_info_in_rdy_d1_f
  wire :data_info_in_rdy_d2_f
  wire :data_info_in_rdy_d3
  wire :data_info_in_vld
  wire :data_info_in_vld_d0
  wire :data_info_out_pd, width: 25
  wire :data_info_out_rdy
  wire :data_info_out_vld
  wire :invalid_flag
  wire :data_info_in_rdy_d0
  wire :skid_flop_data_info_in_rdy_d0
  wire :skid_flop_data_info_in_vld_d0
  wire :skid_flop_data_info_in_pd_d0, width: 25
  wire :pipe_skid_data_info_in_vld_d0
  wire :pipe_skid_data_info_in_pd_d0, width: 25
  wire :skid_data_info_in_vld_d0
  wire :skid_data_info_in_pd_d0, width: 25
  wire :skid_data_info_in_rdy_d0
  wire :pipe_skid_data_info_in_rdy_d0
  wire :data_info_in_vld_d1
  wire :data_info_in_pd_d1, width: 25
  wire :data_info_in_rdy_d1
  wire :skid_flop_data_info_in_rdy_d1
  wire :skid_flop_data_info_in_vld_d1
  wire :skid_flop_data_info_in_pd_d1, width: 25
  wire :pipe_skid_data_info_in_vld_d1
  wire :pipe_skid_data_info_in_pd_d1, width: 25
  wire :skid_data_info_in_vld_d1
  wire :skid_data_info_in_pd_d1, width: 25
  wire :skid_data_info_in_rdy_d1
  wire :pipe_skid_data_info_in_rdy_d1
  wire :data_info_in_vld_d2
  wire :data_info_in_pd_d2, width: 25
  wire :data_info_in_rdy_d2
  wire :skid_flop_data_info_in_rdy_d2
  wire :skid_flop_data_info_in_vld_d2
  wire :skid_flop_data_info_in_pd_d2, width: 25
  wire :pipe_skid_data_info_in_vld_d2
  wire :pipe_skid_data_info_in_pd_d2, width: 25
  wire :skid_data_info_in_vld_d2
  wire :skid_data_info_in_pd_d2, width: 25
  wire :skid_data_info_in_rdy_d2
  wire :pipe_skid_data_info_in_rdy_d2
  wire :data_info_in_vld_d3
  wire :data_info_in_pd_d3, width: 25
  wire :u_HLS_cdp_icvt_0_cfg_alu_in_rsc_z, width: 8
  wire :u_HLS_cdp_icvt_0_chn_data_in_rsc_lz
  wire :u_HLS_cdp_icvt_0_chn_data_out_rsc_lz

  instance :u_HLS_cdp_icvt_0, HlsCdpIcvt
  port :u_HLS_cdp_icvt_0_cfg_alu_in_rsc_z => [:u_HLS_cdp_icvt_0, :cfg_alu_in_rsc_z]
  port :reg2dp_datin_scale_use => [:u_HLS_cdp_icvt_0, :cfg_mul_in_rsc_z]
  port :reg2dp_datin_shifter_use => [:u_HLS_cdp_icvt_0, :cfg_truncate_rsc_z]
  port :cdp_cvtin_input_vld => [:u_HLS_cdp_icvt_0, :chn_data_in_rsc_vz]
  port :cdp_cvtin_input_pd_0 => [:u_HLS_cdp_icvt_0, :chn_data_in_rsc_z]
  port :cdp_cvtin_output_rdy => [:u_HLS_cdp_icvt_0, :chn_data_out_rsc_vz]
  port :nvdla_core_clk => [:u_HLS_cdp_icvt_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_HLS_cdp_icvt_0, :nvdla_core_rstn]
  port [:u_HLS_cdp_icvt_0, :chn_data_in_rsc_lz] => :u_HLS_cdp_icvt_0_chn_data_in_rsc_lz
  port [:u_HLS_cdp_icvt_0, :chn_data_out_rsc_lz] => :u_HLS_cdp_icvt_0_chn_data_out_rsc_lz
  port [:u_HLS_cdp_icvt_0, :chn_data_out_rsc_z] => :cdp_cvtin_output_pd_0

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_info_in_rdy_d0: 1, skid_flop_data_info_in_rdy_d0: 1 } do
    data_info_in_rdy_d0 <= skid_data_info_in_rdy_d0
    skid_flop_data_info_in_rdy_d0 <= skid_data_info_in_rdy_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_data_info_in_vld_d0: 0 } do
    skid_flop_data_info_in_vld_d0 <= mux(skid_flop_data_info_in_rdy_d0, data_info_in_vld_d0, skid_flop_data_info_in_vld_d0)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_data_info_in_pd_d0 <= mux((skid_flop_data_info_in_rdy_d0 & data_info_in_vld_d0), data_info_in_pd_d0, skid_flop_data_info_in_pd_d0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_data_info_in_vld_d0: 0 } do
    pipe_skid_data_info_in_vld_d0 <= mux(skid_data_info_in_rdy_d0, skid_data_info_in_vld_d0, pipe_skid_data_info_in_vld_d0)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_data_info_in_pd_d0 <= mux((skid_data_info_in_rdy_d0 & skid_data_info_in_vld_d0), skid_data_info_in_pd_d0, pipe_skid_data_info_in_pd_d0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_info_in_rdy_d1: 1, skid_flop_data_info_in_rdy_d1: 1 } do
    data_info_in_rdy_d1 <= skid_data_info_in_rdy_d1
    skid_flop_data_info_in_rdy_d1 <= skid_data_info_in_rdy_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_data_info_in_vld_d1: 0 } do
    skid_flop_data_info_in_vld_d1 <= mux(skid_flop_data_info_in_rdy_d1, data_info_in_vld_d1, skid_flop_data_info_in_vld_d1)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_data_info_in_pd_d1 <= mux((skid_flop_data_info_in_rdy_d1 & data_info_in_vld_d1), data_info_in_pd_d1, skid_flop_data_info_in_pd_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_data_info_in_vld_d1: 0 } do
    pipe_skid_data_info_in_vld_d1 <= mux(skid_data_info_in_rdy_d1, skid_data_info_in_vld_d1, pipe_skid_data_info_in_vld_d1)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_data_info_in_pd_d1 <= mux((skid_data_info_in_rdy_d1 & skid_data_info_in_vld_d1), skid_data_info_in_pd_d1, pipe_skid_data_info_in_pd_d1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_info_in_rdy_d2: 1, skid_flop_data_info_in_rdy_d2: 1 } do
    data_info_in_rdy_d2 <= skid_data_info_in_rdy_d2
    skid_flop_data_info_in_rdy_d2 <= skid_data_info_in_rdy_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_data_info_in_vld_d2: 0 } do
    skid_flop_data_info_in_vld_d2 <= mux(skid_flop_data_info_in_rdy_d2, data_info_in_vld_d2, skid_flop_data_info_in_vld_d2)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_data_info_in_pd_d2 <= mux((skid_flop_data_info_in_rdy_d2 & data_info_in_vld_d2), data_info_in_pd_d2, skid_flop_data_info_in_pd_d2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_data_info_in_vld_d2: 0 } do
    pipe_skid_data_info_in_vld_d2 <= mux(skid_data_info_in_rdy_d2, skid_data_info_in_vld_d2, pipe_skid_data_info_in_vld_d2)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_data_info_in_pd_d2 <= mux((skid_data_info_in_rdy_d2 & skid_data_info_in_vld_d2), skid_data_info_in_pd_d2, pipe_skid_data_info_in_pd_d2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_datin_offset_use: 0 } do
    reg2dp_datin_offset_use <= reg2dp_datin_offset
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_datin_scale_use: 0 } do
    reg2dp_datin_scale_use <= reg2dp_datin_scale
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_datin_shifter_use: 0 } do
    reg2dp_datin_shifter_use <= reg2dp_datin_shifter
  end

  behavior do
    cdp_rdma2dp_ready <= (cdp_cvtin_input_rdy_f & data_info_in_rdy)
    data_info_in_vld <= (cdp_rdma2dp_valid & cdp_cvtin_input_rdy_f)
    data_info_in_pd <= cdp_rdma2dp_pd[32..8]
    data_info_in_vld_d0 <= data_info_in_vld
    data_info_in_pd_d0 <= data_info_in_pd
    skid_data_info_in_vld_d0 <= mux(skid_flop_data_info_in_rdy_d0, data_info_in_vld_d0, skid_flop_data_info_in_vld_d0)
    skid_data_info_in_pd_d0 <= mux(skid_flop_data_info_in_rdy_d0, data_info_in_pd_d0, skid_flop_data_info_in_pd_d0)
    skid_data_info_in_rdy_d0 <= (pipe_skid_data_info_in_rdy_d0 | (~pipe_skid_data_info_in_vld_d0))
    pipe_skid_data_info_in_rdy_d0 <= data_info_in_rdy_d1_f
    data_info_in_vld_d1 <= pipe_skid_data_info_in_vld_d0
    data_info_in_pd_d1 <= pipe_skid_data_info_in_pd_d0
    skid_data_info_in_vld_d1 <= mux(skid_flop_data_info_in_rdy_d1, data_info_in_vld_d1, skid_flop_data_info_in_vld_d1)
    skid_data_info_in_pd_d1 <= mux(skid_flop_data_info_in_rdy_d1, data_info_in_pd_d1, skid_flop_data_info_in_pd_d1)
    skid_data_info_in_rdy_d1 <= (pipe_skid_data_info_in_rdy_d1 | (~pipe_skid_data_info_in_vld_d1))
    pipe_skid_data_info_in_rdy_d1 <= data_info_in_rdy_d2_f
    data_info_in_vld_d2 <= pipe_skid_data_info_in_vld_d1
    data_info_in_pd_d2 <= pipe_skid_data_info_in_pd_d1
    skid_data_info_in_vld_d2 <= mux(skid_flop_data_info_in_rdy_d2, data_info_in_vld_d2, skid_flop_data_info_in_vld_d2)
    skid_data_info_in_pd_d2 <= mux(skid_flop_data_info_in_rdy_d2, data_info_in_pd_d2, skid_flop_data_info_in_pd_d2)
    skid_data_info_in_rdy_d2 <= (pipe_skid_data_info_in_rdy_d2 | (~pipe_skid_data_info_in_vld_d2))
    pipe_skid_data_info_in_rdy_d2 <= data_info_in_rdy_d3
    data_info_in_vld_d3 <= pipe_skid_data_info_in_vld_d2
    data_info_in_pd_d3 <= pipe_skid_data_info_in_pd_d2
    data_info_in_rdy <= data_info_in_rdy_d0
    data_info_in_rdy_d1_f <= data_info_in_rdy_d1
    data_info_in_rdy_d2_f <= data_info_in_rdy_d2
    data_info_out_vld <= data_info_in_vld_d3
    data_info_in_rdy_d3 <= data_info_out_rdy
    data_info_out_pd <= data_info_in_pd_d3
    cdp_cvtin_input_vld_f <= (cdp_rdma2dp_valid & data_info_in_rdy)
    cdp_cvtin_input_rdy_f <= reduce_and(cdp_cvtin_input_rdy)
    cdp_cvtin_input_vld <= cdp_cvtin_input_vld_f
    cdp_cvtin_input_pd_0 <= cdp_rdma2dp_pd[7..0]
    cdp_cvtin_output_rdy <= cdp_cvtin_output_rdy_f
    cdp_cvtin_output_vld_f <= reduce_and(cdp_cvtin_output_vld)
    cdp_cvtin_output_rdy_f <= (cvtin_o_prdy & data_info_out_vld)
    cdp_cvtin_output_pd <= cdp_cvtin_output_pd_0
    data_info_out_rdy <= (cvtin_o_prdy & cdp_cvtin_output_vld_f)
    cvtin_o_prdy <= (cvt2buf_prdy & cvt2sync_prdy)
    cvtin_o_pvld <= (cdp_cvtin_output_vld_f & data_info_out_vld)
    invalid_flag <= data_info_out_pd[17]
    icvt_out_pd <= ((~invalid_flag).replicate(9) & cdp_cvtin_output_pd)
    cvt2buf_pd <= cat(data_info_out_pd[16..0], icvt_out_pd)
    cvt2buf_pvld <= (cvtin_o_pvld & cvt2sync_prdy)
    cvt2sync_pvld <= (cvtin_o_pvld & cvt2buf_prdy)
    cvt2sync_pd <= cat(data_info_out_pd[16..0], icvt_out_pd)
    u_HLS_cdp_icvt_0_cfg_alu_in_rsc_z <= reg2dp_datin_offset_use[7..0]
    cdp_cvtin_input_rdy <= u_HLS_cdp_icvt_0_chn_data_in_rsc_lz
    cdp_cvtin_output_vld <= u_HLS_cdp_icvt_0_chn_data_out_rsc_lz
  end
end

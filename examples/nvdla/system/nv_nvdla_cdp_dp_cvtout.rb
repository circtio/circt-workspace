# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_cvtout.v:2 (fixed configuration)
class NvNvdlaCdpDpCvtout < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_cvtout"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cvtout_prdy
  input :mul2ocvt_pd, width: 25
  input :mul2ocvt_pvld
  input :reg2dp_datout_offset, width: 32
  input :reg2dp_datout_scale, width: 16
  input :reg2dp_datout_shifter, width: 6
  input :sync2ocvt_pd, width: 17
  input :sync2ocvt_pvld
  output :cvtout_pd, width: 25
  output :cvtout_pvld
  output :mul2ocvt_prdy
  output :sync2ocvt_prdy

  wire :layer_flag
  wire :reg2dp_datout_offset_use, width: 32
  wire :reg2dp_datout_scale_use, width: 16
  wire :reg2dp_datout_shifter_use, width: 6
  wire :cdp_cvtout_in_ready
  wire :cdp_cvtout_in_valid
  wire :cdp_cvtout_input_pd_0, width: 25
  wire :cdp_cvtout_output_pd_0, width: 8
  wire :cdp_cvtout_input_rdy
  wire :cdp_cvtout_input_vld
  wire :cdp_cvtout_input_rdys
  wire :cdp_cvtout_input_vlds
  wire :cdp_cvtout_output_pd, width: 8
  wire :cdp_cvtout_output_rdys
  wire :cdp_cvtout_output_vlds
  wire :cdp_cvtout_output_rdy
  wire :cdp_cvtout_output_vld
  wire :data_info_in_pd, width: 17
  wire :data_info_in_pd_d0, width: 17
  wire :data_info_in_rdy
  wire :data_info_in_rdy_d4
  wire :data_info_in_rdy_d1_f
  wire :data_info_in_rdy_d2_f
  wire :data_info_in_rdy_d3_f
  wire :data_info_in_vld
  wire :data_info_in_vld_d0
  wire :data_info_out_pd, width: 17
  wire :data_info_out_rdy
  wire :data_info_out_vld
  wire :data_info_in_rdy_d0
  wire :skid_flop_data_info_in_rdy_d0
  wire :skid_flop_data_info_in_vld_d0
  wire :skid_flop_data_info_in_pd_d0, width: 17
  wire :pipe_skid_data_info_in_vld_d0
  wire :pipe_skid_data_info_in_pd_d0, width: 17
  wire :skid_data_info_in_vld_d0
  wire :skid_data_info_in_pd_d0, width: 17
  wire :skid_data_info_in_rdy_d0
  wire :pipe_skid_data_info_in_rdy_d0
  wire :data_info_in_vld_d1
  wire :data_info_in_pd_d1, width: 17
  wire :data_info_in_rdy_d1
  wire :skid_flop_data_info_in_rdy_d1
  wire :skid_flop_data_info_in_vld_d1
  wire :skid_flop_data_info_in_pd_d1, width: 17
  wire :pipe_skid_data_info_in_vld_d1
  wire :pipe_skid_data_info_in_pd_d1, width: 17
  wire :skid_data_info_in_vld_d1
  wire :skid_data_info_in_pd_d1, width: 17
  wire :skid_data_info_in_rdy_d1
  wire :pipe_skid_data_info_in_rdy_d1
  wire :data_info_in_vld_d2
  wire :data_info_in_pd_d2, width: 17
  wire :data_info_in_rdy_d2
  wire :skid_flop_data_info_in_rdy_d2
  wire :skid_flop_data_info_in_vld_d2
  wire :skid_flop_data_info_in_pd_d2, width: 17
  wire :pipe_skid_data_info_in_vld_d2
  wire :pipe_skid_data_info_in_pd_d2, width: 17
  wire :skid_data_info_in_vld_d2
  wire :skid_data_info_in_pd_d2, width: 17
  wire :skid_data_info_in_rdy_d2
  wire :pipe_skid_data_info_in_rdy_d2
  wire :data_info_in_vld_d3
  wire :data_info_in_pd_d3, width: 17
  wire :data_info_in_rdy_d3
  wire :skid_flop_data_info_in_rdy_d3
  wire :skid_flop_data_info_in_vld_d3
  wire :skid_flop_data_info_in_pd_d3, width: 17
  wire :pipe_skid_data_info_in_vld_d3
  wire :pipe_skid_data_info_in_pd_d3, width: 17
  wire :skid_data_info_in_vld_d3
  wire :skid_data_info_in_pd_d3, width: 17
  wire :skid_data_info_in_rdy_d3
  wire :pipe_skid_data_info_in_rdy_d3
  wire :data_info_in_vld_d4
  wire :data_info_in_pd_d4, width: 17
  wire :u_HLS_cdp_ocvt_0_cfg_alu_in_rsc_z, width: 25
  wire :u_HLS_cdp_ocvt_0_chn_data_in_rsc_lz
  wire :u_HLS_cdp_ocvt_0_chn_data_out_rsc_lz

  instance :u_HLS_cdp_ocvt_0, HlsCdpOcvt
  port :u_HLS_cdp_ocvt_0_cfg_alu_in_rsc_z => [:u_HLS_cdp_ocvt_0, :cfg_alu_in_rsc_z]
  port :reg2dp_datout_scale_use => [:u_HLS_cdp_ocvt_0, :cfg_mul_in_rsc_z]
  port :reg2dp_datout_shifter_use => [:u_HLS_cdp_ocvt_0, :cfg_truncate_rsc_z]
  port :cdp_cvtout_input_vlds => [:u_HLS_cdp_ocvt_0, :chn_data_in_rsc_vz]
  port :cdp_cvtout_input_pd_0 => [:u_HLS_cdp_ocvt_0, :chn_data_in_rsc_z]
  port :cdp_cvtout_output_rdys => [:u_HLS_cdp_ocvt_0, :chn_data_out_rsc_vz]
  port :nvdla_core_clk => [:u_HLS_cdp_ocvt_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_HLS_cdp_ocvt_0, :nvdla_core_rstn]
  port [:u_HLS_cdp_ocvt_0, :chn_data_in_rsc_lz] => :u_HLS_cdp_ocvt_0_chn_data_in_rsc_lz
  port [:u_HLS_cdp_ocvt_0, :chn_data_out_rsc_lz] => :u_HLS_cdp_ocvt_0_chn_data_out_rsc_lz
  port [:u_HLS_cdp_ocvt_0, :chn_data_out_rsc_z] => :cdp_cvtout_output_pd_0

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
             reset_values: { data_info_in_rdy_d3: 1, skid_flop_data_info_in_rdy_d3: 1 } do
    data_info_in_rdy_d3 <= skid_data_info_in_rdy_d3
    skid_flop_data_info_in_rdy_d3 <= skid_data_info_in_rdy_d3
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_data_info_in_vld_d3: 0 } do
    skid_flop_data_info_in_vld_d3 <= mux(skid_flop_data_info_in_rdy_d3, data_info_in_vld_d3, skid_flop_data_info_in_vld_d3)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_data_info_in_pd_d3 <= mux((skid_flop_data_info_in_rdy_d3 & data_info_in_vld_d3), data_info_in_pd_d3, skid_flop_data_info_in_pd_d3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_data_info_in_vld_d3: 0 } do
    pipe_skid_data_info_in_vld_d3 <= mux(skid_data_info_in_rdy_d3, skid_data_info_in_vld_d3, pipe_skid_data_info_in_vld_d3)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_data_info_in_pd_d3 <= mux((skid_data_info_in_rdy_d3 & skid_data_info_in_vld_d3), skid_data_info_in_pd_d3, pipe_skid_data_info_in_pd_d3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_datout_offset_use: 0 } do
    reg2dp_datout_offset_use <= reg2dp_datout_offset
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_datout_scale_use: 0 } do
    reg2dp_datout_scale_use <= reg2dp_datout_scale
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_datout_shifter_use: 0 } do
    reg2dp_datout_shifter_use <= reg2dp_datout_shifter
  end

  behavior do
    cdp_cvtout_in_valid <= (sync2ocvt_pvld & mul2ocvt_pvld)
    mul2ocvt_prdy <= (cdp_cvtout_in_ready & sync2ocvt_pvld)
    sync2ocvt_prdy <= (cdp_cvtout_in_ready & mul2ocvt_pvld)
    cdp_cvtout_in_ready <= (cdp_cvtout_input_rdy & data_info_in_rdy)
    data_info_in_vld <= (cdp_cvtout_in_valid & cdp_cvtout_input_rdy)
    data_info_in_pd <= sync2ocvt_pd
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
    pipe_skid_data_info_in_rdy_d2 <= data_info_in_rdy_d3_f
    data_info_in_vld_d3 <= pipe_skid_data_info_in_vld_d2
    data_info_in_pd_d3 <= pipe_skid_data_info_in_pd_d2
    skid_data_info_in_vld_d3 <= mux(skid_flop_data_info_in_rdy_d3, data_info_in_vld_d3, skid_flop_data_info_in_vld_d3)
    skid_data_info_in_pd_d3 <= mux(skid_flop_data_info_in_rdy_d3, data_info_in_pd_d3, skid_flop_data_info_in_pd_d3)
    skid_data_info_in_rdy_d3 <= (pipe_skid_data_info_in_rdy_d3 | (~pipe_skid_data_info_in_vld_d3))
    pipe_skid_data_info_in_rdy_d3 <= data_info_in_rdy_d4
    data_info_in_vld_d4 <= pipe_skid_data_info_in_vld_d3
    data_info_in_pd_d4 <= pipe_skid_data_info_in_pd_d3
    data_info_in_rdy <= data_info_in_rdy_d0
    data_info_in_rdy_d1_f <= data_info_in_rdy_d1
    data_info_in_rdy_d2_f <= data_info_in_rdy_d2
    data_info_in_rdy_d3_f <= data_info_in_rdy_d3
    data_info_out_vld <= data_info_in_vld_d4
    data_info_in_rdy_d4 <= data_info_out_rdy
    data_info_out_pd <= data_info_in_pd_d4
    cdp_cvtout_input_vld <= (cdp_cvtout_in_valid & data_info_in_rdy)
    cdp_cvtout_input_rdy <= reduce_and(cdp_cvtout_input_rdys)
    cdp_cvtout_input_pd_0 <= mul2ocvt_pd
    cdp_cvtout_input_vlds <= (cdp_cvtout_input_vld & cdp_cvtout_input_rdys)
    cdp_cvtout_output_rdys <= (cdp_cvtout_output_rdy & cdp_cvtout_output_vlds)
    cdp_cvtout_output_vld <= reduce_and(cdp_cvtout_output_vlds)
    cdp_cvtout_output_rdy <= (cvtout_prdy & data_info_out_vld)
    cdp_cvtout_output_pd <= cdp_cvtout_output_pd_0
    data_info_out_rdy <= (cvtout_prdy & cdp_cvtout_output_vld)
    cvtout_pvld <= (cdp_cvtout_output_vld & data_info_out_vld)
    cvtout_pd <= cat(data_info_out_pd, cdp_cvtout_output_pd)
    u_HLS_cdp_ocvt_0_cfg_alu_in_rsc_z <= reg2dp_datout_offset_use[24..0]
    cdp_cvtout_input_rdys <= u_HLS_cdp_ocvt_0_chn_data_in_rsc_lz
    cdp_cvtout_output_vlds <= u_HLS_cdp_ocvt_0_chn_data_out_rsc_lz
  end
end

# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_CORE_preproc.v:2 (fixed configuration)
class NvNvdlaPdpCorePreproc < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_CORE_preproc"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pre2cal1d_prdy
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_cube_in_channel, width: 13
  input :reg2dp_cube_in_height, width: 13
  input :reg2dp_cube_in_width, width: 13
  input :reg2dp_flying_mode
  input :reg2dp_op_en
  input :sdp2pdp_pd, width: 8
  input :sdp2pdp_valid
  output :pre2cal1d_pd, width: 22
  output :pre2cal1d_pvld
  output :sdp2pdp_ready

  wire :b_sync
  wire :cube_end
  wire :last_c
  wire :layer_end
  wire :line_end
  wire :load_din
  wire :onfly_en
  wire :op_en_load
  wire :pre2cal1d_info, width: 14
  wire :pre2cal1d_pvld_f
  wire :sdp2pdp_c_end
  wire :sdp2pdp_cube_end
  wire :sdp2pdp_en
  wire :sdp2pdp_line_end
  wire :sdp2pdp_ready_use
  wire :sdp2pdp_surf_end
  wire :sdp2pdp_valid_use
  wire :split_end
  wire :surf_end
  wire :line_cnt, width: 13
  wire :op_en_d1
  wire :pos_c, width: 5
  wire :sdp2pdp_c_cnt, width: 5
  wire :sdp2pdp_en_sync
  wire :sdp2pdp_height_cnt, width: 13
  wire :sdp2pdp_pd_use, width: 8
  wire :sdp2pdp_surf_cnt, width: 10
  wire :surf_cnt, width: 10
  wire :sdp2pdp_width_cnt, width: 13
  wire :w_cnt, width: 13
  wire :waiting_for_op_en
  wire :pipe0_i, width: 9
  wire :sdp2pdp_ready_f
  wire :skid_flop_sdp2pdp_ready_f
  wire :skid_flop_sdp2pdp_valid
  wire :skid_flop_pipe0_i, width: 9
  wire :pipe_skid_sdp2pdp_valid
  wire :pipe_skid_pipe0_i, width: 9
  wire :skid_sdp2pdp_valid
  wire :skid_pipe0_i, width: 9
  wire :skid_sdp2pdp_ready_f
  wire :pipe_skid_sdp2pdp_ready_f
  wire :sdp2pdp_valid_use_f
  wire :pipe0_o, width: 9
  wire :pre2cal1d_data, width: 8
  wire :pre2cal1d_load

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2pdp_c_cnt: 0 } do
    sdp2pdp_c_cnt <= mux(load_din, mux(sdp2pdp_c_end, lit(0, width: 5), (sdp2pdp_c_cnt + lit(1, width: 5)).resize(5)), sdp2pdp_c_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2pdp_width_cnt: 0 } do
    sdp2pdp_width_cnt <= mux(sdp2pdp_c_end, mux(sdp2pdp_line_end, lit(0, width: 13), (sdp2pdp_width_cnt + lit(1, width: 13)).resize(13)), sdp2pdp_width_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2pdp_height_cnt: 0 } do
    sdp2pdp_height_cnt <= mux(sdp2pdp_line_end, mux(sdp2pdp_surf_end, lit(0, width: 13), (sdp2pdp_height_cnt + lit(1, width: 13)).resize(13)), sdp2pdp_height_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2pdp_surf_cnt: 0 } do
    sdp2pdp_surf_cnt <= mux(sdp2pdp_surf_end, mux(sdp2pdp_cube_end, lit(0, width: 10), (sdp2pdp_surf_cnt + lit(1, width: 10)).resize(10)), sdp2pdp_surf_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_en_d1: 0 } do
    op_en_d1 <= reg2dp_op_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { waiting_for_op_en: 1 } do
    _waiting_for_op_en_1 = mux(op_en_load, mux((~onfly_en), lit(1, width: 1), mux(onfly_en, lit(0, width: 1), waiting_for_op_en)), waiting_for_op_en)
    waiting_for_op_en <= mux((layer_end & onfly_en), lit(1, width: 1), _waiting_for_op_en_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sdp2pdp_ready_f: 1, skid_flop_sdp2pdp_ready_f: 1 } do
    sdp2pdp_ready_f <= skid_sdp2pdp_ready_f
    skid_flop_sdp2pdp_ready_f <= skid_sdp2pdp_ready_f
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_sdp2pdp_valid: 0 } do
    skid_flop_sdp2pdp_valid <= mux(skid_flop_sdp2pdp_ready_f, sdp2pdp_valid, skid_flop_sdp2pdp_valid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_pipe0_i <= mux((skid_flop_sdp2pdp_ready_f & sdp2pdp_valid), pipe0_i, skid_flop_pipe0_i)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_sdp2pdp_valid: 0 } do
    pipe_skid_sdp2pdp_valid <= mux(skid_sdp2pdp_ready_f, skid_sdp2pdp_valid, pipe_skid_sdp2pdp_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_pipe0_i <= mux((skid_sdp2pdp_ready_f & skid_sdp2pdp_valid), skid_pipe0_i, pipe_skid_pipe0_i)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pos_c: 0 } do
    pos_c <= mux(pre2cal1d_load, mux(last_c, lit(0, width: 5), (pos_c + lit(1, width: 5)).resize(5)), pos_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { w_cnt: 0 } do
    w_cnt <= mux(last_c, mux(line_end, lit(0, width: 13), (w_cnt + lit(1, width: 13)).resize(13)), w_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { line_cnt: 0 } do
    line_cnt <= mux(line_end, mux(surf_end, lit(0, width: 13), (line_cnt + lit(1, width: 13)).resize(13)), line_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { surf_cnt: 0 } do
    surf_cnt <= mux(surf_end, mux(split_end, lit(0, width: 10), (surf_cnt + lit(1, width: 10)).resize(10)), surf_cnt)
  end

  behavior do
    onfly_en <= (reg2dp_flying_mode == lit(0, width: 1))
    sdp2pdp_c_end <= (load_din & (sdp2pdp_c_cnt == lit(7, width: 5)))
    sdp2pdp_line_end <= (sdp2pdp_c_end & (sdp2pdp_width_cnt == reg2dp_cube_in_width))
    sdp2pdp_surf_end <= (sdp2pdp_line_end & (sdp2pdp_height_cnt == reg2dp_cube_in_height))
    sdp2pdp_cube_end <= (sdp2pdp_surf_end & (sdp2pdp_surf_cnt == reg2dp_cube_in_channel[12..3]))
    op_en_load <= (reg2dp_op_en & (~op_en_d1))
    layer_end <= sdp2pdp_cube_end
    sdp2pdp_en <= (onfly_en & (~waiting_for_op_en))
    pipe0_i <= cat(sdp2pdp_pd, sdp2pdp_en)
    skid_sdp2pdp_valid <= mux(skid_flop_sdp2pdp_ready_f, sdp2pdp_valid, skid_flop_sdp2pdp_valid)
    skid_pipe0_i <= mux(skid_flop_sdp2pdp_ready_f, pipe0_i, skid_flop_pipe0_i)
    skid_sdp2pdp_ready_f <= (pipe_skid_sdp2pdp_ready_f | (~pipe_skid_sdp2pdp_valid))
    pipe_skid_sdp2pdp_ready_f <= sdp2pdp_ready_use
    sdp2pdp_valid_use_f <= pipe_skid_sdp2pdp_valid
    pipe0_o <= pipe_skid_pipe0_i
    sdp2pdp_en_sync <= pipe0_o[0]
    sdp2pdp_pd_use <= pipe0_o[8..1]
    load_din <= ((sdp2pdp_valid & sdp2pdp_ready_f) & sdp2pdp_en)
    sdp2pdp_ready <= (sdp2pdp_ready_f & sdp2pdp_en)
    sdp2pdp_valid_use <= (sdp2pdp_valid_use_f & sdp2pdp_en_sync)
    sdp2pdp_ready_use <= pre2cal1d_prdy
    pre2cal1d_pvld <= sdp2pdp_valid_use
    pre2cal1d_data <= sdp2pdp_pd_use
    pre2cal1d_load <= (pre2cal1d_pvld & pre2cal1d_prdy)
    last_c <= (pre2cal1d_load & (pos_c == lit(7, width: 5)))
    line_end <= (last_c & (w_cnt == reg2dp_cube_in_width))
    surf_end <= (line_end & (line_cnt == reg2dp_cube_in_height))
    split_end <= (surf_end & (surf_cnt == reg2dp_cube_in_channel[12..3]))
    cube_end <= split_end
    b_sync <= line_end
    pre2cal1d_info <= cat(cube_end, split_end, surf_end, line_end, b_sync, pos_c, lit(0, width: 4))
    pre2cal1d_pd <= cat(pre2cal1d_info, pre2cal1d_data)
  end
end

# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_MRDMA_EG_dout.v:2 (fixed configuration)
class NvNvdlaSdpMrdmaEgDout < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_MRDMA_EG_dout"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :op_load
  output :eg_done
  input :cmd2dat_dma_pd, width: 15
  input :cmd2dat_dma_pvld
  output :cmd2dat_dma_prdy
  input :pfifo0_rd_pd, width: 64
  input :pfifo0_rd_pvld
  input :pfifo1_rd_pd, width: 64
  input :pfifo1_rd_pvld
  input :pfifo2_rd_pd, width: 64
  input :pfifo2_rd_pvld
  input :pfifo3_rd_pd, width: 64
  input :pfifo3_rd_pvld
  output :pfifo0_rd_prdy
  output :pfifo1_rd_prdy
  output :pfifo2_rd_prdy
  output :pfifo3_rd_prdy
  output :sdp_mrdma2cmux_pd, width: 258
  output :sdp_mrdma2cmux_valid
  input :sdp_mrdma2cmux_ready
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_in_precision, width: 2
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_perf_nan_inf_count_en
  output :dp2reg_status_inf_input_num, width: 32
  output :dp2reg_status_nan_input_num, width: 32

  wire :cfg_di_16
  wire :cfg_di_fp16
  wire :cfg_di_int16
  wire :cfg_di_int8
  wire :cfg_do_int8
  wire :cfg_mode_1x1_pack
  wire :cfg_perf_nan_inf_count_en
  wire :size_of_beat, width: 14
  wire :beat_cnt, width: 14
  wire :is_last_beat
  wire :cmd2dat_dma_cube_end
  wire :cmd2dat_dma_size, width: 14
  wire :cmd_cube_end
  wire :dat_accept
  wire :dat_batch_end
  wire :dat_data, width: 256
  wire :dat_layer_end
  wire :dat_pd, width: 258
  wire :dat_rdy
  wire :dat_vld
  wire :fifo_vld
  wire :pfifo0_sel
  wire :pfifo1_sel
  wire :pfifo2_sel
  wire :pfifo3_sel
  wire :pfifo0_rd_data, width: 64
  wire :pfifo1_rd_data, width: 64
  wire :pfifo2_rd_data, width: 64
  wire :pfifo3_rd_data, width: 64
  wire :pfifo0_data_byte0_16, width: 16
  wire :pfifo0_data_byte1_16, width: 16
  wire :pfifo0_data_byte2_16, width: 16
  wire :pfifo0_data_byte3_16, width: 16
  wire :pfifo1_data_byte0_16, width: 16
  wire :pfifo1_data_byte1_16, width: 16
  wire :pfifo1_data_byte2_16, width: 16
  wire :pfifo1_data_byte3_16, width: 16
  wire :pfifo2_data_byte0_16, width: 16
  wire :pfifo2_data_byte1_16, width: 16
  wire :pfifo2_data_byte2_16, width: 16
  wire :pfifo2_data_byte3_16, width: 16
  wire :pfifo3_data_byte0_16, width: 16
  wire :pfifo3_data_byte1_16, width: 16
  wire :pfifo3_data_byte2_16, width: 16
  wire :pfifo3_data_byte3_16, width: 16
  wire :pfifo0_data_ext_byte0_int16, width: 32
  wire :pfifo0_data_ext_byte0_16, width: 32
  wire :pfifo0_data_ext_byte1_int16, width: 32
  wire :pfifo0_data_ext_byte1_16, width: 32
  wire :pfifo0_data_ext_byte2_int16, width: 32
  wire :pfifo0_data_ext_byte2_16, width: 32
  wire :pfifo0_data_ext_byte3_int16, width: 32
  wire :pfifo0_data_ext_byte3_16, width: 32
  wire :pfifo1_data_ext_byte0_int16, width: 32
  wire :pfifo1_data_ext_byte0_16, width: 32
  wire :pfifo1_data_ext_byte1_int16, width: 32
  wire :pfifo1_data_ext_byte1_16, width: 32
  wire :pfifo1_data_ext_byte2_int16, width: 32
  wire :pfifo1_data_ext_byte2_16, width: 32
  wire :pfifo1_data_ext_byte3_int16, width: 32
  wire :pfifo1_data_ext_byte3_16, width: 32
  wire :pfifo2_data_ext_byte0_int16, width: 32
  wire :pfifo2_data_ext_byte0_16, width: 32
  wire :pfifo2_data_ext_byte1_int16, width: 32
  wire :pfifo2_data_ext_byte1_16, width: 32
  wire :pfifo2_data_ext_byte2_int16, width: 32
  wire :pfifo2_data_ext_byte2_16, width: 32
  wire :pfifo2_data_ext_byte3_int16, width: 32
  wire :pfifo2_data_ext_byte3_16, width: 32
  wire :pfifo3_data_ext_byte0_int16, width: 32
  wire :pfifo3_data_ext_byte0_16, width: 32
  wire :pfifo3_data_ext_byte1_int16, width: 32
  wire :pfifo3_data_ext_byte1_16, width: 32
  wire :pfifo3_data_ext_byte2_int16, width: 32
  wire :pfifo3_data_ext_byte2_16, width: 32
  wire :pfifo3_data_ext_byte3_int16, width: 32
  wire :pfifo3_data_ext_byte3_16, width: 32
  wire :pfifo0_data_byte0_8, width: 8
  wire :pfifo0_data_byte1_8, width: 8
  wire :pfifo0_data_byte2_8, width: 8
  wire :pfifo0_data_byte3_8, width: 8
  wire :pfifo0_data_byte4_8, width: 8
  wire :pfifo0_data_byte5_8, width: 8
  wire :pfifo0_data_byte6_8, width: 8
  wire :pfifo0_data_byte7_8, width: 8
  wire :pfifo1_data_byte0_8, width: 8
  wire :pfifo1_data_byte1_8, width: 8
  wire :pfifo1_data_byte2_8, width: 8
  wire :pfifo1_data_byte3_8, width: 8
  wire :pfifo1_data_byte4_8, width: 8
  wire :pfifo1_data_byte5_8, width: 8
  wire :pfifo1_data_byte6_8, width: 8
  wire :pfifo1_data_byte7_8, width: 8
  wire :pfifo2_data_byte0_8, width: 8
  wire :pfifo2_data_byte1_8, width: 8
  wire :pfifo2_data_byte2_8, width: 8
  wire :pfifo2_data_byte3_8, width: 8
  wire :pfifo2_data_byte4_8, width: 8
  wire :pfifo2_data_byte5_8, width: 8
  wire :pfifo2_data_byte6_8, width: 8
  wire :pfifo2_data_byte7_8, width: 8
  wire :pfifo3_data_byte0_8, width: 8
  wire :pfifo3_data_byte1_8, width: 8
  wire :pfifo3_data_byte2_8, width: 8
  wire :pfifo3_data_byte3_8, width: 8
  wire :pfifo3_data_byte4_8, width: 8
  wire :pfifo3_data_byte5_8, width: 8
  wire :pfifo3_data_byte6_8, width: 8
  wire :pfifo3_data_byte7_8, width: 8
  wire :pfifo0_data_ext_byte0_8, width: 32
  wire :pfifo0_data_ext_byte1_8, width: 32
  wire :pfifo0_data_ext_byte2_8, width: 32
  wire :pfifo0_data_ext_byte3_8, width: 32
  wire :pfifo0_data_ext_byte4_8, width: 32
  wire :pfifo0_data_ext_byte5_8, width: 32
  wire :pfifo0_data_ext_byte6_8, width: 32
  wire :pfifo0_data_ext_byte7_8, width: 32
  wire :pfifo1_data_ext_byte0_8, width: 32
  wire :pfifo1_data_ext_byte1_8, width: 32
  wire :pfifo1_data_ext_byte2_8, width: 32
  wire :pfifo1_data_ext_byte3_8, width: 32
  wire :pfifo1_data_ext_byte4_8, width: 32
  wire :pfifo1_data_ext_byte5_8, width: 32
  wire :pfifo1_data_ext_byte6_8, width: 32
  wire :pfifo1_data_ext_byte7_8, width: 32
  wire :pfifo2_data_ext_byte0_8, width: 32
  wire :pfifo2_data_ext_byte1_8, width: 32
  wire :pfifo2_data_ext_byte2_8, width: 32
  wire :pfifo2_data_ext_byte3_8, width: 32
  wire :pfifo2_data_ext_byte4_8, width: 32
  wire :pfifo2_data_ext_byte5_8, width: 32
  wire :pfifo2_data_ext_byte6_8, width: 32
  wire :pfifo2_data_ext_byte7_8, width: 32
  wire :pfifo3_data_ext_byte0_8, width: 32
  wire :pfifo3_data_ext_byte1_8, width: 32
  wire :pfifo3_data_ext_byte2_8, width: 32
  wire :pfifo3_data_ext_byte3_8, width: 32
  wire :pfifo3_data_ext_byte4_8, width: 32
  wire :pfifo3_data_ext_byte5_8, width: 32
  wire :pfifo3_data_ext_byte6_8, width: 32
  wire :pfifo3_data_ext_byte7_8, width: 32
  wire :pfifo_data0_16, width: 256
  wire :pfifo_data1_16, width: 256
  wire :pfifo_data2_16, width: 256
  wire :pfifo_data3_16, width: 256
  wire :pfifo_data0_8, width: 256
  wire :pfifo_data1_8, width: 256
  wire :pfifo_data2_8, width: 256
  wire :pfifo_data3_8, width: 256
  wire :pfifo_data_r, width: 256
  wire :pfifo_data, width: 256
  wire :pfifo_sel
  wire :pfifo_vld
  wire :sdp_mrdma2cmux_layer_end
  wire :pipe_p1_sdp_mrdma2cmux_pd, width: 258

  instance :pipe_p1, NvNvdlaSdpMrdmaEgDoutPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :dat_pd => [:pipe_p1, :dat_pd]
  port :dat_vld => [:pipe_p1, :dat_vld]
  port [:pipe_p1, :dat_rdy] => :dat_rdy
  port [:pipe_p1, :sdp_mrdma2cmux_pd] => :pipe_p1_sdp_mrdma2cmux_pd
  port [:pipe_p1, :sdp_mrdma2cmux_valid] => :sdp_mrdma2cmux_valid
  port :sdp_mrdma2cmux_ready => [:pipe_p1, :sdp_mrdma2cmux_ready]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_cnt: 0 } do
    _beat_cnt_1 = mux(is_last_beat, lit(0, width: 14), (beat_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(14))
    beat_cnt <= mux(dat_accept, _beat_cnt_1, beat_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { eg_done: 0 } do
    eg_done <= ((sdp_mrdma2cmux_layer_end & sdp_mrdma2cmux_valid) & sdp_mrdma2cmux_ready)
  end

  behavior do
    cfg_di_int8 <= (reg2dp_in_precision.resize(32) == lit(0, width: 32))
    cfg_di_int16 <= (reg2dp_in_precision.resize(32) == lit(1, width: 32))
    cfg_di_fp16 <= (reg2dp_in_precision.resize(32) == lit(2, width: 32))
    cfg_di_16 <= (cfg_di_int16 | cfg_di_fp16)
    cfg_do_int8 <= (reg2dp_proc_precision.resize(32) == lit(0, width: 32))
    cfg_mode_1x1_pack <= ((reg2dp_width.resize(32) == lit(0, width: 32)) & (reg2dp_height.resize(32) == lit(0, width: 32)))
    cfg_perf_nan_inf_count_en <= reg2dp_perf_nan_inf_count_en
    cmd2dat_dma_prdy <= (((dat_accept & is_last_beat) & fifo_vld) & dat_rdy)
    cmd2dat_dma_size <= cmd2dat_dma_pd[13..0]
    cmd2dat_dma_cube_end <= cmd2dat_dma_pd[14]
    size_of_beat <= (cmd2dat_dma_pvld.replicate(14) & cmd2dat_dma_size)
    cmd_cube_end <= (cmd2dat_dma_pvld.replicate(1) & cmd2dat_dma_cube_end)
    is_last_beat <= (beat_cnt == size_of_beat)
    pfifo0_sel <= (beat_cnt[1..0].resize(32) == lit(0, width: 32))
    pfifo1_sel <= (beat_cnt[1..0].resize(32) == lit(1, width: 32))
    pfifo2_sel <= (beat_cnt[1..0].resize(32) == lit(2, width: 32))
    pfifo3_sel <= (beat_cnt[1..0].resize(32) == lit(3, width: 32))
    _pfifo_vld_2 = (((pfifo3_rd_pvld & pfifo3_sel) | (pfifo2_rd_pvld & pfifo2_sel)) | (pfifo1_rd_pvld & pfifo1_sel))
    pfifo_vld <= (_pfifo_vld_2 | (pfifo0_rd_pvld & pfifo0_sel))
    fifo_vld <= pfifo_vld
    dat_vld <= fifo_vld
    pfifo0_rd_prdy <= (dat_rdy & pfifo0_sel)
    pfifo1_rd_prdy <= (dat_rdy & pfifo1_sel)
    pfifo2_rd_prdy <= (dat_rdy & pfifo2_sel)
    pfifo3_rd_prdy <= (dat_rdy & pfifo3_sel)
    pfifo0_rd_data <= (pfifo0_sel.replicate(64) & pfifo0_rd_pd)
    pfifo1_rd_data <= (pfifo1_sel.replicate(64) & pfifo1_rd_pd)
    pfifo2_rd_data <= (pfifo2_sel.replicate(64) & pfifo2_rd_pd)
    pfifo3_rd_data <= (pfifo3_sel.replicate(64) & pfifo3_rd_pd)
    pfifo0_data_byte0_16 <= pfifo0_rd_data[15..0]
    pfifo0_data_byte1_16 <= pfifo0_rd_data[31..16]
    pfifo0_data_byte2_16 <= pfifo0_rd_data[47..32]
    pfifo0_data_byte3_16 <= pfifo0_rd_data[63..48]
    pfifo1_data_byte0_16 <= pfifo1_rd_data[15..0]
    pfifo1_data_byte1_16 <= pfifo1_rd_data[31..16]
    pfifo1_data_byte2_16 <= pfifo1_rd_data[47..32]
    pfifo1_data_byte3_16 <= pfifo1_rd_data[63..48]
    pfifo2_data_byte0_16 <= pfifo2_rd_data[15..0]
    pfifo2_data_byte1_16 <= pfifo2_rd_data[31..16]
    pfifo2_data_byte2_16 <= pfifo2_rd_data[47..32]
    pfifo2_data_byte3_16 <= pfifo2_rd_data[63..48]
    pfifo3_data_byte0_16 <= pfifo3_rd_data[15..0]
    pfifo3_data_byte1_16 <= pfifo3_rd_data[31..16]
    pfifo3_data_byte2_16 <= pfifo3_rd_data[47..32]
    pfifo3_data_byte3_16 <= pfifo3_rd_data[63..48]
    pfifo0_data_ext_byte0_int16 <= cat(pfifo0_data_byte0_16[15].replicate(16), pfifo0_data_byte0_16)
    pfifo0_data_ext_byte1_int16 <= cat(pfifo0_data_byte1_16[15].replicate(16), pfifo0_data_byte1_16)
    pfifo0_data_ext_byte2_int16 <= cat(pfifo0_data_byte2_16[15].replicate(16), pfifo0_data_byte2_16)
    pfifo0_data_ext_byte3_int16 <= cat(pfifo0_data_byte3_16[15].replicate(16), pfifo0_data_byte3_16)
    pfifo1_data_ext_byte0_int16 <= cat(pfifo1_data_byte0_16[15].replicate(16), pfifo1_data_byte0_16)
    pfifo1_data_ext_byte1_int16 <= cat(pfifo1_data_byte1_16[15].replicate(16), pfifo1_data_byte1_16)
    pfifo1_data_ext_byte2_int16 <= cat(pfifo1_data_byte2_16[15].replicate(16), pfifo1_data_byte2_16)
    pfifo1_data_ext_byte3_int16 <= cat(pfifo1_data_byte3_16[15].replicate(16), pfifo1_data_byte3_16)
    pfifo2_data_ext_byte0_int16 <= cat(pfifo2_data_byte0_16[15].replicate(16), pfifo2_data_byte0_16)
    pfifo2_data_ext_byte1_int16 <= cat(pfifo2_data_byte1_16[15].replicate(16), pfifo2_data_byte1_16)
    pfifo2_data_ext_byte2_int16 <= cat(pfifo2_data_byte2_16[15].replicate(16), pfifo2_data_byte2_16)
    pfifo2_data_ext_byte3_int16 <= cat(pfifo2_data_byte3_16[15].replicate(16), pfifo2_data_byte3_16)
    pfifo3_data_ext_byte0_int16 <= cat(pfifo3_data_byte0_16[15].replicate(16), pfifo3_data_byte0_16)
    pfifo3_data_ext_byte1_int16 <= cat(pfifo3_data_byte1_16[15].replicate(16), pfifo3_data_byte1_16)
    pfifo3_data_ext_byte2_int16 <= cat(pfifo3_data_byte2_16[15].replicate(16), pfifo3_data_byte2_16)
    pfifo3_data_ext_byte3_int16 <= cat(pfifo3_data_byte3_16[15].replicate(16), pfifo3_data_byte3_16)
    pfifo0_data_ext_byte0_16 <= pfifo0_data_ext_byte0_int16
    pfifo0_data_ext_byte1_16 <= pfifo0_data_ext_byte1_int16
    pfifo0_data_ext_byte2_16 <= pfifo0_data_ext_byte2_int16
    pfifo0_data_ext_byte3_16 <= pfifo0_data_ext_byte3_int16
    pfifo1_data_ext_byte0_16 <= pfifo1_data_ext_byte0_int16
    pfifo1_data_ext_byte1_16 <= pfifo1_data_ext_byte1_int16
    pfifo1_data_ext_byte2_16 <= pfifo1_data_ext_byte2_int16
    pfifo1_data_ext_byte3_16 <= pfifo1_data_ext_byte3_int16
    pfifo2_data_ext_byte0_16 <= pfifo2_data_ext_byte0_int16
    pfifo2_data_ext_byte1_16 <= pfifo2_data_ext_byte1_int16
    pfifo2_data_ext_byte2_16 <= pfifo2_data_ext_byte2_int16
    pfifo2_data_ext_byte3_16 <= pfifo2_data_ext_byte3_int16
    pfifo3_data_ext_byte0_16 <= pfifo3_data_ext_byte0_int16
    pfifo3_data_ext_byte1_16 <= pfifo3_data_ext_byte1_int16
    pfifo3_data_ext_byte2_16 <= pfifo3_data_ext_byte2_int16
    pfifo3_data_ext_byte3_16 <= pfifo3_data_ext_byte3_int16
    pfifo_data0_16 <= cat(
      lit(0, width: 128), pfifo0_data_ext_byte3_16, pfifo0_data_ext_byte2_16,
      pfifo0_data_ext_byte1_16, pfifo0_data_ext_byte0_16
    )
    pfifo_data1_16 <= cat(
      lit(0, width: 128), pfifo1_data_ext_byte3_16, pfifo1_data_ext_byte2_16,
      pfifo1_data_ext_byte1_16, pfifo1_data_ext_byte0_16
    )
    pfifo_data2_16 <= cat(
      lit(0, width: 128), pfifo2_data_ext_byte3_16, pfifo2_data_ext_byte2_16,
      pfifo2_data_ext_byte1_16, pfifo2_data_ext_byte0_16
    )
    pfifo_data3_16 <= cat(
      lit(0, width: 128), pfifo3_data_ext_byte3_16, pfifo3_data_ext_byte2_16,
      pfifo3_data_ext_byte1_16, pfifo3_data_ext_byte0_16
    )
    pfifo0_data_byte0_8 <= pfifo0_rd_data[7..0]
    pfifo0_data_byte1_8 <= pfifo0_rd_data[15..8]
    pfifo0_data_byte2_8 <= pfifo0_rd_data[23..16]
    pfifo0_data_byte3_8 <= pfifo0_rd_data[31..24]
    pfifo0_data_byte4_8 <= pfifo0_rd_data[39..32]
    pfifo0_data_byte5_8 <= pfifo0_rd_data[47..40]
    pfifo0_data_byte6_8 <= pfifo0_rd_data[55..48]
    pfifo0_data_byte7_8 <= pfifo0_rd_data[63..56]
    pfifo1_data_byte0_8 <= pfifo1_rd_data[7..0]
    pfifo1_data_byte1_8 <= pfifo1_rd_data[15..8]
    pfifo1_data_byte2_8 <= pfifo1_rd_data[23..16]
    pfifo1_data_byte3_8 <= pfifo1_rd_data[31..24]
    pfifo1_data_byte4_8 <= pfifo1_rd_data[39..32]
    pfifo1_data_byte5_8 <= pfifo1_rd_data[47..40]
    pfifo1_data_byte6_8 <= pfifo1_rd_data[55..48]
    pfifo1_data_byte7_8 <= pfifo1_rd_data[63..56]
    pfifo2_data_byte0_8 <= pfifo2_rd_data[7..0]
    pfifo2_data_byte1_8 <= pfifo2_rd_data[15..8]
    pfifo2_data_byte2_8 <= pfifo2_rd_data[23..16]
    pfifo2_data_byte3_8 <= pfifo2_rd_data[31..24]
    pfifo2_data_byte4_8 <= pfifo2_rd_data[39..32]
    pfifo2_data_byte5_8 <= pfifo2_rd_data[47..40]
    pfifo2_data_byte6_8 <= pfifo2_rd_data[55..48]
    pfifo2_data_byte7_8 <= pfifo2_rd_data[63..56]
    pfifo3_data_byte0_8 <= pfifo3_rd_data[7..0]
    pfifo3_data_byte1_8 <= pfifo3_rd_data[15..8]
    pfifo3_data_byte2_8 <= pfifo3_rd_data[23..16]
    pfifo3_data_byte3_8 <= pfifo3_rd_data[31..24]
    pfifo3_data_byte4_8 <= pfifo3_rd_data[39..32]
    pfifo3_data_byte5_8 <= pfifo3_rd_data[47..40]
    pfifo3_data_byte6_8 <= pfifo3_rd_data[55..48]
    pfifo3_data_byte7_8 <= pfifo3_rd_data[63..56]
    pfifo0_data_ext_byte0_8 <= cat(pfifo0_data_byte0_8[7].replicate(24), pfifo0_data_byte0_8)
    pfifo0_data_ext_byte1_8 <= cat(pfifo0_data_byte1_8[7].replicate(24), pfifo0_data_byte1_8)
    pfifo0_data_ext_byte2_8 <= cat(pfifo0_data_byte2_8[7].replicate(24), pfifo0_data_byte2_8)
    pfifo0_data_ext_byte3_8 <= cat(pfifo0_data_byte3_8[7].replicate(24), pfifo0_data_byte3_8)
    pfifo0_data_ext_byte4_8 <= cat(pfifo0_data_byte4_8[7].replicate(24), pfifo0_data_byte4_8)
    pfifo0_data_ext_byte5_8 <= cat(pfifo0_data_byte5_8[7].replicate(24), pfifo0_data_byte5_8)
    pfifo0_data_ext_byte6_8 <= cat(pfifo0_data_byte6_8[7].replicate(24), pfifo0_data_byte6_8)
    pfifo0_data_ext_byte7_8 <= cat(pfifo0_data_byte7_8[7].replicate(24), pfifo0_data_byte7_8)
    pfifo1_data_ext_byte0_8 <= cat(pfifo1_data_byte0_8[7].replicate(24), pfifo1_data_byte0_8)
    pfifo1_data_ext_byte1_8 <= cat(pfifo1_data_byte1_8[7].replicate(24), pfifo1_data_byte1_8)
    pfifo1_data_ext_byte2_8 <= cat(pfifo1_data_byte2_8[7].replicate(24), pfifo1_data_byte2_8)
    pfifo1_data_ext_byte3_8 <= cat(pfifo1_data_byte3_8[7].replicate(24), pfifo1_data_byte3_8)
    pfifo1_data_ext_byte4_8 <= cat(pfifo1_data_byte4_8[7].replicate(24), pfifo1_data_byte4_8)
    pfifo1_data_ext_byte5_8 <= cat(pfifo1_data_byte5_8[7].replicate(24), pfifo1_data_byte5_8)
    pfifo1_data_ext_byte6_8 <= cat(pfifo1_data_byte6_8[7].replicate(24), pfifo1_data_byte6_8)
    pfifo1_data_ext_byte7_8 <= cat(pfifo1_data_byte7_8[7].replicate(24), pfifo1_data_byte7_8)
    pfifo2_data_ext_byte0_8 <= cat(pfifo2_data_byte0_8[7].replicate(24), pfifo2_data_byte0_8)
    pfifo2_data_ext_byte1_8 <= cat(pfifo2_data_byte1_8[7].replicate(24), pfifo2_data_byte1_8)
    pfifo2_data_ext_byte2_8 <= cat(pfifo2_data_byte2_8[7].replicate(24), pfifo2_data_byte2_8)
    pfifo2_data_ext_byte3_8 <= cat(pfifo2_data_byte3_8[7].replicate(24), pfifo2_data_byte3_8)
    pfifo2_data_ext_byte4_8 <= cat(pfifo2_data_byte4_8[7].replicate(24), pfifo2_data_byte4_8)
    pfifo2_data_ext_byte5_8 <= cat(pfifo2_data_byte5_8[7].replicate(24), pfifo2_data_byte5_8)
    pfifo2_data_ext_byte6_8 <= cat(pfifo2_data_byte6_8[7].replicate(24), pfifo2_data_byte6_8)
    pfifo2_data_ext_byte7_8 <= cat(pfifo2_data_byte7_8[7].replicate(24), pfifo2_data_byte7_8)
    pfifo3_data_ext_byte0_8 <= cat(pfifo3_data_byte0_8[7].replicate(24), pfifo3_data_byte0_8)
    pfifo3_data_ext_byte1_8 <= cat(pfifo3_data_byte1_8[7].replicate(24), pfifo3_data_byte1_8)
    pfifo3_data_ext_byte2_8 <= cat(pfifo3_data_byte2_8[7].replicate(24), pfifo3_data_byte2_8)
    pfifo3_data_ext_byte3_8 <= cat(pfifo3_data_byte3_8[7].replicate(24), pfifo3_data_byte3_8)
    pfifo3_data_ext_byte4_8 <= cat(pfifo3_data_byte4_8[7].replicate(24), pfifo3_data_byte4_8)
    pfifo3_data_ext_byte5_8 <= cat(pfifo3_data_byte5_8[7].replicate(24), pfifo3_data_byte5_8)
    pfifo3_data_ext_byte6_8 <= cat(pfifo3_data_byte6_8[7].replicate(24), pfifo3_data_byte6_8)
    pfifo3_data_ext_byte7_8 <= cat(pfifo3_data_byte7_8[7].replicate(24), pfifo3_data_byte7_8)
    pfifo_data0_8 <= cat(
      pfifo0_data_ext_byte7_8, pfifo0_data_ext_byte6_8, pfifo0_data_ext_byte5_8,
      pfifo0_data_ext_byte4_8, pfifo0_data_ext_byte3_8, pfifo0_data_ext_byte2_8,
      pfifo0_data_ext_byte1_8, pfifo0_data_ext_byte0_8
    )
    pfifo_data1_8 <= cat(
      pfifo1_data_ext_byte7_8, pfifo1_data_ext_byte6_8, pfifo1_data_ext_byte5_8,
      pfifo1_data_ext_byte4_8, pfifo1_data_ext_byte3_8, pfifo1_data_ext_byte2_8,
      pfifo1_data_ext_byte1_8, pfifo1_data_ext_byte0_8
    )
    pfifo_data2_8 <= cat(
      pfifo2_data_ext_byte7_8, pfifo2_data_ext_byte6_8, pfifo2_data_ext_byte5_8,
      pfifo2_data_ext_byte4_8, pfifo2_data_ext_byte3_8, pfifo2_data_ext_byte2_8,
      pfifo2_data_ext_byte1_8, pfifo2_data_ext_byte0_8
    )
    pfifo_data3_8 <= cat(
      pfifo3_data_ext_byte7_8, pfifo3_data_ext_byte6_8, pfifo3_data_ext_byte5_8,
      pfifo3_data_ext_byte4_8, pfifo3_data_ext_byte3_8, pfifo3_data_ext_byte2_8,
      pfifo3_data_ext_byte1_8, pfifo3_data_ext_byte0_8
    )
    dp2reg_status_inf_input_num <= lit(0, width: 32)
    dp2reg_status_nan_input_num <= lit(0, width: 32)
    _pfifo_data_r_3 = mux((lit(1, width: 1) == pfifo3_sel), mux(cfg_di_16, pfifo_data3_16, pfifo_data3_8), lit(0, width: 256))
    _pfifo_data_r_4 = mux((lit(1, width: 1) == pfifo2_sel), mux(cfg_di_16, pfifo_data2_16, pfifo_data2_8), _pfifo_data_r_3)
    _pfifo_data_r_5 = mux((lit(1, width: 1) == pfifo1_sel), mux(cfg_di_16, pfifo_data1_16, pfifo_data1_8), _pfifo_data_r_4)
    pfifo_data_r <= mux((lit(1, width: 1) == pfifo0_sel), mux(cfg_di_16, pfifo_data0_16, pfifo_data0_8), _pfifo_data_r_5)
    dat_data <= pfifo_data_r
    dat_accept <= (dat_vld & dat_rdy)
    dat_layer_end <= (cmd_cube_end & is_last_beat)
    dat_batch_end <= (cmd_cube_end & is_last_beat)
    sdp_mrdma2cmux_layer_end <= sdp_mrdma2cmux_pd[257]
    sdp_mrdma2cmux_pd <= pipe_p1_sdp_mrdma2cmux_pd
    dat_pd <= cat(dat_layer_end, dat_batch_end, dat_data)
  end
end

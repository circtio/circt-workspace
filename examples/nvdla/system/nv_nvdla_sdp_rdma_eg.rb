# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_eg.v:2 (fixed configuration)
class NvNvdlaSdpRdmaEg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_eg"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :op_load
  output :eg_done
  input :cq2eg_pd, width: 16
  input :cq2eg_pvld
  output :cq2eg_prdy
  input :lat_fifo_rd_pd, width: 65
  input :lat_fifo_rd_pvld
  output :lat_fifo_rd_prdy
  output :dma_rd_cdt_lat_fifo_pop
  output :sdp_rdma2dp_alu_pd, width: 129
  output :sdp_rdma2dp_alu_valid
  input :sdp_rdma2dp_alu_ready
  output :sdp_rdma2dp_mul_pd, width: 129
  output :sdp_rdma2dp_mul_valid
  input :sdp_rdma2dp_mul_ready
  input :reg2dp_batch_number, width: 5
  input :reg2dp_channel, width: 13
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_out_precision, width: 2
  input :reg2dp_rdma_data_mode
  input :reg2dp_rdma_data_size
  input :reg2dp_rdma_data_use, width: 2

  wire :cfg_alu_en
  wire :cfg_mul_en
  wire :cfg_do_8
  wire :cfg_dp_8
  wire :cfg_data_size_1byte
  wire :cfg_data_size_2byte
  wire :cfg_mode_1bytex1
  wire :cfg_mode_1bytex2
  wire :cfg_mode_2bytex1
  wire :cfg_mode_2bytex2
  wire :cfg_mode_alu_only
  wire :cfg_mode_both
  wire :cfg_mode_mul_only
  wire :cfg_mode_per_element
  wire :cfg_mode_single
  wire :cq2eg_prdy_hold
  wire :ig2eg_cube_end
  wire :ig2eg_size, width: 15
  wire :beat_size, width: 16
  wire :beat_count, width: 15
  wire :beat_count_nxt, width: 16
  wire :mon_beat_count
  wire :is_last_beat
  wire :is_beat_end
  wire :layer_done
  wire :mul_layer_end
  wire :mul_roc_rdy
  wire :mul_roc_vld
  wire :mul_rod_rdy
  wire :mul_rod_vld
  wire :alu_layer_done
  wire :alu_roc_en
  wire :mul_layer_done
  wire :mul_roc_en
  wire :alu_layer_end
  wire :alu_roc_rdy
  wire :alu_roc_vld
  wire :alu_rod_rdy
  wire :alu_rod_vld
  wire :unpack_out_pd, width: 260
  wire :unpack_out_pvld
  wire :unpack_out_prdy
  wire :mode_1bytex2_alu_rod0_pd, width: 64
  wire :mode_1bytex2_alu_rod1_pd, width: 64
  wire :mode_2bytex2_alu_rod0_pd, width: 64
  wire :mode_2bytex2_alu_rod1_pd, width: 64
  wire :mode_1bytex2_mul_rod0_pd, width: 64
  wire :mode_1bytex2_mul_rod1_pd, width: 64
  wire :mode_2bytex2_mul_rod0_pd, width: 64
  wire :mode_2bytex2_mul_rod1_pd, width: 64
  wire :lat_fifo_rd_mask, width: 4
  wire :lat_fifo_rd_size, width: 3
  wire :lat_fifo_rd_beat_end
  wire :unpack_out_mask, width: 4
  wire :alu_rod0_pd, width: 64
  wire :alu_rod1_pd, width: 64
  wire :alu_rod2_pd, width: 64
  wire :alu_rod3_pd, width: 64
  wire :mul_rod0_pd, width: 64
  wire :mul_rod1_pd, width: 64
  wire :mul_rod2_pd, width: 64
  wire :mul_rod3_pd, width: 64
  wire :alu_rod_mask, width: 4
  wire :mul_rod_mask, width: 4
  wire :alu_roc_size, width: 3
  wire :mul_roc_size, width: 3
  wire :alu_roc_pd, width: 2
  wire :mul_roc_pd, width: 2
  wire :mon_alu_roc_c
  wire :mon_mul_roc_c
  wire :u_rdma_unpack_out_data, width: 260
  wire :u_alu_sdp_rdma2dp_pd, width: 129
  wire :u_mul_sdp_rdma2dp_pd, width: 129
  wire :mode_1bytex2_alu_rod0_pd_7_0, width: 8
  wire :mode_1bytex2_alu_rod0_pd_15_8, width: 8
  wire :mode_1bytex2_alu_rod0_pd_23_16, width: 8
  wire :mode_1bytex2_alu_rod0_pd_31_24, width: 8
  wire :mode_1bytex2_alu_rod0_pd_39_32, width: 8
  wire :mode_1bytex2_alu_rod0_pd_47_40, width: 8
  wire :mode_1bytex2_alu_rod0_pd_55_48, width: 8
  wire :mode_1bytex2_alu_rod0_pd_63_56, width: 8
  wire :mode_1bytex2_alu_rod1_pd_7_0, width: 8
  wire :mode_1bytex2_alu_rod1_pd_15_8, width: 8
  wire :mode_1bytex2_alu_rod1_pd_23_16, width: 8
  wire :mode_1bytex2_alu_rod1_pd_31_24, width: 8
  wire :mode_1bytex2_alu_rod1_pd_39_32, width: 8
  wire :mode_1bytex2_alu_rod1_pd_47_40, width: 8
  wire :mode_1bytex2_alu_rod1_pd_55_48, width: 8
  wire :mode_1bytex2_alu_rod1_pd_63_56, width: 8
  wire :mode_2bytex2_alu_rod0_pd_15_0, width: 16
  wire :mode_2bytex2_alu_rod0_pd_31_16, width: 16
  wire :mode_2bytex2_alu_rod0_pd_47_32, width: 16
  wire :mode_2bytex2_alu_rod0_pd_63_48, width: 16
  wire :mode_2bytex2_alu_rod1_pd_15_0, width: 16
  wire :mode_2bytex2_alu_rod1_pd_31_16, width: 16
  wire :mode_2bytex2_alu_rod1_pd_47_32, width: 16
  wire :mode_2bytex2_alu_rod1_pd_63_48, width: 16
  wire :mode_1bytex2_mul_rod0_pd_7_0, width: 8
  wire :mode_1bytex2_mul_rod0_pd_15_8, width: 8
  wire :mode_1bytex2_mul_rod0_pd_23_16, width: 8
  wire :mode_1bytex2_mul_rod0_pd_31_24, width: 8
  wire :mode_1bytex2_mul_rod0_pd_39_32, width: 8
  wire :mode_1bytex2_mul_rod0_pd_47_40, width: 8
  wire :mode_1bytex2_mul_rod0_pd_55_48, width: 8
  wire :mode_1bytex2_mul_rod0_pd_63_56, width: 8
  wire :mode_1bytex2_mul_rod1_pd_7_0, width: 8
  wire :mode_1bytex2_mul_rod1_pd_15_8, width: 8
  wire :mode_1bytex2_mul_rod1_pd_23_16, width: 8
  wire :mode_1bytex2_mul_rod1_pd_31_24, width: 8
  wire :mode_1bytex2_mul_rod1_pd_39_32, width: 8
  wire :mode_1bytex2_mul_rod1_pd_47_40, width: 8
  wire :mode_1bytex2_mul_rod1_pd_55_48, width: 8
  wire :mode_1bytex2_mul_rod1_pd_63_56, width: 8
  wire :mode_2bytex2_mul_rod0_pd_15_0, width: 16
  wire :mode_2bytex2_mul_rod0_pd_31_16, width: 16
  wire :mode_2bytex2_mul_rod0_pd_47_32, width: 16
  wire :mode_2bytex2_mul_rod0_pd_63_48, width: 16
  wire :mode_2bytex2_mul_rod1_pd_15_0, width: 16
  wire :mode_2bytex2_mul_rod1_pd_31_16, width: 16
  wire :mode_2bytex2_mul_rod1_pd_47_32, width: 16
  wire :mode_2bytex2_mul_rod1_pd_63_48, width: 16

  instance :u_rdma_unpack, NvNvdlaSdpRdmaUnpack
  port :nvdla_core_clk => [:u_rdma_unpack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rdma_unpack, :nvdla_core_rstn]
  port :lat_fifo_rd_pd => [:u_rdma_unpack, :inp_data]
  port :lat_fifo_rd_pvld => [:u_rdma_unpack, :inp_pvld]
  port [:u_rdma_unpack, :inp_prdy] => :lat_fifo_rd_prdy
  port :lat_fifo_rd_beat_end => [:u_rdma_unpack, :inp_end]
  port [:u_rdma_unpack, :out_pvld] => :unpack_out_pvld
  port [:u_rdma_unpack, :out_data] => :u_rdma_unpack_out_data
  port :unpack_out_prdy => [:u_rdma_unpack, :out_prdy]

  instance :u_alu, NvNvdlaSdpRdmaEgRo
  port :nvdla_core_clk => [:u_alu, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_alu, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_alu, :pwrbus_ram_pd]
  port :cfg_dp_8 => [:u_alu, :cfg_dp_8]
  port :cfg_data_size_1byte => [:u_alu, :cfg_dp_size_1byte]
  port :cfg_mode_per_element => [:u_alu, :cfg_mode_per_element]
  port :reg2dp_channel => [:u_alu, :reg2dp_channel]
  port :reg2dp_height => [:u_alu, :reg2dp_height]
  port :reg2dp_width => [:u_alu, :reg2dp_width]
  port :alu_rod0_pd => [:u_alu, :rod0_wr_pd]
  port :alu_rod1_pd => [:u_alu, :rod1_wr_pd]
  port :alu_rod2_pd => [:u_alu, :rod2_wr_pd]
  port :alu_rod3_pd => [:u_alu, :rod3_wr_pd]
  port :alu_rod_mask => [:u_alu, :rod_wr_mask]
  port :alu_rod_vld => [:u_alu, :rod_wr_vld]
  port [:u_alu, :rod_wr_rdy] => :alu_rod_rdy
  port :alu_roc_pd => [:u_alu, :roc_wr_pd]
  port :alu_roc_vld => [:u_alu, :roc_wr_vld]
  port [:u_alu, :roc_wr_rdy] => :alu_roc_rdy
  port [:u_alu, :layer_end] => :alu_layer_end
  port [:u_alu, :sdp_rdma2dp_pd] => :u_alu_sdp_rdma2dp_pd
  port [:u_alu, :sdp_rdma2dp_valid] => :sdp_rdma2dp_alu_valid
  port :sdp_rdma2dp_alu_ready => [:u_alu, :sdp_rdma2dp_ready]

  instance :u_mul, NvNvdlaSdpRdmaEgRo
  port :nvdla_core_clk => [:u_mul, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_mul, :nvdla_core_rstn]
  port :pwrbus_ram_pd => [:u_mul, :pwrbus_ram_pd]
  port :cfg_dp_8 => [:u_mul, :cfg_dp_8]
  port :cfg_data_size_1byte => [:u_mul, :cfg_dp_size_1byte]
  port :cfg_mode_per_element => [:u_mul, :cfg_mode_per_element]
  port :reg2dp_channel => [:u_mul, :reg2dp_channel]
  port :reg2dp_height => [:u_mul, :reg2dp_height]
  port :reg2dp_width => [:u_mul, :reg2dp_width]
  port :mul_rod0_pd => [:u_mul, :rod0_wr_pd]
  port :mul_rod1_pd => [:u_mul, :rod1_wr_pd]
  port :mul_rod2_pd => [:u_mul, :rod2_wr_pd]
  port :mul_rod3_pd => [:u_mul, :rod3_wr_pd]
  port :mul_rod_mask => [:u_mul, :rod_wr_mask]
  port :mul_rod_vld => [:u_mul, :rod_wr_vld]
  port [:u_mul, :rod_wr_rdy] => :mul_rod_rdy
  port :mul_roc_pd => [:u_mul, :roc_wr_pd]
  port :mul_roc_vld => [:u_mul, :roc_wr_vld]
  port [:u_mul, :roc_wr_rdy] => :mul_roc_rdy
  port [:u_mul, :layer_end] => :mul_layer_end
  port [:u_mul, :sdp_rdma2dp_pd] => :u_mul_sdp_rdma2dp_pd
  port [:u_mul, :sdp_rdma2dp_valid] => :sdp_rdma2dp_mul_valid
  port :sdp_rdma2dp_mul_ready => [:u_mul, :sdp_rdma2dp_ready]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_count: 0, mon_beat_count: 0 } do
    beat_count <= mux((lat_fifo_rd_pvld & lat_fifo_rd_prdy), mux(is_last_beat, lit(0, width: 15), beat_count_nxt[14..0]), beat_count)
    mon_beat_count <= mux((lat_fifo_rd_pvld & lat_fifo_rd_prdy), mux(is_last_beat, lit(0, width: 1), beat_count_nxt[15]), mon_beat_count)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { alu_layer_done: 0 } do
    alu_layer_done <= mux(op_load, (~cfg_alu_en), mux(alu_layer_end, lit(1, width: 1), mux(layer_done, lit(0, width: 1), alu_layer_done)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mul_layer_done: 0 } do
    mul_layer_done <= mux(op_load, (~cfg_mul_en), mux(mul_layer_end, lit(1, width: 1), mux(layer_done, lit(0, width: 1), mul_layer_done)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { eg_done: 0 } do
    eg_done <= layer_done
  end

  behavior do
    cfg_data_size_1byte <= (reg2dp_rdma_data_size == lit(0, width: 1))
    cfg_data_size_2byte <= (reg2dp_rdma_data_size == lit(1, width: 1))
    cfg_mode_mul_only <= (reg2dp_rdma_data_use == lit(0, width: 2))
    cfg_mode_alu_only <= (reg2dp_rdma_data_use == lit(1, width: 2))
    cfg_mode_both <= (reg2dp_rdma_data_use == lit(2, width: 2))
    cfg_mode_per_element <= (reg2dp_rdma_data_mode == lit(1, width: 1))
    cfg_mode_single <= (cfg_mode_mul_only | cfg_mode_alu_only)
    cfg_mode_1bytex1 <= (cfg_data_size_1byte & cfg_mode_single)
    cfg_mode_2bytex1 <= (cfg_data_size_2byte & cfg_mode_single)
    cfg_mode_1bytex2 <= (cfg_data_size_1byte & cfg_mode_both)
    cfg_mode_2bytex2 <= (cfg_data_size_2byte & cfg_mode_both)
    cfg_dp_8 <= (reg2dp_proc_precision.resize(32) == lit(0, width: 32))
    cfg_do_8 <= (reg2dp_out_precision.resize(32) == lit(0, width: 32))
    cfg_alu_en <= (cfg_mode_alu_only | cfg_mode_both)
    cfg_mul_en <= (cfg_mode_mul_only | cfg_mode_both)
    dma_rd_cdt_lat_fifo_pop <= (lat_fifo_rd_pvld & lat_fifo_rd_prdy)
    lat_fifo_rd_mask <= cat(lit(0, width: 1).replicate(3), lat_fifo_rd_pd[64])
    _lat_fifo_rd_size_1 = ((lat_fifo_rd_mask[3].resize(3) + lat_fifo_rd_mask[2].resize(3)).resize(3) + lat_fifo_rd_mask[1].resize(3)).resize(3)
    lat_fifo_rd_size <= (_lat_fifo_rd_size_1 + lat_fifo_rd_mask[0].resize(3)).resize(3)
    cq2eg_prdy <= is_beat_end
    ig2eg_size <= cq2eg_pd[14..0]
    ig2eg_cube_end <= cq2eg_pd[15]
    beat_size <= (ig2eg_size.resize(32) + lit(1, width: 32)).resize(32).resize(16)
    beat_count_nxt <= (beat_count.resize(16) + lat_fifo_rd_size.resize(16)).resize(16)
    is_last_beat <= (beat_count_nxt == beat_size)
    is_beat_end <= ((is_last_beat & lat_fifo_rd_pvld) & lat_fifo_rd_prdy)
    lat_fifo_rd_beat_end <= is_last_beat
    unpack_out_mask <= unpack_out_pd[259..256]
    unpack_out_prdy <= mux(cfg_mode_both, (alu_rod_rdy & mul_rod_rdy), mux(cfg_mode_alu_only, alu_rod_rdy, mul_rod_rdy))
    alu_rod0_pd <= mux(cfg_mode_2bytex2, mode_2bytex2_alu_rod0_pd, mux(cfg_mode_1bytex2, mode_1bytex2_alu_rod0_pd, unpack_out_pd[63..0]))
    alu_rod1_pd <= mux(cfg_mode_2bytex2, mode_2bytex2_alu_rod1_pd, mux(cfg_mode_1bytex2, mode_1bytex2_alu_rod1_pd, unpack_out_pd[127..64]))
    alu_rod2_pd <= unpack_out_pd[191..128]
    alu_rod3_pd <= unpack_out_pd[255..192]
    mul_rod0_pd <= mux(cfg_mode_2bytex2, mode_2bytex2_mul_rod0_pd, mux(cfg_mode_1bytex2, mode_1bytex2_mul_rod0_pd, unpack_out_pd[63..0]))
    mul_rod1_pd <= mux(cfg_mode_2bytex2, mode_2bytex2_mul_rod1_pd, mux(cfg_mode_1bytex2, mode_1bytex2_mul_rod1_pd, unpack_out_pd[127..64]))
    mul_rod2_pd <= unpack_out_pd[191..128]
    mul_rod3_pd <= unpack_out_pd[255..192]
    alu_rod_mask <= mux(cfg_mode_both, cat(lit(0, width: 2), unpack_out_mask[2], unpack_out_mask[0]), unpack_out_mask)
    mul_rod_mask <= mux(cfg_mode_both, cat(lit(0, width: 2), unpack_out_mask[2], unpack_out_mask[0]), unpack_out_mask)
    _alu_roc_size_2 = ((alu_rod_mask[3].resize(3) + alu_rod_mask[2].resize(3)).resize(3) + alu_rod_mask[1].resize(3)).resize(3)
    alu_roc_size <= (_alu_roc_size_2 + alu_rod_mask[0].resize(3)).resize(3)
    _mul_roc_size_3 = ((mul_rod_mask[3].resize(3) + mul_rod_mask[2].resize(3)).resize(3) + mul_rod_mask[1].resize(3)).resize(3)
    mul_roc_size <= (_mul_roc_size_3 + mul_rod_mask[0].resize(3)).resize(3)
    alu_rod_vld <= ((cfg_alu_en & unpack_out_pvld) & mux(cfg_mode_both, mul_rod_rdy, lit(1, width: 1)))
    mul_rod_vld <= ((cfg_mul_en & unpack_out_pvld) & mux(cfg_mode_both, alu_rod_rdy, lit(1, width: 1)))
    alu_roc_vld <= ((cfg_alu_en & unpack_out_pvld) & mux(cfg_mode_both, ((mul_roc_rdy & mul_rod_rdy) & alu_rod_rdy), alu_rod_rdy))
    mul_roc_vld <= ((cfg_mul_en & unpack_out_pvld) & mux(cfg_mode_both, ((alu_roc_rdy & mul_rod_rdy) & alu_rod_rdy), mul_rod_rdy))
    alu_roc_pd <= (alu_roc_size.resize(32) - lit(1, width: 32)).resize(3)[1..0]
    mon_alu_roc_c <= (alu_roc_size.resize(32) - lit(1, width: 32)).resize(3)[2]
    mul_roc_pd <= (mul_roc_size.resize(32) - lit(1, width: 32)).resize(3)[1..0]
    mon_mul_roc_c <= (mul_roc_size.resize(32) - lit(1, width: 32)).resize(3)[2]
    layer_done <= (alu_layer_done & mul_layer_done)
    unpack_out_pd <= u_rdma_unpack_out_data
    sdp_rdma2dp_alu_pd <= u_alu_sdp_rdma2dp_pd
    sdp_rdma2dp_mul_pd <= u_mul_sdp_rdma2dp_pd
    mode_1bytex2_alu_rod0_pd_7_0 <= unpack_out_pd[7..0]
    mode_1bytex2_alu_rod0_pd_15_8 <= unpack_out_pd[23..16]
    mode_1bytex2_alu_rod0_pd_23_16 <= unpack_out_pd[39..32]
    mode_1bytex2_alu_rod0_pd_31_24 <= unpack_out_pd[55..48]
    mode_1bytex2_alu_rod0_pd_39_32 <= unpack_out_pd[71..64]
    mode_1bytex2_alu_rod0_pd_47_40 <= unpack_out_pd[87..80]
    mode_1bytex2_alu_rod0_pd_55_48 <= unpack_out_pd[103..96]
    mode_1bytex2_alu_rod0_pd_63_56 <= unpack_out_pd[119..112]
    mode_1bytex2_alu_rod0_pd <= cat(
      mode_1bytex2_alu_rod0_pd_63_56, mode_1bytex2_alu_rod0_pd_55_48, mode_1bytex2_alu_rod0_pd_47_40,
      mode_1bytex2_alu_rod0_pd_39_32, mode_1bytex2_alu_rod0_pd_31_24, mode_1bytex2_alu_rod0_pd_23_16,
      mode_1bytex2_alu_rod0_pd_15_8, mode_1bytex2_alu_rod0_pd_7_0
    )
    mode_1bytex2_alu_rod1_pd_7_0 <= unpack_out_pd[135..128]
    mode_1bytex2_alu_rod1_pd_15_8 <= unpack_out_pd[151..144]
    mode_1bytex2_alu_rod1_pd_23_16 <= unpack_out_pd[167..160]
    mode_1bytex2_alu_rod1_pd_31_24 <= unpack_out_pd[183..176]
    mode_1bytex2_alu_rod1_pd_39_32 <= unpack_out_pd[199..192]
    mode_1bytex2_alu_rod1_pd_47_40 <= unpack_out_pd[215..208]
    mode_1bytex2_alu_rod1_pd_55_48 <= unpack_out_pd[231..224]
    mode_1bytex2_alu_rod1_pd_63_56 <= unpack_out_pd[247..240]
    mode_1bytex2_alu_rod1_pd <= cat(
      mode_1bytex2_alu_rod1_pd_63_56, mode_1bytex2_alu_rod1_pd_55_48, mode_1bytex2_alu_rod1_pd_47_40,
      mode_1bytex2_alu_rod1_pd_39_32, mode_1bytex2_alu_rod1_pd_31_24, mode_1bytex2_alu_rod1_pd_23_16,
      mode_1bytex2_alu_rod1_pd_15_8, mode_1bytex2_alu_rod1_pd_7_0
    )
    mode_2bytex2_alu_rod0_pd_15_0 <= unpack_out_pd[15..0]
    mode_2bytex2_alu_rod0_pd_31_16 <= unpack_out_pd[47..32]
    mode_2bytex2_alu_rod0_pd_47_32 <= unpack_out_pd[79..64]
    mode_2bytex2_alu_rod0_pd_63_48 <= unpack_out_pd[111..96]
    mode_2bytex2_alu_rod0_pd <= cat(
      mode_2bytex2_alu_rod0_pd_63_48, mode_2bytex2_alu_rod0_pd_47_32, mode_2bytex2_alu_rod0_pd_31_16,
      mode_2bytex2_alu_rod0_pd_15_0
    )
    mode_2bytex2_alu_rod1_pd_15_0 <= unpack_out_pd[143..128]
    mode_2bytex2_alu_rod1_pd_31_16 <= unpack_out_pd[175..160]
    mode_2bytex2_alu_rod1_pd_47_32 <= unpack_out_pd[207..192]
    mode_2bytex2_alu_rod1_pd_63_48 <= unpack_out_pd[239..224]
    mode_2bytex2_alu_rod1_pd <= cat(
      mode_2bytex2_alu_rod1_pd_63_48, mode_2bytex2_alu_rod1_pd_47_32, mode_2bytex2_alu_rod1_pd_31_16,
      mode_2bytex2_alu_rod1_pd_15_0
    )
    mode_1bytex2_mul_rod0_pd_7_0 <= unpack_out_pd[15..8]
    mode_1bytex2_mul_rod0_pd_15_8 <= unpack_out_pd[31..24]
    mode_1bytex2_mul_rod0_pd_23_16 <= unpack_out_pd[47..40]
    mode_1bytex2_mul_rod0_pd_31_24 <= unpack_out_pd[63..56]
    mode_1bytex2_mul_rod0_pd_39_32 <= unpack_out_pd[79..72]
    mode_1bytex2_mul_rod0_pd_47_40 <= unpack_out_pd[95..88]
    mode_1bytex2_mul_rod0_pd_55_48 <= unpack_out_pd[111..104]
    mode_1bytex2_mul_rod0_pd_63_56 <= unpack_out_pd[127..120]
    mode_1bytex2_mul_rod0_pd <= cat(
      mode_1bytex2_mul_rod0_pd_63_56, mode_1bytex2_mul_rod0_pd_55_48, mode_1bytex2_mul_rod0_pd_47_40,
      mode_1bytex2_mul_rod0_pd_39_32, mode_1bytex2_mul_rod0_pd_31_24, mode_1bytex2_mul_rod0_pd_23_16,
      mode_1bytex2_mul_rod0_pd_15_8, mode_1bytex2_mul_rod0_pd_7_0
    )
    mode_1bytex2_mul_rod1_pd_7_0 <= unpack_out_pd[143..136]
    mode_1bytex2_mul_rod1_pd_15_8 <= unpack_out_pd[159..152]
    mode_1bytex2_mul_rod1_pd_23_16 <= unpack_out_pd[175..168]
    mode_1bytex2_mul_rod1_pd_31_24 <= unpack_out_pd[191..184]
    mode_1bytex2_mul_rod1_pd_39_32 <= unpack_out_pd[207..200]
    mode_1bytex2_mul_rod1_pd_47_40 <= unpack_out_pd[223..216]
    mode_1bytex2_mul_rod1_pd_55_48 <= unpack_out_pd[239..232]
    mode_1bytex2_mul_rod1_pd_63_56 <= unpack_out_pd[255..248]
    mode_1bytex2_mul_rod1_pd <= cat(
      mode_1bytex2_mul_rod1_pd_63_56, mode_1bytex2_mul_rod1_pd_55_48, mode_1bytex2_mul_rod1_pd_47_40,
      mode_1bytex2_mul_rod1_pd_39_32, mode_1bytex2_mul_rod1_pd_31_24, mode_1bytex2_mul_rod1_pd_23_16,
      mode_1bytex2_mul_rod1_pd_15_8, mode_1bytex2_mul_rod1_pd_7_0
    )
    mode_2bytex2_mul_rod0_pd_15_0 <= unpack_out_pd[31..16]
    mode_2bytex2_mul_rod0_pd_31_16 <= unpack_out_pd[63..48]
    mode_2bytex2_mul_rod0_pd_47_32 <= unpack_out_pd[95..80]
    mode_2bytex2_mul_rod0_pd_63_48 <= unpack_out_pd[127..112]
    mode_2bytex2_mul_rod0_pd <= cat(
      mode_2bytex2_mul_rod0_pd_63_48, mode_2bytex2_mul_rod0_pd_47_32, mode_2bytex2_mul_rod0_pd_31_16,
      mode_2bytex2_mul_rod0_pd_15_0
    )
    mode_2bytex2_mul_rod1_pd_15_0 <= unpack_out_pd[159..144]
    mode_2bytex2_mul_rod1_pd_31_16 <= unpack_out_pd[191..176]
    mode_2bytex2_mul_rod1_pd_47_32 <= unpack_out_pd[223..208]
    mode_2bytex2_mul_rod1_pd_63_48 <= unpack_out_pd[255..240]
    mode_2bytex2_mul_rod1_pd <= cat(
      mode_2bytex2_mul_rod1_pd_63_48, mode_2bytex2_mul_rod1_pd_47_32, mode_2bytex2_mul_rod1_pd_31_16,
      mode_2bytex2_mul_rod1_pd_15_0
    )
  end
end

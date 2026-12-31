# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_MRDMA_EG_din.v:4 (fixed configuration)
class NvNvdlaSdpMrdmaEgDin < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_MRDMA_EG_din"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_src_ram_type
  output :cmd2dat_spt_prdy
  input :cmd2dat_spt_pd, width: 13
  input :cmd2dat_spt_pvld
  output :dma_rd_cdt_lat_fifo_pop
  output :dma_rd_rsp_ram_type
  input :dma_rd_rsp_pd, width: 65
  input :dma_rd_rsp_vld
  output :dma_rd_rsp_rdy
  input :pfifo0_rd_prdy
  input :pfifo1_rd_prdy
  input :pfifo2_rd_prdy
  input :pfifo3_rd_prdy
  output :pfifo0_rd_pd, width: 64
  output :pfifo0_rd_pvld
  output :pfifo1_rd_pd, width: 64
  output :pfifo1_rd_pvld
  output :pfifo2_rd_pd, width: 64
  output :pfifo2_rd_pvld
  output :pfifo3_rd_pd, width: 64
  output :pfifo3_rd_pvld

  wire :cmd2dat_spt_primary
  wire :cmd2dat_spt_size, width: 13
  wire :cmd_size, width: 14
  wire :is_last_beat
  wire :beat_cnt, width: 13
  wire :beat_cnt_nxt, width: 14
  wire :mon_beat_cnt
  wire :lat_ecc_rd_accept
  wire :lat_ecc_rd_data, width: 64
  wire :lat_ecc_rd_mask, width: 4
  wire :lat_ecc_rd_pd, width: 65
  wire :lat_ecc_rd_pvld
  wire :lat_ecc_rd_prdy
  wire :pfifo0_wr_pd, width: 64
  wire :pfifo0_wr_prdy
  wire :pfifo0_wr_pvld
  wire :pfifo1_wr_pd, width: 64
  wire :pfifo1_wr_prdy
  wire :pfifo1_wr_pvld
  wire :pfifo2_wr_pd, width: 64
  wire :pfifo2_wr_prdy
  wire :pfifo2_wr_pvld
  wire :pfifo3_wr_pd, width: 64
  wire :pfifo3_wr_prdy
  wire :pfifo3_wr_pvld
  wire :unpack_out_pd, width: 260
  wire :unpack_out_pvld
  wire :unpack_out_prdy
  wire :pfifo_wr_rdy
  wire :pfifo_wr_vld
  wire :pfifo_wr_mask, width: 4
  wire :lat_ecc_rd_size, width: 3
  wire :lat_ecc_rd_beat_end
  wire :u_lat_fifo_lat_rd_pd, width: 65
  wire :u_rdma_unpack_out_data, width: 260
  wire :u_pfifo0_pfifo_rd_pd, width: 64
  wire :u_pfifo1_pfifo_rd_pd, width: 64
  wire :u_pfifo2_pfifo_rd_pd, width: 64
  wire :u_pfifo3_pfifo_rd_pd, width: 64

  instance :u_lat_fifo, NvNvdlaSdpMrdmaEgLatFifo8x65
  port :nvdla_core_clk => [:u_lat_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_lat_fifo, :nvdla_core_rstn]
  port [:u_lat_fifo, :lat_wr_prdy] => :dma_rd_rsp_rdy
  port :dma_rd_rsp_vld => [:u_lat_fifo, :lat_wr_pvld]
  port :dma_rd_rsp_pd => [:u_lat_fifo, :lat_wr_pd]
  port :lat_ecc_rd_prdy => [:u_lat_fifo, :lat_rd_prdy]
  port [:u_lat_fifo, :lat_rd_pvld] => :lat_ecc_rd_pvld
  port [:u_lat_fifo, :lat_rd_pd] => :u_lat_fifo_lat_rd_pd
  port :pwrbus_ram_pd => [:u_lat_fifo, :pwrbus_ram_pd]

  instance :u_rdma_unpack, NvNvdlaSdpRdmaUnpack
  port :nvdla_core_clk => [:u_rdma_unpack, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_rdma_unpack, :nvdla_core_rstn]
  port :lat_ecc_rd_pd => [:u_rdma_unpack, :inp_data]
  port :lat_ecc_rd_pvld => [:u_rdma_unpack, :inp_pvld]
  port [:u_rdma_unpack, :inp_prdy] => :lat_ecc_rd_prdy
  port :lat_ecc_rd_beat_end => [:u_rdma_unpack, :inp_end]
  port [:u_rdma_unpack, :out_pvld] => :unpack_out_pvld
  port [:u_rdma_unpack, :out_data] => :u_rdma_unpack_out_data
  port :unpack_out_prdy => [:u_rdma_unpack, :out_prdy]

  instance :u_pfifo0, NvNvdlaSdpMrdmaEgPfifo
  port :nvdla_core_clk => [:u_pfifo0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_pfifo0, :nvdla_core_rstn]
  port [:u_pfifo0, :pfifo_wr_prdy] => :pfifo0_wr_prdy
  port :pfifo0_wr_pvld => [:u_pfifo0, :pfifo_wr_pvld]
  port :pfifo0_wr_pd => [:u_pfifo0, :pfifo_wr_pd]
  port :pfifo0_rd_prdy => [:u_pfifo0, :pfifo_rd_prdy]
  port [:u_pfifo0, :pfifo_rd_pvld] => :pfifo0_rd_pvld
  port [:u_pfifo0, :pfifo_rd_pd] => :u_pfifo0_pfifo_rd_pd

  instance :u_pfifo1, NvNvdlaSdpMrdmaEgPfifo
  port :nvdla_core_clk => [:u_pfifo1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_pfifo1, :nvdla_core_rstn]
  port [:u_pfifo1, :pfifo_wr_prdy] => :pfifo1_wr_prdy
  port :pfifo1_wr_pvld => [:u_pfifo1, :pfifo_wr_pvld]
  port :pfifo1_wr_pd => [:u_pfifo1, :pfifo_wr_pd]
  port :pfifo1_rd_prdy => [:u_pfifo1, :pfifo_rd_prdy]
  port [:u_pfifo1, :pfifo_rd_pvld] => :pfifo1_rd_pvld
  port [:u_pfifo1, :pfifo_rd_pd] => :u_pfifo1_pfifo_rd_pd

  instance :u_pfifo2, NvNvdlaSdpMrdmaEgPfifo
  port :nvdla_core_clk => [:u_pfifo2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_pfifo2, :nvdla_core_rstn]
  port [:u_pfifo2, :pfifo_wr_prdy] => :pfifo2_wr_prdy
  port :pfifo2_wr_pvld => [:u_pfifo2, :pfifo_wr_pvld]
  port :pfifo2_wr_pd => [:u_pfifo2, :pfifo_wr_pd]
  port :pfifo2_rd_prdy => [:u_pfifo2, :pfifo_rd_prdy]
  port [:u_pfifo2, :pfifo_rd_pvld] => :pfifo2_rd_pvld
  port [:u_pfifo2, :pfifo_rd_pd] => :u_pfifo2_pfifo_rd_pd

  instance :u_pfifo3, NvNvdlaSdpMrdmaEgPfifo
  port :nvdla_core_clk => [:u_pfifo3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_pfifo3, :nvdla_core_rstn]
  port [:u_pfifo3, :pfifo_wr_prdy] => :pfifo3_wr_prdy
  port :pfifo3_wr_pvld => [:u_pfifo3, :pfifo_wr_pvld]
  port :pfifo3_wr_pd => [:u_pfifo3, :pfifo_wr_pd]
  port :pfifo3_rd_prdy => [:u_pfifo3, :pfifo_rd_prdy]
  port [:u_pfifo3, :pfifo_rd_pvld] => :pfifo3_rd_pvld
  port [:u_pfifo3, :pfifo_rd_pd] => :u_pfifo3_pfifo_rd_pd

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_cnt: 0, mon_beat_cnt: 0 } do
    beat_cnt <= mux(lat_ecc_rd_accept, mux(is_last_beat, lit(0, width: 13), beat_cnt_nxt[12..0]), beat_cnt)
    mon_beat_cnt <= mux(lat_ecc_rd_accept, mux(is_last_beat, lit(0, width: 1), beat_cnt_nxt[13]), mon_beat_cnt)
  end

  behavior do
    dma_rd_rsp_ram_type <= reg2dp_src_ram_type
    dma_rd_cdt_lat_fifo_pop <= (lat_ecc_rd_pvld & lat_ecc_rd_prdy)
    lat_ecc_rd_accept <= (lat_ecc_rd_pvld & lat_ecc_rd_prdy)
    lat_ecc_rd_data <= lat_ecc_rd_pd[63..0]
    lat_ecc_rd_mask <= cat(lit(0, width: 1).replicate(3), lat_ecc_rd_pd[64])
    _lat_ecc_rd_size_1 = ((lit(0, width: 1).resize(3) + lit(0, width: 1).resize(3)).resize(3) + lit(0, width: 1).resize(3)).resize(3)
    lat_ecc_rd_size <= (_lat_ecc_rd_size_1 + lat_ecc_rd_pd[64].resize(3)).resize(3)
    cmd2dat_spt_prdy <= (lat_ecc_rd_accept & is_last_beat)
    cmd2dat_spt_size <= cmd2dat_spt_pd
    _cmd_size_2 = mux(cmd2dat_spt_pvld, (cmd2dat_spt_size.resize(32) + lit(1, width: 32)).resize(32), lit(0, width: 32))
    cmd_size <= _cmd_size_2.resize(14)
    beat_cnt_nxt <= (beat_cnt.resize(14) + lat_ecc_rd_size.resize(14)).resize(14)
    is_last_beat <= (beat_cnt_nxt == cmd_size)
    lat_ecc_rd_beat_end <= is_last_beat
    unpack_out_prdy <= pfifo_wr_rdy
    pfifo_wr_mask <= unpack_out_pd[259..256]
    pfifo_wr_vld <= unpack_out_pvld
    pfifo0_wr_pd <= unpack_out_pd[63..0]
    pfifo1_wr_pd <= unpack_out_pd[127..64]
    pfifo2_wr_pd <= unpack_out_pd[191..128]
    pfifo3_wr_pd <= unpack_out_pd[255..192]
    _pfifo_wr_rdy_3 = (((pfifo_wr_mask[0] & (~pfifo0_wr_prdy)) | (pfifo_wr_mask[1] & (~pfifo1_wr_prdy))) | (pfifo_wr_mask[2] & (~pfifo2_wr_prdy)))
    pfifo_wr_rdy <= (~(_pfifo_wr_rdy_3 | (pfifo_wr_mask[3] & (~pfifo3_wr_prdy))))
    _pfifo0_wr_pvld_4 = (((pfifo_wr_mask[1] & (~pfifo1_wr_prdy)) | (pfifo_wr_mask[2] & (~pfifo2_wr_prdy))) | (pfifo_wr_mask[3] & (~pfifo3_wr_prdy)))
    pfifo0_wr_pvld <= ((pfifo_wr_vld & pfifo_wr_mask[0]) & (~_pfifo0_wr_pvld_4))
    _pfifo1_wr_pvld_5 = (((pfifo_wr_mask[0] & (~pfifo0_wr_prdy)) | (pfifo_wr_mask[2] & (~pfifo2_wr_prdy))) | (pfifo_wr_mask[3] & (~pfifo3_wr_prdy)))
    pfifo1_wr_pvld <= ((pfifo_wr_vld & pfifo_wr_mask[1]) & (~_pfifo1_wr_pvld_5))
    _pfifo2_wr_pvld_6 = (((pfifo_wr_mask[0] & (~pfifo0_wr_prdy)) | (pfifo_wr_mask[1] & (~pfifo1_wr_prdy))) | (pfifo_wr_mask[3] & (~pfifo3_wr_prdy)))
    pfifo2_wr_pvld <= ((pfifo_wr_vld & pfifo_wr_mask[2]) & (~_pfifo2_wr_pvld_6))
    pfifo3_wr_pvld <= ((pfifo_wr_vld & pfifo_wr_mask[3]) & (~_pfifo_wr_rdy_3))
    lat_ecc_rd_pd <= u_lat_fifo_lat_rd_pd
    unpack_out_pd <= u_rdma_unpack_out_data
    pfifo0_rd_pd <= u_pfifo0_pfifo_rd_pd
    pfifo1_rd_pd <= u_pfifo1_pfifo_rd_pd
    pfifo2_rd_pd <= u_pfifo2_pfifo_rd_pd
    pfifo3_rd_pd <= u_pfifo3_pfifo_rd_pd
  end
end

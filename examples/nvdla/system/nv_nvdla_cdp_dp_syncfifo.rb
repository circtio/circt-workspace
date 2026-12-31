# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_syncfifo.v:2 (fixed configuration)
class NvNvdlaCdpDpSyncfifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_syncfifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cvt2sync_pd, width: 26
  input :cvt2sync_pvld
  input :pwrbus_ram_pd, width: 32
  input :sum2sync_pd, width: 21
  input :sum2sync_pvld
  input :sync2itp_prdy
  input :sync2mul_prdy
  input :sync2ocvt_prdy
  output :cvt2sync_prdy
  output :sum2sync_prdy
  output :sync2itp_pd, width: 21
  output :sync2itp_pvld
  output :sync2mul_pd, width: 9
  output :sync2mul_pvld
  output :sync2ocvt_pd, width: 17
  output :sync2ocvt_pvld

  wire :data_pd, width: 9
  wire :data_sync_rd_pd, width: 9
  wire :data_sync_rd_prdy
  wire :data_sync_rd_pvld
  wire :data_sync_wr_prdy
  wire :data_vld
  wire :info_pd, width: 17
  wire :info_sync_rd_pd, width: 17
  wire :info_sync_rd_prdy
  wire :info_sync_rd_pvld
  wire :info_sync_wr_prdy
  wire :info_vld
  wire :pipe_data_vld
  wire :pipe_data_pd, width: 9
  wire :data_rdy
  wire :pipe_data_rdy
  wire :data_sync_wr_pvld
  wire :data_sync_wr_pd, width: 9
  wire :pipe_info_vld
  wire :pipe_info_pd, width: 17
  wire :info_rdy
  wire :pipe_info_rdy
  wire :info_sync_wr_pvld
  wire :info_sync_wr_pd, width: 17
  wire :u_info_sync_fifo_info_rd_pd, width: 17

  instance :u_data_sync_fifo, NvNvdlaCdpDpDataFifo80x9
  port :nvdla_core_clk => [:u_data_sync_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_data_sync_fifo, :nvdla_core_rstn]
  port [:u_data_sync_fifo, :data_wr_prdy] => :data_sync_wr_prdy
  port :data_sync_wr_pvld => [:u_data_sync_fifo, :data_wr_pvld]
  port :data_sync_wr_pd => [:u_data_sync_fifo, :data_wr_pd]
  port :data_sync_rd_prdy => [:u_data_sync_fifo, :data_rd_prdy]
  port [:u_data_sync_fifo, :data_rd_pvld] => :data_sync_rd_pvld
  port [:u_data_sync_fifo, :data_rd_pd] => :data_sync_rd_pd
  port :pwrbus_ram_pd => [:u_data_sync_fifo, :pwrbus_ram_pd]

  instance :u_info_sync_fifo, NvNvdlaCdpDpInfoFifo
  port :nvdla_core_clk => [:u_info_sync_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_info_sync_fifo, :nvdla_core_rstn]
  port [:u_info_sync_fifo, :info_wr_prdy] => :info_sync_wr_prdy
  port :info_sync_wr_pvld => [:u_info_sync_fifo, :info_wr_pvld]
  port :info_sync_wr_pd => [:u_info_sync_fifo, :info_wr_pd]
  port :info_sync_rd_prdy => [:u_info_sync_fifo, :info_rd_prdy]
  port [:u_info_sync_fifo, :info_rd_pvld] => :info_sync_rd_pvld
  port [:u_info_sync_fifo, :info_rd_pd] => :u_info_sync_fifo_info_rd_pd
  port :pwrbus_ram_pd => [:u_info_sync_fifo, :pwrbus_ram_pd]

  instance :u_sumpd_sync_fifo, NvNvdlaCdpDpSumpdFifo60x21
  port :nvdla_core_clk => [:u_sumpd_sync_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_sumpd_sync_fifo, :nvdla_core_rstn]
  port [:u_sumpd_sync_fifo, :sumpd_wr_prdy] => :sum2sync_prdy
  port :sum2sync_pvld => [:u_sumpd_sync_fifo, :sumpd_wr_pvld]
  port :sum2sync_pd => [:u_sumpd_sync_fifo, :sumpd_wr_pd]
  port :sync2itp_prdy => [:u_sumpd_sync_fifo, :sumpd_rd_prdy]
  port [:u_sumpd_sync_fifo, :sumpd_rd_pvld] => :sync2itp_pvld
  port [:u_sumpd_sync_fifo, :sumpd_rd_pd] => :sync2itp_pd
  port :pwrbus_ram_pd => [:u_sumpd_sync_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_data_vld: 0 } do
    pipe_data_vld <= mux(data_rdy, data_vld, pipe_data_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_data_pd <= mux((data_rdy & data_vld), data_pd, pipe_data_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_info_vld: 0 } do
    pipe_info_vld <= mux(info_rdy, info_vld, pipe_info_vld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_info_pd <= mux((info_rdy & info_vld), info_pd, pipe_info_pd)
  end

  behavior do
    data_rdy <= (pipe_data_rdy | (~pipe_data_vld))
    pipe_data_rdy <= data_sync_wr_prdy
    data_sync_wr_pvld <= pipe_data_vld
    data_sync_wr_pd <= pipe_data_pd
    info_rdy <= (pipe_info_rdy | (~pipe_info_vld))
    pipe_info_rdy <= info_sync_wr_prdy
    info_sync_wr_pvld <= pipe_info_vld
    info_sync_wr_pd <= pipe_info_pd
    cvt2sync_prdy <= (data_rdy & info_rdy)
    data_vld <= (cvt2sync_pvld & info_rdy)
    info_vld <= (cvt2sync_pvld & data_rdy)
    data_pd <= cvt2sync_pd[8..0]
    info_pd <= cvt2sync_pd[25..9]
    data_sync_rd_prdy <= sync2mul_prdy
    sync2mul_pvld <= data_sync_rd_pvld
    sync2mul_pd <= data_sync_rd_pd
    sync2ocvt_pd <= info_sync_rd_pd
    sync2ocvt_pvld <= info_sync_rd_pvld
    info_sync_rd_prdy <= sync2ocvt_prdy
    info_sync_rd_pd <= u_info_sync_fifo_info_rd_pd
  end
end

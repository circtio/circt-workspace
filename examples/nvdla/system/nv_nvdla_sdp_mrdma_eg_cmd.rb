# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_MRDMA_EG_cmd.v:2 (fixed configuration)
class NvNvdlaSdpMrdmaEgCmd < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_MRDMA_EG_cmd"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :eg_done
  input :cq2eg_pd, width: 14
  input :cq2eg_pvld
  output :cq2eg_prdy
  output :cmd2dat_dma_pd, width: 15
  output :cmd2dat_dma_pvld
  input :cmd2dat_dma_prdy
  output :cmd2dat_spt_pd, width: 13
  output :cmd2dat_spt_pvld
  input :cmd2dat_spt_prdy
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_in_precision, width: 2
  input :reg2dp_proc_precision, width: 2

  wire :cfg_di_int16
  wire :cfg_do_int8
  wire :cfg_do_16
  wire :cfg_do_fp16
  wire :cfg_do_int16
  wire :cfg_mode_1x1_pack
  wire :cmd_vld
  wire :cmd_rdy
  wire :cmd_cube_end
  wire :cmd_dma_size, width: 14
  wire :cmd_spt_size, width: 13
  wire :dma_cube_end
  wire :dma_fifo_pd, width: 15
  wire :dma_fifo_prdy
  wire :dma_fifo_pvld
  wire :dma_size, width: 14
  wire :ig2eg_dma_size, width: 14
  wire :cq2eg_accept
  wire :ig2eg_cube_end
  wire :ig2eg_size, width: 13
  wire :ig2eg_spt_size, width: 13
  wire :spt_fifo_pd, width: 13
  wire :spt_fifo_prdy
  wire :spt_fifo_pvld
  wire :spt_size, width: 13
  wire :dma_req_en
  wire :u_sfifo_cmd2dat_spt_pd, width: 13
  wire :u_dfifo_cmd2dat_dma_pd, width: 15

  instance :u_sfifo, NvNvdlaSdpMrdmaEgCmdSfifo
  port :nvdla_core_clk => [:u_sfifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_sfifo, :nvdla_core_rstn]
  port [:u_sfifo, :spt_fifo_prdy] => :spt_fifo_prdy
  port :spt_fifo_pvld => [:u_sfifo, :spt_fifo_pvld]
  port :spt_fifo_pd => [:u_sfifo, :spt_fifo_pd]
  port :cmd2dat_spt_prdy => [:u_sfifo, :cmd2dat_spt_prdy]
  port [:u_sfifo, :cmd2dat_spt_pvld] => :cmd2dat_spt_pvld
  port [:u_sfifo, :cmd2dat_spt_pd] => :u_sfifo_cmd2dat_spt_pd
  port :pwrbus_ram_pd => [:u_sfifo, :pwrbus_ram_pd]

  instance :u_dfifo, NvNvdlaSdpMrdmaEgCmdDfifo
  port :nvdla_core_clk => [:u_dfifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo, :nvdla_core_rstn]
  port [:u_dfifo, :dma_fifo_prdy] => :dma_fifo_prdy
  port :dma_fifo_pvld => [:u_dfifo, :dma_fifo_pvld]
  port :dma_fifo_pd => [:u_dfifo, :dma_fifo_pd]
  port :cmd2dat_dma_prdy => [:u_dfifo, :cmd2dat_dma_prdy]
  port [:u_dfifo, :cmd2dat_dma_pvld] => :cmd2dat_dma_pvld
  port [:u_dfifo, :cmd2dat_dma_pd] => :u_dfifo_cmd2dat_dma_pd
  port :pwrbus_ram_pd => [:u_dfifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_vld: 0 } do
    cmd_vld <= mux((cq2eg_prdy == lit(1, width: 1)), cq2eg_pvld, cmd_vld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_spt_size: 0 } do
    cmd_spt_size <= mux((cq2eg_accept == lit(1, width: 1)), ig2eg_spt_size, cmd_spt_size)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_dma_size: 0 } do
    cmd_dma_size <= mux((cq2eg_accept == lit(1, width: 1)), ig2eg_dma_size, cmd_dma_size)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_cube_end: 0 } do
    cmd_cube_end <= mux((cq2eg_accept == lit(1, width: 1)), ig2eg_cube_end, cmd_cube_end)
  end

  behavior do
    cfg_di_int16 <= (reg2dp_in_precision.resize(32) == lit(1, width: 32))
    cfg_do_int8 <= (reg2dp_proc_precision.resize(32) == lit(0, width: 32))
    cfg_do_int16 <= (reg2dp_proc_precision.resize(32) == lit(1, width: 32))
    cfg_do_fp16 <= (reg2dp_proc_precision.resize(32) == lit(2, width: 32))
    cfg_do_16 <= (cfg_do_int16 | cfg_do_fp16)
    cfg_mode_1x1_pack <= ((reg2dp_width.resize(32) == lit(0, width: 32)) & (reg2dp_height.resize(32) == lit(0, width: 32)))
    ig2eg_size <= cq2eg_pd[12..0]
    ig2eg_cube_end <= cq2eg_pd[13]
    cq2eg_prdy <= ((~cmd_vld) | cmd_rdy)
    cq2eg_accept <= (cq2eg_pvld & cq2eg_prdy)
    ig2eg_spt_size <= ig2eg_size
    ig2eg_dma_size <= cat(lit(0, width: 1), ig2eg_size)
    dma_req_en <= lit(1, width: 1)
    spt_size <= cmd_spt_size
    dma_size <= cmd_dma_size
    dma_cube_end <= cmd_cube_end
    spt_fifo_pd <= spt_size
    spt_fifo_pvld <= (cmd_vld & dma_fifo_prdy)
    dma_fifo_pvld <= ((cmd_vld & dma_req_en) & spt_fifo_prdy)
    cmd_rdy <= (spt_fifo_prdy & dma_fifo_prdy)
    cmd2dat_spt_pd <= u_sfifo_cmd2dat_spt_pd
    cmd2dat_dma_pd <= u_dfifo_cmd2dat_dma_pd
    dma_fifo_pd <= cat(dma_cube_end, dma_size)
  end
end

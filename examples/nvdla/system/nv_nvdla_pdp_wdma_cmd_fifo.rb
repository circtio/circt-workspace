# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_WDMA_cmd.v:228 (fixed configuration)
class NvNvdlaPdpWdmaCmdFifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_WDMA_CMD_fifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cmd_fifo_wr_prdy
  input :cmd_fifo_wr_pvld
  input :cmd_fifo_wr_pd, width: 80
  input :cmd_fifo_rd_prdy
  output :cmd_fifo_rd_pvld
  output :cmd_fifo_rd_pd, width: 80
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :cmd_fifo_wr_pvld_in
  wire :wr_busy_in
  wire :cmd_fifo_wr_busy_next
  wire :wr_busy_in_next_wr_req_eq_1
  wire :wr_busy_in_next_wr_req_eq_0
  wire :wr_busy_in_next
  wire :wr_busy_in_int
  wire :cmd_fifo_wr_busy_int
  wire :wr_popping
  wire :cmd_fifo_wr_count
  wire :wr_count_next_wr_popping
  wire :wr_count_next_no_wr_popping
  wire :wr_count_next
  wire :wr_count_next_no_wr_popping_is_1
  wire :wr_count_next_is_1
  wire :wr_limit_muxed
  wire :wr_limit_reg
  wire :wr_pushing
  wire :rd_popping
  wire :ram_we
  wire :ram_iwe
  wire :rd_pushing
  wire :cmd_fifo_rd_count
  wire :rd_count_next_rd_popping
  wire :rd_count_next_no_rd_popping
  wire :rd_count_next
  wire :ram_ra

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :ram, NvNvdlaPdpWdmaCmdFifoFlopramRwsa1x80
  port :nvdla_core_clk => [:ram, :clk]
  port :nvdla_core_clk_mgated => [:ram, :clk_mgated]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :cmd_fifo_wr_pd => [:ram, :di]
  port :ram_iwe => [:ram, :iwe]
  port :ram_we => [:ram, :we]
  port :ram_ra => [:ram, :ra]
  port [:ram, :dout] => :cmd_fifo_rd_pd

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_fifo_wr_pvld_in: 0, wr_busy_in: 0 } do
    wr_busy_in <= wr_busy_in_next
    cmd_fifo_wr_pvld_in <= mux((~wr_busy_in_int), (cmd_fifo_wr_pvld & (~wr_busy_in)), mux(wr_busy_in_int, cmd_fifo_wr_pvld_in, lit(0, width: 1)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_fifo_wr_busy_int: 0, cmd_fifo_wr_count: 0 } do
    cmd_fifo_wr_busy_int <= cmd_fifo_wr_busy_next
    cmd_fifo_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), cmd_fifo_wr_count, lit(0, width: 1)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_fifo_rd_count: 0 } do
    cmd_fifo_rd_count <= mux((rd_pushing | rd_popping), rd_count_next, mux((~(rd_pushing | rd_popping)), cmd_fifo_rd_count, lit(0, width: 1)))
  end

  behavior do
    cmd_fifo_wr_prdy <= (~wr_busy_in)
    wr_busy_in_next_wr_req_eq_1 <= cmd_fifo_wr_busy_next
    wr_busy_in_next_wr_req_eq_0 <= ((cmd_fifo_wr_pvld_in & cmd_fifo_wr_busy_next) & (~wr_reserving))
    wr_busy_in_next <= mux(cmd_fifo_wr_pvld, wr_busy_in_next_wr_req_eq_1, wr_busy_in_next_wr_req_eq_0)
    wr_reserving <= (cmd_fifo_wr_pvld_in & (~cmd_fifo_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, cmd_fifo_wr_count, (cmd_fifo_wr_count - lit(1, width: 1)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (cmd_fifo_wr_count + lit(1, width: 1)).resize(1), cmd_fifo_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_1 <= (wr_count_next_no_wr_popping == lit(1, width: 1))
    wr_count_next_is_1 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_1)
    wr_limit_reg <= wr_limit_muxed
    cmd_fifo_wr_busy_next <= (wr_count_next_is_1 | ((wr_limit_reg != lit(0, width: 1)) & wr_count_next.uge(wr_limit_reg)))
    wr_busy_in_int <= (cmd_fifo_wr_pvld_in & cmd_fifo_wr_busy_int)
    wr_pushing <= wr_reserving
    ram_we <= (wr_pushing & ((cmd_fifo_wr_count > lit(0, width: 1)) | (~rd_popping)))
    ram_iwe <= ((~wr_busy_in) & cmd_fifo_wr_pvld)
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    rd_popping <= (cmd_fifo_rd_pvld & cmd_fifo_rd_prdy)
    rd_count_next_rd_popping <= mux(rd_pushing, cmd_fifo_rd_count, (cmd_fifo_rd_count - lit(1, width: 1)))
    rd_count_next_no_rd_popping <= mux(rd_pushing, (cmd_fifo_rd_count + lit(1, width: 1)).resize(1), cmd_fifo_rd_count)
    rd_count_next <= mux(rd_popping, rd_count_next_rd_popping, rd_count_next_no_rd_popping)
    cmd_fifo_rd_pvld <= ((cmd_fifo_rd_count.resize(32) != lit(0, width: 32)) | rd_pushing)
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (cmd_fifo_wr_pvld_in & (~cmd_fifo_wr_busy_int))) | (cmd_fifo_wr_busy_int != cmd_fifo_wr_busy_next))
    _nvdla_core_clk_mgated_enable_2 = (_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (cmd_fifo_rd_pvld & cmd_fifo_rd_prdy)))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_2 | wr_pushing)
    wr_limit_muxed <= lit(0, width: 1)
    ram_ra <= (cmd_fifo_wr_count.resize(32) == lit(0, width: 32))
  end
end

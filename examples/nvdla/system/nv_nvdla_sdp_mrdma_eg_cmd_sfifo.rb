# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_MRDMA_EG_cmd.v:175 (fixed configuration)
class NvNvdlaSdpMrdmaEgCmdSfifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_MRDMA_EG_CMD_sfifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :spt_fifo_prdy
  input :spt_fifo_pvld
  input :spt_fifo_pd, width: 13
  input :cmd2dat_spt_prdy
  output :cmd2dat_spt_pvld
  output :cmd2dat_spt_pd, width: 13
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :spt_fifo_busy_int
  wire :wr_popping
  wire :spt_fifo_count, width: 3
  wire :wr_count_next_wr_popping, width: 3
  wire :wr_count_next_no_wr_popping, width: 3
  wire :wr_count_next, width: 3
  wire :wr_count_next_no_wr_popping_is_4
  wire :wr_count_next_is_4
  wire :wr_limit_muxed, width: 3
  wire :wr_limit_reg, width: 3
  wire :spt_fifo_busy_next
  wire :wr_pushing
  wire :spt_fifo_adr, width: 2
  wire :rd_popping
  wire :cmd2dat_spt_adr, width: 2
  wire :ram_we
  wire :rd_adr_next_popping, width: 2
  wire :rd_pushing
  wire :cmd2dat_spt_count, width: 3
  wire :rd_count_next_rd_popping, width: 3
  wire :rd_count_next_no_rd_popping, width: 3
  wire :rd_count_next, width: 3
  wire :ram_ra, width: 3

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :ram, NvNvdlaSdpMrdmaEgCmdSfifoFlopramRwsa4x13
  port :nvdla_core_clk_mgated => [:ram, :clk]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :spt_fifo_pd => [:ram, :di]
  port :ram_we => [:ram, :we]
  port :spt_fifo_adr => [:ram, :wa]
  port :ram_ra => [:ram, :ra]
  port [:ram, :dout] => :cmd2dat_spt_pd

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { spt_fifo_busy_int: 0, spt_fifo_count: 0 } do
    spt_fifo_busy_int <= spt_fifo_busy_next
    spt_fifo_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), spt_fifo_count, lit(0, width: 3)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { spt_fifo_adr: 0 } do
    spt_fifo_adr <= mux(wr_pushing, (spt_fifo_adr + lit(1, width: 2)).resize(2), spt_fifo_adr)
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd2dat_spt_adr: 0 } do
    cmd2dat_spt_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), cmd2dat_spt_adr, lit(0, width: 2)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd2dat_spt_count: 0 } do
    cmd2dat_spt_count <= mux((rd_pushing | rd_popping), rd_count_next, mux((~(rd_pushing | rd_popping)), cmd2dat_spt_count, lit(0, width: 3)))
  end

  behavior do
    spt_fifo_prdy <= (~spt_fifo_busy_int)
    wr_reserving <= (spt_fifo_pvld & (~spt_fifo_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, spt_fifo_count, (spt_fifo_count - lit(1, width: 3)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (spt_fifo_count + lit(1, width: 3)).resize(3), spt_fifo_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_4 <= (wr_count_next_no_wr_popping == lit(4, width: 3))
    wr_count_next_is_4 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_4)
    wr_limit_reg <= wr_limit_muxed
    spt_fifo_busy_next <= (wr_count_next_is_4 | ((wr_limit_reg != lit(0, width: 3)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    ram_we <= (wr_pushing & ((spt_fifo_count > lit(0, width: 3)) | (~rd_popping)))
    rd_adr_next_popping <= (cmd2dat_spt_adr + lit(1, width: 2)).resize(2)
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    rd_popping <= (cmd2dat_spt_pvld & cmd2dat_spt_prdy)
    rd_count_next_rd_popping <= mux(rd_pushing, cmd2dat_spt_count, (cmd2dat_spt_count - lit(1, width: 3)))
    rd_count_next_no_rd_popping <= mux(rd_pushing, (cmd2dat_spt_count + lit(1, width: 3)).resize(3), cmd2dat_spt_count)
    rd_count_next <= mux(rd_popping, rd_count_next_rd_popping, rd_count_next_no_rd_popping)
    cmd2dat_spt_pvld <= ((cmd2dat_spt_count.resize(32) != lit(0, width: 32)) | rd_pushing)
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (spt_fifo_pvld & (~spt_fifo_busy_int))) | (spt_fifo_busy_int != spt_fifo_busy_next))
    _nvdla_core_clk_mgated_enable_2 = (_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (cmd2dat_spt_pvld & cmd2dat_spt_prdy)))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_2 | wr_pushing)
    wr_limit_muxed <= lit(0, width: 3)
    ram_ra <= mux((spt_fifo_count.resize(32) == lit(0, width: 32)), lit(4, width: 3), cat(lit(0, width: 1), cmd2dat_spt_adr))
  end
end

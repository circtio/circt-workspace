# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/fifos/NV_NVDLA_CDP_WDMA_dat_fifo.v:1195 (fixed configuration)
class NvNvdlaCdpWdmaDatFifo32x8 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_WDMA_dat_fifo_32x8"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :dat_fifo_wr_prdy
  input :dat_fifo_wr_pvld
  input :dat_fifo_wr_pd, width: 8
  input :dat_fifo_rd_prdy
  output :dat_fifo_rd_pvld
  output :dat_fifo_rd_pd, width: 8
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :dat_fifo_wr_busy_int
  wire :wr_popping
  wire :dat_fifo_wr_count, width: 6
  wire :wr_count_next_wr_popping, width: 6
  wire :wr_count_next_no_wr_popping, width: 6
  wire :wr_count_next, width: 6
  wire :wr_count_next_no_wr_popping_is_32
  wire :wr_count_next_is_32
  wire :wr_limit_muxed, width: 6
  wire :wr_limit_reg, width: 6
  wire :dat_fifo_wr_busy_next
  wire :wr_pushing
  wire :dat_fifo_wr_adr, width: 5
  wire :rd_popping
  wire :dat_fifo_rd_adr, width: 5
  wire :ram_we
  wire :dat_fifo_rd_pd_p, width: 8
  wire :rd_adr_next_popping, width: 5
  wire :rd_pushing
  wire :dat_fifo_rd_pvld_p
  wire :dat_fifo_rd_pvld_int
  wire :dat_fifo_rd_count_p, width: 6
  wire :rd_count_p_next_rd_popping, width: 6
  wire :rd_count_p_next_no_rd_popping, width: 6
  wire :rd_count_p_next, width: 6
  wire :rd_req_next
  wire :ram_ra, width: 6

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :ram, NvNvdlaCdpWdmaDatFifo32x8FlopramRwsa32x8
  port :nvdla_core_clk_mgated => [:ram, :clk]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :dat_fifo_wr_pd => [:ram, :di]
  port :ram_we => [:ram, :we]
  port :dat_fifo_wr_adr => [:ram, :wa]
  port :ram_ra => [:ram, :ra]
  port [:ram, :dout] => :dat_fifo_rd_pd_p

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_fifo_wr_busy_int: 0, dat_fifo_wr_count: 0 } do
    dat_fifo_wr_busy_int <= dat_fifo_wr_busy_next
    dat_fifo_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), dat_fifo_wr_count, lit(0, width: 6)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_fifo_wr_adr: 0 } do
    dat_fifo_wr_adr <= mux(wr_pushing, (dat_fifo_wr_adr + lit(1, width: 5)).resize(5), dat_fifo_wr_adr)
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_fifo_rd_adr: 0 } do
    dat_fifo_rd_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), dat_fifo_rd_adr, lit(0, width: 5)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_fifo_rd_count_p: 0 } do
    dat_fifo_rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), dat_fifo_rd_count_p, lit(0, width: 6)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dat_fifo_rd_pvld_int: 0 } do
    dat_fifo_rd_pvld_int <= rd_req_next
  end

  sequential clock: :nvdla_core_clk_mgated do
    dat_fifo_rd_pd <= mux(rd_popping, dat_fifo_rd_pd_p, mux((~rd_popping), dat_fifo_rd_pd, lit(0, width: 8)))
  end

  behavior do
    dat_fifo_wr_prdy <= (~dat_fifo_wr_busy_int)
    wr_reserving <= (dat_fifo_wr_pvld & (~dat_fifo_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, dat_fifo_wr_count, (dat_fifo_wr_count - lit(1, width: 6)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (dat_fifo_wr_count + lit(1, width: 6)).resize(6), dat_fifo_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_32 <= (wr_count_next_no_wr_popping == lit(32, width: 6))
    wr_count_next_is_32 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_32)
    wr_limit_reg <= wr_limit_muxed
    dat_fifo_wr_busy_next <= (wr_count_next_is_32 | ((wr_limit_reg != lit(0, width: 6)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    ram_we <= (wr_pushing & ((dat_fifo_wr_count > lit(0, width: 6)) | (~rd_popping)))
    rd_adr_next_popping <= (dat_fifo_rd_adr + lit(1, width: 5)).resize(5)
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    dat_fifo_rd_pvld <= dat_fifo_rd_pvld_int
    rd_popping <= (dat_fifo_rd_pvld_p & (~(dat_fifo_rd_pvld_int & (~dat_fifo_rd_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, dat_fifo_rd_count_p, (dat_fifo_rd_count_p - lit(1, width: 6)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (dat_fifo_rd_count_p + lit(1, width: 6)).resize(6), dat_fifo_rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    dat_fifo_rd_pvld_p <= ((dat_fifo_rd_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_req_next <= (dat_fifo_rd_pvld_p | (dat_fifo_rd_pvld_int & (~dat_fifo_rd_prdy)))
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (dat_fifo_wr_pvld & (~dat_fifo_wr_busy_int))) | (dat_fifo_wr_busy_int != dat_fifo_wr_busy_next))
    _nvdla_core_clk_mgated_enable_2 = (_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (dat_fifo_rd_pvld_int & dat_fifo_rd_prdy)))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_2 | wr_pushing)
    wr_limit_muxed <= lit(0, width: 6)
    ram_ra <= mux((dat_fifo_wr_count.resize(32) == lit(0, width: 32)), lit(32, width: 6), cat(lit(0, width: 1), dat_fifo_rd_adr))
  end
end

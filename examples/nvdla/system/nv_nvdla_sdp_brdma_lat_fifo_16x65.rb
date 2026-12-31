# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/fifos/NV_NVDLA_SDP_BRDMA_lat_fifo_lib.v:408 (fixed configuration)
class NvNvdlaSdpBrdmaLatFifo16x65 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_BRDMA_lat_fifo_16x65"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :lat_wr_prdy
  input :lat_wr_pvld
  input :lat_wr_pd, width: 65
  input :lat_rd_prdy
  output :lat_rd_pvld
  output :lat_rd_pd, width: 65
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :lat_wr_busy_int
  wire :wr_popping
  wire :lat_wr_count, width: 5
  wire :wr_count_next_wr_popping, width: 5
  wire :wr_count_next_no_wr_popping, width: 5
  wire :wr_count_next, width: 5
  wire :wr_count_next_no_wr_popping_is_16
  wire :wr_count_next_is_16
  wire :wr_limit_muxed, width: 5
  wire :wr_limit_reg, width: 5
  wire :lat_wr_busy_next
  wire :wr_pushing
  wire :lat_wr_adr, width: 4
  wire :lat_rd_adr_p, width: 4
  wire :lat_rd_pd_p, width: 65
  wire :rd_enable
  wire :ore
  wire :wr_adr_next, width: 4
  wire :rd_popping
  wire :lat_rd_adr, width: 4
  wire :rd_adr_next, width: 4
  wire :rd_pushing
  wire :lat_rd_pvld_p
  wire :lat_rd_pvld_int
  wire :lat_rd_count_p, width: 5
  wire :rd_count_p_next_rd_popping, width: 5
  wire :rd_count_p_next_no_rd_popping, width: 5
  wire :rd_count_p_next, width: 5
  wire :rd_count_p_next_rd_popping_not_0
  wire :rd_count_p_next_no_rd_popping_not_0
  wire :rd_count_p_next_not_0
  wire :rd_req_next

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :ram, NvRamRwsp16x65
  port :nvdla_core_clk => [:ram, :clk]
  port :lat_rd_adr_p => [:ram, :ra]
  port :rd_enable => [:ram, :re]
  port :ore => [:ram, :ore]
  port [:ram, :dout] => :lat_rd_pd_p
  port :lat_wr_adr => [:ram, :wa]
  port :wr_pushing => [:ram, :we]
  port :lat_wr_pd => [:ram, :di]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lat_wr_busy_int: 0, lat_wr_count: 0 } do
    lat_wr_busy_int <= lat_wr_busy_next
    lat_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), lat_wr_count, lit(0, width: 5)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lat_wr_adr: 0 } do
    lat_wr_adr <= mux(wr_pushing, wr_adr_next, mux((~wr_pushing), lat_wr_adr, lit(0, width: 4)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lat_rd_adr: 0 } do
    lat_rd_adr <= mux(rd_popping, rd_adr_next, mux((~rd_popping), lat_rd_adr, lit(0, width: 4)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_popping: 0 } do
    wr_popping <= rd_popping
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { rd_pushing: 0 } do
    rd_pushing <= wr_pushing
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lat_rd_count_p: 0, lat_rd_pvld_p: 0 } do
    lat_rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), lat_rd_count_p, lit(0, width: 5)))
    lat_rd_pvld_p <= mux((rd_pushing | rd_popping), rd_count_p_next_not_0, mux((~(rd_pushing | rd_popping)), lat_rd_pvld_p, lit(0, width: 1)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lat_rd_pvld_int: 0 } do
    lat_rd_pvld_int <= rd_req_next
  end

  behavior do
    lat_wr_prdy <= (~lat_wr_busy_int)
    wr_reserving <= (lat_wr_pvld & (~lat_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, lat_wr_count, (lat_wr_count - lit(1, width: 5)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (lat_wr_count + lit(1, width: 5)).resize(5), lat_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_16 <= (wr_count_next_no_wr_popping == lit(16, width: 5))
    wr_count_next_is_16 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_16)
    wr_limit_reg <= wr_limit_muxed
    lat_wr_busy_next <= (wr_count_next_is_16 | ((wr_limit_reg != lit(0, width: 5)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    wr_adr_next <= (lat_wr_adr + lit(1, width: 4)).resize(4)
    rd_adr_next <= (lat_rd_adr + lit(1, width: 4)).resize(4)
    lat_rd_adr_p <= mux(rd_popping, rd_adr_next, lat_rd_adr)
    lat_rd_pvld <= lat_rd_pvld_int
    rd_popping <= (lat_rd_pvld_p & (~(lat_rd_pvld_int & (~lat_rd_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, lat_rd_count_p, (lat_rd_count_p - lit(1, width: 5)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (lat_rd_count_p + lit(1, width: 5)).resize(5), lat_rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_count_p_next_rd_popping_not_0 <= (rd_count_p_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_no_rd_popping_not_0 <= (rd_count_p_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_not_0 <= mux(rd_popping, rd_count_p_next_rd_popping_not_0, rd_count_p_next_no_rd_popping_not_0)
    rd_enable <= (rd_count_p_next_not_0 & ((~lat_rd_pvld_p) | rd_popping))
    rd_req_next <= (lat_rd_pvld_p | (lat_rd_pvld_int & (~lat_rd_prdy)))
    lat_rd_pd <= lat_rd_pd_p
    ore <= rd_popping
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | rd_popping) | wr_popping) | (lat_wr_pvld & (~lat_wr_busy_int)))
    nvdla_core_clk_mgated_enable <= ((_nvdla_core_clk_mgated_enable_1 | (lat_wr_busy_int != lat_wr_busy_next)) | (((rd_pushing | rd_popping) | (lat_rd_pvld_int & lat_rd_prdy)) | wr_pushing))
    wr_limit_muxed <= lit(0, width: 5)
  end
end

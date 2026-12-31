# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_CORE_cal1d.v:1402 (fixed configuration)
class NvNvdlaPdpCal1dInfoFifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_cal1d_info_fifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :pdp_info_in_prdy
  input :pdp_info_in_pvld
  input :pdp_info_in_pd, width: 12
  input :pdp_info_out_prdy
  output :pdp_info_out_pvld
  output :pdp_info_out_pd, width: 12
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :pdp_info_in_busy_int
  wire :wr_popping
  wire :pdp_info_in_count, width: 4
  wire :wr_count_next_wr_popping, width: 4
  wire :wr_count_next_no_wr_popping, width: 4
  wire :wr_count_next, width: 4
  wire :wr_count_next_no_wr_popping_is_8
  wire :wr_count_next_is_8
  wire :wr_limit_muxed, width: 4
  wire :wr_limit_reg, width: 4
  wire :pdp_info_in_busy_next
  wire :wr_pushing
  wire :pdp_info_in_adr, width: 3
  wire :rd_popping
  wire :pdp_info_out_adr, width: 3
  wire :ram_we
  wire :pdp_info_out_pd_p, width: 12
  wire :rd_adr_next_popping, width: 3
  wire :rd_pushing
  wire :pdp_info_out_pvld_p
  wire :pdp_info_out_pvld_int
  wire :pdp_info_out_count_p, width: 4
  wire :rd_count_p_next_rd_popping, width: 4
  wire :rd_count_p_next_no_rd_popping, width: 4
  wire :rd_count_p_next, width: 4
  wire :rd_req_next
  wire :ram_ra, width: 4

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :ram, NvNvdlaPdpCal1dInfoFifoFlopramRwsa8x12
  port :nvdla_core_clk_mgated => [:ram, :clk]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :pdp_info_in_pd => [:ram, :di]
  port :ram_we => [:ram, :we]
  port :pdp_info_in_adr => [:ram, :wa]
  port :ram_ra => [:ram, :ra]
  port [:ram, :dout] => :pdp_info_out_pd_p

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_info_in_busy_int: 0, pdp_info_in_count: 0 } do
    pdp_info_in_busy_int <= pdp_info_in_busy_next
    pdp_info_in_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), pdp_info_in_count, lit(0, width: 4)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_info_in_adr: 0 } do
    pdp_info_in_adr <= mux(wr_pushing, (pdp_info_in_adr + lit(1, width: 3)).resize(3), pdp_info_in_adr)
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_info_out_adr: 0 } do
    pdp_info_out_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), pdp_info_out_adr, lit(0, width: 3)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_info_out_count_p: 0 } do
    pdp_info_out_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), pdp_info_out_count_p, lit(0, width: 4)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pdp_info_out_pvld_int: 0 } do
    pdp_info_out_pvld_int <= rd_req_next
  end

  sequential clock: :nvdla_core_clk_mgated do
    pdp_info_out_pd <= mux(rd_popping, pdp_info_out_pd_p, mux((~rd_popping), pdp_info_out_pd, lit(0, width: 12)))
  end

  behavior do
    pdp_info_in_prdy <= (~pdp_info_in_busy_int)
    wr_reserving <= (pdp_info_in_pvld & (~pdp_info_in_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, pdp_info_in_count, (pdp_info_in_count - lit(1, width: 4)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (pdp_info_in_count + lit(1, width: 4)).resize(4), pdp_info_in_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_8 <= (wr_count_next_no_wr_popping == lit(8, width: 4))
    wr_count_next_is_8 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_8)
    wr_limit_reg <= wr_limit_muxed
    pdp_info_in_busy_next <= (wr_count_next_is_8 | ((wr_limit_reg != lit(0, width: 4)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    ram_we <= (wr_pushing & ((pdp_info_in_count > lit(0, width: 4)) | (~rd_popping)))
    rd_adr_next_popping <= (pdp_info_out_adr + lit(1, width: 3)).resize(3)
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    pdp_info_out_pvld <= pdp_info_out_pvld_int
    rd_popping <= (pdp_info_out_pvld_p & (~(pdp_info_out_pvld_int & (~pdp_info_out_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, pdp_info_out_count_p, (pdp_info_out_count_p - lit(1, width: 4)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (pdp_info_out_count_p + lit(1, width: 4)).resize(4), pdp_info_out_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    pdp_info_out_pvld_p <= ((pdp_info_out_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_req_next <= (pdp_info_out_pvld_p | (pdp_info_out_pvld_int & (~pdp_info_out_prdy)))
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (pdp_info_in_pvld & (~pdp_info_in_busy_int))) | (pdp_info_in_busy_int != pdp_info_in_busy_next))
    _nvdla_core_clk_mgated_enable_2 = (_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (pdp_info_out_pvld_int & pdp_info_out_prdy)))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_2 | wr_pushing)
    wr_limit_muxed <= lit(0, width: 4)
    ram_ra <= mux((pdp_info_in_count.resize(32) == lit(0, width: 32)), lit(8, width: 4), cat(lit(0, width: 1), pdp_info_out_adr))
  end
end

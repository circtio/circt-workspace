# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_arb.v:365 (fixed configuration)
class NvNvdlaMcifWriteIgArbDfifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_ARB_dfifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :dfifo_wr_count, width: 3
  output :dfifo_wr_prdy
  input :dfifo_wr_pvld
  input :dfifo_wr_pd, width: 65
  input :dfifo_rd_prdy
  output :dfifo_rd_pvld
  output :dfifo_rd_pd, width: 65
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :dfifo_wr_busy_int
  wire :wr_popping
  wire :wr_count_next_wr_popping, width: 3
  wire :wr_count_next_no_wr_popping, width: 3
  wire :wr_count_next, width: 3
  wire :wr_count_next_no_wr_popping_is_4
  wire :wr_count_next_is_4
  wire :wr_limit_muxed, width: 3
  wire :wr_limit_reg, width: 3
  wire :dfifo_wr_busy_next
  wire :wr_pushing
  wire :dfifo_wr_adr, width: 2
  wire :dfifo_rd_adr, width: 2
  wire :ram_we
  wire :rd_popping
  wire :rd_adr_next_popping, width: 2
  wire :rd_pushing
  wire :dfifo_rd_pvld_int
  wire :dfifo_rd_count, width: 3
  wire :rd_count_next_rd_popping, width: 3
  wire :rd_count_next_no_rd_popping, width: 3
  wire :rd_count_next, width: 3
  wire :rd_count_next_rd_popping_not_0
  wire :rd_count_next_no_rd_popping_not_0
  wire :rd_count_next_not_0

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :ram, NvNvdlaMcifWriteIgArbDfifoFlopramRwsa4x65
  port :nvdla_core_clk_mgated => [:ram, :clk]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :dfifo_wr_pd => [:ram, :di]
  port :ram_we => [:ram, :we]
  port :dfifo_wr_adr => [:ram, :wa]
  port :dfifo_rd_adr => [:ram, :ra]
  port [:ram, :dout] => :dfifo_rd_pd

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dfifo_wr_busy_int: 0, dfifo_wr_count: 0 } do
    dfifo_wr_busy_int <= dfifo_wr_busy_next
    dfifo_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), dfifo_wr_count, lit(0, width: 3)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dfifo_wr_adr: 0 } do
    dfifo_wr_adr <= mux(wr_pushing, (dfifo_wr_adr + lit(1, width: 2)).resize(2), dfifo_wr_adr)
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dfifo_rd_adr: 0 } do
    dfifo_rd_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), dfifo_rd_adr, lit(0, width: 2)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dfifo_rd_count: 0, dfifo_rd_pvld: 0, dfifo_rd_pvld_int: 0 } do
    dfifo_rd_count <= mux((rd_pushing | rd_popping), rd_count_next, mux((~(rd_pushing | rd_popping)), dfifo_rd_count, lit(0, width: 3)))
    dfifo_rd_pvld <= mux((rd_pushing | rd_popping), rd_count_next_not_0, mux((~(rd_pushing | rd_popping)), dfifo_rd_pvld, lit(0, width: 1)))
    dfifo_rd_pvld_int <= mux((rd_pushing | rd_popping), rd_count_next_not_0, mux((~(rd_pushing | rd_popping)), dfifo_rd_pvld_int, lit(0, width: 1)))
  end

  behavior do
    dfifo_wr_prdy <= (~dfifo_wr_busy_int)
    wr_reserving <= (dfifo_wr_pvld & (~dfifo_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, dfifo_wr_count, (dfifo_wr_count - lit(1, width: 3)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (dfifo_wr_count + lit(1, width: 3)).resize(3), dfifo_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_4 <= (wr_count_next_no_wr_popping == lit(4, width: 3))
    wr_count_next_is_4 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_4)
    wr_limit_reg <= wr_limit_muxed
    dfifo_wr_busy_next <= (wr_count_next_is_4 | ((wr_limit_reg != lit(0, width: 3)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    ram_we <= wr_pushing
    rd_adr_next_popping <= (dfifo_rd_adr + lit(1, width: 2)).resize(2)
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    rd_popping <= (dfifo_rd_pvld_int & dfifo_rd_prdy)
    rd_count_next_rd_popping <= mux(rd_pushing, dfifo_rd_count, (dfifo_rd_count - lit(1, width: 3)))
    rd_count_next_no_rd_popping <= mux(rd_pushing, (dfifo_rd_count + lit(1, width: 3)).resize(3), dfifo_rd_count)
    rd_count_next <= mux(rd_popping, rd_count_next_rd_popping, rd_count_next_no_rd_popping)
    rd_count_next_rd_popping_not_0 <= (rd_count_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_next_no_rd_popping_not_0 <= (rd_count_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_next_not_0 <= mux(rd_popping, rd_count_next_rd_popping_not_0, rd_count_next_no_rd_popping_not_0)
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (dfifo_wr_pvld & (~dfifo_wr_busy_int))) | (dfifo_wr_busy_int != dfifo_wr_busy_next))
    _nvdla_core_clk_mgated_enable_2 = (_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (dfifo_rd_pvld & dfifo_rd_prdy)))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_2 | wr_pushing)
    wr_limit_muxed <= lit(0, width: 3)
  end
end

# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/fifos/NV_NVDLA_PDP_RDMA_ro_fifo.v:1146 (fixed configuration)
class NvNvdlaPdpRdmaRoFifo32x8 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_RDMA_ro_fifo_32x8"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :ro_wr_prdy
  input :ro_wr_pvld
  input :ro_wr_pd, width: 8
  input :ro_rd_prdy
  output :ro_rd_pvld
  output :ro_rd_pd, width: 8
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :ro_wr_busy_int
  wire :wr_popping
  wire :ro_wr_count, width: 6
  wire :wr_count_next_wr_popping, width: 6
  wire :wr_count_next_no_wr_popping, width: 6
  wire :wr_count_next, width: 6
  wire :wr_count_next_no_wr_popping_is_32
  wire :wr_count_next_is_32
  wire :wr_limit_muxed, width: 6
  wire :wr_limit_reg, width: 6
  wire :ro_wr_busy_next
  wire :wr_pushing
  wire :ro_wr_adr, width: 5
  wire :rd_popping
  wire :ro_rd_adr, width: 5
  wire :ram_we
  wire :ro_rd_pd_p, width: 8
  wire :rd_adr_next_popping, width: 5
  wire :rd_pushing
  wire :ro_rd_pvld_p
  wire :ro_rd_pvld_int
  wire :ro_rd_count_p, width: 6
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

  instance :ram, NvNvdlaPdpRdmaRoFifo32x8FlopramRwsa32x8
  port :nvdla_core_clk_mgated => [:ram, :clk]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :ro_wr_pd => [:ram, :di]
  port :ram_we => [:ram, :we]
  port :ro_wr_adr => [:ram, :wa]
  port :ram_ra => [:ram, :ra]
  port [:ram, :dout] => :ro_rd_pd_p

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ro_wr_busy_int: 0, ro_wr_count: 0 } do
    ro_wr_busy_int <= ro_wr_busy_next
    ro_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), ro_wr_count, lit(0, width: 6)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ro_wr_adr: 0 } do
    ro_wr_adr <= mux(wr_pushing, (ro_wr_adr + lit(1, width: 5)).resize(5), ro_wr_adr)
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ro_rd_adr: 0 } do
    ro_rd_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), ro_rd_adr, lit(0, width: 5)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ro_rd_count_p: 0 } do
    ro_rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), ro_rd_count_p, lit(0, width: 6)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ro_rd_pvld_int: 0 } do
    ro_rd_pvld_int <= rd_req_next
  end

  sequential clock: :nvdla_core_clk_mgated do
    ro_rd_pd <= mux(rd_popping, ro_rd_pd_p, mux((~rd_popping), ro_rd_pd, lit(0, width: 8)))
  end

  behavior do
    ro_wr_prdy <= (~ro_wr_busy_int)
    wr_reserving <= (ro_wr_pvld & (~ro_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, ro_wr_count, (ro_wr_count - lit(1, width: 6)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (ro_wr_count + lit(1, width: 6)).resize(6), ro_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_32 <= (wr_count_next_no_wr_popping == lit(32, width: 6))
    wr_count_next_is_32 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_32)
    wr_limit_reg <= wr_limit_muxed
    ro_wr_busy_next <= (wr_count_next_is_32 | ((wr_limit_reg != lit(0, width: 6)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    ram_we <= (wr_pushing & ((ro_wr_count > lit(0, width: 6)) | (~rd_popping)))
    rd_adr_next_popping <= (ro_rd_adr + lit(1, width: 5)).resize(5)
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    ro_rd_pvld <= ro_rd_pvld_int
    rd_popping <= (ro_rd_pvld_p & (~(ro_rd_pvld_int & (~ro_rd_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, ro_rd_count_p, (ro_rd_count_p - lit(1, width: 6)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (ro_rd_count_p + lit(1, width: 6)).resize(6), ro_rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    ro_rd_pvld_p <= ((ro_rd_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_req_next <= (ro_rd_pvld_p | (ro_rd_pvld_int & (~ro_rd_prdy)))
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (ro_wr_pvld & (~ro_wr_busy_int))) | (ro_wr_busy_int != ro_wr_busy_next))
    nvdla_core_clk_mgated_enable <= ((_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (ro_rd_pvld_int & ro_rd_prdy))) | wr_pushing)
    wr_limit_muxed <= lit(0, width: 6)
    ram_ra <= mux((ro_wr_count.resize(32) == lit(0, width: 32)), lit(32, width: 6), cat(lit(0, width: 1), ro_rd_adr))
  end
end

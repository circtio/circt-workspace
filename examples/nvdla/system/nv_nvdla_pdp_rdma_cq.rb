# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_RDMA_cq.v:2 (fixed configuration)
class NvNvdlaPdpRdmaCq < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_RDMA_cq"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :ig2cq_prdy
  input :ig2cq_pvld
  input :ig2cq_pd, width: 18
  input :cq2eg_prdy
  output :cq2eg_pvld
  output :cq2eg_pd, width: 18
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :ig2cq_busy_int
  wire :wr_popping
  wire :ig2cq_count, width: 9
  wire :wr_count_next_wr_popping, width: 9
  wire :wr_count_next_no_wr_popping, width: 9
  wire :wr_count_next, width: 9
  wire :wr_count_next_no_wr_popping_is_256
  wire :wr_count_next_is_256
  wire :wr_limit_muxed, width: 9
  wire :wr_limit_reg, width: 9
  wire :ig2cq_busy_next
  wire :wr_pushing
  wire :ig2cq_adr, width: 8
  wire :cq2eg_adr, width: 8
  wire :ram_we
  wire :cq2eg_pd_p, width: 18
  wire :rd_popping
  wire :rd_adr_next_popping, width: 8
  wire :rd_pushing
  wire :cq2eg_pvld_p
  wire :cq2eg_pvld_int
  wire :cq2eg_count_p, width: 9
  wire :rd_count_p_next_rd_popping, width: 9
  wire :rd_count_p_next_no_rd_popping, width: 9
  wire :rd_count_p_next, width: 9
  wire :rd_count_p_next_rd_popping_not_0
  wire :rd_count_p_next_no_rd_popping_not_0
  wire :rd_count_p_next_not_0
  wire :rd_req_next

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :ram, NvNvdlaPdpRdmaCqFlopramRwsa256x18
  port :nvdla_core_clk_mgated => [:ram, :clk]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :ig2cq_pd => [:ram, :di]
  port :ram_we => [:ram, :we]
  port :ig2cq_adr => [:ram, :wa]
  port :cq2eg_adr => [:ram, :ra]
  port [:ram, :dout] => :cq2eg_pd_p

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ig2cq_busy_int: 0, ig2cq_count: 0 } do
    ig2cq_busy_int <= ig2cq_busy_next
    ig2cq_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), ig2cq_count, lit(0, width: 9)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ig2cq_adr: 0 } do
    ig2cq_adr <= mux(wr_pushing, (ig2cq_adr + lit(1, width: 8)).resize(8), ig2cq_adr)
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq2eg_adr: 0 } do
    cq2eg_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), cq2eg_adr, lit(0, width: 8)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_popping: 0 } do
    wr_popping <= rd_popping
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq2eg_count_p: 0, cq2eg_pvld_p: 0 } do
    cq2eg_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), cq2eg_count_p, lit(0, width: 9)))
    cq2eg_pvld_p <= mux((rd_pushing | rd_popping), rd_count_p_next_not_0, mux((~(rd_pushing | rd_popping)), cq2eg_pvld_p, lit(0, width: 1)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq2eg_pvld_int: 0 } do
    cq2eg_pvld_int <= rd_req_next
  end

  sequential clock: :nvdla_core_clk_mgated do
    cq2eg_pd <= mux(rd_popping, cq2eg_pd_p, mux((~rd_popping), cq2eg_pd, lit(0, width: 18)))
  end

  behavior do
    ig2cq_prdy <= (~ig2cq_busy_int)
    wr_reserving <= (ig2cq_pvld & (~ig2cq_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, ig2cq_count, (ig2cq_count - lit(1, width: 9)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (ig2cq_count + lit(1, width: 9)).resize(9), ig2cq_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_256 <= (wr_count_next_no_wr_popping == lit(0x100, width: 9))
    wr_count_next_is_256 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_256)
    wr_limit_reg <= wr_limit_muxed
    ig2cq_busy_next <= (wr_count_next_is_256 | ((wr_limit_reg != lit(0, width: 9)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    ram_we <= wr_pushing
    rd_adr_next_popping <= (cq2eg_adr + lit(1, width: 8)).resize(8)
    rd_pushing <= wr_pushing
    cq2eg_pvld <= cq2eg_pvld_int
    rd_popping <= (cq2eg_pvld_p & (~(cq2eg_pvld_int & (~cq2eg_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, cq2eg_count_p, (cq2eg_count_p - lit(1, width: 9)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (cq2eg_count_p + lit(1, width: 9)).resize(9), cq2eg_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_count_p_next_rd_popping_not_0 <= (rd_count_p_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_no_rd_popping_not_0 <= (rd_count_p_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_not_0 <= mux(rd_popping, rd_count_p_next_rd_popping_not_0, rd_count_p_next_no_rd_popping_not_0)
    rd_req_next <= (cq2eg_pvld_p | (cq2eg_pvld_int & (~cq2eg_prdy)))
    _nvdla_core_clk_mgated_enable_1 = (((((wr_reserving | wr_pushing) | rd_popping) | wr_popping) | (ig2cq_pvld & (~ig2cq_busy_int))) | (ig2cq_busy_int != ig2cq_busy_next))
    nvdla_core_clk_mgated_enable <= ((_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (cq2eg_pvld_int & cq2eg_prdy))) | wr_pushing)
    wr_limit_muxed <= lit(0, width: 9)
  end
end

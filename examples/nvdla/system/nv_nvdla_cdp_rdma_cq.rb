# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_RDMA_cq.v:2 (fixed configuration)
class NvNvdlaCdpRdmaCq < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_RDMA_cq"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :cq_wr_prdy
  input :cq_wr_pvld
  input :cq_wr_pd, width: 7
  input :cq_rd_prdy
  output :cq_rd_pvld
  output :cq_rd_pd, width: 7
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :cq_wr_busy_int
  wire :wr_popping
  wire :cq_wr_count, width: 9
  wire :wr_count_next_wr_popping, width: 9
  wire :wr_count_next_no_wr_popping, width: 9
  wire :wr_count_next, width: 9
  wire :wr_count_next_no_wr_popping_is_256
  wire :wr_count_next_is_256
  wire :wr_limit_muxed, width: 9
  wire :wr_limit_reg, width: 9
  wire :cq_wr_busy_next
  wire :wr_pushing
  wire :cq_wr_adr, width: 8
  wire :cq_rd_adr, width: 8
  wire :ram_we
  wire :cq_rd_pd_p, width: 7
  wire :rd_popping
  wire :rd_adr_next_popping, width: 8
  wire :rd_pushing
  wire :cq_rd_pvld_p
  wire :cq_rd_pvld_int
  wire :cq_rd_count_p, width: 9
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

  instance :ram, NvNvdlaCdpRdmaCqFlopramRwsa256x7
  port :nvdla_core_clk_mgated => [:ram, :clk]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :cq_wr_pd => [:ram, :di]
  port :ram_we => [:ram, :we]
  port :cq_wr_adr => [:ram, :wa]
  port :cq_rd_adr => [:ram, :ra]
  port [:ram, :dout] => :cq_rd_pd_p

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq_wr_busy_int: 0, cq_wr_count: 0 } do
    cq_wr_busy_int <= cq_wr_busy_next
    cq_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), cq_wr_count, lit(0, width: 9)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq_wr_adr: 0 } do
    cq_wr_adr <= mux(wr_pushing, (cq_wr_adr + lit(1, width: 8)).resize(8), cq_wr_adr)
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq_rd_adr: 0 } do
    cq_rd_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), cq_rd_adr, lit(0, width: 8)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { wr_popping: 0 } do
    wr_popping <= rd_popping
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq_rd_count_p: 0, cq_rd_pvld_p: 0 } do
    cq_rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), cq_rd_count_p, lit(0, width: 9)))
    cq_rd_pvld_p <= mux((rd_pushing | rd_popping), rd_count_p_next_not_0, mux((~(rd_pushing | rd_popping)), cq_rd_pvld_p, lit(0, width: 1)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq_rd_pvld_int: 0 } do
    cq_rd_pvld_int <= rd_req_next
  end

  sequential clock: :nvdla_core_clk_mgated do
    cq_rd_pd <= mux(rd_popping, cq_rd_pd_p, mux((~rd_popping), cq_rd_pd, lit(0, width: 7)))
  end

  behavior do
    cq_wr_prdy <= (~cq_wr_busy_int)
    wr_reserving <= (cq_wr_pvld & (~cq_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, cq_wr_count, (cq_wr_count - lit(1, width: 9)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (cq_wr_count + lit(1, width: 9)).resize(9), cq_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_256 <= (wr_count_next_no_wr_popping == lit(0x100, width: 9))
    wr_count_next_is_256 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_256)
    wr_limit_reg <= wr_limit_muxed
    cq_wr_busy_next <= (wr_count_next_is_256 | ((wr_limit_reg != lit(0, width: 9)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    ram_we <= wr_pushing
    rd_adr_next_popping <= (cq_rd_adr + lit(1, width: 8)).resize(8)
    rd_pushing <= wr_pushing
    cq_rd_pvld <= cq_rd_pvld_int
    rd_popping <= (cq_rd_pvld_p & (~(cq_rd_pvld_int & (~cq_rd_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, cq_rd_count_p, (cq_rd_count_p - lit(1, width: 9)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (cq_rd_count_p + lit(1, width: 9)).resize(9), cq_rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_count_p_next_rd_popping_not_0 <= (rd_count_p_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_no_rd_popping_not_0 <= (rd_count_p_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_not_0 <= mux(rd_popping, rd_count_p_next_rd_popping_not_0, rd_count_p_next_no_rd_popping_not_0)
    rd_req_next <= (cq_rd_pvld_p | (cq_rd_pvld_int & (~cq_rd_prdy)))
    _nvdla_core_clk_mgated_enable_1 = (((((wr_reserving | wr_pushing) | rd_popping) | wr_popping) | (cq_wr_pvld & (~cq_wr_busy_int))) | (cq_wr_busy_int != cq_wr_busy_next))
    nvdla_core_clk_mgated_enable <= ((_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (cq_rd_pvld_int & cq_rd_prdy))) | wr_pushing)
    wr_limit_muxed <= lit(0, width: 9)
  end
end

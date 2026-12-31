# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/fifos/NV_NVDLA_SDP_NRDMA_cq_lib.v:362 (fixed configuration)
class NvNvdlaSdpNrdmaCq16x16 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_NRDMA_cq_16x16"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :ig2cq_prdy
  input :ig2cq_pvld
  input :ig2cq_pd, width: 16
  input :cq2eg_prdy
  output :cq2eg_pvld
  output :cq2eg_pd, width: 16
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :ig2cq_busy_int
  wire :wr_popping
  wire :ig2cq_count, width: 5
  wire :wr_count_next_wr_popping, width: 5
  wire :wr_count_next_no_wr_popping, width: 5
  wire :wr_count_next, width: 5
  wire :wr_count_next_no_wr_popping_is_16
  wire :wr_count_next_is_16
  wire :wr_limit_muxed, width: 5
  wire :wr_limit_reg, width: 5
  wire :ig2cq_busy_next
  wire :wr_pushing
  wire :ig2cq_adr, width: 4
  wire :cq2eg_adr_p, width: 4
  wire :cq2eg_pd_p, width: 16
  wire :rd_enable
  wire :ore
  wire :wr_adr_next, width: 4
  wire :rd_popping
  wire :cq2eg_adr, width: 4
  wire :rd_adr_next, width: 4
  wire :rd_pushing
  wire :cq2eg_pvld_p
  wire :cq2eg_pvld_int
  wire :cq2eg_count_p, width: 5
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

  instance :ram, NvRamRwsp16x16
  port :nvdla_core_clk => [:ram, :clk]
  port :cq2eg_adr_p => [:ram, :ra]
  port :rd_enable => [:ram, :re]
  port :ore => [:ram, :ore]
  port [:ram, :dout] => :cq2eg_pd_p
  port :ig2cq_adr => [:ram, :wa]
  port :wr_pushing => [:ram, :we]
  port :ig2cq_pd => [:ram, :di]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ig2cq_busy_int: 0, ig2cq_count: 0 } do
    ig2cq_busy_int <= ig2cq_busy_next
    ig2cq_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), ig2cq_count, lit(0, width: 5)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ig2cq_adr: 0 } do
    ig2cq_adr <= mux(wr_pushing, wr_adr_next, mux((~wr_pushing), ig2cq_adr, lit(0, width: 4)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq2eg_adr: 0 } do
    cq2eg_adr <= mux(rd_popping, rd_adr_next, mux((~rd_popping), cq2eg_adr, lit(0, width: 4)))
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
             reset_values: { cq2eg_count_p: 0, cq2eg_pvld_p: 0 } do
    cq2eg_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), cq2eg_count_p, lit(0, width: 5)))
    cq2eg_pvld_p <= mux((rd_pushing | rd_popping), rd_count_p_next_not_0, mux((~(rd_pushing | rd_popping)), cq2eg_pvld_p, lit(0, width: 1)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cq2eg_pvld_int: 0 } do
    cq2eg_pvld_int <= rd_req_next
  end

  behavior do
    ig2cq_prdy <= (~ig2cq_busy_int)
    wr_reserving <= (ig2cq_pvld & (~ig2cq_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, ig2cq_count, (ig2cq_count - lit(1, width: 5)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (ig2cq_count + lit(1, width: 5)).resize(5), ig2cq_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_16 <= (wr_count_next_no_wr_popping == lit(16, width: 5))
    wr_count_next_is_16 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_16)
    wr_limit_reg <= wr_limit_muxed
    ig2cq_busy_next <= (wr_count_next_is_16 | ((wr_limit_reg != lit(0, width: 5)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    wr_adr_next <= (ig2cq_adr + lit(1, width: 4)).resize(4)
    rd_adr_next <= (cq2eg_adr + lit(1, width: 4)).resize(4)
    cq2eg_adr_p <= mux(rd_popping, rd_adr_next, cq2eg_adr)
    cq2eg_pvld <= cq2eg_pvld_int
    rd_popping <= (cq2eg_pvld_p & (~(cq2eg_pvld_int & (~cq2eg_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, cq2eg_count_p, (cq2eg_count_p - lit(1, width: 5)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (cq2eg_count_p + lit(1, width: 5)).resize(5), cq2eg_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_count_p_next_rd_popping_not_0 <= (rd_count_p_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_no_rd_popping_not_0 <= (rd_count_p_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_not_0 <= mux(rd_popping, rd_count_p_next_rd_popping_not_0, rd_count_p_next_no_rd_popping_not_0)
    rd_enable <= (rd_count_p_next_not_0 & ((~cq2eg_pvld_p) | rd_popping))
    rd_req_next <= (cq2eg_pvld_p | (cq2eg_pvld_int & (~cq2eg_prdy)))
    cq2eg_pd <= cq2eg_pd_p
    ore <= rd_popping
    _nvdla_core_clk_mgated_enable_1 = (((((wr_reserving | wr_pushing) | rd_popping) | wr_popping) | (ig2cq_pvld & (~ig2cq_busy_int))) | (ig2cq_busy_int != ig2cq_busy_next))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_1 | (((rd_pushing | rd_popping) | (cq2eg_pvld_int & cq2eg_prdy)) | wr_pushing))
    wr_limit_muxed <= lit(0, width: 5)
  end
end

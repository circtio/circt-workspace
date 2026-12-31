# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_EG_ro.v:498 (fixed configuration)
class NvNvdlaSdpRdmaEgRoCfifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_EG_RO_cfifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :roc_wr_prdy
  input :roc_wr_pvld
  input :roc_wr_pd, width: 2
  input :roc_rd_prdy
  output :roc_rd_pvld
  output :roc_rd_pd, width: 2
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :roc_wr_busy_int
  wire :wr_popping
  wire :roc_wr_count, width: 3
  wire :wr_count_next_wr_popping, width: 3
  wire :wr_count_next_no_wr_popping, width: 3
  wire :wr_count_next, width: 3
  wire :wr_count_next_no_wr_popping_is_4
  wire :wr_count_next_is_4
  wire :wr_limit_muxed, width: 3
  wire :wr_limit_reg, width: 3
  wire :roc_wr_busy_next
  wire :wr_pushing
  wire :roc_wr_adr, width: 2
  wire :rd_popping
  wire :roc_rd_adr, width: 2
  wire :ram_we
  wire :roc_rd_pd_p, width: 2
  wire :rd_adr_next_popping, width: 2
  wire :rd_pushing
  wire :roc_rd_prdy_d
  wire :roc_rd_prdy_d_o
  wire :roc_rd_pvld_p
  wire :roc_rd_pvld_int_o
  wire :roc_rd_pvld_o
  wire :roc_rd_count_p, width: 3
  wire :rd_count_p_next_rd_popping, width: 3
  wire :rd_count_p_next_no_rd_popping, width: 3
  wire :rd_count_p_next, width: 3
  wire :roc_rd_pd_o, width: 2
  wire :rd_req_next_o
  wire :roc_rd_pvld_d
  wire :ram_ra, width: 3

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :ram, NvNvdlaSdpRdmaEgRoCfifoFlopramRwsa4x2
  port :nvdla_core_clk_mgated => [:ram, :clk]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :roc_wr_pd => [:ram, :di]
  port :ram_we => [:ram, :we]
  port :roc_wr_adr => [:ram, :wa]
  port :ram_ra => [:ram, :ra]
  port [:ram, :dout] => :roc_rd_pd_p

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { roc_wr_busy_int: 0, roc_wr_count: 0 } do
    roc_wr_busy_int <= roc_wr_busy_next
    roc_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), roc_wr_count, lit(0, width: 3)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { roc_wr_adr: 0 } do
    roc_wr_adr <= mux(wr_pushing, (roc_wr_adr + lit(1, width: 2)).resize(2), roc_wr_adr)
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { roc_rd_adr: 0 } do
    roc_rd_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), roc_rd_adr, lit(0, width: 2)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { roc_rd_prdy_d: 1 } do
    roc_rd_prdy_d <= roc_rd_prdy
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { roc_rd_count_p: 0 } do
    roc_rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), roc_rd_count_p, lit(0, width: 3)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { roc_rd_pvld_int_o: 0 } do
    roc_rd_pvld_int_o <= rd_req_next_o
  end

  sequential clock: :nvdla_core_clk_mgated do
    roc_rd_pd_o <= mux(rd_popping, roc_rd_pd_p, mux((~rd_popping), roc_rd_pd_o, lit(0, width: 2)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { roc_rd_pvld_d: 0 } do
    roc_rd_pvld_d <= roc_rd_pvld
  end

  behavior do
    roc_wr_prdy <= (~roc_wr_busy_int)
    wr_reserving <= (roc_wr_pvld & (~roc_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, roc_wr_count, (roc_wr_count - lit(1, width: 3)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (roc_wr_count + lit(1, width: 3)).resize(3), roc_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_4 <= (wr_count_next_no_wr_popping == lit(4, width: 3))
    wr_count_next_is_4 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_4)
    wr_limit_reg <= wr_limit_muxed
    roc_wr_busy_next <= (wr_count_next_is_4 | ((wr_limit_reg != lit(0, width: 3)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    ram_we <= (wr_pushing & ((roc_wr_count > lit(0, width: 3)) | (~rd_popping)))
    rd_adr_next_popping <= (roc_rd_adr + lit(1, width: 2)).resize(2)
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    roc_rd_pvld_o <= roc_rd_pvld_int_o
    rd_popping <= (roc_rd_pvld_p & (~(roc_rd_pvld_int_o & (~roc_rd_prdy_d_o))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, roc_rd_count_p, (roc_rd_count_p - lit(1, width: 3)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (roc_rd_count_p + lit(1, width: 3)).resize(3), roc_rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    roc_rd_pvld_p <= ((roc_rd_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_req_next_o <= (roc_rd_pvld_p | (roc_rd_pvld_int_o & (~roc_rd_prdy_d_o)))
    roc_rd_pd <= mux((~roc_rd_prdy_d_o), roc_rd_pd_o, roc_rd_pd_p)
    roc_rd_prdy_d_o <= (~(roc_rd_pvld_d & (~roc_rd_prdy_d)))
    roc_rd_pvld <= mux((~roc_rd_prdy_d_o), roc_rd_pvld_o, roc_rd_pvld_p)
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (roc_wr_pvld & (~roc_wr_busy_int))) | (roc_wr_busy_int != roc_wr_busy_next))
    _nvdla_core_clk_mgated_enable_2 = (((rd_pushing | rd_popping) | (roc_rd_pvld & roc_rd_prdy_d)) | (roc_rd_pvld_int_o & roc_rd_prdy_d_o))
    nvdla_core_clk_mgated_enable <= ((_nvdla_core_clk_mgated_enable_1 | _nvdla_core_clk_mgated_enable_2) | wr_pushing)
    wr_limit_muxed <= lit(0, width: 3)
    ram_ra <= mux((roc_wr_count.resize(32) == lit(0, width: 32)), lit(4, width: 3), cat(lit(0, width: 1), roc_rd_adr))
  end
end

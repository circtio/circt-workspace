# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/fifos/NV_NVDLA_CDP_DP_intpinfo_fifo.v:575 (fixed configuration)
class NvNvdlaCdpDpIntpinfoFifo20x4 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_intpinfo_fifo_20x4"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :intpinfo_wr_prdy
  input :intpinfo_wr_pvld
  input :intpinfo_wr_pd, width: 4
  input :intpinfo_rd_prdy
  output :intpinfo_rd_pvld
  output :intpinfo_rd_pd, width: 4
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :intpinfo_wr_busy_int
  wire :wr_popping
  wire :intpinfo_wr_count, width: 5
  wire :wr_count_next_wr_popping, width: 5
  wire :wr_count_next_no_wr_popping, width: 5
  wire :wr_count_next, width: 5
  wire :wr_count_next_no_wr_popping_is_20
  wire :wr_count_next_is_20
  wire :wr_limit_muxed, width: 5
  wire :wr_limit_reg, width: 5
  wire :intpinfo_wr_busy_next
  wire :wr_pushing
  wire :intpinfo_wr_adr, width: 5
  wire :intpinfo_rd_adr_p, width: 5
  wire :intpinfo_rd_pd_p_byp_ram, width: 4
  wire :rd_enable
  wire :ore
  wire :do_bypass
  wire :comb_bypass
  wire :rd_popping
  wire :wr_adr_next, width: 5
  wire :intpinfo_rd_adr, width: 5
  wire :rd_adr_next, width: 5
  wire :intpinfo_rd_pd_p_byp, width: 4
  wire :intpinfo_rd_pd_p, width: 4
  wire :rd_pushing
  wire :intpinfo_rd_pvld_p
  wire :intpinfo_rd_pvld_int
  wire :intpinfo_rd_count_p, width: 5
  wire :rd_count_p_next_rd_popping, width: 5
  wire :rd_count_p_next_no_rd_popping, width: 5
  wire :rd_count_p_next, width: 5
  wire :rd_count_p_next_rd_popping_not_0
  wire :rd_count_p_next_no_rd_popping_not_0
  wire :rd_count_p_next_not_0
  wire :rd_req_next
  wire :ram_re
  wire :ram_we

  instance :nvdla_core_clk_mgate, NvClkGatePower
  port :nvdla_core_clk => [:nvdla_core_clk_mgate, :clk]
  port :nvdla_core_rstn => [:nvdla_core_clk_mgate, :reset_]
  port :nvdla_core_clk_mgated_enable => [:nvdla_core_clk_mgate, :clk_en]
  port [:nvdla_core_clk_mgate, :clk_gated] => :nvdla_core_clk_mgated

  instance :ram, NvRamRwsthp20x4
  port :nvdla_core_clk => [:ram, :clk]
  port :intpinfo_rd_adr_p => [:ram, :ra]
  port :ram_re => [:ram, :re]
  port :ore => [:ram, :ore]
  port [:ram, :dout] => :intpinfo_rd_pd_p_byp_ram
  port :intpinfo_wr_adr => [:ram, :wa]
  port :ram_we => [:ram, :we]
  port :intpinfo_wr_pd => [:ram, :di]
  port :comb_bypass => [:ram, :byp_sel]
  port :intpinfo_wr_pd => [:ram, :dbyp]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intpinfo_wr_busy_int: 0, intpinfo_wr_count: 0 } do
    intpinfo_wr_busy_int <= intpinfo_wr_busy_next
    intpinfo_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), intpinfo_wr_count, lit(0, width: 5)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intpinfo_wr_adr: 0 } do
    intpinfo_wr_adr <= mux(wr_pushing, wr_adr_next, mux((~wr_pushing), intpinfo_wr_adr, lit(0, width: 5)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intpinfo_rd_adr: 0 } do
    intpinfo_rd_adr <= mux(rd_popping, rd_adr_next, mux((~rd_popping), intpinfo_rd_adr, lit(0, width: 5)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intpinfo_rd_count_p: 0 } do
    intpinfo_rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), intpinfo_rd_count_p, lit(0, width: 5)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intpinfo_rd_pvld_int: 0 } do
    intpinfo_rd_pvld_int <= rd_req_next
  end

  behavior do
    intpinfo_wr_prdy <= (~intpinfo_wr_busy_int)
    wr_reserving <= (intpinfo_wr_pvld & (~intpinfo_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, intpinfo_wr_count, (intpinfo_wr_count - lit(1, width: 5)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (intpinfo_wr_count + lit(1, width: 5)).resize(5), intpinfo_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_20 <= (wr_count_next_no_wr_popping == lit(20, width: 5))
    wr_count_next_is_20 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_20)
    wr_limit_reg <= wr_limit_muxed
    intpinfo_wr_busy_next <= (wr_count_next_is_20 | ((wr_limit_reg != lit(0, width: 5)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    wr_adr_next <= mux((intpinfo_wr_adr == lit(19, width: 5)), lit(0, width: 5), (intpinfo_wr_adr + lit(1, width: 5)).resize(5))
    rd_adr_next <= mux((intpinfo_rd_adr == lit(19, width: 5)), lit(0, width: 5), (intpinfo_rd_adr + lit(1, width: 5)).resize(5))
    intpinfo_rd_adr_p <= mux(rd_popping, rd_adr_next, intpinfo_rd_adr)
    do_bypass <= mux(rd_popping, (intpinfo_wr_adr == rd_adr_next), (intpinfo_wr_adr == intpinfo_rd_adr))
    intpinfo_rd_pd_p_byp <= intpinfo_rd_pd_p_byp_ram
    comb_bypass <= (intpinfo_wr_count.resize(32) == lit(0, width: 32))
    intpinfo_rd_pd_p <= intpinfo_rd_pd_p_byp
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    intpinfo_rd_pvld <= intpinfo_rd_pvld_int
    rd_popping <= (intpinfo_rd_pvld_p & (~(intpinfo_rd_pvld_int & (~intpinfo_rd_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, intpinfo_rd_count_p, (intpinfo_rd_count_p - lit(1, width: 5)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (intpinfo_rd_count_p + lit(1, width: 5)).resize(5), intpinfo_rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_count_p_next_rd_popping_not_0 <= (rd_count_p_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_no_rd_popping_not_0 <= (rd_count_p_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_not_0 <= mux(rd_popping, rd_count_p_next_rd_popping_not_0, rd_count_p_next_no_rd_popping_not_0)
    intpinfo_rd_pvld_p <= ((intpinfo_rd_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_enable <= (rd_count_p_next_not_0 & ((~intpinfo_rd_pvld_p) | rd_popping))
    rd_req_next <= (intpinfo_rd_pvld_p | (intpinfo_rd_pvld_int & (~intpinfo_rd_prdy)))
    intpinfo_rd_pd <= intpinfo_rd_pd_p
    ore <= rd_popping
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (intpinfo_wr_pvld & (~intpinfo_wr_busy_int))) | (intpinfo_wr_busy_int != intpinfo_wr_busy_next))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (intpinfo_rd_pvld_int & intpinfo_rd_prdy)))
    wr_limit_muxed <= lit(0, width: 5)
    ram_re <= ((do_bypass & wr_pushing) | rd_enable)
    ram_we <= (wr_pushing & ((intpinfo_wr_count != lit(0, width: 5)) | (~rd_popping)))
  end
end

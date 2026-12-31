# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/fifos/NV_NVDLA_CDP_DP_sumpd_fifo.v:575 (fixed configuration)
class NvNvdlaCdpDpSumpdFifo60x21 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_sumpd_fifo_60x21"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :sumpd_wr_prdy
  input :sumpd_wr_pvld
  input :sumpd_wr_pd, width: 21
  input :sumpd_rd_prdy
  output :sumpd_rd_pvld
  output :sumpd_rd_pd, width: 21
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :sumpd_wr_busy_int
  wire :wr_popping
  wire :sumpd_wr_count, width: 6
  wire :wr_count_next_wr_popping, width: 6
  wire :wr_count_next_no_wr_popping, width: 6
  wire :wr_count_next, width: 6
  wire :wr_count_next_no_wr_popping_is_60
  wire :wr_count_next_is_60
  wire :wr_limit_muxed, width: 6
  wire :wr_limit_reg, width: 6
  wire :sumpd_wr_busy_next
  wire :wr_pushing
  wire :sumpd_wr_adr, width: 6
  wire :sumpd_rd_adr_p, width: 6
  wire :sumpd_rd_pd_p_byp_ram, width: 21
  wire :rd_enable
  wire :ore
  wire :do_bypass
  wire :comb_bypass
  wire :rd_popping
  wire :wr_adr_next, width: 6
  wire :sumpd_rd_adr, width: 6
  wire :rd_adr_next, width: 6
  wire :sumpd_rd_pd_p_byp, width: 21
  wire :sumpd_rd_pd_p, width: 21
  wire :rd_pushing
  wire :sumpd_rd_pvld_p
  wire :sumpd_rd_pvld_int
  wire :sumpd_rd_count_p, width: 6
  wire :rd_count_p_next_rd_popping, width: 6
  wire :rd_count_p_next_no_rd_popping, width: 6
  wire :rd_count_p_next, width: 6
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

  instance :ram, NvRamRwsthp60x21
  port :nvdla_core_clk => [:ram, :clk]
  port :sumpd_rd_adr_p => [:ram, :ra]
  port :ram_re => [:ram, :re]
  port :ore => [:ram, :ore]
  port [:ram, :dout] => :sumpd_rd_pd_p_byp_ram
  port :sumpd_wr_adr => [:ram, :wa]
  port :ram_we => [:ram, :we]
  port :sumpd_wr_pd => [:ram, :di]
  port :comb_bypass => [:ram, :byp_sel]
  port :sumpd_wr_pd => [:ram, :dbyp]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sumpd_wr_busy_int: 0, sumpd_wr_count: 0 } do
    sumpd_wr_busy_int <= sumpd_wr_busy_next
    sumpd_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), sumpd_wr_count, lit(0, width: 6)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sumpd_wr_adr: 0 } do
    sumpd_wr_adr <= mux(wr_pushing, wr_adr_next, mux((~wr_pushing), sumpd_wr_adr, lit(0, width: 6)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sumpd_rd_adr: 0 } do
    sumpd_rd_adr <= mux(rd_popping, rd_adr_next, mux((~rd_popping), sumpd_rd_adr, lit(0, width: 6)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sumpd_rd_count_p: 0 } do
    sumpd_rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), sumpd_rd_count_p, lit(0, width: 6)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sumpd_rd_pvld_int: 0 } do
    sumpd_rd_pvld_int <= rd_req_next
  end

  behavior do
    sumpd_wr_prdy <= (~sumpd_wr_busy_int)
    wr_reserving <= (sumpd_wr_pvld & (~sumpd_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, sumpd_wr_count, (sumpd_wr_count - lit(1, width: 6)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (sumpd_wr_count + lit(1, width: 6)).resize(6), sumpd_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_60 <= (wr_count_next_no_wr_popping == lit(60, width: 6))
    wr_count_next_is_60 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_60)
    wr_limit_reg <= wr_limit_muxed
    sumpd_wr_busy_next <= (wr_count_next_is_60 | ((wr_limit_reg != lit(0, width: 6)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    wr_adr_next <= mux((sumpd_wr_adr == lit(59, width: 6)), lit(0, width: 6), (sumpd_wr_adr + lit(1, width: 6)).resize(6))
    rd_adr_next <= mux((sumpd_rd_adr == lit(59, width: 6)), lit(0, width: 6), (sumpd_rd_adr + lit(1, width: 6)).resize(6))
    sumpd_rd_adr_p <= mux(rd_popping, rd_adr_next, sumpd_rd_adr)
    do_bypass <= mux(rd_popping, (sumpd_wr_adr == rd_adr_next), (sumpd_wr_adr == sumpd_rd_adr))
    sumpd_rd_pd_p_byp <= sumpd_rd_pd_p_byp_ram
    comb_bypass <= (sumpd_wr_count.resize(32) == lit(0, width: 32))
    sumpd_rd_pd_p <= sumpd_rd_pd_p_byp
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    sumpd_rd_pvld <= sumpd_rd_pvld_int
    rd_popping <= (sumpd_rd_pvld_p & (~(sumpd_rd_pvld_int & (~sumpd_rd_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, sumpd_rd_count_p, (sumpd_rd_count_p - lit(1, width: 6)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (sumpd_rd_count_p + lit(1, width: 6)).resize(6), sumpd_rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_count_p_next_rd_popping_not_0 <= (rd_count_p_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_no_rd_popping_not_0 <= (rd_count_p_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_not_0 <= mux(rd_popping, rd_count_p_next_rd_popping_not_0, rd_count_p_next_no_rd_popping_not_0)
    sumpd_rd_pvld_p <= ((sumpd_rd_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_enable <= (rd_count_p_next_not_0 & ((~sumpd_rd_pvld_p) | rd_popping))
    rd_req_next <= (sumpd_rd_pvld_p | (sumpd_rd_pvld_int & (~sumpd_rd_prdy)))
    sumpd_rd_pd <= sumpd_rd_pd_p
    ore <= rd_popping
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (sumpd_wr_pvld & (~sumpd_wr_busy_int))) | (sumpd_wr_busy_int != sumpd_wr_busy_next))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (sumpd_rd_pvld_int & sumpd_rd_prdy)))
    wr_limit_muxed <= lit(0, width: 6)
    ram_re <= ((do_bypass & wr_pushing) | rd_enable)
    ram_we <= (wr_pushing & ((sumpd_wr_count != lit(0, width: 6)) | (~rd_popping)))
  end
end

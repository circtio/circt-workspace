# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_syncfifo.v:146 (fixed configuration)
class NvNvdlaCdpDpInfoFifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_info_fifo"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :info_wr_prdy
  input :info_wr_pvld
  input :info_wr_pd, width: 17
  input :info_rd_prdy
  output :info_rd_pvld
  output :info_rd_pd, width: 17
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :info_wr_busy_int
  wire :wr_popping
  wire :info_wr_count, width: 7
  wire :wr_count_next_wr_popping, width: 7
  wire :wr_count_next_no_wr_popping, width: 7
  wire :wr_count_next, width: 7
  wire :wr_count_next_no_wr_popping_is_80
  wire :wr_count_next_is_80
  wire :wr_limit_muxed, width: 7
  wire :wr_limit_reg, width: 7
  wire :info_wr_busy_next
  wire :wr_pushing
  wire :info_wr_adr, width: 7
  wire :info_rd_adr_p, width: 7
  wire :info_rd_pd_p_byp_ram, width: 17
  wire :rd_enable
  wire :ore
  wire :do_bypass
  wire :comb_bypass
  wire :rd_popping
  wire :wr_adr_next, width: 7
  wire :info_rd_adr, width: 7
  wire :rd_adr_next, width: 7
  wire :info_rd_pd_p_byp, width: 17
  wire :info_rd_pd_p, width: 17
  wire :rd_pushing
  wire :info_rd_pvld_p
  wire :info_rd_pvld_int
  wire :info_rd_count_p, width: 7
  wire :rd_count_p_next_rd_popping, width: 7
  wire :rd_count_p_next_no_rd_popping, width: 7
  wire :rd_count_p_next, width: 7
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

  instance :ram, NvRamRwsthp80x17
  port :nvdla_core_clk => [:ram, :clk]
  port :info_rd_adr_p => [:ram, :ra]
  port :ram_re => [:ram, :re]
  port :ore => [:ram, :ore]
  port [:ram, :dout] => :info_rd_pd_p_byp_ram
  port :info_wr_adr => [:ram, :wa]
  port :ram_we => [:ram, :we]
  port :info_wr_pd => [:ram, :di]
  port :comb_bypass => [:ram, :byp_sel]
  port :info_wr_pd => [:ram, :dbyp]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { info_wr_busy_int: 0, info_wr_count: 0 } do
    info_wr_busy_int <= info_wr_busy_next
    info_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), info_wr_count, lit(0, width: 7)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { info_wr_adr: 0 } do
    info_wr_adr <= mux(wr_pushing, wr_adr_next, mux((~wr_pushing), info_wr_adr, lit(0, width: 7)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { info_rd_adr: 0 } do
    info_rd_adr <= mux(rd_popping, rd_adr_next, mux((~rd_popping), info_rd_adr, lit(0, width: 7)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { info_rd_count_p: 0 } do
    info_rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), info_rd_count_p, lit(0, width: 7)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { info_rd_pvld_int: 0 } do
    info_rd_pvld_int <= rd_req_next
  end

  behavior do
    info_wr_prdy <= (~info_wr_busy_int)
    wr_reserving <= (info_wr_pvld & (~info_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, info_wr_count, (info_wr_count - lit(1, width: 7)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (info_wr_count + lit(1, width: 7)).resize(7), info_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_80 <= (wr_count_next_no_wr_popping == lit(80, width: 7))
    wr_count_next_is_80 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_80)
    wr_limit_reg <= wr_limit_muxed
    info_wr_busy_next <= (wr_count_next_is_80 | ((wr_limit_reg != lit(0, width: 7)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    wr_adr_next <= mux((info_wr_adr == lit(79, width: 7)), lit(0, width: 7), (info_wr_adr + lit(1, width: 7)).resize(7))
    rd_adr_next <= mux((info_rd_adr == lit(79, width: 7)), lit(0, width: 7), (info_rd_adr + lit(1, width: 7)).resize(7))
    info_rd_adr_p <= mux(rd_popping, rd_adr_next, info_rd_adr)
    do_bypass <= mux(rd_popping, (info_wr_adr == rd_adr_next), (info_wr_adr == info_rd_adr))
    info_rd_pd_p_byp <= info_rd_pd_p_byp_ram
    comb_bypass <= (info_wr_count.resize(32) == lit(0, width: 32))
    info_rd_pd_p <= info_rd_pd_p_byp
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    info_rd_pvld <= info_rd_pvld_int
    rd_popping <= (info_rd_pvld_p & (~(info_rd_pvld_int & (~info_rd_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, info_rd_count_p, (info_rd_count_p - lit(1, width: 7)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (info_rd_count_p + lit(1, width: 7)).resize(7), info_rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_count_p_next_rd_popping_not_0 <= (rd_count_p_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_no_rd_popping_not_0 <= (rd_count_p_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_not_0 <= mux(rd_popping, rd_count_p_next_rd_popping_not_0, rd_count_p_next_no_rd_popping_not_0)
    info_rd_pvld_p <= ((info_rd_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_enable <= (rd_count_p_next_not_0 & ((~info_rd_pvld_p) | rd_popping))
    rd_req_next <= (info_rd_pvld_p | (info_rd_pvld_int & (~info_rd_prdy)))
    info_rd_pd <= info_rd_pd_p
    ore <= rd_popping
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (info_wr_pvld & (~info_wr_busy_int))) | (info_wr_busy_int != info_wr_busy_next))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (info_rd_pvld_int & info_rd_prdy)))
    wr_limit_muxed <= lit(0, width: 7)
    ram_re <= ((do_bypass & wr_pushing) | rd_enable)
    ram_we <= (wr_pushing & ((info_wr_count != lit(0, width: 7)) | (~rd_popping)))
  end
end

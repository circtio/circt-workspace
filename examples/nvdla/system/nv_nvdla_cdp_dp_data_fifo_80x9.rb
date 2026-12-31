# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/fifos/NV_NVDLA_CDP_DP_data_fifo.v:575 (fixed configuration)
class NvNvdlaCdpDpDataFifo80x9 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_data_fifo_80x9"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  output :data_wr_prdy
  input :data_wr_pvld
  input :data_wr_pd, width: 9
  input :data_rd_prdy
  output :data_rd_pvld
  output :data_rd_pd, width: 9
  input :pwrbus_ram_pd, width: 32

  wire :nvdla_core_clk_mgated_enable
  wire :nvdla_core_clk_mgated
  wire :wr_reserving
  wire :data_wr_busy_int
  wire :wr_popping
  wire :data_wr_count, width: 7
  wire :wr_count_next_wr_popping, width: 7
  wire :wr_count_next_no_wr_popping, width: 7
  wire :wr_count_next, width: 7
  wire :wr_count_next_no_wr_popping_is_80
  wire :wr_count_next_is_80
  wire :wr_limit_muxed, width: 7
  wire :wr_limit_reg, width: 7
  wire :data_wr_busy_next
  wire :wr_pushing
  wire :data_wr_adr, width: 7
  wire :data_rd_adr_p, width: 7
  wire :data_rd_pd_p_byp_ram, width: 9
  wire :rd_enable
  wire :ore
  wire :do_bypass
  wire :comb_bypass
  wire :rd_popping
  wire :wr_adr_next, width: 7
  wire :data_rd_adr, width: 7
  wire :rd_adr_next, width: 7
  wire :data_rd_pd_p_byp, width: 9
  wire :data_rd_pd_p, width: 9
  wire :rd_pushing
  wire :data_rd_pvld_p
  wire :data_rd_pvld_int
  wire :data_rd_count_p, width: 7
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

  instance :ram, NvRamRwsthp80x9
  port :nvdla_core_clk => [:ram, :clk]
  port :data_rd_adr_p => [:ram, :ra]
  port :ram_re => [:ram, :re]
  port :ore => [:ram, :ore]
  port [:ram, :dout] => :data_rd_pd_p_byp_ram
  port :data_wr_adr => [:ram, :wa]
  port :ram_we => [:ram, :we]
  port :data_wr_pd => [:ram, :di]
  port :comb_bypass => [:ram, :byp_sel]
  port :data_wr_pd => [:ram, :dbyp]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_wr_busy_int: 0, data_wr_count: 0 } do
    data_wr_busy_int <= data_wr_busy_next
    data_wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), data_wr_count, lit(0, width: 7)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_wr_adr: 0 } do
    data_wr_adr <= mux(wr_pushing, wr_adr_next, mux((~wr_pushing), data_wr_adr, lit(0, width: 7)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_rd_adr: 0 } do
    data_rd_adr <= mux(rd_popping, rd_adr_next, mux((~rd_popping), data_rd_adr, lit(0, width: 7)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_rd_count_p: 0 } do
    data_rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), data_rd_count_p, lit(0, width: 7)))
  end

  sequential clock: :nvdla_core_clk_mgated, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_rd_pvld_int: 0 } do
    data_rd_pvld_int <= rd_req_next
  end

  behavior do
    data_wr_prdy <= (~data_wr_busy_int)
    wr_reserving <= (data_wr_pvld & (~data_wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, data_wr_count, (data_wr_count - lit(1, width: 7)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (data_wr_count + lit(1, width: 7)).resize(7), data_wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_80 <= (wr_count_next_no_wr_popping == lit(80, width: 7))
    wr_count_next_is_80 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_80)
    wr_limit_reg <= wr_limit_muxed
    data_wr_busy_next <= (wr_count_next_is_80 | ((wr_limit_reg != lit(0, width: 7)) & wr_count_next.uge(wr_limit_reg)))
    wr_pushing <= wr_reserving
    wr_adr_next <= mux((data_wr_adr == lit(79, width: 7)), lit(0, width: 7), (data_wr_adr + lit(1, width: 7)).resize(7))
    rd_adr_next <= mux((data_rd_adr == lit(79, width: 7)), lit(0, width: 7), (data_rd_adr + lit(1, width: 7)).resize(7))
    data_rd_adr_p <= mux(rd_popping, rd_adr_next, data_rd_adr)
    do_bypass <= mux(rd_popping, (data_wr_adr == rd_adr_next), (data_wr_adr == data_rd_adr))
    data_rd_pd_p_byp <= data_rd_pd_p_byp_ram
    comb_bypass <= (data_wr_count.resize(32) == lit(0, width: 32))
    data_rd_pd_p <= data_rd_pd_p_byp
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    data_rd_pvld <= data_rd_pvld_int
    rd_popping <= (data_rd_pvld_p & (~(data_rd_pvld_int & (~data_rd_prdy))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, data_rd_count_p, (data_rd_count_p - lit(1, width: 7)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (data_rd_count_p + lit(1, width: 7)).resize(7), data_rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_count_p_next_rd_popping_not_0 <= (rd_count_p_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_no_rd_popping_not_0 <= (rd_count_p_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_not_0 <= mux(rd_popping, rd_count_p_next_rd_popping_not_0, rd_count_p_next_no_rd_popping_not_0)
    data_rd_pvld_p <= ((data_rd_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_enable <= (rd_count_p_next_not_0 & ((~data_rd_pvld_p) | rd_popping))
    rd_req_next <= (data_rd_pvld_p | (data_rd_pvld_int & (~data_rd_prdy)))
    data_rd_pd <= data_rd_pd_p
    ore <= rd_popping
    _nvdla_core_clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (data_wr_pvld & (~data_wr_busy_int))) | (data_wr_busy_int != data_wr_busy_next))
    nvdla_core_clk_mgated_enable <= (_nvdla_core_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (data_rd_pvld_int & data_rd_prdy)))
    wr_limit_muxed <= lit(0, width: 7)
    ram_re <= ((do_bypass & wr_pushing) | rd_enable)
    ram_we <= (wr_pushing & ((data_wr_count != lit(0, width: 7)) | (~rd_popping)))
  end
end

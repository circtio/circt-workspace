# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_IMG_fifo.v:2 (fixed configuration)
class NvNvdlaCdmaImgFifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_IMG_fifo"
  end

  input :clk
  input :reset_
  output :wr_ready
  input :wr_req
  input :wr_data, width: 11
  input :rd_ready
  output :rd_req
  output :rd_data, width: 11
  input :pwrbus_ram_pd, width: 32

  wire :clk_mgated_enable
  wire :clk_mgated
  wire :wr_reserving
  wire :wr_req_in
  wire :wr_data_in, width: 11
  wire :wr_busy_in
  wire :wr_busy_next
  wire :wr_busy_in_next_wr_req_eq_1
  wire :wr_busy_in_next_wr_req_eq_0
  wire :wr_busy_in_next
  wire :wr_busy_in_int
  wire :wr_busy_int
  wire :wr_popping
  wire :wr_count, width: 8
  wire :wr_count_next_wr_popping, width: 8
  wire :wr_count_next_no_wr_popping, width: 8
  wire :wr_count_next, width: 8
  wire :wr_count_next_no_wr_popping_is_128
  wire :wr_count_next_is_128
  wire :wr_limit_muxed, width: 8
  wire :wr_limit_reg, width: 8
  wire :wr_pushing
  wire :wr_adr, width: 7
  wire :rd_adr_p, width: 7
  wire :rd_data_p, width: 11
  wire :rd_enable
  wire :ore
  wire :wr_adr_next, width: 7
  wire :rd_popping
  wire :rd_adr, width: 7
  wire :rd_adr_next, width: 7
  wire :rd_pushing
  wire :rd_req_p
  wire :rd_req_int
  wire :rd_count_p, width: 8
  wire :rd_count_p_next_rd_popping, width: 8
  wire :rd_count_p_next_no_rd_popping, width: 8
  wire :rd_count_p_next, width: 8
  wire :rd_count_p_next_rd_popping_not_0
  wire :rd_count_p_next_no_rd_popping_not_0
  wire :rd_count_p_next_not_0
  wire :rd_req_next

  instance :clk_mgate, NvClkGatePower
  port :clk => [:clk_mgate, :clk]
  port :reset_ => [:clk_mgate, :reset_]
  port :clk_mgated_enable => [:clk_mgate, :clk_en]
  port [:clk_mgate, :clk_gated] => :clk_mgated

  instance :ram, NvRamRwsp128x11
  port :clk => [:ram, :clk]
  port :rd_adr_p => [:ram, :ra]
  port :rd_enable => [:ram, :re]
  port :ore => [:ram, :ore]
  port [:ram, :dout] => :rd_data_p
  port :wr_adr => [:ram, :wa]
  port :wr_pushing => [:ram, :we]
  port :wr_data_in => [:ram, :di]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]

  sequential clock: :clk, reset: :reset_, reset_active_low: true,
             reset_values: { wr_req_in: 0, wr_busy_in: 0 } do
    wr_busy_in <= wr_busy_in_next
    wr_req_in <= mux((~wr_busy_in_int), (wr_req & (~wr_busy_in)), mux(wr_busy_in_int, wr_req_in, lit(0, width: 1)))
  end

  sequential clock: :clk do
    wr_data_in <= mux(((~wr_busy_in) & wr_req), wr_data, mux((~((~wr_busy_in) & wr_req)), wr_data_in, lit(0, width: 11)))
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { wr_busy_int: 0, wr_count: 0 } do
    wr_busy_int <= wr_busy_next
    wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), wr_count, lit(0, width: 8)))
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { wr_adr: 0 } do
    wr_adr <= mux(wr_pushing, wr_adr_next, mux((~wr_pushing), wr_adr, lit(0, width: 7)))
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { rd_adr: 0 } do
    rd_adr <= mux(rd_popping, rd_adr_next, mux((~rd_popping), rd_adr, lit(0, width: 7)))
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { wr_popping: 0 } do
    wr_popping <= rd_popping
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { rd_pushing: 0 } do
    rd_pushing <= wr_pushing
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { rd_count_p: 0, rd_req_p: 0 } do
    rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), rd_count_p, lit(0, width: 8)))
    rd_req_p <= mux((rd_pushing | rd_popping), rd_count_p_next_not_0, mux((~(rd_pushing | rd_popping)), rd_req_p, lit(0, width: 1)))
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { rd_req_int: 0 } do
    rd_req_int <= rd_req_next
  end

  behavior do
    wr_ready <= (~wr_busy_in)
    wr_busy_in_next_wr_req_eq_1 <= wr_busy_next
    wr_busy_in_next_wr_req_eq_0 <= ((wr_req_in & wr_busy_next) & (~wr_reserving))
    wr_busy_in_next <= mux(wr_req, wr_busy_in_next_wr_req_eq_1, wr_busy_in_next_wr_req_eq_0)
    wr_reserving <= (wr_req_in & (~wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, wr_count, (wr_count - lit(1, width: 8)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (wr_count + lit(1, width: 8)).resize(8), wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_128 <= (wr_count_next_no_wr_popping == lit(128, width: 8))
    wr_count_next_is_128 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_128)
    wr_limit_reg <= wr_limit_muxed
    wr_busy_next <= (wr_count_next_is_128 | ((wr_limit_reg != lit(0, width: 8)) & wr_count_next.uge(wr_limit_reg)))
    wr_busy_in_int <= (wr_req_in & wr_busy_int)
    wr_pushing <= wr_reserving
    wr_adr_next <= (wr_adr + lit(1, width: 7)).resize(7)
    rd_adr_next <= (rd_adr + lit(1, width: 7)).resize(7)
    rd_adr_p <= mux(rd_popping, rd_adr_next, rd_adr)
    rd_req <= rd_req_int
    rd_popping <= (rd_req_p & (~(rd_req_int & (~rd_ready))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, rd_count_p, (rd_count_p - lit(1, width: 8)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (rd_count_p + lit(1, width: 8)).resize(8), rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_count_p_next_rd_popping_not_0 <= (rd_count_p_next_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_no_rd_popping_not_0 <= (rd_count_p_next_no_rd_popping.resize(32) != lit(0, width: 32))
    rd_count_p_next_not_0 <= mux(rd_popping, rd_count_p_next_rd_popping_not_0, rd_count_p_next_no_rd_popping_not_0)
    rd_enable <= (rd_count_p_next_not_0 & ((~rd_req_p) | rd_popping))
    rd_req_next <= (rd_req_p | (rd_req_int & (~rd_ready)))
    rd_data <= rd_data_p
    ore <= rd_popping
    _clk_mgated_enable_1 = (((((wr_reserving | wr_pushing) | rd_popping) | wr_popping) | (wr_req_in & (~wr_busy_int))) | (wr_busy_int != wr_busy_next))
    clk_mgated_enable <= (_clk_mgated_enable_1 | (((rd_pushing | rd_popping) | (rd_req_int & rd_ready)) | wr_pushing))
    wr_limit_muxed <= lit(0, width: 8)
  end
end

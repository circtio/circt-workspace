# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdma/NV_NVDLA_CDMA_IMG_sg2pack_fifo.v:2 (fixed configuration)
class NvNvdlaCdmaImgSg2packFifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDMA_IMG_sg2pack_fifo"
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
  wire :wr_adr_next, width: 7
  wire :rd_popping
  wire :rd_adr, width: 7
  wire :ram_we
  wire :ram_iwe
  wire :rd_data_p, width: 11
  wire :rd_adr_next_popping, width: 7
  wire :rd_pushing
  wire :rd_req_p
  wire :rd_req_int
  wire :rd_count_p, width: 8
  wire :rd_count_p_next_rd_popping, width: 8
  wire :rd_count_p_next_no_rd_popping, width: 8
  wire :rd_count_p_next, width: 8
  wire :rd_req_next
  wire :ram_ra, width: 8

  instance :clk_mgate, NvClkGatePower
  port :clk => [:clk_mgate, :clk]
  port :reset_ => [:clk_mgate, :reset_]
  port :clk_mgated_enable => [:clk_mgate, :clk_en]
  port [:clk_mgate, :clk_gated] => :clk_mgated

  instance :ram, NvNvdlaCdmaImgSg2packFifoFlopramRwsa128x11
  port :clk => [:ram, :clk]
  port :clk_mgated => [:ram, :clk_mgated]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :wr_data => [:ram, :di]
  port :ram_iwe => [:ram, :iwe]
  port :ram_we => [:ram, :we]
  port :wr_adr => [:ram, :wa]
  port :ram_ra => [:ram, :ra]
  port [:ram, :dout] => :rd_data_p

  sequential clock: :clk, reset: :reset_, reset_active_low: true,
             reset_values: { wr_req_in: 0, wr_busy_in: 0 } do
    wr_busy_in <= wr_busy_in_next
    wr_req_in <= mux((~wr_busy_in_int), (wr_req & (~wr_busy_in)), mux(wr_busy_in_int, wr_req_in, lit(0, width: 1)))
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { wr_busy_int: 0, wr_count: 0 } do
    wr_busy_int <= wr_busy_next
    wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), wr_count, lit(0, width: 8)))
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { wr_adr: 0 } do
    wr_adr <= mux(wr_pushing, wr_adr_next, wr_adr)
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { rd_adr: 0 } do
    rd_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), rd_adr, lit(0, width: 7)))
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { rd_count_p: 0 } do
    rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), rd_count_p, lit(0, width: 8)))
  end

  sequential clock: :clk_mgated, reset: :reset_, reset_active_low: true,
             reset_values: { rd_req_int: 0 } do
    rd_req_int <= rd_req_next
  end

  sequential clock: :clk_mgated do
    rd_data <= mux(rd_popping, rd_data_p, mux((~rd_popping), rd_data, lit(0, width: 11)))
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
    ram_we <= (wr_pushing & ((wr_count > lit(0, width: 8)) | (~rd_popping)))
    ram_iwe <= ((~wr_busy_in) & wr_req)
    rd_adr_next_popping <= (rd_adr + lit(1, width: 7)).resize(7)
    wr_popping <= rd_popping
    rd_pushing <= wr_pushing
    rd_req <= rd_req_int
    rd_popping <= (rd_req_p & (~(rd_req_int & (~rd_ready))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, rd_count_p, (rd_count_p - lit(1, width: 8)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (rd_count_p + lit(1, width: 8)).resize(8), rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_req_p <= ((rd_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_req_next <= (rd_req_p | (rd_req_int & (~rd_ready)))
    _clk_mgated_enable_1 = ((((wr_reserving | wr_pushing) | wr_popping) | (wr_req_in & (~wr_busy_int))) | (wr_busy_int != wr_busy_next))
    clk_mgated_enable <= ((_clk_mgated_enable_1 | ((rd_pushing | rd_popping) | (rd_req_int & rd_ready))) | wr_pushing)
    wr_limit_muxed <= lit(0, width: 8)
    ram_ra <= mux((wr_count.resize(32) == lit(0, width: 32)), lit(128, width: 8), cat(lit(0, width: 1), rd_adr))
  end
end

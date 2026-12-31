# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/csb_master/NV_NVDLA_CSB_MASTER_falcon2csb_fifo.v:2 (fixed configuration)
class NvNvdlaCsbMasterFalcon2csbFifo < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CSB_MASTER_falcon2csb_fifo"
  end

  input :wr_clk
  input :wr_reset_
  output :wr_ready
  input :wr_req
  input :wr_data, width: 50
  input :rd_clk
  input :rd_reset_
  input :rd_ready
  output :rd_req
  output :rd_data, width: 50
  input :pwrbus_ram_pd, width: 32

  wire :dft_qualifier_wr_enable
  wire :wr_clk_dft_mgated
  wire :dft_qualifier_rd_enable
  wire :rd_clk_dft_mgated
  wire :wr_clk_wr_mgated_enable
  wire :wr_clk_wr_mgated
  wire :rd_clk_rd_mgated_enable
  wire :rd_clk_rd_mgated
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
  wire :wr_count, width: 3
  wire :wr_count_next_wr_popping, width: 3
  wire :wr_count_next_no_wr_popping, width: 3
  wire :wr_count_next, width: 3
  wire :wr_count_next_no_wr_popping_is_4
  wire :wr_count_next_is_4
  wire :wr_limit_muxed, width: 3
  wire :wr_limit_reg, width: 3
  wire :wr_pushing
  wire :wr_adr, width: 2
  wire :wr_adr_next, width: 2
  wire :rd_adr, width: 2
  wire :ram_we
  wire :ram_iwe
  wire :rd_data_p, width: 50
  wire :rd_popping
  wire :rd_adr_next_popping, width: 2
  wire :wr_clk_wr_mgated_strict_snd_gated
  wire :wr_pushing_gray_cntr, width: 3
  wire :wr_pushing_gray_cntr_next, width: 3
  wire :wr_pushing_gray_cntr_sync, width: 3
  wire :rd_pushing_gray_cntr, width: 3
  wire :rd_pushing
  wire :rd_clk_rd_mgated_strict_snd_gated
  wire :wr_clk_strict_rcv_gated
  wire :rd_popping_gray_cntr, width: 3
  wire :rd_popping_gray_cntr_next, width: 3
  wire :rd_popping_gray_cntr_sync, width: 3
  wire :wr_popping_gray_cntr, width: 3
  wire :rd_req_p
  wire :rd_req_int
  wire :rd_count_p, width: 3
  wire :rd_count_p_next_rd_popping, width: 3
  wire :rd_count_p_next_no_rd_popping, width: 3
  wire :rd_count_p_next, width: 3
  wire :NV_AFIFO_rd_data, width: 50
  wire :rd_req_next
  wire :wr_clk_wr_mgated_snd_gate_clk_en
  wire :NV_AFIFO_wr_pushing_sync0_SRC_D_NEXT
  wire :NV_AFIFO_wr_pushing_sync0_SRC_D
  wire :NV_AFIFO_wr_pushing_sync0_DST_Q
  wire :NV_AFIFO_wr_pushing_sync0_ATPG_CTL
  wire :NV_AFIFO_wr_pushing_sync0_TEST_MODE
  wire :NV_AFIFO_wr_pushing_sync1_SRC_D_NEXT
  wire :NV_AFIFO_wr_pushing_sync1_SRC_D
  wire :NV_AFIFO_wr_pushing_sync1_DST_Q
  wire :NV_AFIFO_wr_pushing_sync1_ATPG_CTL
  wire :NV_AFIFO_wr_pushing_sync1_TEST_MODE
  wire :NV_AFIFO_wr_pushing_sync2_SRC_D_NEXT
  wire :NV_AFIFO_wr_pushing_sync2_SRC_D
  wire :NV_AFIFO_wr_pushing_sync2_DST_Q
  wire :NV_AFIFO_wr_pushing_sync2_ATPG_CTL
  wire :NV_AFIFO_wr_pushing_sync2_TEST_MODE
  wire :rd_clk_rd_mgated_snd_gate_clk_en
  wire :wr_clk_rcv_gate_clk_en
  wire :NV_AFIFO_rd_popping_sync0_SRC_D_NEXT
  wire :NV_AFIFO_rd_popping_sync0_SRC_D
  wire :NV_AFIFO_rd_popping_sync0_DST_Q
  wire :NV_AFIFO_rd_popping_sync0_ATPG_CTL
  wire :NV_AFIFO_rd_popping_sync0_TEST_MODE
  wire :NV_AFIFO_rd_popping_sync1_SRC_D_NEXT
  wire :NV_AFIFO_rd_popping_sync1_SRC_D
  wire :NV_AFIFO_rd_popping_sync1_DST_Q
  wire :NV_AFIFO_rd_popping_sync1_ATPG_CTL
  wire :NV_AFIFO_rd_popping_sync1_TEST_MODE
  wire :NV_AFIFO_rd_popping_sync2_SRC_D_NEXT
  wire :NV_AFIFO_rd_popping_sync2_SRC_D
  wire :NV_AFIFO_rd_popping_sync2_DST_Q
  wire :NV_AFIFO_rd_popping_sync2_ATPG_CTL
  wire :NV_AFIFO_rd_popping_sync2_TEST_MODE

  instance :fifogenDFTWrQual, OneHotClkAsyncWriteClock
  port [:fifogenDFTWrQual, :enable_w] => :dft_qualifier_wr_enable

  instance :wr_clk_wr_dft_mgate, NvClkGatePower
  port :wr_clk => [:wr_clk_wr_dft_mgate, :clk]
  port :wr_reset_ => [:wr_clk_wr_dft_mgate, :reset_]
  port :dft_qualifier_wr_enable => [:wr_clk_wr_dft_mgate, :clk_en]
  port [:wr_clk_wr_dft_mgate, :clk_gated] => :wr_clk_dft_mgated

  instance :UJ_BLKBOX_UNUSED_FIFOGEN_dft_wr_clkgate_sink, NvBlkboxSink
  port :wr_clk_dft_mgated => [:UJ_BLKBOX_UNUSED_FIFOGEN_dft_wr_clkgate_sink, :A]

  instance :fifogenDFTRdQual, OneHotClkAsyncReadClock
  port [:fifogenDFTRdQual, :enable_r] => :dft_qualifier_rd_enable

  instance :rd_clk_rd_dft_mgate, NvClkGatePower
  port :rd_clk => [:rd_clk_rd_dft_mgate, :clk]
  port :rd_reset_ => [:rd_clk_rd_dft_mgate, :reset_]
  port :dft_qualifier_rd_enable => [:rd_clk_rd_dft_mgate, :clk_en]
  port [:rd_clk_rd_dft_mgate, :clk_gated] => :rd_clk_dft_mgated

  instance :UJ_BLKBOX_UNUSED_FIFOGEN_dft_rd_clkgate_sink, NvBlkboxSink
  port :rd_clk_dft_mgated => [:UJ_BLKBOX_UNUSED_FIFOGEN_dft_rd_clkgate_sink, :A]

  instance :wr_clk_wr_mgate, NvClkGatePower
  port :wr_clk => [:wr_clk_wr_mgate, :clk]
  port :wr_reset_ => [:wr_clk_wr_mgate, :reset_]
  port :wr_clk_wr_mgated_enable => [:wr_clk_wr_mgate, :clk_en]
  port [:wr_clk_wr_mgate, :clk_gated] => :wr_clk_wr_mgated

  instance :rd_clk_rd_mgate, NvClkGatePower
  port :rd_clk => [:rd_clk_rd_mgate, :clk]
  port :rd_reset_ => [:rd_clk_rd_mgate, :reset_]
  port :rd_clk_rd_mgated_enable => [:rd_clk_rd_mgate, :clk_en]
  port [:rd_clk_rd_mgate, :clk_gated] => :rd_clk_rd_mgated

  instance :ram, NvNvdlaCsbMasterFalcon2csbFifoFlopramRwa4x50
  port :wr_clk_dft_mgated => [:ram, :clk]
  port :wr_clk_wr_mgated => [:ram, :clk_mgated]
  port :pwrbus_ram_pd => [:ram, :pwrbus_ram_pd]
  port :wr_data => [:ram, :di]
  port :ram_iwe => [:ram, :iwe]
  port :ram_we => [:ram, :we]
  port :wr_adr => [:ram, :wa]
  port :rd_adr => [:ram, :ra]
  port [:ram, :dout] => :rd_data_p

  instance :wr_clk_wr_mgated_snd_gate, NvClkGatePower
  port :wr_clk => [:wr_clk_wr_mgated_snd_gate, :clk]
  port :wr_reset_ => [:wr_clk_wr_mgated_snd_gate, :reset_]
  port :wr_clk_wr_mgated_snd_gate_clk_en => [:wr_clk_wr_mgated_snd_gate, :clk_en]
  port [:wr_clk_wr_mgated_snd_gate, :clk_gated] => :wr_clk_wr_mgated_strict_snd_gated

  instance :wr_pushing_gray, NvNvdlaCsbMasterFalcon2csbFifoGrayCntrStrict
  port :wr_pushing_gray_cntr => [:wr_pushing_gray, :gray]
  port [:wr_pushing_gray, :gray_next] => :wr_pushing_gray_cntr_next

  instance :NV_AFIFO_wr_pushing_sync0, PStrictsync3dotmCPpp
  port :NV_AFIFO_wr_pushing_sync0_SRC_D_NEXT => [:NV_AFIFO_wr_pushing_sync0, :SRC_D_NEXT]
  port :wr_clk_wr_mgated_strict_snd_gated => [:NV_AFIFO_wr_pushing_sync0, :SRC_CLK]
  port :wr_reset_ => [:NV_AFIFO_wr_pushing_sync0, :SRC_CLRN]
  port :rd_clk_dft_mgated => [:NV_AFIFO_wr_pushing_sync0, :DST_CLK]
  port :rd_reset_ => [:NV_AFIFO_wr_pushing_sync0, :DST_CLRN]
  port [:NV_AFIFO_wr_pushing_sync0, :SRC_D] => :NV_AFIFO_wr_pushing_sync0_SRC_D
  port [:NV_AFIFO_wr_pushing_sync0, :DST_Q] => :NV_AFIFO_wr_pushing_sync0_DST_Q
  port :NV_AFIFO_wr_pushing_sync0_ATPG_CTL => [:NV_AFIFO_wr_pushing_sync0, :ATPG_CTL]
  port :NV_AFIFO_wr_pushing_sync0_TEST_MODE => [:NV_AFIFO_wr_pushing_sync0, :TEST_MODE]

  instance :NV_AFIFO_wr_pushing_sync1, PStrictsync3dotmCPpp
  port :NV_AFIFO_wr_pushing_sync1_SRC_D_NEXT => [:NV_AFIFO_wr_pushing_sync1, :SRC_D_NEXT]
  port :wr_clk_wr_mgated_strict_snd_gated => [:NV_AFIFO_wr_pushing_sync1, :SRC_CLK]
  port :wr_reset_ => [:NV_AFIFO_wr_pushing_sync1, :SRC_CLRN]
  port :rd_clk_dft_mgated => [:NV_AFIFO_wr_pushing_sync1, :DST_CLK]
  port :rd_reset_ => [:NV_AFIFO_wr_pushing_sync1, :DST_CLRN]
  port [:NV_AFIFO_wr_pushing_sync1, :SRC_D] => :NV_AFIFO_wr_pushing_sync1_SRC_D
  port [:NV_AFIFO_wr_pushing_sync1, :DST_Q] => :NV_AFIFO_wr_pushing_sync1_DST_Q
  port :NV_AFIFO_wr_pushing_sync1_ATPG_CTL => [:NV_AFIFO_wr_pushing_sync1, :ATPG_CTL]
  port :NV_AFIFO_wr_pushing_sync1_TEST_MODE => [:NV_AFIFO_wr_pushing_sync1, :TEST_MODE]

  instance :NV_AFIFO_wr_pushing_sync2, PStrictsync3dotmCPpp
  port :NV_AFIFO_wr_pushing_sync2_SRC_D_NEXT => [:NV_AFIFO_wr_pushing_sync2, :SRC_D_NEXT]
  port :wr_clk_wr_mgated_strict_snd_gated => [:NV_AFIFO_wr_pushing_sync2, :SRC_CLK]
  port :wr_reset_ => [:NV_AFIFO_wr_pushing_sync2, :SRC_CLRN]
  port :rd_clk_dft_mgated => [:NV_AFIFO_wr_pushing_sync2, :DST_CLK]
  port :rd_reset_ => [:NV_AFIFO_wr_pushing_sync2, :DST_CLRN]
  port [:NV_AFIFO_wr_pushing_sync2, :SRC_D] => :NV_AFIFO_wr_pushing_sync2_SRC_D
  port [:NV_AFIFO_wr_pushing_sync2, :DST_Q] => :NV_AFIFO_wr_pushing_sync2_DST_Q
  port :NV_AFIFO_wr_pushing_sync2_ATPG_CTL => [:NV_AFIFO_wr_pushing_sync2, :ATPG_CTL]
  port :NV_AFIFO_wr_pushing_sync2_TEST_MODE => [:NV_AFIFO_wr_pushing_sync2, :TEST_MODE]

  instance :rd_pushing_gray, NvNvdlaCsbMasterFalcon2csbFifoGrayCntr
  port :rd_clk_rd_mgated => [:rd_pushing_gray, :clk]
  port :rd_reset_ => [:rd_pushing_gray, :reset_]
  port :rd_pushing => [:rd_pushing_gray, :inc]
  port [:rd_pushing_gray, :gray] => :rd_pushing_gray_cntr

  instance :rd_clk_rd_mgated_snd_gate, NvClkGatePower
  port :rd_clk => [:rd_clk_rd_mgated_snd_gate, :clk]
  port :rd_reset_ => [:rd_clk_rd_mgated_snd_gate, :reset_]
  port :rd_clk_rd_mgated_snd_gate_clk_en => [:rd_clk_rd_mgated_snd_gate, :clk_en]
  port [:rd_clk_rd_mgated_snd_gate, :clk_gated] => :rd_clk_rd_mgated_strict_snd_gated

  instance :wr_clk_rcv_gate, NvClkGatePower
  port :wr_clk => [:wr_clk_rcv_gate, :clk]
  port :wr_reset_ => [:wr_clk_rcv_gate, :reset_]
  port :wr_clk_rcv_gate_clk_en => [:wr_clk_rcv_gate, :clk_en]
  port [:wr_clk_rcv_gate, :clk_gated] => :wr_clk_strict_rcv_gated

  instance :rd_popping_gray, NvNvdlaCsbMasterFalcon2csbFifoGrayCntrStrict
  port :rd_popping_gray_cntr => [:rd_popping_gray, :gray]
  port [:rd_popping_gray, :gray_next] => :rd_popping_gray_cntr_next

  instance :NV_AFIFO_rd_popping_sync0, PStrictsync3dotmCPpp
  port :NV_AFIFO_rd_popping_sync0_SRC_D_NEXT => [:NV_AFIFO_rd_popping_sync0, :SRC_D_NEXT]
  port :rd_clk_rd_mgated_strict_snd_gated => [:NV_AFIFO_rd_popping_sync0, :SRC_CLK]
  port :rd_reset_ => [:NV_AFIFO_rd_popping_sync0, :SRC_CLRN]
  port :wr_clk_strict_rcv_gated => [:NV_AFIFO_rd_popping_sync0, :DST_CLK]
  port :wr_reset_ => [:NV_AFIFO_rd_popping_sync0, :DST_CLRN]
  port [:NV_AFIFO_rd_popping_sync0, :SRC_D] => :NV_AFIFO_rd_popping_sync0_SRC_D
  port [:NV_AFIFO_rd_popping_sync0, :DST_Q] => :NV_AFIFO_rd_popping_sync0_DST_Q
  port :NV_AFIFO_rd_popping_sync0_ATPG_CTL => [:NV_AFIFO_rd_popping_sync0, :ATPG_CTL]
  port :NV_AFIFO_rd_popping_sync0_TEST_MODE => [:NV_AFIFO_rd_popping_sync0, :TEST_MODE]

  instance :NV_AFIFO_rd_popping_sync1, PStrictsync3dotmCPpp
  port :NV_AFIFO_rd_popping_sync1_SRC_D_NEXT => [:NV_AFIFO_rd_popping_sync1, :SRC_D_NEXT]
  port :rd_clk_rd_mgated_strict_snd_gated => [:NV_AFIFO_rd_popping_sync1, :SRC_CLK]
  port :rd_reset_ => [:NV_AFIFO_rd_popping_sync1, :SRC_CLRN]
  port :wr_clk_strict_rcv_gated => [:NV_AFIFO_rd_popping_sync1, :DST_CLK]
  port :wr_reset_ => [:NV_AFIFO_rd_popping_sync1, :DST_CLRN]
  port [:NV_AFIFO_rd_popping_sync1, :SRC_D] => :NV_AFIFO_rd_popping_sync1_SRC_D
  port [:NV_AFIFO_rd_popping_sync1, :DST_Q] => :NV_AFIFO_rd_popping_sync1_DST_Q
  port :NV_AFIFO_rd_popping_sync1_ATPG_CTL => [:NV_AFIFO_rd_popping_sync1, :ATPG_CTL]
  port :NV_AFIFO_rd_popping_sync1_TEST_MODE => [:NV_AFIFO_rd_popping_sync1, :TEST_MODE]

  instance :NV_AFIFO_rd_popping_sync2, PStrictsync3dotmCPpp
  port :NV_AFIFO_rd_popping_sync2_SRC_D_NEXT => [:NV_AFIFO_rd_popping_sync2, :SRC_D_NEXT]
  port :rd_clk_rd_mgated_strict_snd_gated => [:NV_AFIFO_rd_popping_sync2, :SRC_CLK]
  port :rd_reset_ => [:NV_AFIFO_rd_popping_sync2, :SRC_CLRN]
  port :wr_clk_strict_rcv_gated => [:NV_AFIFO_rd_popping_sync2, :DST_CLK]
  port :wr_reset_ => [:NV_AFIFO_rd_popping_sync2, :DST_CLRN]
  port [:NV_AFIFO_rd_popping_sync2, :SRC_D] => :NV_AFIFO_rd_popping_sync2_SRC_D
  port [:NV_AFIFO_rd_popping_sync2, :DST_Q] => :NV_AFIFO_rd_popping_sync2_DST_Q
  port :NV_AFIFO_rd_popping_sync2_ATPG_CTL => [:NV_AFIFO_rd_popping_sync2, :ATPG_CTL]
  port :NV_AFIFO_rd_popping_sync2_TEST_MODE => [:NV_AFIFO_rd_popping_sync2, :TEST_MODE]

  instance :wr_popping_gray, NvNvdlaCsbMasterFalcon2csbFifoGrayCntr
  port :wr_clk_wr_mgated => [:wr_popping_gray, :clk]
  port :wr_reset_ => [:wr_popping_gray, :reset_]
  port :wr_popping => [:wr_popping_gray, :inc]
  port [:wr_popping_gray, :gray] => :wr_popping_gray_cntr

  sequential clock: :wr_clk_dft_mgated, reset: :wr_reset_, reset_active_low: true,
             reset_values: { wr_req_in: 0, wr_busy_in: 0 } do
    wr_busy_in <= wr_busy_in_next
    wr_req_in <= mux((~wr_busy_in_int), (wr_req & (~wr_busy_in)), mux(wr_busy_in_int, wr_req_in, lit(0, width: 1)))
  end

  sequential clock: :wr_clk_wr_mgated, reset: :wr_reset_, reset_active_low: true,
             reset_values: { wr_busy_int: 0, wr_count: 0 } do
    wr_busy_int <= wr_busy_next
    wr_count <= mux((wr_reserving ^ wr_popping), wr_count_next, mux((~(wr_reserving ^ wr_popping)), wr_count, lit(0, width: 3)))
  end

  sequential clock: :wr_clk_wr_mgated, reset: :wr_reset_, reset_active_low: true,
             reset_values: { wr_adr: 0 } do
    wr_adr <= mux(wr_pushing, wr_adr_next, wr_adr)
  end

  sequential clock: :rd_clk_rd_mgated, reset: :rd_reset_, reset_active_low: true,
             reset_values: { rd_adr: 0 } do
    rd_adr <= mux(rd_popping, rd_adr_next_popping, mux((~rd_popping), rd_adr, lit(0, width: 2)))
  end

  sequential clock: :rd_clk_rd_mgated, reset: :rd_reset_, reset_active_low: true,
             reset_values: { rd_count_p: 0 } do
    rd_count_p <= mux((rd_pushing | rd_popping), rd_count_p_next, mux((~(rd_pushing | rd_popping)), rd_count_p, lit(0, width: 3)))
  end

  sequential clock: :rd_clk_rd_mgated, reset: :rd_reset_, reset_active_low: true,
             reset_values: { rd_req_int: 0 } do
    rd_req_int <= rd_req_next
  end

  sequential clock: :rd_clk_rd_mgated do
    self.NV_AFIFO_rd_data <= mux(rd_popping, rd_data_p, mux((~rd_popping), self.NV_AFIFO_rd_data, lit(0, width: 50)))
  end

  behavior do
    wr_ready <= (~wr_busy_in)
    wr_busy_in_next_wr_req_eq_1 <= wr_busy_next
    wr_busy_in_next_wr_req_eq_0 <= ((wr_req_in & wr_busy_next) & (~wr_reserving))
    wr_busy_in_next <= mux(wr_req, wr_busy_in_next_wr_req_eq_1, wr_busy_in_next_wr_req_eq_0)
    wr_reserving <= (wr_req_in & (~wr_busy_int))
    wr_count_next_wr_popping <= mux(wr_reserving, wr_count, (wr_count - lit(1, width: 3)))
    wr_count_next_no_wr_popping <= mux(wr_reserving, (wr_count + lit(1, width: 3)).resize(3), wr_count)
    wr_count_next <= mux(wr_popping, wr_count_next_wr_popping, wr_count_next_no_wr_popping)
    wr_count_next_no_wr_popping_is_4 <= (wr_count_next_no_wr_popping == lit(4, width: 3))
    wr_count_next_is_4 <= mux(wr_popping, lit(0, width: 1), wr_count_next_no_wr_popping_is_4)
    wr_limit_reg <= wr_limit_muxed
    wr_busy_next <= (wr_count_next_is_4 | ((wr_limit_reg != lit(0, width: 3)) & wr_count_next.uge(wr_limit_reg)))
    wr_busy_in_int <= (wr_req_in & wr_busy_int)
    wr_pushing <= wr_reserving
    wr_adr_next <= (wr_adr + lit(1, width: 2)).resize(2)
    ram_we <= wr_pushing
    ram_iwe <= ((~wr_busy_in) & wr_req)
    rd_adr_next_popping <= (rd_adr + lit(1, width: 2)).resize(2)
    rd_pushing <= (wr_pushing_gray_cntr_sync != rd_pushing_gray_cntr)
    wr_popping <= (rd_popping_gray_cntr_sync != wr_popping_gray_cntr)
    rd_req <= rd_req_int
    rd_popping <= (rd_req_p & (~(rd_req_int & (~rd_ready))))
    rd_count_p_next_rd_popping <= mux(rd_pushing, rd_count_p, (rd_count_p - lit(1, width: 3)))
    rd_count_p_next_no_rd_popping <= mux(rd_pushing, (rd_count_p + lit(1, width: 3)).resize(3), rd_count_p)
    rd_count_p_next <= mux(rd_popping, rd_count_p_next_rd_popping, rd_count_p_next_no_rd_popping)
    rd_req_p <= ((rd_count_p.resize(32) != lit(0, width: 32)) | rd_pushing)
    rd_req_next <= (rd_req_p | (rd_req_int & (~rd_ready)))
    rd_data <= self.NV_AFIFO_rd_data
    _wr_clk_wr_mgated_enable_1 = (((((wr_reserving | wr_pushing) | wr_popping) | wr_popping) | (wr_req_in & (~wr_busy_int))) | (wr_busy_int != wr_busy_next))
    wr_clk_wr_mgated_enable <= (dft_qualifier_wr_enable & _wr_clk_wr_mgated_enable_1)
    rd_clk_rd_mgated_enable <= (dft_qualifier_rd_enable & ((rd_pushing | rd_popping) | (rd_req_int & rd_ready)))
    wr_limit_muxed <= lit(0, width: 3)
    wr_clk_wr_mgated_snd_gate_clk_en <= (dft_qualifier_wr_enable & wr_pushing)
    self.NV_AFIFO_wr_pushing_sync0_SRC_D_NEXT <= wr_pushing_gray_cntr_next[0]
    self.NV_AFIFO_wr_pushing_sync0_ATPG_CTL <= lit(0, width: 1)
    self.NV_AFIFO_wr_pushing_sync0_TEST_MODE <= lit(0, width: 1)
    self.NV_AFIFO_wr_pushing_sync1_SRC_D_NEXT <= wr_pushing_gray_cntr_next[1]
    self.NV_AFIFO_wr_pushing_sync1_ATPG_CTL <= lit(0, width: 1)
    self.NV_AFIFO_wr_pushing_sync1_TEST_MODE <= lit(0, width: 1)
    self.NV_AFIFO_wr_pushing_sync2_SRC_D_NEXT <= wr_pushing_gray_cntr_next[2]
    self.NV_AFIFO_wr_pushing_sync2_ATPG_CTL <= lit(0, width: 1)
    self.NV_AFIFO_wr_pushing_sync2_TEST_MODE <= lit(0, width: 1)
    rd_clk_rd_mgated_snd_gate_clk_en <= (dft_qualifier_rd_enable & rd_popping)
    wr_clk_rcv_gate_clk_en <= (dft_qualifier_wr_enable & (wr_count_next_no_wr_popping != lit(0, width: 3)))
    self.NV_AFIFO_rd_popping_sync0_SRC_D_NEXT <= rd_popping_gray_cntr_next[0]
    self.NV_AFIFO_rd_popping_sync0_ATPG_CTL <= lit(0, width: 1)
    self.NV_AFIFO_rd_popping_sync0_TEST_MODE <= lit(0, width: 1)
    self.NV_AFIFO_rd_popping_sync1_SRC_D_NEXT <= rd_popping_gray_cntr_next[1]
    self.NV_AFIFO_rd_popping_sync1_ATPG_CTL <= lit(0, width: 1)
    self.NV_AFIFO_rd_popping_sync1_TEST_MODE <= lit(0, width: 1)
    self.NV_AFIFO_rd_popping_sync2_SRC_D_NEXT <= rd_popping_gray_cntr_next[2]
    self.NV_AFIFO_rd_popping_sync2_ATPG_CTL <= lit(0, width: 1)
    self.NV_AFIFO_rd_popping_sync2_TEST_MODE <= lit(0, width: 1)
    wr_pushing_gray_cntr <= cat(
      self.NV_AFIFO_wr_pushing_sync2_SRC_D, self.NV_AFIFO_wr_pushing_sync1_SRC_D,
      self.NV_AFIFO_wr_pushing_sync0_SRC_D
    )
    wr_pushing_gray_cntr_sync <= cat(
      self.NV_AFIFO_wr_pushing_sync2_DST_Q, self.NV_AFIFO_wr_pushing_sync1_DST_Q,
      self.NV_AFIFO_wr_pushing_sync0_DST_Q
    )
    rd_popping_gray_cntr <= cat(
      self.NV_AFIFO_rd_popping_sync2_SRC_D, self.NV_AFIFO_rd_popping_sync1_SRC_D,
      self.NV_AFIFO_rd_popping_sync0_SRC_D
    )
    rd_popping_gray_cntr_sync <= cat(
      self.NV_AFIFO_rd_popping_sync2_DST_Q, self.NV_AFIFO_rd_popping_sync1_DST_Q,
      self.NV_AFIFO_rd_popping_sync0_DST_Q
    )
  end
end

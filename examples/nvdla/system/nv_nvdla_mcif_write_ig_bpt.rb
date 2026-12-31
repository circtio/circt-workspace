# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_WRITE_IG_bpt.v:4 (fixed configuration)
class NvNvdlaMcifWriteIgBpt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_WRITE_IG_bpt"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :dma2bpt_req_valid
  output :dma2bpt_req_ready
  input :dma2bpt_req_pd, width: 66
  output :bpt2arb_cmd_valid
  input :bpt2arb_cmd_ready
  output :bpt2arb_cmd_pd, width: 45
  output :bpt2arb_dat_valid
  input :bpt2arb_dat_ready
  output :bpt2arb_dat_pd, width: 65
  input :axid, width: 4

  wire :cmd_en
  wire :dat_en
  wire :ipipe_pd, width: 66
  wire :ipipe_pd_p, width: 66
  wire :ipipe_rdy
  wire :ipipe_rdy_p
  wire :ipipe_vld
  wire :ipipe_vld_p
  wire :ipipe_cmd_pd, width: 46
  wire :ipipe_cmd_vld
  wire :ipipe_cmd_rdy
  wire :in_cmd_pd, width: 46
  wire :in_cmd_vld_pd, width: 46
  wire :in_cmd_vld
  wire :in_cmd_rdy
  wire :in_cmd_addr, width: 32
  wire :in_cmd_size, width: 13
  wire :in_cmd_require_ack
  wire :dfifo_wr_mask
  wire :dfifo_wr_data, width: 64
  wire :dfifo_wr_prdy
  wire :dfifo_wr_pvld
  wire :dfifo_rd_data, width: 64
  wire :dfifo_rd_pvld
  wire :dfifo_rd_prdy
  wire :out_addr, width: 32
  wire :out_size, width: 3
  wire :out_size_tmp, width: 3
  wire :req_count, width: 13
  wire :req_num, width: 13
  wire :beat_count, width: 3
  wire :beat_size, width: 3
  wire :is_last_beat
  wire :bpt2arb_cmd_accept
  wire :bpt2arb_dat_accept
  wire :stt_offset, width: 2
  wire :size_offset, width: 2
  wire :end_offset, width: 2
  wire :ftran_size_tmp, width: 2
  wire :ltran_size_tmp, width: 2
  wire :ftran_size, width: 3
  wire :ltran_size, width: 3
  wire :mtran_num, width: 13
  wire :in_size_is_even
  wire :in_size_is_odd
  wire :is_ftran
  wire :is_ltran
  wire :is_mtran
  wire :is_single_tran
  wire :is_swizzle
  wire :large_req_grow
  wire :mon_end_offset_c
  wire :out_cmd_addr, width: 32
  wire :out_cmd_axid, width: 4
  wire :out_cmd_ftran
  wire :out_cmd_inc
  wire :out_cmd_ltran
  wire :out_cmd_odd
  wire :out_cmd_require_ack
  wire :out_cmd_size, width: 3
  wire :out_cmd_swizzle
  wire :out_cmd_user_size, width: 3
  wire :out_cmd_vld
  wire :out_dat_data, width: 64
  wire :out_dat_mask
  wire :out_dat_vld

  instance :pipe_p1, NvNvdlaMcifWriteIgBptPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :dma2bpt_req_pd => [:pipe_p1, :dma2bpt_req_pd]
  port :dma2bpt_req_valid => [:pipe_p1, :dma2bpt_req_valid]
  port :ipipe_rdy_p => [:pipe_p1, :ipipe_rdy_p]
  port [:pipe_p1, :dma2bpt_req_ready] => :dma2bpt_req_ready
  port [:pipe_p1, :ipipe_pd_p] => :ipipe_pd_p
  port [:pipe_p1, :ipipe_vld_p] => :ipipe_vld_p

  instance :pipe_p2, NvNvdlaMcifWriteIgBptPipeP2
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :ipipe_pd_p => [:pipe_p2, :ipipe_pd_p]
  port :ipipe_rdy => [:pipe_p2, :ipipe_rdy]
  port :ipipe_vld_p => [:pipe_p2, :ipipe_vld_p]
  port [:pipe_p2, :ipipe_pd] => :ipipe_pd
  port [:pipe_p2, :ipipe_rdy_p] => :ipipe_rdy_p
  port [:pipe_p2, :ipipe_vld] => :ipipe_vld

  instance :pipe_p3, NvNvdlaMcifWriteIgBptPipeP3
  port :nvdla_core_clk => [:pipe_p3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p3, :nvdla_core_rstn]
  port :in_cmd_rdy => [:pipe_p3, :in_cmd_rdy]
  port :ipipe_cmd_pd => [:pipe_p3, :ipipe_cmd_pd]
  port :ipipe_cmd_vld => [:pipe_p3, :ipipe_cmd_vld]
  port [:pipe_p3, :in_cmd_pd] => :in_cmd_pd
  port [:pipe_p3, :in_cmd_vld] => :in_cmd_vld
  port [:pipe_p3, :ipipe_cmd_rdy] => :ipipe_cmd_rdy

  instance :u_dfifo, NvNvdlaMcifWriteIgBptDfifo
  port :nvdla_core_clk => [:u_dfifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo, :nvdla_core_rstn]
  port [:u_dfifo, :dfifo_wr_prdy] => :dfifo_wr_prdy
  port :dfifo_wr_pvld => [:u_dfifo, :dfifo_wr_pvld]
  port :dfifo_wr_data => [:u_dfifo, :dfifo_wr_pd]
  port :dfifo_rd_prdy => [:u_dfifo, :dfifo_rd_prdy]
  port [:u_dfifo, :dfifo_rd_pvld] => :dfifo_rd_pvld
  port [:u_dfifo, :dfifo_rd_pd] => :dfifo_rd_data

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_en: 1, dat_en: 0 } do
    cmd_en <= mux(bpt2arb_cmd_accept, lit(0, width: 1), mux((bpt2arb_dat_accept & is_last_beat), lit(1, width: 1), cmd_en))
    dat_en <= mux(bpt2arb_cmd_accept, lit(1, width: 1), mux((bpt2arb_dat_accept & is_last_beat), lit(0, width: 1), dat_en))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_count: 0 } do
    _beat_count_1 = mux(is_last_beat, lit(0, width: 3), (beat_count.resize(32) + lit(1, width: 32)).resize(32).resize(3))
    beat_count <= mux(bpt2arb_dat_accept, _beat_count_1, beat_count)
  end

  sequential clock: :nvdla_core_clk do
    _out_addr_2 = (in_cmd_addr + ((ftran_size.resize(32) + lit(1, width: 32)).resize(32) << lit(3, width: 32))).resize(32)
    out_addr <= mux(bpt2arb_cmd_accept, mux(is_ftran, _out_addr_2, (out_addr + lit(8, width: 32)).resize(32)), out_addr)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_count: 0 } do
    _req_count_3 = mux(is_ltran, lit(0, width: 13), (req_count.resize(32) + lit(1, width: 32)).resize(32).resize(13))
    req_count <= mux((bpt2arb_dat_accept & is_last_beat), _req_count_3, req_count)
  end

  behavior do
    ipipe_cmd_vld <= (ipipe_vld & (ipipe_pd[65].resize(32) == lit(0, width: 32)))
    dfifo_wr_pvld <= (ipipe_vld & (ipipe_pd[65].resize(32) == lit(1, width: 32)))
    dfifo_wr_data <= ipipe_pd[63..0]
    dfifo_wr_mask <= ipipe_pd[64]
    ipipe_rdy <= ((ipipe_cmd_vld & ipipe_cmd_rdy) | (dfifo_wr_pvld & dfifo_wr_prdy))
    ipipe_cmd_pd <= ipipe_pd[45..0]
    in_cmd_rdy <= ((is_ltran & is_last_beat) & bpt2arb_dat_accept)
    in_cmd_vld_pd <= (in_cmd_vld.replicate(46) & in_cmd_pd)
    in_cmd_addr <= in_cmd_vld_pd[31..0]
    in_cmd_size <= in_cmd_vld_pd[44..32]
    in_cmd_require_ack <= in_cmd_vld_pd[45]
    ftran_size <= lit(0, width: 3)
    ltran_size <= lit(0, width: 3)
    mtran_num <= (in_cmd_size.resize(32) - lit(1, width: 32)).resize(13)
    dfifo_rd_prdy <= (dat_en & bpt2arb_dat_ready)
    out_dat_vld <= (dat_en & dfifo_rd_pvld)
    out_dat_data <= dfifo_rd_data
    out_dat_mask <= dfifo_rd_pvld
    beat_size <= out_size
    is_last_beat <= (beat_count == beat_size)
    out_size <= lit(0, width: 3)
    req_num <= in_cmd_size
    is_ftran <= (req_count.resize(32) == lit(0, width: 32))
    is_mtran <= ((req_count.resize(32) > lit(0, width: 32)) & (req_count < req_num))
    is_ltran <= (req_count == req_num)
    out_cmd_vld <= (cmd_en & in_cmd_vld)
    out_cmd_addr <= mux(is_ftran, in_cmd_addr, out_addr)
    out_cmd_size <= out_size
    out_cmd_inc <= lit(0, width: 1)
    out_cmd_swizzle <= lit(0, width: 1)
    out_cmd_odd <= lit(0, width: 1)
    out_cmd_ftran <= is_ftran
    out_cmd_ltran <= is_ltran
    out_cmd_axid <= axid
    out_cmd_require_ack <= (in_cmd_require_ack & is_ltran)
    bpt2arb_cmd_valid <= out_cmd_vld
    bpt2arb_dat_valid <= out_dat_vld
    bpt2arb_cmd_accept <= (bpt2arb_cmd_valid & bpt2arb_cmd_ready)
    bpt2arb_dat_accept <= (bpt2arb_dat_valid & bpt2arb_dat_ready)
    bpt2arb_cmd_pd <= cat(
      out_cmd_ftran, out_cmd_ltran, out_cmd_inc, out_cmd_odd, out_cmd_swizzle, out_cmd_size,
      out_cmd_addr, out_cmd_require_ack, out_cmd_axid
    )
    bpt2arb_dat_pd <= cat(out_dat_mask, out_dat_data)
  end
end

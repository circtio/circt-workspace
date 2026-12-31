# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_MCIF_READ_IG_bpt.v:2 (fixed configuration)
class NvNvdlaMcifReadIgBpt < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_MCIF_READ_IG_bpt"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dma2bpt_cdt_lat_fifo_pop
  input :dma2bpt_req_pd, width: 47
  input :dma2bpt_req_valid
  output :dma2bpt_req_ready
  output :bpt2arb_req_pd, width: 43
  output :bpt2arb_req_valid
  input :bpt2arb_req_ready
  input :tieoff_axid, width: 4
  input :tieoff_lat_fifo_depth, width: 9

  wire :count_req, width: 15
  wire :req_num, width: 15
  wire :lat_fifo_stall_enable
  wire :lat_adv
  wire :lat_cnt_ext, width: 11
  wire :lat_cnt_mod, width: 11
  wire :lat_cnt_new, width: 11
  wire :lat_cnt_nxt, width: 11
  wire :lat_cnt_cur, width: 9
  wire :lat_count_cnt, width: 9
  wire :lat_count_dec
  wire :lat_count_inc, width: 3
  wire :lat_fifo_free_slot, width: 9
  wire :mon_lat_fifo_free_slot_c
  wire :out_addr, width: 32
  wire :out_size, width: 3
  wire :out_size_tmp, width: 3
  wire :beat_size, width: 2
  wire :bpt2arb_accept
  wire :bpt2arb_addr, width: 32
  wire :bpt2arb_axid, width: 4
  wire :bpt2arb_ftran
  wire :bpt2arb_ltran
  wire :bpt2arb_odd
  wire :bpt2arb_size, width: 3
  wire :bpt2arb_swizzle
  wire :stt_offset, width: 2
  wire :end_offset, width: 2
  wire :size_offset, width: 2
  wire :ftran_size_tmp, width: 2
  wire :ltran_size_tmp, width: 2
  wire :mon_end_offset_c
  wire :ftran_size, width: 3
  wire :ltran_size, width: 3
  wire :mtran_num, width: 15
  wire :in_addr, width: 32
  wire :in_pd, width: 47
  wire :in_pd_p, width: 47
  wire :in_rdy
  wire :in_rdy_p
  wire :in_size, width: 15
  wire :in_vld
  wire :in_vld_p
  wire :in_vld_pd, width: 47
  wire :is_ftran
  wire :is_ltran
  wire :is_mtran
  wire :is_single_tran
  wire :mon_out_beats_c
  wire :out_inc
  wire :out_odd
  wire :out_swizzle
  wire :req_enable
  wire :req_rdy
  wire :req_vld
  wire :slot_needed, width: 3

  instance :pipe_p1, NvNvdlaMcifReadIgBptPipeP1
  port :nvdla_core_clk => [:pipe_p1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p1, :nvdla_core_rstn]
  port :dma2bpt_req_pd => [:pipe_p1, :dma2bpt_req_pd]
  port :dma2bpt_req_valid => [:pipe_p1, :dma2bpt_req_valid]
  port [:pipe_p1, :dma2bpt_req_ready] => :dma2bpt_req_ready
  port [:pipe_p1, :in_pd_p] => :in_pd_p
  port [:pipe_p1, :in_vld_p] => :in_vld_p
  port :in_rdy_p => [:pipe_p1, :in_rdy_p]

  instance :pipe_p2, NvNvdlaMcifReadIgBptPipeP2
  port :nvdla_core_clk => [:pipe_p2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:pipe_p2, :nvdla_core_rstn]
  port :in_pd_p => [:pipe_p2, :in_pd_p]
  port :in_vld_p => [:pipe_p2, :in_vld_p]
  port [:pipe_p2, :in_rdy_p] => :in_rdy_p
  port [:pipe_p2, :in_pd] => :in_pd
  port [:pipe_p2, :in_vld] => :in_vld
  port :in_rdy => [:pipe_p2, :in_rdy]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lat_count_dec: 0 } do
    lat_count_dec <= dma2bpt_cdt_lat_fifo_pop
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lat_cnt_cur: 0 } do
    lat_cnt_cur <= lat_cnt_nxt[8..0]
  end

  sequential clock: :nvdla_core_clk do
    _out_addr_1 = mux(is_ftran, (in_addr + lit(8, width: 32)).resize(32), (out_addr + lit(8, width: 32)).resize(32))
    out_addr <= mux(bpt2arb_accept, _out_addr_1, out_addr)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_req: 0 } do
    _count_req_2 = mux(is_ltran, lit(0, width: 15), (count_req.resize(32) + lit(1, width: 32)).resize(32).resize(15))
    count_req <= mux(bpt2arb_accept, _count_req_2, count_req)
  end

  behavior do
    in_rdy <= (req_rdy & is_ltran)
    in_vld_pd <= (in_vld.replicate(47) & in_pd)
    in_addr <= in_vld_pd[31..0]
    in_size <= in_vld_pd[46..32]
    ftran_size <= lit(0, width: 3)
    ltran_size <= lit(0, width: 3)
    mtran_num <= (in_size.resize(32) - lit(1, width: 32)).resize(15)
    slot_needed <= lit(1, width: 3)
    lat_fifo_stall_enable <= (tieoff_lat_fifo_depth.resize(32) != lit(0, width: 32))
    lat_count_inc <= mux((bpt2arb_accept & lat_fifo_stall_enable), slot_needed.resize(32), lit(0, width: 32)).resize(3)
    lat_adv <= (lat_count_inc != cat(lit(0, width: 1).replicate(2), lat_count_dec))
    lat_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), lat_cnt_cur)
    lat_cnt_mod <= ((lat_cnt_cur.resize(11) + lat_count_inc.resize(11)).resize(11) - lat_count_dec.resize(11))
    lat_cnt_new <= mux(lat_adv, ((lat_cnt_cur.resize(11) + lat_count_inc.resize(11)).resize(11) - lat_count_dec.resize(11)), cat(lit(0, width: 1), lit(0, width: 1), lat_cnt_cur))
    lat_cnt_nxt <= mux(lat_adv, ((lat_cnt_cur.resize(11) + lat_count_inc.resize(11)).resize(11) - lat_count_dec.resize(11)), cat(lit(0, width: 1), lit(0, width: 1), lat_cnt_cur))
    lat_count_cnt <= lat_cnt_cur
    lat_fifo_free_slot <= (tieoff_lat_fifo_depth.resize(10) - lat_count_cnt.resize(10))[8..0]
    mon_lat_fifo_free_slot_c <= (tieoff_lat_fifo_depth.resize(10) - lat_count_cnt.resize(10))[9]
    req_enable <= ((~lat_fifo_stall_enable) | cat(lit(0, width: 1).replicate(6), slot_needed).ule(lat_fifo_free_slot))
    out_swizzle <= lit(0, width: 1)
    out_odd <= lit(0, width: 1)
    out_size <= lit(0, width: 3)
    req_num <= in_size
    is_ftran <= (count_req.resize(32) == lit(0, width: 32))
    is_mtran <= ((count_req.resize(32) > lit(0, width: 32)) & (count_req < req_num))
    is_ltran <= (count_req == req_num)
    bpt2arb_addr <= mux(is_ftran, in_addr, out_addr)
    bpt2arb_size <= out_size
    bpt2arb_swizzle <= out_swizzle
    bpt2arb_odd <= out_odd
    bpt2arb_ltran <= is_ltran
    bpt2arb_ftran <= is_ftran
    bpt2arb_axid <= tieoff_axid
    req_rdy <= (req_enable & bpt2arb_req_ready)
    req_vld <= (req_enable & in_vld)
    bpt2arb_req_valid <= req_vld
    bpt2arb_accept <= (bpt2arb_req_valid & req_rdy)
    bpt2arb_req_pd <= cat(
      bpt2arb_ftran, bpt2arb_ltran, bpt2arb_odd, bpt2arb_swizzle, bpt2arb_size, bpt2arb_addr,
      bpt2arb_axid
    )
  end
end

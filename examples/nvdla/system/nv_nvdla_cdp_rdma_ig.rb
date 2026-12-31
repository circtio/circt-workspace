# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_RDMA_ig.v:2 (fixed configuration)
class NvNvdlaCdpRdmaIg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_RDMA_ig"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cdp2mcif_rd_req_ready
  input :cq_wr_prdy
  input :eg2ig_done
  input :reg2dp_channel, width: 13
  input :reg2dp_dma_en
  input :reg2dp_height, width: 13
  input :reg2dp_input_data, width: 2
  input :reg2dp_op_en
  input :reg2dp_src_base_addr_high, width: 32
  input :reg2dp_src_base_addr_low, width: 32
  input :reg2dp_src_line_stride, width: 32
  input :reg2dp_src_ram_type
  input :reg2dp_src_surface_stride, width: 32
  input :reg2dp_width, width: 13
  output :cdp2mcif_rd_req_pd, width: 47
  output :cdp2mcif_rd_req_valid
  output :cq_wr_pd, width: 7
  output :cq_wr_pvld
  output :dp2reg_d0_perf_read_stall, width: 32
  output :dp2reg_d1_perf_read_stall, width: 32

  wire :after_op_done
  wire :base_addr_c, width: 64
  wire :base_addr_w, width: 64
  wire :cdp_rd_stall_count, width: 32
  wire :channel_count, width: 10
  wire :dma_req_addr, width: 64
  wire :height_count, width: 13
  wire :layer_flag
  wire :mon_base_addr_c_c
  wire :mon_base_addr_w_c
  wire :mon_dma_req_addr_c
  wire :mon_gap_between_layers, width: 32
  wire :mon_layer_end_flg
  wire :mon_op_en_dly
  wire :mon_size_of_32x1_in_first_block_in_width_c
  wire :number_of_total_trans_in_width, width: 11
  wire :req_size, width: 3
  wire :size_of_32x1_in_first_block_in_width, width: 3
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :tran_vld
  wire :width_count, width: 11
  wire :cdp_rd_stall_count_dec
  wire :cmd_accept
  wire :cnt_cen
  wire :cnt_clr
  wire :cnt_inc
  wire :dma_rd_req_pd, width: 47
  wire :dma_rd_req_ram_type
  wire :dma_rd_req_rdy
  wire :dma_rd_req_vld
  wire :dma_req_size, width: 15
  wire :ig2eg_align
  wire :ig2eg_last_c
  wire :ig2eg_last_h
  wire :ig2eg_last_w
  wire :ig2eg_width, width: 15
  wire :is_chn_end
  wire :is_cube_end
  wire :is_first_w
  wire :is_last_c
  wire :is_last_h
  wire :is_last_w
  wire :is_slice_end
  wire :mon_number_of_32x1_block_in_channel_c
  wire :mon_op_en_neg
  wire :mon_op_en_pos
  wire :op_done
  wire :op_load
  wire :rd_req_rdyi
  wire :reg2dp_base_addr, width: 64
  wire :reg2dp_line_stride, width: 32
  wire :reg2dp_src_base_addr, width: 64
  wire :reg2dp_surf_stride, width: 32
  wire :reg2dp_width_use, width: 14
  wire :size_of_32x1_in_last_block_in_width, width: 3
  wire :width_size, width: 3
  wire :width_size_use, width: 4
  wire :mon_number_of_total_trans_in_width
  wire :cq_wr_pd_2_0, width: 3
  wire :dma_rd_req_pd_31_0, width: 32

  instance :NV_NVDLA_CDP_RDMA_rdreq, NvNvdlaDmaifRdreq
  port :nvdla_core_clk => [:NV_NVDLA_CDP_RDMA_rdreq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_CDP_RDMA_rdreq, :nvdla_core_rstn]
  port :reg2dp_src_ram_type => [:NV_NVDLA_CDP_RDMA_rdreq, :reg2dp_src_ram_type]
  port [:NV_NVDLA_CDP_RDMA_rdreq, :mcif_rd_req_pd] => :cdp2mcif_rd_req_pd
  port [:NV_NVDLA_CDP_RDMA_rdreq, :mcif_rd_req_valid] => :cdp2mcif_rd_req_valid
  port :cdp2mcif_rd_req_ready => [:NV_NVDLA_CDP_RDMA_rdreq, :mcif_rd_req_ready]
  port :dma_rd_req_pd => [:NV_NVDLA_CDP_RDMA_rdreq, :dmaif_rd_req_pd]
  port :dma_rd_req_vld => [:NV_NVDLA_CDP_RDMA_rdreq, :dmaif_rd_req_vld]
  port [:NV_NVDLA_CDP_RDMA_rdreq, :dmaif_rd_req_rdy] => :dma_rd_req_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { tran_vld: 0 } do
    tran_vld <= mux(op_done, lit(0, width: 1), mux(after_op_done, lit(0, width: 1), mux(op_load, lit(1, width: 1), tran_vld)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { after_op_done: 0 } do
    after_op_done <= mux(op_done, lit(1, width: 1), mux(eg2ig_done, lit(0, width: 1), after_op_done))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { channel_count: 0 } do
    channel_count <= mux(cmd_accept, mux(is_last_c, lit(0, width: 10), (channel_count + lit(1, width: 10)).resize(10)), channel_count)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_count: 0 } do
    _width_count_1 = mux(is_slice_end, lit(0, width: 11), mux(is_chn_end, (width_count + lit(1, width: 11)).resize(11), width_count))
    width_count <= mux(cmd_accept, _width_count_1, width_count)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { height_count: 0 } do
    _height_count_2 = mux(is_cube_end, lit(0, width: 13), mux(is_slice_end, (height_count + lit(1, width: 13)).resize(13), height_count))
    height_count <= mux(cmd_accept, _height_count_2, height_count)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_w: 0, mon_base_addr_w_c: 0 } do
    _base_addr_w_3 = mux((is_last_c & is_last_w), (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[63..0], base_addr_w)
    base_addr_w <= mux(op_load, reg2dp_base_addr, mux(cmd_accept, _base_addr_w_3, base_addr_w))
    _mon_base_addr_w_c_4 = mux((is_last_c & is_last_w), (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[64], mon_base_addr_w_c)
    mon_base_addr_w_c <= mux(op_load, mon_base_addr_w_c, mux(cmd_accept, _mon_base_addr_w_c_4, mon_base_addr_w_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_c: 0, mon_base_addr_c_c: 0 } do
    _base_addr_c_5 = mux(is_last_w, (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[63..0], (base_addr_c.resize(65) + cat(width_size_use, lit(0, width: 3)).resize(65)).resize(65)[63..0])
    base_addr_c <= mux(op_load, reg2dp_base_addr, mux(cmd_accept, mux(is_last_c, _base_addr_c_5, base_addr_c), base_addr_c))
    _mon_base_addr_c_c_6 = mux(is_last_w, (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[64], (base_addr_c.resize(65) + cat(width_size_use, lit(0, width: 3)).resize(65)).resize(65)[64])
    mon_base_addr_c_c <= mux(op_load, mon_base_addr_c_c, mux(cmd_accept, mux(is_last_c, _mon_base_addr_c_c_6, mon_base_addr_c_c), mon_base_addr_c_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dma_req_addr: 0, mon_dma_req_addr_c: 0 } do
    _dma_req_addr_7 = mux(is_last_w, (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[63..0], (base_addr_c.resize(65) + cat(width_size_use, lit(0, width: 3)).resize(65)).resize(65)[63..0])
    _dma_req_addr_8 = mux(is_last_c, _dma_req_addr_7, (dma_req_addr.resize(65) + reg2dp_surf_stride.resize(65)).resize(65)[63..0])
    dma_req_addr <= mux(op_load, reg2dp_base_addr, mux(cmd_accept, _dma_req_addr_8, dma_req_addr))
    _mon_dma_req_addr_c_9 = mux(is_last_w, (base_addr_w.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[64], (base_addr_c.resize(65) + cat(width_size_use, lit(0, width: 3)).resize(65)).resize(65)[64])
    _mon_dma_req_addr_c_10 = mux(is_last_c, _mon_dma_req_addr_c_9, (dma_req_addr.resize(65) + reg2dp_surf_stride.resize(65)).resize(65)[64])
    mon_dma_req_addr_c <= mux(op_load, mon_dma_req_addr_c, mux(cmd_accept, _mon_dma_req_addr_c_10, mon_dma_req_addr_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stl_cnt_cur: 0 } do
    stl_cnt_cur <= mux(cnt_cen, stl_cnt_nxt[31..0], stl_cnt_cur)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { layer_flag: 0 } do
    layer_flag <= case_expr(cnt_clr, {
      1 => (~layer_flag),
      0 => layer_flag
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_perf_read_stall: 0 } do
    dp2reg_d0_perf_read_stall <= case_expr((cnt_clr & (~layer_flag)), {
      1 => cdp_rd_stall_count,
      0 => dp2reg_d0_perf_read_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_perf_read_stall: 0 } do
    dp2reg_d1_perf_read_stall <= case_expr((cnt_clr & layer_flag), {
      1 => cdp_rd_stall_count,
      0 => dp2reg_d1_perf_read_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_op_en_dly: 0 } do
    mon_op_en_dly <= reg2dp_op_en
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_layer_end_flg: 0 } do
    mon_layer_end_flg <= mux(mon_op_en_neg, lit(1, width: 1), mux(mon_op_en_pos, lit(0, width: 1), mon_layer_end_flg))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mon_gap_between_layers: 0 } do
    mon_gap_between_layers <= mux(mon_layer_end_flg, (mon_gap_between_layers + lit(1, width: 32)).resize(32), lit(0, width: 32))
  end

  behavior do
    op_load <= (reg2dp_op_en & (~tran_vld))
    op_done <= (cmd_accept & is_cube_end)
    reg2dp_src_base_addr <= cat(reg2dp_src_base_addr_high, reg2dp_src_base_addr_low)
    reg2dp_width_use <= (reg2dp_width.resize(14) + lit(1, width: 14)).resize(14)
    _number_of_total_trans_in_width_11 = (reg2dp_width_use[13..3].resize(12) + cat(lit(0, width: 10), reduce_or(reg2dp_width_use[2..0])).resize(12)).resize(12)
    number_of_total_trans_in_width <= _number_of_total_trans_in_width_11[10..0]
    mon_number_of_total_trans_in_width <= _number_of_total_trans_in_width_11[11]
    is_first_w <= (width_count.resize(32) == lit(0, width: 32))
    is_chn_end <= is_last_c
    is_slice_end <= (is_last_w & is_last_c)
    is_cube_end <= ((is_last_w & is_last_h) & is_last_c)
    is_last_c <= (channel_count == reg2dp_channel[12..3])
    is_last_w <= (width_count.resize(32) == (number_of_total_trans_in_width.resize(32) - lit(1, width: 32)))
    is_last_h <= (height_count == reg2dp_height)
    reg2dp_base_addr <= reg2dp_src_base_addr
    reg2dp_line_stride <= reg2dp_src_line_stride
    reg2dp_surf_stride <= reg2dp_src_surface_stride
    width_size_use <= (width_size.resize(32) + lit(1, width: 32)).resize(32).resize(4)
    mon_size_of_32x1_in_first_block_in_width_c <= lit(0, width: 1)
    size_of_32x1_in_first_block_in_width <= mux((number_of_total_trans_in_width.resize(32) == lit(1, width: 32)), reg2dp_width[2..0], lit(7, width: 3))
    size_of_32x1_in_last_block_in_width <= reg2dp_width[2..0]
    req_size <= mux(is_first_w, size_of_32x1_in_first_block_in_width, mux(is_last_w, size_of_32x1_in_last_block_in_width, lit(7, width: 3)))
    width_size <= req_size
    dma_req_size <= cat(lit(0, width: 1).replicate(12), req_size)
    ig2eg_width <= dma_req_size
    ig2eg_align <= lit(0, width: 1)
    ig2eg_last_w <= is_last_w
    ig2eg_last_h <= is_last_h
    ig2eg_last_c <= is_last_c
    cq_wr_pvld <= (tran_vld & dma_rd_req_rdy)
    dma_rd_req_vld <= (tran_vld & cq_wr_prdy)
    dma_rd_req_ram_type <= reg2dp_src_ram_type
    cmd_accept <= (dma_rd_req_vld & dma_rd_req_rdy)
    cnt_inc <= lit(1, width: 1)
    cnt_clr <= (is_cube_end & cmd_accept)
    cnt_cen <= ((reg2dp_dma_en == lit(1, width: 1)) & (dma_rd_req_vld & (~dma_rd_req_rdy)))
    cdp_rd_stall_count_dec <= lit(0, width: 1)
    stl_adv <= (cnt_inc ^ cdp_rd_stall_count_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_12 = mux(((~cnt_inc) & cdp_rd_stall_count_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((cnt_inc & (~cdp_rd_stall_count_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_12)
    _stl_cnt_new_13 = mux((cnt_inc & (~cdp_rd_stall_count_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_12)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_13, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(cnt_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_13, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    cdp_rd_stall_count <= stl_cnt_cur
    mon_op_en_pos <= (reg2dp_op_en & (~mon_op_en_dly))
    mon_op_en_neg <= ((~reg2dp_op_en) & mon_op_en_dly)
    cq_wr_pd_2_0 <= ig2eg_width[2..0]
    cq_wr_pd <= cat(ig2eg_last_c, ig2eg_last_h, ig2eg_last_w, ig2eg_align, cq_wr_pd_2_0)
    dma_rd_req_pd_31_0 <= dma_req_addr[31..0]
    dma_rd_req_pd <= cat(dma_req_size, dma_rd_req_pd_31_0)
  end
end

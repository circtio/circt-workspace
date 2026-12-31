# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_RDMA_ig.v:2 (fixed configuration)
class NvNvdlaSdpRdmaIg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_RDMA_ig"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :op_load
  output :ig2cq_pd, width: 16
  output :ig2cq_pvld
  input :ig2cq_prdy
  output :dma_rd_req_pd, width: 47
  output :dma_rd_req_vld
  input :dma_rd_req_rdy
  input :reg2dp_op_en
  input :reg2dp_winograd
  input :reg2dp_channel, width: 13
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_rdma_data_mode
  input :reg2dp_rdma_data_size
  input :reg2dp_rdma_data_use, width: 2
  input :reg2dp_base_addr_high, width: 32
  input :reg2dp_base_addr_low, width: 29
  input :reg2dp_line_stride, width: 29
  input :reg2dp_surface_stride, width: 29
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_perf_dma_en
  output :dp2reg_rdma_stall, width: 32

  wire :base_addr_line, width: 29
  wire :base_addr_surf, width: 29
  wire :base_addr_width, width: 29
  wire :mon_base_addr_line_c
  wire :mon_base_addr_surf_c
  wire :mon_base_addr_width_c
  wire :ig2eg_cube_end
  wire :ig2eg_size, width: 15
  wire :cmd_process
  wire :cmd_accept
  wire :op_done
  wire :count_c, width: 11
  wire :count_w, width: 15
  wire :count_h, width: 13
  wire :size_of_surf, width: 11
  wire :size_of_straight, width: 15
  wire :size_of_width, width: 15
  wire :size_of_height, width: 13
  wire :cfg_base_addr, width: 29
  wire :cfg_data_mode_per_kernel
  wire :cfg_data_size_1byte
  wire :cfg_data_use_both
  wire :cfg_mode_1x1_pack
  wire :cfg_proc_int16
  wire :cfg_proc_int8
  wire :cfg_line_stride, width: 29
  wire :cfg_surf_stride, width: 29
  wire :is_cube_end
  wire :is_last_c
  wire :is_last_h
  wire :is_last_w
  wire :is_line_end
  wire :is_surf_end
  wire :dma_req_size, width: 15
  wire :dma_req_addr, width: 32
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :rdma_stall_cnt_cen
  wire :rdma_stall_cnt_clr
  wire :rdma_stall_cnt_inc
  wire :dp2reg_rdma_stall_dec

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_process: 0 } do
    cmd_process <= mux(op_load, lit(1, width: 1), mux(op_done, lit(0, width: 1), cmd_process))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_c: 0 } do
    _count_c_1 = mux(is_cube_end, lit(0, width: 11), mux(is_surf_end, (count_c.resize(32) + lit(1, width: 32)).resize(32).resize(11), count_c))
    count_c <= mux(cmd_accept, _count_c_1, count_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_h: 0 } do
    _count_h_2 = mux(is_surf_end, lit(0, width: 13), mux(is_line_end, (count_h.resize(32) + lit(1, width: 32)).resize(32).resize(13), count_h))
    count_h <= mux(cmd_accept, _count_h_2, count_h)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_line: 0, mon_base_addr_line_c: 0 } do
    _base_addr_line_3 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_surf_stride.resize(30)).resize(30)[28..0], (base_addr_line.resize(30) + cfg_line_stride.resize(30)).resize(30)[28..0])
    base_addr_line <= mux(op_load, cfg_base_addr, mux(cmd_accept, _base_addr_line_3, base_addr_line))
    _mon_base_addr_line_c_4 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_surf_stride.resize(30)).resize(30)[29], (base_addr_line.resize(30) + cfg_line_stride.resize(30)).resize(30)[29])
    mon_base_addr_line_c <= mux(op_load, mon_base_addr_line_c, mux(cmd_accept, _mon_base_addr_line_c_4, mon_base_addr_line_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_surf: 0, mon_base_addr_surf_c: 0 } do
    _base_addr_surf_5 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_surf_stride.resize(30)).resize(30)[28..0], base_addr_surf)
    base_addr_surf <= mux(op_load, cfg_base_addr, mux(cmd_accept, _base_addr_surf_5, base_addr_surf))
    _mon_base_addr_surf_c_6 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_surf_stride.resize(30)).resize(30)[29], mon_base_addr_surf_c)
    mon_base_addr_surf_c <= mux(op_load, mon_base_addr_surf_c, mux(cmd_accept, _mon_base_addr_surf_c_6, mon_base_addr_surf_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stl_cnt_cur: 0 } do
    stl_cnt_cur <= mux(rdma_stall_cnt_cen, stl_cnt_nxt[31..0], stl_cnt_cur)
  end

  behavior do
    op_done <= (cmd_accept & is_cube_end)
    cfg_base_addr <= reg2dp_base_addr_low
    cfg_surf_stride <= reg2dp_surface_stride
    cfg_line_stride <= reg2dp_line_stride
    cfg_data_size_1byte <= (reg2dp_rdma_data_size == lit(0, width: 1))
    cfg_data_use_both <= (reg2dp_rdma_data_use == lit(2, width: 2))
    cfg_data_mode_per_kernel <= (reg2dp_rdma_data_mode == lit(0, width: 1))
    cfg_proc_int8 <= (reg2dp_proc_precision.resize(32) == lit(0, width: 32))
    cfg_proc_int16 <= (reg2dp_proc_precision.resize(32) == lit(1, width: 32))
    cfg_mode_1x1_pack <= ((reg2dp_width.resize(32) == lit(0, width: 32)) & (reg2dp_height.resize(32) == lit(0, width: 32)))
    is_line_end <= lit(1, width: 1)
    is_surf_end <= ((cfg_mode_1x1_pack | cfg_data_mode_per_kernel) | (is_line_end & is_last_h))
    is_cube_end <= ((cfg_mode_1x1_pack | cfg_data_mode_per_kernel) | (is_surf_end & is_last_c))
    size_of_surf <= mux(cfg_proc_int8, cat(lit(0, width: 1), reg2dp_channel[12..3]), reg2dp_channel[12..2])
    is_last_c <= (count_c == size_of_surf)
    size_of_height <= reg2dp_height
    is_last_h <= (count_h == size_of_height)
    dma_req_addr <= cat(base_addr_line, lit(0, width: 1).replicate(3))
    _size_of_width_7 = mux(cfg_data_size_1byte, ((reg2dp_width.resize(32) << lit(1, width: 32)) + lit(1, width: 32)).resize(32).resize(15), ((reg2dp_width.resize(32) << lit(2, width: 32)) + lit(3, width: 32)).resize(32).resize(15))
    _size_of_width_8 = mux(cfg_data_size_1byte, cat(lit(0, width: 2), reg2dp_width), ((reg2dp_width.resize(32) << lit(1, width: 32)) + lit(1, width: 32)).resize(32).resize(15))
    _size_of_width_9 = mux(cfg_data_use_both, ((reg2dp_width.resize(32) << lit(1, width: 32)) + lit(1, width: 32)).resize(32).resize(15), cat(lit(0, width: 2), reg2dp_width))
    size_of_width <= mux(cfg_proc_int8, mux(cfg_data_use_both, _size_of_width_7, _size_of_width_8), _size_of_width_9)
    _size_of_straight_10 = mux(cfg_data_size_1byte, ((size_of_surf.resize(32) << lit(1, width: 32)) + lit(1, width: 32)).resize(32).resize(15), ((size_of_surf.resize(32) << lit(2, width: 32)) + lit(3, width: 32)).resize(32).resize(15))
    _size_of_straight_11 = mux(cfg_data_size_1byte, ((size_of_surf.resize(32) << lit(0, width: 32)) + lit(0, width: 32)).resize(32).resize(15), ((size_of_surf.resize(32) << lit(1, width: 32)) + lit(1, width: 32)).resize(32).resize(15))
    _size_of_straight_12 = mux(cfg_data_size_1byte, ((size_of_surf.resize(32) << lit(1, width: 32)) + lit(0, width: 32)).resize(32).resize(15), ((size_of_surf.resize(32) << lit(1, width: 32)) + lit(1, width: 32)).resize(32).resize(15))
    _size_of_straight_13 = mux(cfg_data_size_1byte, ((size_of_surf.resize(32) << lit(1, width: 32)) + lit(0, width: 32)).resize(32).resize(15), ((size_of_surf.resize(32) << lit(0, width: 32)) + lit(0, width: 32)).resize(32).resize(15))
    size_of_straight <= mux(cfg_proc_int8, mux(cfg_data_use_both, _size_of_straight_10, _size_of_straight_11), mux(cfg_data_use_both, _size_of_straight_12, _size_of_straight_13))
    dma_req_size <= mux((cfg_data_mode_per_kernel | cfg_mode_1x1_pack), size_of_straight, size_of_width)
    ig2eg_size <= dma_req_size
    ig2eg_cube_end <= is_cube_end
    ig2cq_pvld <= (cmd_process & dma_rd_req_rdy)
    dma_rd_req_vld <= (cmd_process & ig2cq_prdy)
    cmd_accept <= (dma_rd_req_vld & dma_rd_req_rdy)
    rdma_stall_cnt_inc <= (dma_rd_req_vld & (~dma_rd_req_rdy))
    rdma_stall_cnt_clr <= op_load
    rdma_stall_cnt_cen <= (reg2dp_op_en & reg2dp_perf_dma_en)
    dp2reg_rdma_stall_dec <= lit(0, width: 1)
    stl_adv <= (rdma_stall_cnt_inc ^ dp2reg_rdma_stall_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_14 = mux(((~rdma_stall_cnt_inc) & dp2reg_rdma_stall_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((rdma_stall_cnt_inc & (~dp2reg_rdma_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_14)
    _stl_cnt_new_15 = mux((rdma_stall_cnt_inc & (~dp2reg_rdma_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_14)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_15, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(rdma_stall_cnt_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_15, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    dp2reg_rdma_stall <= stl_cnt_cur
    ig2cq_pd <= cat(ig2eg_cube_end, ig2eg_size)
    dma_rd_req_pd <= cat(dma_req_size, dma_req_addr)
  end
end

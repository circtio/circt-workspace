# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_MRDMA_ig.v:2 (fixed configuration)
class NvNvdlaSdpMrdmaIg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_MRDMA_ig"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :op_load
  output :ig2cq_pd, width: 14
  output :ig2cq_pvld
  input :ig2cq_prdy
  output :dma_rd_req_ram_type
  output :dma_rd_req_pd, width: 47
  output :dma_rd_req_vld
  input :dma_rd_req_rdy
  input :reg2dp_batch_number, width: 5
  input :reg2dp_channel, width: 13
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_in_precision, width: 2
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_src_base_addr_high, width: 32
  input :reg2dp_src_base_addr_low, width: 29
  input :reg2dp_src_line_stride, width: 29
  input :reg2dp_src_ram_type
  input :reg2dp_src_surface_stride, width: 29
  input :reg2dp_perf_dma_en
  output :dp2reg_mrdma_stall, width: 32

  wire :cmd_process
  wire :cmd_accept
  wire :cmd_done
  wire :ig2eg_size, width: 15
  wire :ig2eg_cube_end
  wire :cfg_di_int16
  wire :cfg_di_int8
  wire :cfg_do_int8
  wire :cfg_mode_1x1_pack
  wire :cfg_mode_multi_batch
  wire :cfg_line_stride, width: 29
  wire :cfg_surf_stride, width: 29
  wire :cfg_base_addr, width: 29
  wire :base_addr_elem, width: 29
  wire :base_addr_line, width: 29
  wire :base_addr_surf, width: 29
  wire :base_addr_width, width: 29
  wire :mon_base_addr_surf_c
  wire :mon_base_addr_width_c
  wire :mon_base_addr_elem_c
  wire :mon_base_addr_line_c
  wire :count_b, width: 5
  wire :count_c, width: 11
  wire :count_h, width: 13
  wire :count_e
  wire :count_w, width: 10
  wire :is_batch_end
  wire :is_cube_end
  wire :is_elem_end
  wire :is_last_b
  wire :is_last_c
  wire :is_last_e
  wire :is_last_h
  wire :is_last_w
  wire :is_line_end
  wire :is_surf_end
  wire :mode_1x1_req_size, width: 11
  wire :dma_req_size, width: 15
  wire :req_addr, width: 29
  wire :dma_req_addr, width: 32
  wire :size_of_batch, width: 5
  wire :size_of_elem
  wire :size_of_width, width: 10
  wire :size_of_surf, width: 11
  wire :mrdma_rd_stall_cnt_cen
  wire :mrdma_rd_stall_cnt_clr
  wire :mrdma_rd_stall_cnt_inc
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :dp2reg_mrdma_stall_dec
  wire :ig2cq_pd_12_0, width: 13

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_process: 0 } do
    cmd_process <= mux(op_load, lit(1, width: 1), mux(cmd_done, lit(0, width: 1), cmd_process))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_c: 0 } do
    _count_c_1 = mux(is_cube_end, lit(0, width: 11), mux(is_surf_end, (count_c + lit(1, width: 11)).resize(11), count_c))
    count_c <= mux(cmd_accept, _count_c_1, count_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_h: 0 } do
    _count_h_2 = mux(is_surf_end, lit(0, width: 13), mux(is_line_end, (count_h + lit(1, width: 13)).resize(13), count_h))
    count_h <= mux(cmd_accept, _count_h_2, count_h)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_line: 0, mon_base_addr_line_c: 0 } do
    _base_addr_line_3 = mux(is_line_end, (base_addr_line.resize(30) + cfg_line_stride.resize(30)).resize(30)[28..0], base_addr_line)
    _base_addr_line_4 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_surf_stride.resize(30)).resize(30)[28..0], _base_addr_line_3)
    base_addr_line <= mux(op_load, cfg_base_addr, mux(cmd_accept, _base_addr_line_4, base_addr_line))
    _mon_base_addr_line_c_5 = mux(is_line_end, (base_addr_line.resize(30) + cfg_line_stride.resize(30)).resize(30)[29], mon_base_addr_line_c)
    _mon_base_addr_line_c_6 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_surf_stride.resize(30)).resize(30)[29], _mon_base_addr_line_c_5)
    mon_base_addr_line_c <= mux(op_load, mon_base_addr_line_c, mux(cmd_accept, _mon_base_addr_line_c_6, mon_base_addr_line_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_surf: 0, mon_base_addr_surf_c: 0 } do
    _base_addr_surf_7 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_surf_stride.resize(30)).resize(30)[28..0], base_addr_surf)
    base_addr_surf <= mux(op_load, cfg_base_addr, mux(cmd_accept, _base_addr_surf_7, base_addr_surf))
    _mon_base_addr_surf_c_8 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_surf_stride.resize(30)).resize(30)[29], mon_base_addr_surf_c)
    mon_base_addr_surf_c <= mux(op_load, mon_base_addr_surf_c, mux(cmd_accept, _mon_base_addr_surf_c_8, mon_base_addr_surf_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mrdma_rd_stall_cnt_cen: 0 } do
    mrdma_rd_stall_cnt_cen <= mux((op_load == lit(1, width: 1)), reg2dp_perf_dma_en, mrdma_rd_stall_cnt_cen)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stl_cnt_cur: 0 } do
    stl_cnt_cur <= mux(mrdma_rd_stall_cnt_cen, stl_cnt_nxt[31..0], stl_cnt_cur)
  end

  behavior do
    cmd_done <= (cmd_accept & is_cube_end)
    cfg_base_addr <= reg2dp_src_base_addr_low
    cfg_line_stride <= reg2dp_src_line_stride
    cfg_surf_stride <= reg2dp_src_surface_stride
    cfg_di_int8 <= (reg2dp_in_precision.resize(32) == lit(0, width: 32))
    cfg_di_int16 <= (reg2dp_in_precision.resize(32) == lit(1, width: 32))
    cfg_do_int8 <= (reg2dp_proc_precision.resize(32) == lit(0, width: 32))
    cfg_mode_1x1_pack <= ((reg2dp_width.resize(32) == lit(0, width: 32)) & (reg2dp_height.resize(32) == lit(0, width: 32)))
    cfg_mode_multi_batch <= (reg2dp_batch_number.resize(32) != lit(0, width: 32))
    size_of_surf <= mux(cfg_di_int8, cat(lit(0, width: 1), reg2dp_channel[12..3]), reg2dp_channel[12..2])
    is_batch_end <= is_last_b
    is_elem_end <= is_batch_end
    is_line_end <= is_elem_end
    is_surf_end <= (is_line_end & (cfg_mode_1x1_pack | is_last_h))
    is_cube_end <= (is_surf_end & (cfg_mode_1x1_pack | is_last_c))
    is_last_b <= lit(1, width: 1)
    is_last_c <= (count_c == size_of_surf)
    is_last_h <= (count_h == reg2dp_height)
    req_addr <= base_addr_line
    dma_req_addr <= cat(req_addr, lit(0, width: 1).replicate(3))
    mode_1x1_req_size <= size_of_surf
    dma_req_size <= mux(cfg_mode_1x1_pack, cat(lit(0, width: 1).replicate(4), mode_1x1_req_size), cat(lit(0, width: 1).replicate(2), reg2dp_width))
    ig2eg_size <= dma_req_size
    ig2eg_cube_end <= is_cube_end
    ig2cq_pvld <= (cmd_process & dma_rd_req_rdy)
    dma_rd_req_vld <= (cmd_process & ig2cq_prdy)
    dma_rd_req_ram_type <= reg2dp_src_ram_type
    cmd_accept <= (dma_rd_req_vld & dma_rd_req_rdy)
    mrdma_rd_stall_cnt_inc <= (dma_rd_req_vld & (~dma_rd_req_rdy))
    mrdma_rd_stall_cnt_clr <= op_load
    dp2reg_mrdma_stall_dec <= lit(0, width: 1)
    stl_adv <= (mrdma_rd_stall_cnt_inc ^ dp2reg_mrdma_stall_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_9 = mux(((~mrdma_rd_stall_cnt_inc) & dp2reg_mrdma_stall_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((mrdma_rd_stall_cnt_inc & (~dp2reg_mrdma_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_9)
    _stl_cnt_new_10 = mux((mrdma_rd_stall_cnt_inc & (~dp2reg_mrdma_stall_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_9)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_10, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(mrdma_rd_stall_cnt_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_10, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    dp2reg_mrdma_stall <= stl_cnt_cur
    ig2cq_pd_12_0 <= ig2eg_size[12..0]
    ig2cq_pd <= cat(ig2eg_cube_end, ig2cq_pd_12_0)
    dma_rd_req_pd <= cat(dma_req_size, dma_req_addr)
  end
end

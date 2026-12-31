# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_RDMA_ig.v:2 (fixed configuration)
class NvNvdlaPdpRdmaIg < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_RDMA_ig"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :eg2ig_done
  input :ig2cq_prdy
  input :pdp2mcif_rd_req_ready
  input :reg2dp_cube_in_channel, width: 13
  input :reg2dp_cube_in_height, width: 13
  input :reg2dp_cube_in_width, width: 13
  input :reg2dp_dma_en
  input :reg2dp_kernel_stride_width, width: 4
  input :reg2dp_kernel_width, width: 4
  input :reg2dp_op_en
  input :reg2dp_partial_width_in_first, width: 10
  input :reg2dp_partial_width_in_last, width: 10
  input :reg2dp_partial_width_in_mid, width: 10
  input :reg2dp_split_num, width: 8
  input :reg2dp_src_base_addr_high, width: 32
  input :reg2dp_src_base_addr_low, width: 32
  input :reg2dp_src_line_stride, width: 32
  input :reg2dp_src_ram_type
  input :reg2dp_src_surface_stride, width: 32
  output :dp2reg_d0_perf_read_stall, width: 32
  output :dp2reg_d1_perf_read_stall, width: 32
  output :ig2cq_pd, width: 18
  output :ig2cq_pvld
  output :pdp2mcif_rd_req_pd, width: 47
  output :pdp2mcif_rd_req_valid
  output :reg2dp_surf_stride, width: 32

  wire :after_op_done
  wire :base_addr_esurf, width: 64
  wire :base_addr_line, width: 64
  wire :base_addr_split, width: 64
  wire :base_addr_width, width: 64
  wire :count_h, width: 13
  wire :count_wg, width: 10
  wire :layer_flag
  wire :mon_base_addr_line_c
  wire :mon_base_addr_split_c
  wire :mon_base_addr_surf_c
  wire :mon_base_addr_width_c
  wire :mon_gap_between_layers, width: 32
  wire :mon_layer_end_flg
  wire :mon_op_en_dly
  wire :op_process
  wire :pdp_rd_stall_count, width: 32
  wire :req_size, width: 13
  wire :stl_adv
  wire :stl_cnt_cur, width: 32
  wire :stl_cnt_dec, width: 34
  wire :stl_cnt_ext, width: 34
  wire :stl_cnt_inc, width: 34
  wire :stl_cnt_mod, width: 34
  wire :stl_cnt_new, width: 34
  wire :stl_cnt_nxt, width: 34
  wire :width_stride, width: 14
  wire :cfg_fspt_width, width: 10
  wire :cfg_fspt_width_use, width: 11
  wire :cfg_lspt_width, width: 10
  wire :cfg_lspt_width_use, width: 11
  wire :cfg_mode_split
  wire :cfg_mspt_width, width: 10
  wire :cfg_mspt_width_use, width: 11
  wire :cfg_split_num, width: 9
  wire :cfg_width, width: 14
  wire :cmd_accept
  wire :cnt_cen
  wire :cnt_clr
  wire :cnt_inc
  wire :dma_rd_req_pd, width: 47
  wire :dma_rd_req_ram_type
  wire :dma_rd_req_rdy
  wire :dma_rd_req_vld
  wire :dma_req_addr, width: 64
  wire :dma_req_size, width: 15
  wire :ig2eg_align
  wire :ig2eg_cube_end
  wire :ig2eg_line_end
  wire :ig2eg_size, width: 13
  wire :ig2eg_split_end
  wire :ig2eg_surf_end
  wire :is_cube_end
  wire :is_fspt
  wire :is_last_c
  wire :is_last_h
  wire :is_line_end
  wire :is_lspt
  wire :is_split_end
  wire :is_surf_end
  wire :mon_op_en_neg
  wire :mon_op_en_pos
  wire :mon_overlap
  wire :number_of_block_in_c, width: 10
  wire :count_c, width: 10
  wire :op_done
  wire :op_load
  wire :overlap, width: 4
  wire :pdp_rd_stall_count_dec
  wire :rd_req_rdyi
  wire :reg2dp_base_addr, width: 64
  wire :reg2dp_esurf_stride, width: 32
  wire :reg2dp_line_stride, width: 32
  wire :reg2dp_src_base_addr, width: 64
  wire :wg_num, width: 9
  wire :dma_rd_req_pd_31_0, width: 32

  instance :NV_NVDLA_PDP_RDMA_rdreq, NvNvdlaDmaifRdreq
  port :nvdla_core_clk => [:NV_NVDLA_PDP_RDMA_rdreq, :nvdla_core_clk]
  port :nvdla_core_rstn => [:NV_NVDLA_PDP_RDMA_rdreq, :nvdla_core_rstn]
  port :reg2dp_src_ram_type => [:NV_NVDLA_PDP_RDMA_rdreq, :reg2dp_src_ram_type]
  port [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_pd] => :pdp2mcif_rd_req_pd
  port [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_valid] => :pdp2mcif_rd_req_valid
  port :pdp2mcif_rd_req_ready => [:NV_NVDLA_PDP_RDMA_rdreq, :mcif_rd_req_ready]
  port :dma_rd_req_pd => [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_pd]
  port :dma_rd_req_vld => [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_vld]
  port [:NV_NVDLA_PDP_RDMA_rdreq, :dmaif_rd_req_rdy] => :dma_rd_req_rdy

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_process: 0 } do
    op_process <= mux(op_done, lit(0, width: 1), mux(after_op_done, lit(0, width: 1), mux(op_load, lit(1, width: 1), op_process)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { after_op_done: 0 } do
    after_op_done <= mux(op_done, lit(1, width: 1), mux(eg2ig_done, lit(0, width: 1), after_op_done))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_wg: 0 } do
    _count_wg_1 = mux((count_wg.resize(32) == (wg_num.resize(32) - lit(1, width: 32))), lit(0, width: 10), (count_wg + lit(1, width: 10)).resize(10))
    count_wg <= mux(((cmd_accept & is_split_end) & cfg_mode_split), _count_wg_1, count_wg)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_c: 0 } do
    _count_c_2 = mux(is_split_end, lit(0, width: 10), mux(is_surf_end, (count_c + lit(1, width: 10)).resize(10), count_c))
    count_c <= mux(cmd_accept, _count_c_2, count_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_h: 0 } do
    _count_h_3 = mux(is_surf_end, lit(0, width: 13), mux(is_line_end, (count_h + lit(1, width: 13)).resize(13), count_h))
    count_h <= mux(op_load, lit(0, width: 13), mux(cmd_accept, _count_h_3, count_h))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_width: 0, mon_base_addr_width_c: 0 } do
    _base_addr_width_4 = ((base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65) + cat(overlap, lit(0, width: 3)).resize(65)).resize(65)
    _base_addr_width_5 = ((base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65) - cat(overlap, lit(0, width: 3)).resize(65))
    _base_addr_width_6 = mux((cat(lit(0, width: 1), reg2dp_kernel_width[2..0]) < reg2dp_kernel_stride_width), _base_addr_width_4[63..0], _base_addr_width_5[63..0])
    _base_addr_width_7 = mux(is_fspt, _base_addr_width_6, (base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65)[63..0])
    _base_addr_width_8 = mux(is_line_end, (base_addr_line.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[63..0], base_addr_width)
    _base_addr_width_9 = mux(is_surf_end, (base_addr_esurf.resize(65) + reg2dp_esurf_stride.resize(65)).resize(65)[63..0], _base_addr_width_8)
    _base_addr_width_10 = mux(cmd_accept, mux((is_split_end & (~is_cube_end)), _base_addr_width_7, _base_addr_width_9), base_addr_width)
    base_addr_width <= mux(op_load, reg2dp_base_addr, _base_addr_width_10)
    _mon_base_addr_width_c_11 = mux((cat(lit(0, width: 1), reg2dp_kernel_width[2..0]) < reg2dp_kernel_stride_width), _base_addr_width_4[64], _base_addr_width_5[64])
    _mon_base_addr_width_c_12 = mux(is_fspt, _mon_base_addr_width_c_11, (base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65)[64])
    _mon_base_addr_width_c_13 = mux(is_line_end, (base_addr_line.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[64], mon_base_addr_width_c)
    _mon_base_addr_width_c_14 = mux(is_surf_end, (base_addr_esurf.resize(65) + reg2dp_esurf_stride.resize(65)).resize(65)[64], _mon_base_addr_width_c_13)
    _mon_base_addr_width_c_15 = mux(cmd_accept, mux((is_split_end & (~is_cube_end)), _mon_base_addr_width_c_12, _mon_base_addr_width_c_14), mon_base_addr_width_c)
    mon_base_addr_width_c <= mux(op_load, mon_base_addr_width_c, _mon_base_addr_width_c_15)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_line: 0, mon_base_addr_line_c: 0 } do
    _base_addr_line_16 = ((base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65) + cat(overlap, lit(0, width: 3)).resize(65)).resize(65)
    _base_addr_line_17 = ((base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65) - cat(overlap, lit(0, width: 3)).resize(65))
    _base_addr_line_18 = mux((cat(lit(0, width: 1), reg2dp_kernel_width[2..0]) < reg2dp_kernel_stride_width), _base_addr_line_16[63..0], _base_addr_line_17[63..0])
    _base_addr_line_19 = mux(is_fspt, _base_addr_line_18, (base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65)[63..0])
    _base_addr_line_20 = mux(is_line_end, (base_addr_line.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[63..0], base_addr_line)
    _base_addr_line_21 = mux(is_surf_end, (base_addr_esurf.resize(65) + reg2dp_esurf_stride.resize(65)).resize(65)[63..0], _base_addr_line_20)
    _base_addr_line_22 = mux(cmd_accept, mux((is_split_end & (~is_cube_end)), _base_addr_line_19, _base_addr_line_21), base_addr_line)
    base_addr_line <= mux(op_load, reg2dp_base_addr, _base_addr_line_22)
    _mon_base_addr_line_c_23 = mux((cat(lit(0, width: 1), reg2dp_kernel_width[2..0]) < reg2dp_kernel_stride_width), _base_addr_line_16[64], _base_addr_line_17[64])
    _mon_base_addr_line_c_24 = mux(is_fspt, _mon_base_addr_line_c_23, (base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65)[64])
    _mon_base_addr_line_c_25 = mux(is_line_end, (base_addr_line.resize(65) + reg2dp_line_stride.resize(65)).resize(65)[64], mon_base_addr_line_c)
    _mon_base_addr_line_c_26 = mux(is_surf_end, (base_addr_esurf.resize(65) + reg2dp_esurf_stride.resize(65)).resize(65)[64], _mon_base_addr_line_c_25)
    _mon_base_addr_line_c_27 = mux(cmd_accept, mux((is_split_end & (~is_cube_end)), _mon_base_addr_line_c_24, _mon_base_addr_line_c_26), mon_base_addr_line_c)
    mon_base_addr_line_c <= mux(op_load, mon_base_addr_line_c, _mon_base_addr_line_c_27)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_esurf: 0, mon_base_addr_surf_c: 0 } do
    _base_addr_esurf_28 = ((base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65) + cat(overlap, lit(0, width: 3)).resize(65)).resize(65)
    _base_addr_esurf_29 = ((base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65) - cat(overlap, lit(0, width: 3)).resize(65))
    _base_addr_esurf_30 = mux((cat(lit(0, width: 1), reg2dp_kernel_width[2..0]) < reg2dp_kernel_stride_width), _base_addr_esurf_28[63..0], _base_addr_esurf_29[63..0])
    _base_addr_esurf_31 = mux(is_fspt, _base_addr_esurf_30, (base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65)[63..0])
    _base_addr_esurf_32 = mux(is_surf_end, (base_addr_esurf.resize(65) + reg2dp_esurf_stride.resize(65)).resize(65)[63..0], base_addr_esurf)
    _base_addr_esurf_33 = mux(cmd_accept, mux((is_split_end & (~is_cube_end)), _base_addr_esurf_31, _base_addr_esurf_32), base_addr_esurf)
    base_addr_esurf <= mux(op_load, reg2dp_base_addr, _base_addr_esurf_33)
    _mon_base_addr_surf_c_34 = mux((cat(lit(0, width: 1), reg2dp_kernel_width[2..0]) < reg2dp_kernel_stride_width), _base_addr_esurf_28[64], _base_addr_esurf_29[64])
    _mon_base_addr_surf_c_35 = mux(is_fspt, _mon_base_addr_surf_c_34, (base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65)[64])
    _mon_base_addr_surf_c_36 = mux(is_surf_end, (base_addr_esurf.resize(65) + reg2dp_esurf_stride.resize(65)).resize(65)[64], mon_base_addr_surf_c)
    _mon_base_addr_surf_c_37 = mux(cmd_accept, mux((is_split_end & (~is_cube_end)), _mon_base_addr_surf_c_35, _mon_base_addr_surf_c_36), mon_base_addr_surf_c)
    mon_base_addr_surf_c <= mux(op_load, mon_base_addr_surf_c, _mon_base_addr_surf_c_37)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_split: 0, mon_base_addr_split_c: 0 } do
    _base_addr_split_38 = ((base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65) + cat(overlap, lit(0, width: 3)).resize(65)).resize(65)
    _base_addr_split_39 = ((base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65) - cat(overlap, lit(0, width: 3)).resize(65))
    _base_addr_split_40 = mux((cat(lit(0, width: 1), reg2dp_kernel_width[2..0]) < reg2dp_kernel_stride_width), _base_addr_split_38[63..0], _base_addr_split_39[63..0])
    _base_addr_split_41 = mux(is_fspt, _base_addr_split_40, (base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65)[63..0])
    _base_addr_split_42 = mux(cmd_accept, mux((is_split_end & (~is_cube_end)), _base_addr_split_41, base_addr_split), base_addr_split)
    base_addr_split <= mux(op_load, reg2dp_base_addr, _base_addr_split_42)
    _mon_base_addr_split_c_43 = mux((cat(lit(0, width: 1), reg2dp_kernel_width[2..0]) < reg2dp_kernel_stride_width), _base_addr_split_38[64], _base_addr_split_39[64])
    _mon_base_addr_split_c_44 = mux(is_fspt, _mon_base_addr_split_c_43, (base_addr_split.resize(65) + cat(width_stride, lit(0, width: 3)).resize(65)).resize(65)[64])
    _mon_base_addr_split_c_45 = mux(cmd_accept, mux((is_split_end & (~is_cube_end)), _mon_base_addr_split_c_44, mon_base_addr_split_c), mon_base_addr_split_c)
    mon_base_addr_split_c <= mux(op_load, mon_base_addr_split_c, _mon_base_addr_split_c_45)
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
      1 => pdp_rd_stall_count,
      0 => dp2reg_d0_perf_read_stall
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_perf_read_stall: 0 } do
    dp2reg_d1_perf_read_stall <= case_expr((cnt_clr & layer_flag), {
      1 => pdp_rd_stall_count,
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
    op_load <= (reg2dp_op_en & (~op_process))
    op_done <= (cmd_accept & is_cube_end)
    reg2dp_src_base_addr <= cat(reg2dp_src_base_addr_high, reg2dp_src_base_addr_low)
    cfg_width <= (reg2dp_cube_in_width.resize(14) + lit(1, width: 14)).resize(14)
    cfg_fspt_width <= reg2dp_partial_width_in_first
    cfg_mspt_width <= reg2dp_partial_width_in_mid
    cfg_lspt_width <= reg2dp_partial_width_in_last
    cfg_fspt_width_use <= (reg2dp_partial_width_in_first.resize(11) + lit(1, width: 11)).resize(11)
    cfg_mspt_width_use <= (reg2dp_partial_width_in_mid.resize(11) + lit(1, width: 11)).resize(11)
    cfg_lspt_width_use <= (reg2dp_partial_width_in_last.resize(11) + lit(1, width: 11)).resize(11)
    cfg_mode_split <= (reg2dp_split_num != lit(0, width: 8))
    cfg_split_num <= (reg2dp_split_num.resize(9) + lit(1, width: 9)).resize(9)
    number_of_block_in_c <= reg2dp_cube_in_channel[12..3]
    _width_stride_46 = mux(is_lspt, cat(lit(0, width: 1).replicate(3), cfg_lspt_width_use), cat(lit(0, width: 1).replicate(3), cfg_mspt_width_use))
    width_stride <= mux(cfg_mode_split, mux(is_fspt, cat(lit(0, width: 1).replicate(3), cfg_fspt_width_use), _width_stride_46), cfg_width)
    is_line_end <= lit(1, width: 1)
    is_surf_end <= (is_line_end & is_last_h)
    is_split_end <= (is_surf_end & is_last_c)
    is_cube_end <= mux(cfg_mode_split, (is_split_end & is_lspt), is_split_end)
    wg_num <= mux(cfg_mode_split, cfg_split_num.resize(32), lit(1, width: 32)).resize(9)
    is_fspt <= (cfg_mode_split & (count_wg.resize(32) == lit(0, width: 32)))
    is_lspt <= (cfg_mode_split & (count_wg.resize(32) == (wg_num.resize(32) - lit(1, width: 32))))
    is_last_c <= (count_c == number_of_block_in_c)
    is_last_h <= (count_h == reg2dp_cube_in_height)
    reg2dp_base_addr <= reg2dp_src_base_addr
    reg2dp_line_stride <= reg2dp_src_line_stride
    reg2dp_surf_stride <= reg2dp_src_surface_stride
    reg2dp_esurf_stride <= reg2dp_src_surface_stride
    dma_req_addr <= base_addr_width
    _overlap_47 = (reg2dp_kernel_stride_width.resize(5) - cat(lit(0, width: 1), reg2dp_kernel_width[2..0]).resize(5))
    _overlap_48 = (cat(lit(0, width: 1), reg2dp_kernel_width[2..0]).resize(5) - reg2dp_kernel_stride_width.resize(5))
    overlap <= mux((reg2dp_kernel_width < reg2dp_kernel_stride_width), _overlap_47, _overlap_48)[3..0]
    mon_overlap <= mux((reg2dp_kernel_width < reg2dp_kernel_stride_width), _overlap_47, _overlap_48)[4]
    _req_size_49 = (cat(lit(0, width: 1).replicate(3), cfg_lspt_width) - cat(lit(0, width: 8), overlap).resize(13))
    _req_size_50 = (cat(lit(0, width: 1).replicate(3), cfg_lspt_width) + cat(lit(0, width: 8), overlap).resize(13)).resize(13)
    _req_size_51 = (cat(lit(0, width: 1).replicate(3), cfg_mspt_width) - cat(lit(0, width: 8), overlap).resize(13))
    _req_size_52 = (cat(lit(0, width: 1).replicate(3), cfg_mspt_width) + cat(lit(0, width: 8), overlap).resize(13)).resize(13)
    _req_size_53 = mux(is_lspt, mux((reg2dp_kernel_width < reg2dp_kernel_stride_width), _req_size_49, _req_size_50), mux((reg2dp_kernel_width < reg2dp_kernel_stride_width), _req_size_51, _req_size_52))
    req_size <= mux(cfg_mode_split, mux(is_fspt, cat(lit(0, width: 1).replicate(3), cfg_fspt_width), _req_size_53), reg2dp_cube_in_width)
    dma_req_size <= cat(lit(0, width: 1).replicate(2), req_size)
    ig2eg_size <= dma_req_size[12..0]
    ig2eg_align <= lit(0, width: 1)
    ig2eg_line_end <= is_line_end
    ig2eg_surf_end <= is_surf_end
    ig2eg_split_end <= is_split_end
    ig2eg_cube_end <= is_cube_end
    ig2cq_pvld <= (op_process & dma_rd_req_rdy)
    dma_rd_req_vld <= (op_process & ig2cq_prdy)
    dma_rd_req_ram_type <= reg2dp_src_ram_type
    cmd_accept <= (dma_rd_req_vld & dma_rd_req_rdy)
    cnt_inc <= lit(1, width: 1)
    cnt_clr <= (cmd_accept & is_cube_end)
    cnt_cen <= ((reg2dp_dma_en == lit(1, width: 1)) & (dma_rd_req_vld & (~dma_rd_req_rdy)))
    pdp_rd_stall_count_dec <= lit(0, width: 1)
    stl_adv <= (cnt_inc ^ pdp_rd_stall_count_dec)
    stl_cnt_ext <= cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)
    stl_cnt_inc <= (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34)
    stl_cnt_dec <= (stl_cnt_cur.resize(34) - lit(1, width: 34))
    _stl_cnt_mod_54 = mux(((~cnt_inc) & pdp_rd_stall_count_dec), (stl_cnt_cur.resize(34) - lit(1, width: 34)), cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_mod <= mux((cnt_inc & (~pdp_rd_stall_count_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_54)
    _stl_cnt_new_55 = mux((cnt_inc & (~pdp_rd_stall_count_dec)), (stl_cnt_cur.resize(34) + lit(1, width: 34)).resize(34), _stl_cnt_mod_54)
    stl_cnt_new <= mux(stl_adv, _stl_cnt_new_55, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur))
    stl_cnt_nxt <= mux(cnt_clr, lit(0, width: 34), mux(stl_adv, _stl_cnt_new_55, cat(lit(0, width: 1), lit(0, width: 1), stl_cnt_cur)))
    pdp_rd_stall_count <= stl_cnt_cur
    mon_op_en_pos <= (reg2dp_op_en & (~mon_op_en_dly))
    mon_op_en_neg <= ((~reg2dp_op_en) & mon_op_en_dly)
    ig2cq_pd <= cat(ig2eg_cube_end, ig2eg_split_end, ig2eg_surf_end, ig2eg_line_end, ig2eg_align, ig2eg_size)
    dma_rd_req_pd_31_0 <= dma_req_addr[31..0]
    dma_rd_req_pd <= cat(dma_req_size, dma_rd_req_pd_31_0)
  end
end

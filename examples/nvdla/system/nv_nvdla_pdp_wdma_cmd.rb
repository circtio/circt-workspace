# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_WDMA_cmd.v:2 (fixed configuration)
class NvNvdlaPdpWdmaCmd < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_WDMA_cmd"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cmd_fifo_rd_prdy
  input :op_load
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_cube_out_channel, width: 13
  input :reg2dp_cube_out_height, width: 13
  input :reg2dp_cube_out_width, width: 13
  input :reg2dp_dst_base_addr_high, width: 32
  input :reg2dp_dst_base_addr_low, width: 32
  input :reg2dp_dst_line_stride, width: 32
  input :reg2dp_dst_surface_stride, width: 32
  input :reg2dp_partial_width_out_first, width: 10
  input :reg2dp_partial_width_out_last, width: 10
  input :reg2dp_partial_width_out_mid, width: 10
  input :reg2dp_split_num, width: 8
  output :cmd_fifo_rd_pd, width: 80
  output :cmd_fifo_rd_pvld

  wire :base_addr_line, width: 64
  wire :base_addr_split, width: 64
  wire :base_addr_surf, width: 64
  wire :count_h, width: 13
  wire :count_wg, width: 8
  wire :mon_base_addr_line_c
  wire :mon_base_addr_split_c
  wire :mon_base_addr_surf_c
  wire :op_prcess
  wire :cfg_base_addr, width: 64
  wire :cfg_mode_split
  wire :cmd_fifo_wr_accpet
  wire :cmd_fifo_wr_pd, width: 80
  wire :cmd_fifo_wr_prdy
  wire :cmd_fifo_wr_pvld
  wire :is_cube_end
  wire :is_first_wg
  wire :is_fspt
  wire :is_last_h
  wire :is_last_surf
  wire :is_last_wg
  wire :is_line_end
  wire :is_lspt
  wire :is_mspt
  wire :is_split_end
  wire :is_surf_end
  wire :op_done
  wire :count_surf, width: 10
  wire :size_of_width, width: 13
  wire :split_size_of_width, width: 10
  wire :splitw_stride, width: 19
  wire :spt_cmd_addr, width: 64
  wire :spt_cmd_cube_end
  wire :spt_cmd_size, width: 13
  wire :u_fifo_cmd_fifo_rd_pd, width: 80

  instance :u_fifo, NvNvdlaPdpWdmaCmdFifo
  port :nvdla_core_clk => [:u_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_fifo, :nvdla_core_rstn]
  port [:u_fifo, :cmd_fifo_wr_prdy] => :cmd_fifo_wr_prdy
  port :cmd_fifo_wr_pvld => [:u_fifo, :cmd_fifo_wr_pvld]
  port :cmd_fifo_wr_pd => [:u_fifo, :cmd_fifo_wr_pd]
  port :cmd_fifo_rd_prdy => [:u_fifo, :cmd_fifo_rd_prdy]
  port [:u_fifo, :cmd_fifo_rd_pvld] => :cmd_fifo_rd_pvld
  port [:u_fifo, :cmd_fifo_rd_pd] => :u_fifo_cmd_fifo_rd_pd
  port :pwrbus_ram_pd => [:u_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { op_prcess: 0 } do
    op_prcess <= mux(op_load, lit(1, width: 1), mux(op_done, lit(0, width: 1), op_prcess))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_wg: 0 } do
    _count_wg_1 = mux(cmd_fifo_wr_accpet, mux(is_split_end, (count_wg.resize(32) + lit(1, width: 32)).resize(32).resize(8), count_wg), count_wg)
    count_wg <= mux(op_load, lit(0, width: 8), _count_wg_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_surf: 0 } do
    _count_surf_2 = mux(is_split_end, lit(0, width: 10), mux(is_surf_end, (count_surf.resize(32) + lit(1, width: 32)).resize(32).resize(10), count_surf))
    count_surf <= mux(cmd_fifo_wr_accpet, _count_surf_2, count_surf)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_h: 0 } do
    _count_h_3 = mux(is_surf_end, lit(0, width: 13), mux(is_line_end, (count_h.resize(32) + lit(1, width: 32)).resize(32).resize(13), count_h))
    count_h <= mux(cmd_fifo_wr_accpet, _count_h_3, count_h)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_line: 0, mon_base_addr_line_c: 0 } do
    _base_addr_line_4 = mux(is_line_end, (base_addr_line.resize(65) + reg2dp_dst_line_stride.resize(65)).resize(65)[63..0], base_addr_line)
    _base_addr_line_5 = mux(is_surf_end, (base_addr_surf.resize(65) + reg2dp_dst_surface_stride.resize(65)).resize(65)[63..0], _base_addr_line_4)
    _base_addr_line_6 = mux(is_split_end, (base_addr_split.resize(65) + splitw_stride.resize(65)).resize(65)[63..0], _base_addr_line_5)
    base_addr_line <= mux(op_load, cfg_base_addr, mux(cmd_fifo_wr_accpet, _base_addr_line_6, base_addr_line))
    _mon_base_addr_line_c_7 = mux(is_line_end, (base_addr_line.resize(65) + reg2dp_dst_line_stride.resize(65)).resize(65)[64], mon_base_addr_line_c)
    _mon_base_addr_line_c_8 = mux(is_surf_end, (base_addr_surf.resize(65) + reg2dp_dst_surface_stride.resize(65)).resize(65)[64], _mon_base_addr_line_c_7)
    _mon_base_addr_line_c_9 = mux(is_split_end, (base_addr_split.resize(65) + splitw_stride.resize(65)).resize(65)[64], _mon_base_addr_line_c_8)
    mon_base_addr_line_c <= mux(op_load, mon_base_addr_line_c, mux(cmd_fifo_wr_accpet, _mon_base_addr_line_c_9, mon_base_addr_line_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_surf: 0, mon_base_addr_surf_c: 0 } do
    _base_addr_surf_10 = mux(is_surf_end, (base_addr_surf.resize(65) + reg2dp_dst_surface_stride.resize(65)).resize(65)[63..0], base_addr_surf)
    _base_addr_surf_11 = mux(is_split_end, (base_addr_split.resize(65) + splitw_stride.resize(65)).resize(65)[63..0], _base_addr_surf_10)
    base_addr_surf <= mux(op_load, cfg_base_addr, mux(cmd_fifo_wr_accpet, _base_addr_surf_11, base_addr_surf))
    _mon_base_addr_surf_c_12 = mux(is_surf_end, (base_addr_surf.resize(65) + reg2dp_dst_surface_stride.resize(65)).resize(65)[64], mon_base_addr_surf_c)
    _mon_base_addr_surf_c_13 = mux(is_split_end, (base_addr_split.resize(65) + splitw_stride.resize(65)).resize(65)[64], _mon_base_addr_surf_c_12)
    mon_base_addr_surf_c <= mux(op_load, mon_base_addr_surf_c, mux(cmd_fifo_wr_accpet, _mon_base_addr_surf_c_13, mon_base_addr_surf_c))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_split: 0, mon_base_addr_split_c: 0 } do
    _base_addr_split_14 = mux(is_split_end, (base_addr_split.resize(65) + splitw_stride.resize(65)).resize(65)[63..0], base_addr_split)
    base_addr_split <= mux(op_load, cfg_base_addr, mux(cmd_fifo_wr_accpet, _base_addr_split_14, base_addr_split))
    _mon_base_addr_split_c_15 = mux(is_split_end, (base_addr_split.resize(65) + splitw_stride.resize(65)).resize(65)[64], mon_base_addr_split_c)
    mon_base_addr_split_c <= mux(op_load, mon_base_addr_split_c, mux(cmd_fifo_wr_accpet, _mon_base_addr_split_c_15, mon_base_addr_split_c))
  end

  behavior do
    op_done <= ((op_prcess & cmd_fifo_wr_prdy) & is_cube_end)
    cmd_fifo_wr_pvld <= op_prcess
    cmd_fifo_wr_accpet <= (cmd_fifo_wr_pvld & cmd_fifo_wr_prdy)
    cfg_mode_split <= (reg2dp_split_num.resize(32) != lit(0, width: 32))
    cfg_base_addr <= cat(reg2dp_dst_base_addr_high, reg2dp_dst_base_addr_low)
    is_line_end <= lit(1, width: 1)
    is_surf_end <= (is_line_end & is_last_h)
    is_split_end <= (is_surf_end & is_last_surf)
    is_cube_end <= (is_split_end & is_last_wg)
    _split_size_of_width_16 = mux(is_lspt, reg2dp_partial_width_out_last, mux(is_mspt, reg2dp_partial_width_out_mid, lit(0, width: 10)))
    split_size_of_width <= mux(is_fspt, reg2dp_partial_width_out_first, _split_size_of_width_16)
    size_of_width <= mux(cfg_mode_split, cat(lit(0, width: 3), split_size_of_width), reg2dp_cube_out_width)
    splitw_stride <= ((size_of_width.resize(32) + lit(1, width: 32)).resize(32) << lit(3, width: 32)).resize(19)
    is_last_wg <= (count_wg == reg2dp_split_num)
    is_first_wg <= (count_wg.resize(32) == lit(0, width: 32))
    is_fspt <= (cfg_mode_split & is_first_wg)
    is_lspt <= (cfg_mode_split & is_last_wg)
    is_mspt <= ((cfg_mode_split & (~is_fspt)) & (~is_lspt))
    is_last_surf <= (count_surf == reg2dp_cube_out_channel[12..3])
    is_last_h <= (count_h == reg2dp_cube_out_height)
    spt_cmd_addr <= base_addr_line
    spt_cmd_size <= size_of_width
    spt_cmd_cube_end <= is_cube_end
    cmd_fifo_rd_pd <= u_fifo_cmd_fifo_rd_pd
    cmd_fifo_wr_pd <= cat(spt_cmd_cube_end, lit(0, width: 2), spt_cmd_size, spt_cmd_addr)
  end
end

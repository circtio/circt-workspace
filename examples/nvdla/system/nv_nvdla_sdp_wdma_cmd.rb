# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_WDMA_cmd.v:2 (fixed configuration)
class NvNvdlaSdpWdmaCmd < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_WDMA_cmd"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :op_load
  output :cmd2dat_dma_pd, width: 44
  output :cmd2dat_dma_pvld
  input :cmd2dat_dma_prdy
  output :cmd2dat_spt_pd, width: 15
  output :cmd2dat_spt_pvld
  input :cmd2dat_spt_prdy
  input :reg2dp_batch_number, width: 5
  input :reg2dp_winograd
  input :reg2dp_channel, width: 13
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_output_dst
  input :reg2dp_out_precision, width: 2
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_dst_base_addr_high, width: 32
  input :reg2dp_dst_base_addr_low, width: 29
  input :reg2dp_dst_batch_stride, width: 29
  input :reg2dp_dst_line_stride, width: 29
  input :reg2dp_dst_surface_stride, width: 29
  input :reg2dp_ew_alu_algo, width: 2
  input :reg2dp_ew_alu_bypass
  input :reg2dp_ew_bypass

  wire :base_addr_line, width: 29
  wire :base_addr_surf, width: 29
  wire :base_addr_width, width: 29
  wire :mon_base_addr_line_c
  wire :mon_base_addr_surf_c
  wire :mon_base_addr_width_c
  wire :cfg_addr_en
  wire :cfg_di_int16
  wire :cfg_di_int8
  wire :cfg_do_int16
  wire :cfg_do_int8
  wire :cfg_mode_8to16
  wire :cfg_mode_1x1_nbatch
  wire :cfg_mode_batch
  wire :cfg_dst_batch_stride, width: 29
  wire :cfg_mode_winog
  wire :cfg_dst_addr, width: 29
  wire :cfg_dst_line_stride, width: 29
  wire :cfg_dst_surf_stride, width: 29
  wire :cfg_mode_1x1_pack
  wire :cfg_mode_eql
  wire :cfg_mode_norml
  wire :cfg_mode_pdp
  wire :cfg_mode_quite
  wire :count_c, width: 11
  wire :count_h, width: 13
  wire :count_w, width: 14
  wire :size_of_surf, width: 11
  wire :size_of_height, width: 13
  wire :size_of_width, width: 14
  wire :is_cube_end
  wire :is_elem_end
  wire :is_last_e
  wire :is_last_c
  wire :is_last_h
  wire :is_last_w
  wire :is_line_end
  wire :is_surf_end
  wire :is_last_wg
  wire :is_winog_end
  wire :is_last_batch
  wire :cmd_accept
  wire :cmd_vld
  wire :cmd_rdy
  wire :dma_fifo_pd, width: 44
  wire :dma_fifo_prdy
  wire :dma_fifo_pvld
  wire :dma_addr, width: 29
  wire :dma_size, width: 13
  wire :spt_size, width: 14
  wire :mode_1x1_dma_size, width: 11
  wire :mode_1x1_spt_size, width: 11
  wire :is_ftrans
  wire :is_ltrans
  wire :mode_norml_dma_size, width: 13
  wire :mode_norml_spt_size, width: 14
  wire :spt_fifo_pd, width: 15
  wire :spt_fifo_prdy
  wire :spt_fifo_pvld
  wire :beg_addr_offset, width: 3
  wire :is_beg_addr_odd
  wire :end_addr_offset, width: 4
  wire :is_end_addr_odd
  wire :odd
  wire :u_sfifo_cmd2dat_spt_pd, width: 15
  wire :u_dfifo_cmd2dat_dma_pd, width: 44

  instance :u_sfifo, NvNvdlaSdpWdmaCmdSfifo
  port :nvdla_core_clk => [:u_sfifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_sfifo, :nvdla_core_rstn]
  port [:u_sfifo, :spt_fifo_prdy] => :spt_fifo_prdy
  port :spt_fifo_pvld => [:u_sfifo, :spt_fifo_pvld]
  port :spt_fifo_pd => [:u_sfifo, :spt_fifo_pd]
  port :cmd2dat_spt_prdy => [:u_sfifo, :cmd2dat_spt_prdy]
  port [:u_sfifo, :cmd2dat_spt_pvld] => :cmd2dat_spt_pvld
  port [:u_sfifo, :cmd2dat_spt_pd] => :u_sfifo_cmd2dat_spt_pd
  port :pwrbus_ram_pd => [:u_sfifo, :pwrbus_ram_pd]

  instance :u_dfifo, NvNvdlaSdpWdmaCmdDfifo
  port :nvdla_core_clk => [:u_dfifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo, :nvdla_core_rstn]
  port [:u_dfifo, :dma_fifo_prdy] => :dma_fifo_prdy
  port :dma_fifo_pvld => [:u_dfifo, :dma_fifo_pvld]
  port :dma_fifo_pd => [:u_dfifo, :dma_fifo_pd]
  port :cmd2dat_dma_prdy => [:u_dfifo, :cmd2dat_dma_prdy]
  port [:u_dfifo, :cmd2dat_dma_pvld] => :cmd2dat_dma_pvld
  port [:u_dfifo, :cmd2dat_dma_pd] => :u_dfifo_cmd2dat_dma_pd
  port :pwrbus_ram_pd => [:u_dfifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_w: 0 } do
    _count_w_1 = mux(is_line_end, lit(0, width: 14), mux((is_last_batch & is_winog_end), (count_w + lit(1, width: 14)).resize(14), count_w))
    count_w <= mux(cmd_accept, _count_w_1, count_w)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_h: 0 } do
    _count_h_2 = mux(is_surf_end, lit(0, width: 13), mux(is_line_end, (count_h.resize(32) + lit(1, width: 32)).resize(32).resize(13), count_h))
    count_h <= mux(cmd_accept, mux(is_last_batch, _count_h_2, count_h), count_h)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_c: 0 } do
    _count_c_3 = mux(is_cube_end, lit(0, width: 11), mux(is_surf_end, (count_c.resize(32) + lit(1, width: 32)).resize(32).resize(11), count_c))
    count_c <= mux(cmd_accept, mux(is_last_batch, _count_c_3, count_c), count_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_width: 0, mon_base_addr_width_c: 0 } do
    _base_addr_width_4 = mux(is_line_end, (base_addr_line.resize(30) + cfg_dst_line_stride.resize(30)).resize(30)[28..0], base_addr_width)
    _base_addr_width_5 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_dst_surf_stride.resize(30)).resize(30)[28..0], _base_addr_width_4)
    _base_addr_width_6 = mux(op_load, cat(lit(0, width: 1), cfg_dst_addr)[28..0], mux(cmd_accept, _base_addr_width_5, base_addr_width))
    base_addr_width <= mux(cfg_addr_en, _base_addr_width_6, base_addr_width)
    _mon_base_addr_width_c_7 = mux(is_line_end, (base_addr_line.resize(30) + cfg_dst_line_stride.resize(30)).resize(30)[29], mon_base_addr_width_c)
    _mon_base_addr_width_c_8 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_dst_surf_stride.resize(30)).resize(30)[29], _mon_base_addr_width_c_7)
    _mon_base_addr_width_c_9 = mux(op_load, cat(lit(0, width: 1), cfg_dst_addr)[29], mux(cmd_accept, _mon_base_addr_width_c_8, mon_base_addr_width_c))
    mon_base_addr_width_c <= mux(cfg_addr_en, _mon_base_addr_width_c_9, mon_base_addr_width_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_line: 0, mon_base_addr_line_c: 0 } do
    _base_addr_line_10 = mux(is_line_end, (base_addr_line.resize(30) + cfg_dst_line_stride.resize(30)).resize(30)[28..0], base_addr_line)
    _base_addr_line_11 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_dst_surf_stride.resize(30)).resize(30)[28..0], _base_addr_line_10)
    _base_addr_line_12 = mux(op_load, cat(lit(0, width: 1), cfg_dst_addr)[28..0], mux(cmd_accept, _base_addr_line_11, base_addr_line))
    base_addr_line <= mux(cfg_addr_en, _base_addr_line_12, base_addr_line)
    _mon_base_addr_line_c_13 = mux(is_line_end, (base_addr_line.resize(30) + cfg_dst_line_stride.resize(30)).resize(30)[29], mon_base_addr_line_c)
    _mon_base_addr_line_c_14 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_dst_surf_stride.resize(30)).resize(30)[29], _mon_base_addr_line_c_13)
    _mon_base_addr_line_c_15 = mux(op_load, cat(lit(0, width: 1), cfg_dst_addr)[29], mux(cmd_accept, _mon_base_addr_line_c_14, mon_base_addr_line_c))
    mon_base_addr_line_c <= mux(cfg_addr_en, _mon_base_addr_line_c_15, mon_base_addr_line_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { base_addr_surf: 0, mon_base_addr_surf_c: 0 } do
    _base_addr_surf_16 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_dst_surf_stride.resize(30)).resize(30)[28..0], base_addr_surf)
    _base_addr_surf_17 = mux(op_load, cat(lit(0, width: 1), cfg_dst_addr)[28..0], mux(cmd_accept, _base_addr_surf_16, base_addr_surf))
    base_addr_surf <= mux(cfg_addr_en, _base_addr_surf_17, base_addr_surf)
    _mon_base_addr_surf_c_18 = mux(is_surf_end, (base_addr_surf.resize(30) + cfg_dst_surf_stride.resize(30)).resize(30)[29], mon_base_addr_surf_c)
    _mon_base_addr_surf_c_19 = mux(op_load, cat(lit(0, width: 1), cfg_dst_addr)[29], mux(cmd_accept, _mon_base_addr_surf_c_18, mon_base_addr_surf_c))
    mon_base_addr_surf_c <= mux(cfg_addr_en, _mon_base_addr_surf_c_19, mon_base_addr_surf_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cmd_vld: 0 } do
    cmd_vld <= mux(op_load, lit(1, width: 1), mux(cmd_accept, mux(is_cube_end, lit(0, width: 1), cmd_vld), cmd_vld))
  end

  behavior do
    cfg_dst_addr <= reg2dp_dst_base_addr_low
    cfg_dst_surf_stride <= reg2dp_dst_surface_stride
    cfg_dst_line_stride <= reg2dp_dst_line_stride
    cfg_mode_batch <= lit(0, width: 1)
    cfg_mode_winog <= lit(0, width: 1)
    cfg_di_int8 <= (reg2dp_proc_precision.resize(32) == lit(0, width: 32))
    cfg_di_int16 <= (reg2dp_proc_precision.resize(32) == lit(1, width: 32))
    cfg_do_int8 <= (reg2dp_out_precision.resize(32) == lit(0, width: 32))
    cfg_do_int16 <= (reg2dp_out_precision.resize(32) == lit(1, width: 32))
    cfg_mode_8to16 <= lit(0, width: 1)
    cfg_mode_norml <= (~((cfg_mode_batch | cfg_mode_winog) | cfg_mode_8to16))
    cfg_mode_1x1_pack <= ((reg2dp_width.resize(32) == lit(0, width: 32)) & (reg2dp_height.resize(32) == lit(0, width: 32)))
    cfg_mode_1x1_nbatch <= (cfg_mode_1x1_pack & (~cfg_mode_batch))
    cfg_mode_eql <= (((reg2dp_ew_bypass == lit(0, width: 1)) & (reg2dp_ew_alu_bypass == lit(0, width: 1))) & (reg2dp_ew_alu_algo == lit(3, width: 2)))
    cfg_mode_pdp <= (reg2dp_output_dst == lit(1, width: 1))
    cfg_mode_quite <= (cfg_mode_eql | cfg_mode_pdp)
    cfg_addr_en <= (~cfg_mode_quite)
    size_of_surf <= mux(cfg_di_int8, cat(lit(0, width: 1), reg2dp_channel[12..3]), reg2dp_channel[12..2])
    is_winog_end <= is_last_wg
    is_elem_end <= (cfg_mode_1x1_nbatch | is_last_e)
    is_line_end <= ((cfg_mode_1x1_nbatch | cfg_mode_norml) | (((is_last_batch & is_elem_end) & is_last_w) & is_winog_end))
    is_surf_end <= (cfg_mode_1x1_nbatch | (is_line_end & is_last_h))
    is_cube_end <= (cfg_mode_1x1_nbatch | (is_surf_end & is_last_c))
    beg_addr_offset <= base_addr_line[2..0]
    is_beg_addr_odd <= (beg_addr_offset[0] == lit(1, width: 1))
    end_addr_offset <= (beg_addr_offset.resize(4) + reg2dp_width[2..0].resize(4)).resize(4)
    is_end_addr_odd <= (end_addr_offset[0] == lit(0, width: 1))
    odd <= ((is_ftrans & is_beg_addr_odd) | (is_ltrans & is_end_addr_odd))
    is_last_wg <= lit(1, width: 1)
    size_of_width <= cat(lit(0, width: 1), reg2dp_width)
    is_ltrans <= (count_w == size_of_width)
    is_ftrans <= (count_w.resize(32) == lit(0, width: 32))
    is_last_w <= is_ltrans
    is_last_e <= lit(1, width: 1)
    size_of_height <= reg2dp_height
    is_last_h <= (count_h == size_of_height)
    is_last_c <= (count_c == size_of_surf)
    is_last_batch <= lit(1, width: 1)
    dma_addr <= base_addr_line
    mode_1x1_spt_size <= mux((cfg_do_int8 | cfg_di_int8), cat(lit(0, width: 1), reg2dp_channel[12..3]), reg2dp_channel[12..2])
    mode_norml_spt_size <= cat(lit(0, width: 1), reg2dp_width)
    spt_size <= mux(cfg_mode_1x1_nbatch, cat(lit(0, width: 1).replicate(3), mode_1x1_spt_size), mode_norml_spt_size)
    mode_1x1_dma_size <= size_of_surf
    mode_norml_dma_size <= reg2dp_width
    dma_size <= mux(cfg_mode_1x1_nbatch, cat(lit(0, width: 1).replicate(2), mode_1x1_dma_size), mode_norml_dma_size)
    spt_fifo_pvld <= (cmd_vld & dma_fifo_prdy)
    dma_fifo_pvld <= (cmd_vld & spt_fifo_prdy)
    cmd_rdy <= (dma_fifo_prdy & spt_fifo_prdy)
    cmd_accept <= (cmd_vld & cmd_rdy)
    cmd2dat_spt_pd <= u_sfifo_cmd2dat_spt_pd
    cmd2dat_dma_pd <= u_dfifo_cmd2dat_dma_pd
    spt_fifo_pd <= cat(odd, spt_size)
    dma_fifo_pd <= cat(is_cube_end, odd, dma_size, dma_addr)
  end
end

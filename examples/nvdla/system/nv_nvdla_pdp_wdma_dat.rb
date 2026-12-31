# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_WDMA_dat.v:2 (fixed configuration)
class NvNvdlaPdpWdmaDat < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_WDMA_dat"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dp2wdma_pd, width: 8
  input :dp2wdma_vld
  input :op_load
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_cube_out_channel, width: 13
  input :reg2dp_cube_out_height, width: 13
  input :reg2dp_cube_out_width, width: 13
  input :reg2dp_partial_width_out_first, width: 10
  input :reg2dp_partial_width_out_last, width: 10
  input :reg2dp_partial_width_out_mid, width: 10
  input :reg2dp_split_num, width: 8
  input :wdma_done
  output :dat0_fifo0_rd_pd, width: 8
  input :dat0_fifo0_rd_prdy
  output :dat0_fifo0_rd_pvld
  output :dat0_fifo1_rd_pd, width: 8
  input :dat0_fifo1_rd_prdy
  output :dat0_fifo1_rd_pvld
  output :dat0_fifo2_rd_pd, width: 8
  input :dat0_fifo2_rd_prdy
  output :dat0_fifo2_rd_pvld
  output :dat0_fifo3_rd_pd, width: 8
  input :dat0_fifo3_rd_prdy
  output :dat0_fifo3_rd_pvld
  output :dat0_fifo4_rd_pd, width: 8
  input :dat0_fifo4_rd_prdy
  output :dat0_fifo4_rd_pvld
  output :dat0_fifo5_rd_pd, width: 8
  input :dat0_fifo5_rd_prdy
  output :dat0_fifo5_rd_pvld
  output :dat0_fifo6_rd_pd, width: 8
  input :dat0_fifo6_rd_prdy
  output :dat0_fifo6_rd_pvld
  output :dat0_fifo7_rd_pd, width: 8
  input :dat0_fifo7_rd_prdy
  output :dat0_fifo7_rd_pvld
  output :dp2wdma_rdy

  wire :count_b, width: 5
  wire :count_h, width: 13
  wire :count_surf, width: 10
  wire :count_w, width: 13
  wire :count_wg, width: 8
  wire :cfg_mode_split
  wire :dat_fifo_wr_prdy
  wire :dat_fifo_wr_pvld
  wire :dp2wdma_dat_pd, width: 8
  wire :is_blk_end
  wire :is_cube_end
  wire :is_first_wg
  wire :is_fspt
  wire :is_last_b
  wire :is_last_h
  wire :is_last_surf
  wire :is_last_w
  wire :is_last_wg
  wire :is_line_end
  wire :is_lspt
  wire :is_mspt
  wire :is_split_end
  wire :is_surf_end
  wire :size_of_width, width: 13
  wire :split_size_of_width, width: 10
  wire :spt_dat_accept
  wire :spt_posb, width: 5
  wire :spt_posw, width: 2
  wire :dat0_fifo0_wr_pd, width: 8
  wire :dat0_fifo0_wr_prdy
  wire :dat0_fifo0_wr_pvld
  wire :dat0_fifo1_wr_pd, width: 8
  wire :dat0_fifo1_wr_prdy
  wire :dat0_fifo1_wr_pvld
  wire :dat0_fifo2_wr_pd, width: 8
  wire :dat0_fifo2_wr_prdy
  wire :dat0_fifo2_wr_pvld
  wire :dat0_fifo3_wr_pd, width: 8
  wire :dat0_fifo3_wr_prdy
  wire :dat0_fifo3_wr_pvld
  wire :dat0_fifo4_wr_pd, width: 8
  wire :dat0_fifo4_wr_prdy
  wire :dat0_fifo4_wr_pvld
  wire :dat0_fifo5_wr_pd, width: 8
  wire :dat0_fifo5_wr_prdy
  wire :dat0_fifo5_wr_pvld
  wire :dat0_fifo6_wr_pd, width: 8
  wire :dat0_fifo6_wr_prdy
  wire :dat0_fifo6_wr_pvld
  wire :dat0_fifo7_wr_pd, width: 8
  wire :dat0_fifo7_wr_prdy
  wire :dat0_fifo7_wr_pvld

  instance :u_dat0_fifo0, NvNvdlaPdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo0, :nvdla_core_rstn]
  port [:u_dat0_fifo0, :dat_fifo_wr_prdy] => :dat0_fifo0_wr_prdy
  port :dat0_fifo0_wr_pvld => [:u_dat0_fifo0, :dat_fifo_wr_pvld]
  port :dat0_fifo0_wr_pd => [:u_dat0_fifo0, :dat_fifo_wr_pd]
  port :dat0_fifo0_rd_prdy => [:u_dat0_fifo0, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo0, :dat_fifo_rd_pvld] => :dat0_fifo0_rd_pvld
  port [:u_dat0_fifo0, :dat_fifo_rd_pd] => :dat0_fifo0_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo0, :pwrbus_ram_pd]

  instance :u_dat0_fifo1, NvNvdlaPdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo1, :nvdla_core_rstn]
  port [:u_dat0_fifo1, :dat_fifo_wr_prdy] => :dat0_fifo1_wr_prdy
  port :dat0_fifo1_wr_pvld => [:u_dat0_fifo1, :dat_fifo_wr_pvld]
  port :dat0_fifo1_wr_pd => [:u_dat0_fifo1, :dat_fifo_wr_pd]
  port :dat0_fifo1_rd_prdy => [:u_dat0_fifo1, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo1, :dat_fifo_rd_pvld] => :dat0_fifo1_rd_pvld
  port [:u_dat0_fifo1, :dat_fifo_rd_pd] => :dat0_fifo1_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo1, :pwrbus_ram_pd]

  instance :u_dat0_fifo2, NvNvdlaPdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo2, :nvdla_core_rstn]
  port [:u_dat0_fifo2, :dat_fifo_wr_prdy] => :dat0_fifo2_wr_prdy
  port :dat0_fifo2_wr_pvld => [:u_dat0_fifo2, :dat_fifo_wr_pvld]
  port :dat0_fifo2_wr_pd => [:u_dat0_fifo2, :dat_fifo_wr_pd]
  port :dat0_fifo2_rd_prdy => [:u_dat0_fifo2, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo2, :dat_fifo_rd_pvld] => :dat0_fifo2_rd_pvld
  port [:u_dat0_fifo2, :dat_fifo_rd_pd] => :dat0_fifo2_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo2, :pwrbus_ram_pd]

  instance :u_dat0_fifo3, NvNvdlaPdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo3, :nvdla_core_rstn]
  port [:u_dat0_fifo3, :dat_fifo_wr_prdy] => :dat0_fifo3_wr_prdy
  port :dat0_fifo3_wr_pvld => [:u_dat0_fifo3, :dat_fifo_wr_pvld]
  port :dat0_fifo3_wr_pd => [:u_dat0_fifo3, :dat_fifo_wr_pd]
  port :dat0_fifo3_rd_prdy => [:u_dat0_fifo3, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo3, :dat_fifo_rd_pvld] => :dat0_fifo3_rd_pvld
  port [:u_dat0_fifo3, :dat_fifo_rd_pd] => :dat0_fifo3_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo3, :pwrbus_ram_pd]

  instance :u_dat0_fifo4, NvNvdlaPdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo4, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo4, :nvdla_core_rstn]
  port [:u_dat0_fifo4, :dat_fifo_wr_prdy] => :dat0_fifo4_wr_prdy
  port :dat0_fifo4_wr_pvld => [:u_dat0_fifo4, :dat_fifo_wr_pvld]
  port :dat0_fifo4_wr_pd => [:u_dat0_fifo4, :dat_fifo_wr_pd]
  port :dat0_fifo4_rd_prdy => [:u_dat0_fifo4, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo4, :dat_fifo_rd_pvld] => :dat0_fifo4_rd_pvld
  port [:u_dat0_fifo4, :dat_fifo_rd_pd] => :dat0_fifo4_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo4, :pwrbus_ram_pd]

  instance :u_dat0_fifo5, NvNvdlaPdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo5, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo5, :nvdla_core_rstn]
  port [:u_dat0_fifo5, :dat_fifo_wr_prdy] => :dat0_fifo5_wr_prdy
  port :dat0_fifo5_wr_pvld => [:u_dat0_fifo5, :dat_fifo_wr_pvld]
  port :dat0_fifo5_wr_pd => [:u_dat0_fifo5, :dat_fifo_wr_pd]
  port :dat0_fifo5_rd_prdy => [:u_dat0_fifo5, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo5, :dat_fifo_rd_pvld] => :dat0_fifo5_rd_pvld
  port [:u_dat0_fifo5, :dat_fifo_rd_pd] => :dat0_fifo5_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo5, :pwrbus_ram_pd]

  instance :u_dat0_fifo6, NvNvdlaPdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo6, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo6, :nvdla_core_rstn]
  port [:u_dat0_fifo6, :dat_fifo_wr_prdy] => :dat0_fifo6_wr_prdy
  port :dat0_fifo6_wr_pvld => [:u_dat0_fifo6, :dat_fifo_wr_pvld]
  port :dat0_fifo6_wr_pd => [:u_dat0_fifo6, :dat_fifo_wr_pd]
  port :dat0_fifo6_rd_prdy => [:u_dat0_fifo6, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo6, :dat_fifo_rd_pvld] => :dat0_fifo6_rd_pvld
  port [:u_dat0_fifo6, :dat_fifo_rd_pd] => :dat0_fifo6_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo6, :pwrbus_ram_pd]

  instance :u_dat0_fifo7, NvNvdlaPdpWdmaDatFifo32x8
  port :nvdla_core_clk => [:u_dat0_fifo7, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dat0_fifo7, :nvdla_core_rstn]
  port [:u_dat0_fifo7, :dat_fifo_wr_prdy] => :dat0_fifo7_wr_prdy
  port :dat0_fifo7_wr_pvld => [:u_dat0_fifo7, :dat_fifo_wr_pvld]
  port :dat0_fifo7_wr_pd => [:u_dat0_fifo7, :dat_fifo_wr_pd]
  port :dat0_fifo7_rd_prdy => [:u_dat0_fifo7, :dat_fifo_rd_prdy]
  port [:u_dat0_fifo7, :dat_fifo_rd_pvld] => :dat0_fifo7_rd_pvld
  port [:u_dat0_fifo7, :dat_fifo_rd_pd] => :dat0_fifo7_rd_pd
  port :pwrbus_ram_pd => [:u_dat0_fifo7, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_wg: 0 } do
    _count_wg_1 = mux(is_cube_end, lit(0, width: 8), mux(is_split_end, (count_wg.resize(32) + lit(1, width: 32)).resize(32).resize(8), count_wg))
    count_wg <= mux(op_load, lit(0, width: 8), mux(spt_dat_accept, _count_wg_1, count_wg))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_b: 0 } do
    _count_b_2 = mux(is_blk_end, lit(0, width: 5), (count_b.resize(32) + lit(1, width: 32)).resize(32).resize(5))
    count_b <= mux(spt_dat_accept, _count_b_2, count_b)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_w: 0 } do
    _count_w_3 = mux(is_line_end, lit(0, width: 13), mux(is_blk_end, (count_w.resize(32) + lit(1, width: 32)).resize(32).resize(13), count_w))
    count_w <= mux(spt_dat_accept, _count_w_3, count_w)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_surf: 0 } do
    _count_surf_4 = mux(is_split_end, lit(0, width: 10), mux(is_surf_end, (count_surf.resize(32) + lit(1, width: 32)).resize(32).resize(10), count_surf))
    count_surf <= mux(spt_dat_accept, _count_surf_4, count_surf)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { count_h: 0 } do
    _count_h_5 = mux(is_surf_end, lit(0, width: 13), mux(is_line_end, (count_h.resize(32) + lit(1, width: 32)).resize(32).resize(13), count_h))
    count_h <= mux(spt_dat_accept, _count_h_5, count_h)
  end

  behavior do
    cfg_mode_split <= (reg2dp_split_num.resize(32) != lit(0, width: 32))
    is_blk_end <= is_last_b
    is_line_end <= (is_blk_end & is_last_w)
    is_surf_end <= (is_line_end & is_last_h)
    is_split_end <= (is_surf_end & is_last_surf)
    is_cube_end <= (is_split_end & is_last_wg)
    _split_size_of_width_6 = mux(is_lspt, reg2dp_partial_width_out_last, mux(is_mspt, reg2dp_partial_width_out_mid, lit(0, width: 10)))
    split_size_of_width <= mux(is_fspt, reg2dp_partial_width_out_first, _split_size_of_width_6)
    size_of_width <= mux(cfg_mode_split, cat(lit(0, width: 3), split_size_of_width), reg2dp_cube_out_width)
    is_last_wg <= (count_wg == reg2dp_split_num)
    is_first_wg <= (count_wg.resize(32) == lit(0, width: 32))
    is_fspt <= (cfg_mode_split & is_first_wg)
    is_lspt <= (cfg_mode_split & is_last_wg)
    is_mspt <= ((cfg_mode_split & (~is_fspt)) & (~is_lspt))
    is_last_b <= (count_b.resize(32) == lit(7, width: 32))
    is_last_w <= (count_w == size_of_width)
    is_last_surf <= (count_surf == reg2dp_cube_out_channel[12..3])
    is_last_h <= (count_h == reg2dp_cube_out_height)
    spt_posb <= count_b
    spt_posw <= lit(0, width: 2)
    dp2wdma_dat_pd <= dp2wdma_pd
    dat_fifo_wr_pvld <= dp2wdma_vld
    dp2wdma_rdy <= dat_fifo_wr_prdy
    dat0_fifo0_wr_pvld <= ((dat_fifo_wr_pvld & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(0, width: 32)))
    dat0_fifo0_wr_pd <= dp2wdma_dat_pd
    dat0_fifo1_wr_pvld <= ((dat_fifo_wr_pvld & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(1, width: 32)))
    dat0_fifo1_wr_pd <= dp2wdma_dat_pd
    dat0_fifo2_wr_pvld <= ((dat_fifo_wr_pvld & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(2, width: 32)))
    dat0_fifo2_wr_pd <= dp2wdma_dat_pd
    dat0_fifo3_wr_pvld <= ((dat_fifo_wr_pvld & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(3, width: 32)))
    dat0_fifo3_wr_pd <= dp2wdma_dat_pd
    dat0_fifo4_wr_pvld <= ((dat_fifo_wr_pvld & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(4, width: 32)))
    dat0_fifo4_wr_pd <= dp2wdma_dat_pd
    dat0_fifo5_wr_pvld <= ((dat_fifo_wr_pvld & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(5, width: 32)))
    dat0_fifo5_wr_pd <= dp2wdma_dat_pd
    dat0_fifo6_wr_pvld <= ((dat_fifo_wr_pvld & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(6, width: 32)))
    dat0_fifo6_wr_pd <= dp2wdma_dat_pd
    dat0_fifo7_wr_pvld <= ((dat_fifo_wr_pvld & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(7, width: 32)))
    dat0_fifo7_wr_pd <= dp2wdma_dat_pd
    _dat_fifo_wr_prdy_7 = ((dat0_fifo0_wr_prdy & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(0, width: 32)))
    _dat_fifo_wr_prdy_8 = ((dat0_fifo1_wr_prdy & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(1, width: 32)))
    _dat_fifo_wr_prdy_9 = ((dat0_fifo2_wr_prdy & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(2, width: 32)))
    _dat_fifo_wr_prdy_10 = ((dat0_fifo3_wr_prdy & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(3, width: 32)))
    _dat_fifo_wr_prdy_11 = ((dat0_fifo4_wr_prdy & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(4, width: 32)))
    _dat_fifo_wr_prdy_12 = ((((_dat_fifo_wr_prdy_7 | _dat_fifo_wr_prdy_8) | _dat_fifo_wr_prdy_9) | _dat_fifo_wr_prdy_10) | _dat_fifo_wr_prdy_11)
    _dat_fifo_wr_prdy_13 = ((dat0_fifo5_wr_prdy & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(5, width: 32)))
    _dat_fifo_wr_prdy_14 = ((dat0_fifo6_wr_prdy & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(6, width: 32)))
    _dat_fifo_wr_prdy_15 = ((dat0_fifo7_wr_prdy & (spt_posw.resize(32) == lit(0, width: 32))) & (spt_posb.resize(32) == lit(7, width: 32)))
    dat_fifo_wr_prdy <= (((_dat_fifo_wr_prdy_12 | _dat_fifo_wr_prdy_13) | _dat_fifo_wr_prdy_14) | _dat_fifo_wr_prdy_15)
    spt_dat_accept <= (dat_fifo_wr_pvld & dat_fifo_wr_prdy)
  end
end

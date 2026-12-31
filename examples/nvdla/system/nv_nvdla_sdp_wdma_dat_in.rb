# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/sdp/NV_NVDLA_SDP_WDMA_DAT_in.v:2 (fixed configuration)
class NvNvdlaSdpWdmaDatIn < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_SDP_WDMA_DAT_in"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :pwrbus_ram_pd, width: 32
  input :op_load
  input :cmd2dat_spt_pd, width: 15
  input :cmd2dat_spt_pvld
  output :cmd2dat_spt_prdy
  input :sdp_dp2wdma_pd, width: 64
  input :sdp_dp2wdma_valid
  output :sdp_dp2wdma_ready
  input :dfifo0_rd_prdy
  input :dfifo1_rd_prdy
  input :dfifo2_rd_prdy
  input :dfifo3_rd_prdy
  output :dfifo0_rd_pd, width: 64
  output :dfifo0_rd_pvld
  output :dfifo1_rd_pd, width: 64
  output :dfifo1_rd_pvld
  output :dfifo2_rd_pd, width: 64
  output :dfifo2_rd_pvld
  output :dfifo3_rd_pd, width: 64
  output :dfifo3_rd_pvld
  input :reg2dp_batch_number, width: 5
  input :reg2dp_winograd
  input :reg2dp_height, width: 13
  input :reg2dp_width, width: 13
  input :reg2dp_proc_precision, width: 2
  input :reg2dp_out_precision, width: 2
  output :dp2reg_status_nan_output_num, width: 32

  wire :cfg_di_8
  wire :cfg_do_16
  wire :cfg_do_8
  wire :cfg_do_fp16
  wire :cfg_do_int16
  wire :cfg_mode_1x1_pack
  wire :cfg_mode_batch
  wire :cfg_mode_winograd
  wire :dp2wdma_data, width: 64
  wire :dp2wdma_data_16, width: 64
  wire :dp2wdma_data_8, width: 64
  wire :cmd2dat_spt_odd
  wire :cmd2dat_spt_size, width: 14
  wire :spt_size, width: 14
  wire :spt_vld
  wire :spt_rdy
  wire :in_dat_accept
  wire :in_dat_rdy
  wire :is_last_beat
  wire :beat_count, width: 14
  wire :dfifo0_wr_pd, width: 64
  wire :dfifo0_wr_prdy
  wire :dfifo0_wr_pvld
  wire :dfifo0_wr_rdy
  wire :dfifo1_wr_pd, width: 64
  wire :dfifo1_wr_prdy
  wire :dfifo1_wr_pvld
  wire :dfifo1_wr_rdy
  wire :dfifo2_wr_pd, width: 64
  wire :dfifo2_wr_prdy
  wire :dfifo2_wr_pvld
  wire :dfifo2_wr_rdy
  wire :dfifo3_wr_pd, width: 64
  wire :dfifo3_wr_prdy
  wire :dfifo3_wr_pvld
  wire :dfifo3_wr_rdy
  wire :dfifo0_wr_en
  wire :dfifo1_wr_en
  wire :dfifo2_wr_en
  wire :dfifo3_wr_en
  wire :u_dfifo0_dfifo_rd_pd, width: 64
  wire :u_dfifo1_dfifo_rd_pd, width: 64
  wire :u_dfifo2_dfifo_rd_pd, width: 64
  wire :u_dfifo3_dfifo_rd_pd, width: 64

  instance :u_dfifo0, NvNvdlaSdpWdmaDatInDfifo
  port :nvdla_core_clk => [:u_dfifo0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo0, :nvdla_core_rstn]
  port [:u_dfifo0, :dfifo_wr_prdy] => :dfifo0_wr_prdy
  port :dfifo0_wr_pvld => [:u_dfifo0, :dfifo_wr_pvld]
  port :dfifo0_wr_pd => [:u_dfifo0, :dfifo_wr_pd]
  port :dfifo0_rd_prdy => [:u_dfifo0, :dfifo_rd_prdy]
  port [:u_dfifo0, :dfifo_rd_pvld] => :dfifo0_rd_pvld
  port [:u_dfifo0, :dfifo_rd_pd] => :u_dfifo0_dfifo_rd_pd

  instance :u_dfifo1, NvNvdlaSdpWdmaDatInDfifo
  port :nvdla_core_clk => [:u_dfifo1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo1, :nvdla_core_rstn]
  port [:u_dfifo1, :dfifo_wr_prdy] => :dfifo1_wr_prdy
  port :dfifo1_wr_pvld => [:u_dfifo1, :dfifo_wr_pvld]
  port :dfifo1_wr_pd => [:u_dfifo1, :dfifo_wr_pd]
  port :dfifo1_rd_prdy => [:u_dfifo1, :dfifo_rd_prdy]
  port [:u_dfifo1, :dfifo_rd_pvld] => :dfifo1_rd_pvld
  port [:u_dfifo1, :dfifo_rd_pd] => :u_dfifo1_dfifo_rd_pd

  instance :u_dfifo2, NvNvdlaSdpWdmaDatInDfifo
  port :nvdla_core_clk => [:u_dfifo2, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo2, :nvdla_core_rstn]
  port [:u_dfifo2, :dfifo_wr_prdy] => :dfifo2_wr_prdy
  port :dfifo2_wr_pvld => [:u_dfifo2, :dfifo_wr_pvld]
  port :dfifo2_wr_pd => [:u_dfifo2, :dfifo_wr_pd]
  port :dfifo2_rd_prdy => [:u_dfifo2, :dfifo_rd_prdy]
  port [:u_dfifo2, :dfifo_rd_pvld] => :dfifo2_rd_pvld
  port [:u_dfifo2, :dfifo_rd_pd] => :u_dfifo2_dfifo_rd_pd

  instance :u_dfifo3, NvNvdlaSdpWdmaDatInDfifo
  port :nvdla_core_clk => [:u_dfifo3, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dfifo3, :nvdla_core_rstn]
  port [:u_dfifo3, :dfifo_wr_prdy] => :dfifo3_wr_prdy
  port :dfifo3_wr_pvld => [:u_dfifo3, :dfifo_wr_pvld]
  port :dfifo3_wr_pd => [:u_dfifo3, :dfifo_wr_pd]
  port :dfifo3_rd_prdy => [:u_dfifo3, :dfifo_rd_prdy]
  port [:u_dfifo3, :dfifo_rd_pvld] => :dfifo3_rd_pvld
  port [:u_dfifo3, :dfifo_rd_pd] => :u_dfifo3_dfifo_rd_pd

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { spt_vld: 0 } do
    spt_vld <= mux((cmd2dat_spt_prdy == lit(1, width: 1)), cmd2dat_spt_pvld, spt_vld)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { beat_count: 0 } do
    _beat_count_1 = mux(is_last_beat, lit(0, width: 14), (beat_count.resize(32) + lit(1, width: 32)).resize(32).resize(14))
    beat_count <= mux(in_dat_accept, _beat_count_1, beat_count)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { spt_size: 0 } do
    spt_size <= mux(((cmd2dat_spt_pvld & cmd2dat_spt_prdy) == lit(1, width: 1)), cmd2dat_spt_size, spt_size)
  end

  behavior do
    cfg_mode_batch <= (reg2dp_batch_number.resize(32) != lit(0, width: 32))
    cfg_mode_winograd <= (reg2dp_winograd == lit(1, width: 1))
    cfg_mode_1x1_pack <= ((reg2dp_width.resize(32) == lit(0, width: 32)) & (reg2dp_height.resize(32) == lit(0, width: 32)))
    cfg_di_8 <= (reg2dp_proc_precision.resize(32) == lit(0, width: 32))
    cfg_do_8 <= (reg2dp_out_precision.resize(32) == lit(0, width: 32))
    cfg_do_int16 <= (reg2dp_out_precision.resize(32) == lit(1, width: 32))
    cfg_do_fp16 <= (reg2dp_out_precision.resize(32) == lit(2, width: 32))
    cfg_do_16 <= (cfg_do_int16 | cfg_do_fp16)
    dp2wdma_data <= sdp_dp2wdma_pd
    dp2wdma_data_16 <= dp2wdma_data
    dp2wdma_data_8 <= dp2wdma_data
    dp2reg_status_nan_output_num <= lit(0, width: 32)
    sdp_dp2wdma_ready <= in_dat_rdy
    spt_rdy <= (in_dat_accept & is_last_beat)
    cmd2dat_spt_size <= cmd2dat_spt_pd[13..0]
    cmd2dat_spt_odd <= cmd2dat_spt_pd[14]
    cmd2dat_spt_prdy <= (spt_rdy | (~spt_vld))
    is_last_beat <= (beat_count == spt_size)
    in_dat_rdy <= (((dfifo0_wr_rdy & dfifo1_wr_rdy) & dfifo2_wr_rdy) & dfifo3_wr_rdy)
    _in_dat_accept_2 = (((dfifo0_wr_pvld & dfifo0_wr_prdy) | (dfifo1_wr_pvld & dfifo1_wr_prdy)) | (dfifo2_wr_pvld & dfifo2_wr_prdy))
    in_dat_accept <= (_in_dat_accept_2 | (dfifo3_wr_pvld & dfifo3_wr_prdy))
    dfifo0_wr_en <= (beat_count[1..0] == lit(0, width: 2))
    dfifo1_wr_en <= (beat_count[1..0] == lit(1, width: 2))
    dfifo2_wr_en <= (beat_count[1..0] == lit(2, width: 2))
    dfifo3_wr_en <= (beat_count[1..0] == lit(3, width: 2))
    dfifo0_wr_pvld <= (sdp_dp2wdma_valid & dfifo0_wr_en)
    dfifo0_wr_rdy <= mux(dfifo0_wr_en, dfifo0_wr_prdy, lit(1, width: 1))
    dfifo0_wr_pd <= dp2wdma_data
    dfifo1_wr_pvld <= (sdp_dp2wdma_valid & dfifo1_wr_en)
    dfifo1_wr_rdy <= mux(dfifo1_wr_en, dfifo1_wr_prdy, lit(1, width: 1))
    dfifo1_wr_pd <= dp2wdma_data
    dfifo2_wr_pvld <= (sdp_dp2wdma_valid & dfifo2_wr_en)
    dfifo2_wr_rdy <= mux(dfifo2_wr_en, dfifo2_wr_prdy, lit(1, width: 1))
    dfifo2_wr_pd <= dp2wdma_data
    dfifo3_wr_pvld <= (sdp_dp2wdma_valid & dfifo3_wr_en)
    dfifo3_wr_rdy <= mux(dfifo3_wr_en, dfifo3_wr_prdy, lit(1, width: 1))
    dfifo3_wr_pd <= dp2wdma_data
    dfifo0_rd_pd <= u_dfifo0_dfifo_rd_pd
    dfifo1_rd_pd <= u_dfifo1_dfifo_rd_pd
    dfifo2_rd_pd <= u_dfifo2_dfifo_rd_pd
    dfifo3_rd_pd <= u_dfifo3_dfifo_rd_pd
  end
end

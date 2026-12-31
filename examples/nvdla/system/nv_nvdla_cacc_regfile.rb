# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cacc/NV_NVDLA_CACC_regfile.v:2 (fixed configuration)
class NvNvdlaCaccRegfile < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CACC_regfile"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :csb2cacc_req_pd, width: 63
  input :csb2cacc_req_pvld
  input :dp2reg_done
  input :dp2reg_sat_count, width: 32
  output :cacc2csb_resp_pd, width: 34
  output :cacc2csb_resp_valid
  output :csb2cacc_req_prdy
  output :reg2dp_batches, width: 5
  output :reg2dp_clip_truncate, width: 5
  output :reg2dp_conv_mode
  output :reg2dp_cya, width: 32
  output :reg2dp_dataout_addr, width: 32
  output :reg2dp_dataout_channel, width: 13
  output :reg2dp_dataout_height, width: 13
  output :reg2dp_dataout_width, width: 13
  output :reg2dp_line_packed
  output :reg2dp_line_stride, width: 24
  output :reg2dp_op_en
  output :reg2dp_proc_precision, width: 2
  output :reg2dp_surf_packed
  output :reg2dp_surf_stride, width: 24
  output :slcg_op_en, width: 7

  wire :csb_rresp_error
  wire :csb_rresp_pd_w, width: 34
  wire :csb_rresp_rdat, width: 32
  wire :csb_wresp_error
  wire :csb_wresp_pd_w, width: 34
  wire :csb_wresp_rdat, width: 32
  wire :d0_reg_offset, width: 24
  wire :d0_reg_rd_data, width: 32
  wire :d0_reg_wr_data, width: 32
  wire :d0_reg_wr_en
  wire :d1_reg_offset, width: 24
  wire :d1_reg_rd_data, width: 32
  wire :d1_reg_wr_data, width: 32
  wire :d1_reg_wr_en
  wire :dp2reg_consumer_w
  wire :reg2dp_d0_batches, width: 5
  wire :reg2dp_d0_clip_truncate, width: 5
  wire :reg2dp_d0_conv_mode
  wire :reg2dp_d0_cya, width: 32
  wire :reg2dp_d0_dataout_addr, width: 32
  wire :reg2dp_d0_dataout_channel, width: 13
  wire :reg2dp_d0_dataout_height, width: 13
  wire :reg2dp_d0_dataout_width, width: 13
  wire :reg2dp_d0_line_packed
  wire :reg2dp_d0_line_stride, width: 24
  wire :reg2dp_d0_op_en_trigger
  wire :reg2dp_d0_proc_precision, width: 2
  wire :reg2dp_d0_surf_packed
  wire :reg2dp_d0_surf_stride, width: 24
  wire :reg2dp_d1_batches, width: 5
  wire :reg2dp_d1_clip_truncate, width: 5
  wire :reg2dp_d1_conv_mode
  wire :reg2dp_d1_cya, width: 32
  wire :reg2dp_d1_dataout_addr, width: 32
  wire :reg2dp_d1_dataout_channel, width: 13
  wire :reg2dp_d1_dataout_height, width: 13
  wire :reg2dp_d1_dataout_width, width: 13
  wire :reg2dp_d1_line_packed
  wire :reg2dp_d1_line_stride, width: 24
  wire :reg2dp_d1_op_en_trigger
  wire :reg2dp_d1_proc_precision, width: 2
  wire :reg2dp_d1_surf_packed
  wire :reg2dp_d1_surf_stride, width: 24
  wire :reg2dp_op_en_reg_w, width: 3
  wire :reg2dp_producer
  wire :reg_offset, width: 24
  wire :reg_rd_data, width: 32
  wire :reg_rd_en
  wire :reg_wr_data, width: 32
  wire :reg_wr_en
  wire :req_addr, width: 22
  wire :req_level, width: 2
  wire :req_nposted
  wire :req_srcpriv
  wire :req_wdat, width: 32
  wire :req_wrbe, width: 4
  wire :req_write
  wire :s_reg_offset, width: 24
  wire :s_reg_rd_data, width: 32
  wire :s_reg_wr_data, width: 32
  wire :s_reg_wr_en
  wire :select_d0
  wire :select_d1
  wire :select_s
  wire :slcg_op_en_d0, width: 7
  wire :dp2reg_consumer
  wire :dp2reg_d0_clr
  wire :dp2reg_d0_reg
  wire :dp2reg_d0_sat_count, width: 32
  wire :dp2reg_d0_sat_count_w, width: 32
  wire :dp2reg_d0_set
  wire :dp2reg_d1_clr
  wire :dp2reg_d1_reg
  wire :dp2reg_d1_sat_count, width: 32
  wire :dp2reg_d1_sat_count_w, width: 32
  wire :dp2reg_d1_set
  wire :dp2reg_status_0, width: 2
  wire :dp2reg_status_1, width: 2
  wire :reg2dp_d0_op_en
  wire :reg2dp_d0_op_en_w
  wire :reg2dp_d1_op_en
  wire :reg2dp_d1_op_en_w
  wire :reg2dp_op_en_ori
  wire :reg2dp_op_en_reg, width: 3
  wire :req_pd, width: 63
  wire :req_pvld
  wire :slcg_op_en_d1, width: 7
  wire :slcg_op_en_d2, width: 7
  wire :slcg_op_en_d3, width: 7
  wire :u_single_reg_reg_rd_data, width: 32
  wire :u_single_reg_reg_offset, width: 12
  wire :u_dual_reg_d0_reg_rd_data, width: 32
  wire :u_dual_reg_d0_reg_offset, width: 12
  wire :u_dual_reg_d0_batches, width: 5
  wire :u_dual_reg_d0_clip_truncate, width: 5
  wire :u_dual_reg_d0_cya, width: 32
  wire :u_dual_reg_d0_dataout_addr, width: 32
  wire :u_dual_reg_d0_dataout_height, width: 13
  wire :u_dual_reg_d0_dataout_width, width: 13
  wire :u_dual_reg_d0_dataout_channel, width: 13
  wire :u_dual_reg_d0_line_stride, width: 24
  wire :u_dual_reg_d0_proc_precision, width: 2
  wire :u_dual_reg_d0_surf_stride, width: 24
  wire :u_dual_reg_d1_reg_rd_data, width: 32
  wire :u_dual_reg_d1_reg_offset, width: 12
  wire :u_dual_reg_d1_batches, width: 5
  wire :u_dual_reg_d1_clip_truncate, width: 5
  wire :u_dual_reg_d1_cya, width: 32
  wire :u_dual_reg_d1_dataout_addr, width: 32
  wire :u_dual_reg_d1_dataout_height, width: 13
  wire :u_dual_reg_d1_dataout_width, width: 13
  wire :u_dual_reg_d1_dataout_channel, width: 13
  wire :u_dual_reg_d1_line_stride, width: 24
  wire :u_dual_reg_d1_proc_precision, width: 2
  wire :u_dual_reg_d1_surf_stride, width: 24

  instance :u_single_reg, NvNvdlaCaccSingleReg
  port [:u_single_reg, :reg_rd_data] => :u_single_reg_reg_rd_data
  port :u_single_reg_reg_offset => [:u_single_reg, :reg_offset]
  port :s_reg_wr_data => [:u_single_reg, :reg_wr_data]
  port :s_reg_wr_en => [:u_single_reg, :reg_wr_en]
  port :nvdla_core_clk => [:u_single_reg, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_single_reg, :nvdla_core_rstn]
  port [:u_single_reg, :producer] => :reg2dp_producer
  port :dp2reg_consumer => [:u_single_reg, :consumer]
  port :dp2reg_status_0 => [:u_single_reg, :status_0]
  port :dp2reg_status_1 => [:u_single_reg, :status_1]

  instance :u_dual_reg_d0, NvNvdlaCaccDualReg
  port [:u_dual_reg_d0, :reg_rd_data] => :u_dual_reg_d0_reg_rd_data
  port :u_dual_reg_d0_reg_offset => [:u_dual_reg_d0, :reg_offset]
  port :d0_reg_wr_data => [:u_dual_reg_d0, :reg_wr_data]
  port :d0_reg_wr_en => [:u_dual_reg_d0, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d0, :nvdla_core_rstn]
  port [:u_dual_reg_d0, :batches] => :u_dual_reg_d0_batches
  port [:u_dual_reg_d0, :clip_truncate] => :u_dual_reg_d0_clip_truncate
  port [:u_dual_reg_d0, :cya] => :u_dual_reg_d0_cya
  port [:u_dual_reg_d0, :dataout_addr] => :u_dual_reg_d0_dataout_addr
  port [:u_dual_reg_d0, :line_packed] => :reg2dp_d0_line_packed
  port [:u_dual_reg_d0, :surf_packed] => :reg2dp_d0_surf_packed
  port [:u_dual_reg_d0, :dataout_height] => :u_dual_reg_d0_dataout_height
  port [:u_dual_reg_d0, :dataout_width] => :u_dual_reg_d0_dataout_width
  port [:u_dual_reg_d0, :dataout_channel] => :u_dual_reg_d0_dataout_channel
  port [:u_dual_reg_d0, :line_stride] => :u_dual_reg_d0_line_stride
  port [:u_dual_reg_d0, :conv_mode] => :reg2dp_d0_conv_mode
  port [:u_dual_reg_d0, :proc_precision] => :u_dual_reg_d0_proc_precision
  port [:u_dual_reg_d0, :op_en_trigger] => :reg2dp_d0_op_en_trigger
  port [:u_dual_reg_d0, :surf_stride] => :u_dual_reg_d0_surf_stride
  port :reg2dp_d0_op_en => [:u_dual_reg_d0, :op_en]
  port :dp2reg_d0_sat_count => [:u_dual_reg_d0, :sat_count]

  instance :u_dual_reg_d1, NvNvdlaCaccDualReg
  port [:u_dual_reg_d1, :reg_rd_data] => :u_dual_reg_d1_reg_rd_data
  port :u_dual_reg_d1_reg_offset => [:u_dual_reg_d1, :reg_offset]
  port :d1_reg_wr_data => [:u_dual_reg_d1, :reg_wr_data]
  port :d1_reg_wr_en => [:u_dual_reg_d1, :reg_wr_en]
  port :nvdla_core_clk => [:u_dual_reg_d1, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_dual_reg_d1, :nvdla_core_rstn]
  port [:u_dual_reg_d1, :batches] => :u_dual_reg_d1_batches
  port [:u_dual_reg_d1, :clip_truncate] => :u_dual_reg_d1_clip_truncate
  port [:u_dual_reg_d1, :cya] => :u_dual_reg_d1_cya
  port [:u_dual_reg_d1, :dataout_addr] => :u_dual_reg_d1_dataout_addr
  port [:u_dual_reg_d1, :line_packed] => :reg2dp_d1_line_packed
  port [:u_dual_reg_d1, :surf_packed] => :reg2dp_d1_surf_packed
  port [:u_dual_reg_d1, :dataout_height] => :u_dual_reg_d1_dataout_height
  port [:u_dual_reg_d1, :dataout_width] => :u_dual_reg_d1_dataout_width
  port [:u_dual_reg_d1, :dataout_channel] => :u_dual_reg_d1_dataout_channel
  port [:u_dual_reg_d1, :line_stride] => :u_dual_reg_d1_line_stride
  port [:u_dual_reg_d1, :conv_mode] => :reg2dp_d1_conv_mode
  port [:u_dual_reg_d1, :proc_precision] => :u_dual_reg_d1_proc_precision
  port [:u_dual_reg_d1, :op_en_trigger] => :reg2dp_d1_op_en_trigger
  port [:u_dual_reg_d1, :surf_stride] => :u_dual_reg_d1_surf_stride
  port :reg2dp_d1_op_en => [:u_dual_reg_d1, :op_en]
  port :dp2reg_d1_sat_count => [:u_dual_reg_d1, :sat_count]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_consumer: 0 } do
    dp2reg_consumer <= case_expr(dp2reg_done, {
      1 => dp2reg_consumer_w,
      0 => dp2reg_consumer
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_d0_op_en: 0 } do
    reg2dp_d0_op_en <= reg2dp_d0_op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_d1_op_en: 0 } do
    reg2dp_d1_op_en <= reg2dp_d1_op_en_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_op_en_reg: 0 } do
    reg2dp_op_en_reg <= reg2dp_op_en_reg_w
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d1: 0 } do
    slcg_op_en_d1 <= slcg_op_en_d0
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d2: 0 } do
    slcg_op_en_d2 <= slcg_op_en_d1
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { slcg_op_en_d3: 0 } do
    slcg_op_en_d3 <= slcg_op_en_d2
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pvld: 0 } do
    req_pvld <= csb2cacc_req_pvld
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { req_pd: 0 } do
    req_pd <= case_expr(csb2cacc_req_pvld, {
      1 => csb2cacc_req_pd,
      0 => req_pd
    }, default: lit(0, width: 63), width: 63)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cacc2csb_resp_pd: 0 } do
    cacc2csb_resp_pd <= mux(reg_rd_en, csb_rresp_pd_w, mux((reg_wr_en & req_nposted), csb_wresp_pd_w, cacc2csb_resp_pd))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cacc2csb_resp_valid: 0 } do
    cacc2csb_resp_valid <= ((reg_wr_en & req_nposted) | reg_rd_en)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_sat_count: 0 } do
    dp2reg_d0_sat_count <= case_expr(dp2reg_d0_reg, {
      1 => dp2reg_d0_sat_count_w,
      0 => dp2reg_d0_sat_count
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_sat_count: 0 } do
    dp2reg_d1_sat_count <= case_expr(dp2reg_d1_reg, {
      1 => dp2reg_d1_sat_count_w,
      0 => dp2reg_d1_sat_count
    }, default: lit(0, width: 32), width: 32)
  end

  behavior do
    dp2reg_consumer_w <= (~dp2reg_consumer)
    dp2reg_status_0 <= mux((reg2dp_d0_op_en == lit(0, width: 1)), lit(0, width: 2), mux((dp2reg_consumer == lit(1, width: 1)), lit(2, width: 2), lit(1, width: 2)))
    dp2reg_status_1 <= mux((reg2dp_d1_op_en == lit(0, width: 1)), lit(0, width: 2), mux((dp2reg_consumer == lit(0, width: 1)), lit(2, width: 2), lit(1, width: 2)))
    reg2dp_d0_op_en_w <= mux(((~reg2dp_d0_op_en) & reg2dp_d0_op_en_trigger), reg_wr_data[0], mux((dp2reg_done & (dp2reg_consumer == lit(0, width: 1))), lit(0, width: 1), reg2dp_d0_op_en))
    reg2dp_d1_op_en_w <= mux(((~reg2dp_d1_op_en) & reg2dp_d1_op_en_trigger), reg_wr_data[0], mux((dp2reg_done & (dp2reg_consumer == lit(1, width: 1))), lit(0, width: 1), reg2dp_d1_op_en))
    reg2dp_op_en_ori <= mux(dp2reg_consumer, reg2dp_d1_op_en, reg2dp_d0_op_en)
    reg2dp_op_en_reg_w <= mux(dp2reg_done, lit(0, width: 3), cat(reg2dp_op_en_reg[1..0], reg2dp_op_en_ori))
    reg2dp_op_en <= reg2dp_op_en_reg[2]
    slcg_op_en_d0 <= reg2dp_op_en_ori.replicate(7)
    slcg_op_en <= slcg_op_en_d3
    select_s <= (reg_offset[11..0].resize(32) < lit(8, width: 32))
    select_d0 <= (reg_offset[11..0].resize(32).uge(lit(8, width: 32)) & (reg2dp_producer == lit(0, width: 1)))
    select_d1 <= (reg_offset[11..0].resize(32).uge(lit(8, width: 32)) & (reg2dp_producer == lit(1, width: 1)))
    s_reg_wr_en <= (reg_wr_en & select_s)
    d0_reg_wr_en <= ((reg_wr_en & select_d0) & (~reg2dp_d0_op_en))
    d1_reg_wr_en <= ((reg_wr_en & select_d1) & (~reg2dp_d1_op_en))
    s_reg_offset <= reg_offset
    d0_reg_offset <= reg_offset
    d1_reg_offset <= reg_offset
    s_reg_wr_data <= reg_wr_data
    d0_reg_wr_data <= reg_wr_data
    d1_reg_wr_data <= reg_wr_data
    reg_rd_data <= (((select_s.replicate(32) & s_reg_rd_data) | (select_d0.replicate(32) & d0_reg_rd_data)) | (select_d1.replicate(32) & d1_reg_rd_data))
    req_addr <= req_pd[21..0]
    req_wdat <= req_pd[53..22]
    req_write <= req_pd[54]
    req_nposted <= req_pd[55]
    req_srcpriv <= req_pd[56]
    req_wrbe <= req_pd[60..57]
    req_level <= req_pd[62..61]
    csb2cacc_req_prdy <= lit(1, width: 1)
    reg_offset <= cat(req_addr, lit(0, width: 2))
    reg_wr_data <= req_wdat
    reg_wr_en <= (req_pvld & req_write)
    reg_rd_en <= (req_pvld & (~req_write))
    csb_rresp_rdat <= reg_rd_data
    csb_rresp_error <= lit(0, width: 1)
    csb_wresp_rdat <= lit(0, width: 32)
    csb_wresp_error <= lit(0, width: 1)
    reg2dp_batches <= mux(dp2reg_consumer, reg2dp_d1_batches, reg2dp_d0_batches)
    reg2dp_clip_truncate <= mux(dp2reg_consumer, reg2dp_d1_clip_truncate, reg2dp_d0_clip_truncate)
    reg2dp_cya <= mux(dp2reg_consumer, reg2dp_d1_cya, reg2dp_d0_cya)
    reg2dp_dataout_addr <= mux(dp2reg_consumer, reg2dp_d1_dataout_addr, reg2dp_d0_dataout_addr)
    reg2dp_line_packed <= mux(dp2reg_consumer, reg2dp_d1_line_packed, reg2dp_d0_line_packed)
    reg2dp_surf_packed <= mux(dp2reg_consumer, reg2dp_d1_surf_packed, reg2dp_d0_surf_packed)
    reg2dp_dataout_height <= mux(dp2reg_consumer, reg2dp_d1_dataout_height, reg2dp_d0_dataout_height)
    reg2dp_dataout_width <= mux(dp2reg_consumer, reg2dp_d1_dataout_width, reg2dp_d0_dataout_width)
    reg2dp_dataout_channel <= mux(dp2reg_consumer, reg2dp_d1_dataout_channel, reg2dp_d0_dataout_channel)
    reg2dp_line_stride <= mux(dp2reg_consumer, reg2dp_d1_line_stride, reg2dp_d0_line_stride)
    reg2dp_conv_mode <= mux(dp2reg_consumer, reg2dp_d1_conv_mode, reg2dp_d0_conv_mode)
    reg2dp_proc_precision <= mux(dp2reg_consumer, reg2dp_d1_proc_precision, reg2dp_d0_proc_precision)
    reg2dp_surf_stride <= mux(dp2reg_consumer, reg2dp_d1_surf_stride, reg2dp_d0_surf_stride)
    dp2reg_d0_set <= (reg2dp_d0_op_en & (~reg2dp_d0_op_en_w))
    dp2reg_d0_clr <= ((~reg2dp_d0_op_en) & reg2dp_d0_op_en_w)
    dp2reg_d0_reg <= (reg2dp_d0_op_en ^ reg2dp_d0_op_en_w)
    dp2reg_d1_set <= (reg2dp_d1_op_en & (~reg2dp_d1_op_en_w))
    dp2reg_d1_clr <= ((~reg2dp_d1_op_en) & reg2dp_d1_op_en_w)
    dp2reg_d1_reg <= (reg2dp_d1_op_en ^ reg2dp_d1_op_en_w)
    dp2reg_d0_sat_count_w <= mux(dp2reg_d0_set, dp2reg_sat_count, mux(dp2reg_d0_clr, lit(0, width: 32), dp2reg_d0_sat_count))
    dp2reg_d1_sat_count_w <= mux(dp2reg_d1_set, dp2reg_sat_count, mux(dp2reg_d1_clr, lit(0, width: 32), dp2reg_d1_sat_count))
    s_reg_rd_data <= u_single_reg_reg_rd_data
    u_single_reg_reg_offset <= s_reg_offset[11..0]
    d0_reg_rd_data <= u_dual_reg_d0_reg_rd_data
    u_dual_reg_d0_reg_offset <= d0_reg_offset[11..0]
    reg2dp_d0_batches <= u_dual_reg_d0_batches
    reg2dp_d0_clip_truncate <= u_dual_reg_d0_clip_truncate
    reg2dp_d0_cya <= u_dual_reg_d0_cya
    reg2dp_d0_dataout_addr <= u_dual_reg_d0_dataout_addr
    reg2dp_d0_dataout_height <= u_dual_reg_d0_dataout_height
    reg2dp_d0_dataout_width <= u_dual_reg_d0_dataout_width
    reg2dp_d0_dataout_channel <= u_dual_reg_d0_dataout_channel
    reg2dp_d0_line_stride <= u_dual_reg_d0_line_stride
    reg2dp_d0_proc_precision <= u_dual_reg_d0_proc_precision
    reg2dp_d0_surf_stride <= u_dual_reg_d0_surf_stride
    d1_reg_rd_data <= u_dual_reg_d1_reg_rd_data
    u_dual_reg_d1_reg_offset <= d1_reg_offset[11..0]
    reg2dp_d1_batches <= u_dual_reg_d1_batches
    reg2dp_d1_clip_truncate <= u_dual_reg_d1_clip_truncate
    reg2dp_d1_cya <= u_dual_reg_d1_cya
    reg2dp_d1_dataout_addr <= u_dual_reg_d1_dataout_addr
    reg2dp_d1_dataout_height <= u_dual_reg_d1_dataout_height
    reg2dp_d1_dataout_width <= u_dual_reg_d1_dataout_width
    reg2dp_d1_dataout_channel <= u_dual_reg_d1_dataout_channel
    reg2dp_d1_line_stride <= u_dual_reg_d1_line_stride
    reg2dp_d1_proc_precision <= u_dual_reg_d1_proc_precision
    reg2dp_d1_surf_stride <= u_dual_reg_d1_surf_stride
    csb_rresp_pd_w <= cat(lit(0, width: 1), csb_rresp_error, csb_rresp_rdat)
    csb_wresp_pd_w <= cat(lit(1, width: 1), csb_wresp_error, csb_wresp_rdat)
  end
end

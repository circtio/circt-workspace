# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_intp.v:2 (fixed configuration)
class NvNvdlaCdpDpIntp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_intp"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :dp2reg_done
  input :intp2mul_prdy
  input :lut2intp_X_data_00, width: 32
  input :lut2intp_X_data_00_17b, width: 17
  input :lut2intp_X_data_01, width: 32
  input :lut2intp_X_info_0, width: 20
  input :lut2intp_X_sel
  input :lut2intp_Y_sel
  input :lut2intp_pvld
  input :pwrbus_ram_pd, width: 32
  input :reg2dp_lut_le_end_high, width: 6
  input :reg2dp_lut_le_end_low, width: 32
  input :reg2dp_lut_le_function
  input :reg2dp_lut_le_index_offset, width: 8
  input :reg2dp_lut_le_slope_oflow_scale, width: 16
  input :reg2dp_lut_le_slope_oflow_shift, width: 5
  input :reg2dp_lut_le_slope_uflow_scale, width: 16
  input :reg2dp_lut_le_slope_uflow_shift, width: 5
  input :reg2dp_lut_le_start_high, width: 6
  input :reg2dp_lut_le_start_low, width: 32
  input :reg2dp_lut_lo_end_high, width: 6
  input :reg2dp_lut_lo_end_low, width: 32
  input :reg2dp_lut_lo_slope_oflow_scale, width: 16
  input :reg2dp_lut_lo_slope_oflow_shift, width: 5
  input :reg2dp_lut_lo_slope_uflow_scale, width: 16
  input :reg2dp_lut_lo_slope_uflow_shift, width: 5
  input :reg2dp_lut_lo_start_high, width: 6
  input :reg2dp_lut_lo_start_low, width: 32
  input :reg2dp_sqsum_bypass
  input :sync2itp_pd, width: 21
  input :sync2itp_pvld
  output :dp2reg_d0_perf_lut_hybrid, width: 32
  output :dp2reg_d0_perf_lut_le_hit, width: 32
  output :dp2reg_d0_perf_lut_lo_hit, width: 32
  output :dp2reg_d0_perf_lut_oflow, width: 32
  output :dp2reg_d0_perf_lut_uflow, width: 32
  output :dp2reg_d1_perf_lut_hybrid, width: 32
  output :dp2reg_d1_perf_lut_le_hit, width: 32
  output :dp2reg_d1_perf_lut_lo_hit, width: 32
  output :dp2reg_d1_perf_lut_oflow, width: 32
  output :dp2reg_d1_perf_lut_uflow, width: 32
  output :intp2mul_pd_0, width: 17
  output :intp2mul_pvld
  output :lut2intp_prdy
  output :sync2itp_prdy

  wire :X_exp
  wire :Xinterp_in0_pd_0, width: 39
  wire :Xinterp_in1_pd_0, width: 38
  wire :Xinterp_in_pd_0, width: 17
  wire :Xinterp_in_scale_0, width: 17
  wire :Xinterp_in_shift_0, width: 6
  wire :both_hybrid_counter, width: 32
  wire :both_hybrid_flag
  wire :both_of_counter, width: 32
  wire :both_of_flag
  wire :both_uf_counter, width: 32
  wire :both_uf_flag
  wire :intp_pvld_d
  wire :ip2mul_pd_0, width: 17
  wire :layer_flg
  wire :lut_le_max, width: 38
  wire :lut_le_min, width: 39
  wire :lut_lo_max, width: 38
  wire :lut_lo_min, width: 38
  wire :only_le_hit
  wire :only_le_hit_counter, width: 32
  wire :only_lo_hit
  wire :only_lo_hit_counter, width: 32
  wire :reg2dp_lut_le_slope_oflow_scale_sync, width: 16
  wire :reg2dp_lut_le_slope_oflow_shift_sync, width: 5
  wire :reg2dp_lut_le_slope_uflow_scale_sync, width: 16
  wire :reg2dp_lut_le_slope_uflow_shift_sync, width: 5
  wire :reg2dp_lut_lo_slope_oflow_scale_sync, width: 16
  wire :reg2dp_lut_lo_slope_oflow_shift_sync, width: 5
  wire :reg2dp_lut_lo_slope_uflow_scale_sync, width: 16
  wire :reg2dp_lut_lo_slope_uflow_shift_sync, width: 5
  wire :sqsum_bypass_enable
  wire :X_info_0, width: 2
  wire :X_oflow_0
  wire :X_uflow_0
  wire :Y_info_0, width: 2
  wire :Y_oflow_0
  wire :Y_uflow_0
  wire :Xinterp_out_pd_0, width: 17
  wire :hit_in1_pd_0, width: 38
  wire :Xinterp_in_rdy
  wire :Xinterp_in_vld
  wire :Xinterp_out_rdy
  wire :Xinterp_out_vld
  wire :both_hybrid_counter_nxt, width: 32
  wire :both_hybrid_ele, width: 4
  wire :both_of_counter_nxt, width: 32
  wire :both_of_ele, width: 4
  wire :both_uf_counter_nxt, width: 32
  wire :both_uf_ele, width: 4
  wire :dat_info_in, width: 4
  wire :info_Xin_pd, width: 2
  wire :info_Yin_pd, width: 2
  wire :info_in_pd, width: 4
  wire :info_in_rdy
  wire :info_in_vld
  wire :info_o_pd, width: 4
  wire :info_o_rdy
  wire :info_o_vld
  wire :intp_in_prdy
  wire :intp_in_pvld
  wire :intp_prdy
  wire :intp_prdy_d
  wire :intp_pvld
  wire :ip2mul_pd, width: 17
  wire :ip2mul_pvld
  wire :layer_done
  wire :le_offset_exp, width: 128
  wire :le_offset_use, width: 7
  wire :le_slope_oflow_scale, width: 17
  wire :le_slope_uflow_scale, width: 17
  wire :lo_slope_oflow_scale, width: 17
  wire :lo_slope_uflow_scale, width: 17
  wire :lut2intp_pd, width: 103
  wire :lut2intp_ready
  wire :lut2ip_X_data_00, width: 32
  wire :lut2ip_X_data_00_17b, width: 17
  wire :lut2ip_X_data_01, width: 32
  wire :lut2ip_X_info_0, width: 20
  wire :lut2ip_X_sel
  wire :lut2ip_Y_sel
  wire :lut_le_end, width: 38
  wire :lut_le_min_int, width: 39
  wire :lut_le_start, width: 38
  wire :lut_lo_end, width: 38
  wire :lut_lo_start, width: 38
  wire :mon_both_hybrid_counter_nxt
  wire :mon_both_of_counter_nxt
  wire :mon_both_uf_counter_nxt
  wire :mon_lut_le_min_int, width: 91
  wire :mon_only_le_hit_counter_nxt
  wire :mon_only_lo_hit_counter_nxt
  wire :only_le_hit_counter_nxt, width: 32
  wire :only_le_hit_ele, width: 4
  wire :only_lo_hit_counter_nxt, width: 32
  wire :only_lo_hit_ele, width: 4
  wire :skid_flop_lut2intp_prdy
  wire :skid_flop_lut2intp_pvld
  wire :skid_flop_lut2intp_pd, width: 103
  wire :pipe_skid_lut2intp_pvld
  wire :pipe_skid_lut2intp_pd, width: 103
  wire :skid_lut2intp_pvld
  wire :skid_lut2intp_pd, width: 103
  wire :skid_lut2intp_prdy
  wire :pipe_skid_lut2intp_prdy
  wire :lut2intp_valid
  wire :lut2intp_data, width: 103
  wire :ip2mul_prdy
  wire :skid_flop_ip2mul_prdy
  wire :skid_flop_ip2mul_pvld
  wire :skid_flop_ip2mul_pd, width: 17
  wire :pipe_skid_ip2mul_pvld
  wire :pipe_skid_ip2mul_pd, width: 17
  wire :skid_ip2mul_pvld
  wire :skid_ip2mul_pd, width: 17
  wire :skid_ip2mul_prdy
  wire :pipe_skid_ip2mul_prdy
  wire :intp2mul_pd, width: 17
  wire :u_interp_X0_interp_in_rdy
  wire :u_interp_X0_interp_out_pd, width: 17
  wire :u_interp_X0_interp_out_vld

  instance :u_interp_X0, NvNvdlaCdpDpIntpUnit
  port :nvdla_core_clk => [:u_interp_X0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_interp_X0, :nvdla_core_rstn]
  port :Xinterp_in0_pd_0 => [:u_interp_X0, :interp_in0_pd]
  port :Xinterp_in1_pd_0 => [:u_interp_X0, :interp_in1_pd]
  port :Xinterp_in_pd_0 => [:u_interp_X0, :interp_in_pd]
  port :Xinterp_in_scale_0 => [:u_interp_X0, :interp_in_scale]
  port :Xinterp_in_shift_0 => [:u_interp_X0, :interp_in_shift]
  port :Xinterp_in_vld => [:u_interp_X0, :interp_in_vld]
  port :Xinterp_out_rdy => [:u_interp_X0, :interp_out_rdy]
  port [:u_interp_X0, :interp_in_rdy] => :u_interp_X0_interp_in_rdy
  port [:u_interp_X0, :interp_out_pd] => :u_interp_X0_interp_out_pd
  port [:u_interp_X0, :interp_out_vld] => :u_interp_X0_interp_out_vld

  instance :u_intpinfo_sync_fifo, NvNvdlaCdpDpIntpinfoFifo20x4
  port :nvdla_core_clk => [:u_intpinfo_sync_fifo, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_intpinfo_sync_fifo, :nvdla_core_rstn]
  port [:u_intpinfo_sync_fifo, :intpinfo_wr_prdy] => :info_in_rdy
  port :info_in_vld => [:u_intpinfo_sync_fifo, :intpinfo_wr_pvld]
  port :info_in_pd => [:u_intpinfo_sync_fifo, :intpinfo_wr_pd]
  port :info_o_rdy => [:u_intpinfo_sync_fifo, :intpinfo_rd_prdy]
  port [:u_intpinfo_sync_fifo, :intpinfo_rd_pvld] => :info_o_vld
  port [:u_intpinfo_sync_fifo, :intpinfo_rd_pd] => :info_o_pd
  port :pwrbus_ram_pd => [:u_intpinfo_sync_fifo, :pwrbus_ram_pd]

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { X_exp: 0 } do
    self.X_exp <= (reg2dp_lut_le_function == lit(0, width: 1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sqsum_bypass_enable: 0 } do
    sqsum_bypass_enable <= (reg2dp_sqsum_bypass == lit(1, width: 1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_lut_le_slope_uflow_shift_sync: 0 } do
    reg2dp_lut_le_slope_uflow_shift_sync <= reg2dp_lut_le_slope_uflow_shift
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_lut_le_slope_oflow_shift_sync: 0 } do
    reg2dp_lut_le_slope_oflow_shift_sync <= reg2dp_lut_le_slope_oflow_shift
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_lut_lo_slope_uflow_shift_sync: 0 } do
    reg2dp_lut_lo_slope_uflow_shift_sync <= reg2dp_lut_lo_slope_uflow_shift
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_lut_lo_slope_oflow_shift_sync: 0 } do
    reg2dp_lut_lo_slope_oflow_shift_sync <= reg2dp_lut_lo_slope_oflow_shift
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_lut_le_slope_uflow_scale_sync: 0 } do
    reg2dp_lut_le_slope_uflow_scale_sync <= reg2dp_lut_le_slope_uflow_scale
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_lut_le_slope_oflow_scale_sync: 0 } do
    reg2dp_lut_le_slope_oflow_scale_sync <= reg2dp_lut_le_slope_oflow_scale
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_lut_lo_slope_uflow_scale_sync: 0 } do
    reg2dp_lut_lo_slope_uflow_scale_sync <= reg2dp_lut_lo_slope_uflow_scale
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { reg2dp_lut_lo_slope_oflow_scale_sync: 0 } do
    reg2dp_lut_lo_slope_oflow_scale_sync <= reg2dp_lut_lo_slope_oflow_scale
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut2intp_prdy: 1, skid_flop_lut2intp_prdy: 1 } do
    lut2intp_prdy <= skid_lut2intp_prdy
    skid_flop_lut2intp_prdy <= skid_lut2intp_prdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_lut2intp_pvld: 0 } do
    skid_flop_lut2intp_pvld <= mux(skid_flop_lut2intp_prdy, lut2intp_pvld, skid_flop_lut2intp_pvld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_lut2intp_pd <= mux((skid_flop_lut2intp_prdy & lut2intp_pvld), lut2intp_pd, skid_flop_lut2intp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_lut2intp_pvld: 0 } do
    pipe_skid_lut2intp_pvld <= mux(skid_lut2intp_prdy, skid_lut2intp_pvld, pipe_skid_lut2intp_pvld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_lut2intp_pd <= mux((skid_lut2intp_prdy & skid_lut2intp_pvld), skid_lut2intp_pd, pipe_skid_lut2intp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_le_max: 0 } do
    lut_le_max <= lut_le_end
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_le_min: 0 } do
    lut_le_min <= lut_le_min_int
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_lo_max: 0 } do
    lut_lo_max <= lut_lo_end
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { lut_lo_min: 0 } do
    lut_lo_min <= lut_lo_start
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { intp_pvld_d: 0 } do
    intp_pvld_d <= mux(intp_pvld, lit(1, width: 1), mux(intp_prdy_d, lit(0, width: 1), intp_pvld_d))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ip2mul_pd_0: 0 } do
    ip2mul_pd_0 <= mux((intp_pvld & intp_prdy), self.Xinterp_out_pd_0, ip2mul_pd_0)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { both_hybrid_flag: 0, both_of_flag: 0, both_uf_flag: 0, only_le_hit: 0, only_lo_hit: 0 } do
    _both_hybrid_flag_1 = ((cat(self.X_info_0, self.Y_info_0) == lit(0, width: 4)) | (cat(self.X_info_0, self.Y_info_0) == lit(6, width: 4)))
    both_hybrid_flag <= mux((intp_pvld & intp_prdy), (_both_hybrid_flag_1 | (cat(self.X_info_0, self.Y_info_0) == lit(9, width: 4))), both_hybrid_flag)
    both_of_flag <= mux((intp_pvld & intp_prdy), (cat(self.X_info_0, self.Y_info_0) == lit(10, width: 4)), both_of_flag)
    both_uf_flag <= mux((intp_pvld & intp_prdy), (cat(self.X_info_0, self.Y_info_0) == lit(5, width: 4)), both_uf_flag)
    _only_le_hit_2 = ((cat(self.X_info_0, self.Y_info_0) == lit(1, width: 4)) | (cat(self.X_info_0, self.Y_info_0) == lit(2, width: 4)))
    only_le_hit <= mux((intp_pvld & intp_prdy), _only_le_hit_2, only_le_hit)
    _only_lo_hit_3 = ((cat(self.X_info_0, self.Y_info_0) == lit(4, width: 4)) | (cat(self.X_info_0, self.Y_info_0) == lit(8, width: 4)))
    only_lo_hit <= mux((intp_pvld & intp_prdy), _only_lo_hit_3, only_lo_hit)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { both_hybrid_counter: 0, both_of_counter: 0, both_uf_counter: 0, only_le_hit_counter: 0, only_lo_hit_counter: 0 } do
    _both_hybrid_counter_4 = mux((intp_pvld_d & intp_prdy_d), mux(mon_both_hybrid_counter_nxt, lit(0xffffffff, width: 32), both_hybrid_counter_nxt), both_hybrid_counter)
    both_hybrid_counter <= mux(layer_done, lit(0, width: 32), _both_hybrid_counter_4)
    _both_of_counter_5 = mux((intp_pvld_d & intp_prdy_d), mux(mon_both_of_counter_nxt, lit(0xffffffff, width: 32), both_of_counter_nxt), both_of_counter)
    both_of_counter <= mux(layer_done, lit(0, width: 32), _both_of_counter_5)
    _both_uf_counter_6 = mux((intp_pvld_d & intp_prdy_d), mux(mon_both_uf_counter_nxt, lit(0xffffffff, width: 32), both_uf_counter_nxt), both_uf_counter)
    both_uf_counter <= mux(layer_done, lit(0, width: 32), _both_uf_counter_6)
    _only_le_hit_counter_7 = mux((intp_pvld_d & intp_prdy_d), mux(mon_only_le_hit_counter_nxt, lit(0xffffffff, width: 32), only_le_hit_counter_nxt), only_le_hit_counter)
    only_le_hit_counter <= mux(layer_done, lit(0, width: 32), _only_le_hit_counter_7)
    _only_lo_hit_counter_8 = mux((intp_pvld_d & intp_prdy_d), mux(mon_only_lo_hit_counter_nxt, lit(0xffffffff, width: 32), only_lo_hit_counter_nxt), only_lo_hit_counter)
    only_lo_hit_counter <= mux(layer_done, lit(0, width: 32), _only_lo_hit_counter_8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { layer_flg: 0 } do
    layer_flg <= case_expr(layer_done, {
      1 => (~layer_flg),
      0 => layer_flg
    }, default: lit(0, width: 1), width: 1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_perf_lut_hybrid: 0 } do
    dp2reg_d0_perf_lut_hybrid <= case_expr((layer_done & (~layer_flg)), {
      1 => both_hybrid_counter,
      0 => dp2reg_d0_perf_lut_hybrid
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_perf_lut_hybrid: 0 } do
    dp2reg_d1_perf_lut_hybrid <= case_expr((layer_done & layer_flg), {
      1 => both_hybrid_counter,
      0 => dp2reg_d1_perf_lut_hybrid
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_perf_lut_oflow: 0 } do
    dp2reg_d0_perf_lut_oflow <= case_expr((layer_done & (~layer_flg)), {
      1 => both_of_counter,
      0 => dp2reg_d0_perf_lut_oflow
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_perf_lut_oflow: 0 } do
    dp2reg_d1_perf_lut_oflow <= case_expr((layer_done & layer_flg), {
      1 => both_of_counter,
      0 => dp2reg_d1_perf_lut_oflow
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_perf_lut_uflow: 0 } do
    dp2reg_d0_perf_lut_uflow <= case_expr((layer_done & (~layer_flg)), {
      1 => both_uf_counter,
      0 => dp2reg_d0_perf_lut_uflow
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_perf_lut_uflow: 0 } do
    dp2reg_d1_perf_lut_uflow <= case_expr((layer_done & layer_flg), {
      1 => both_uf_counter,
      0 => dp2reg_d1_perf_lut_uflow
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_perf_lut_le_hit: 0 } do
    dp2reg_d0_perf_lut_le_hit <= case_expr((layer_done & (~layer_flg)), {
      1 => only_le_hit_counter,
      0 => dp2reg_d0_perf_lut_le_hit
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_perf_lut_le_hit: 0 } do
    dp2reg_d1_perf_lut_le_hit <= case_expr((layer_done & layer_flg), {
      1 => only_le_hit_counter,
      0 => dp2reg_d1_perf_lut_le_hit
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d0_perf_lut_lo_hit: 0 } do
    dp2reg_d0_perf_lut_lo_hit <= case_expr((layer_done & (~layer_flg)), {
      1 => only_lo_hit_counter,
      0 => dp2reg_d0_perf_lut_lo_hit
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { dp2reg_d1_perf_lut_lo_hit: 0 } do
    dp2reg_d1_perf_lut_lo_hit <= case_expr((layer_done & layer_flg), {
      1 => only_lo_hit_counter,
      0 => dp2reg_d1_perf_lut_lo_hit
    }, default: lit(0, width: 32), width: 32)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { ip2mul_prdy: 1, skid_flop_ip2mul_prdy: 1 } do
    ip2mul_prdy <= skid_ip2mul_prdy
    skid_flop_ip2mul_prdy <= skid_ip2mul_prdy
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_ip2mul_pvld: 0 } do
    skid_flop_ip2mul_pvld <= mux(skid_flop_ip2mul_prdy, ip2mul_pvld, skid_flop_ip2mul_pvld)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_ip2mul_pd <= mux((skid_flop_ip2mul_prdy & ip2mul_pvld), ip2mul_pd, skid_flop_ip2mul_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_ip2mul_pvld: 0 } do
    pipe_skid_ip2mul_pvld <= mux(skid_ip2mul_prdy, skid_ip2mul_pvld, pipe_skid_ip2mul_pvld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_ip2mul_pd <= mux((skid_ip2mul_prdy & skid_ip2mul_pvld), skid_ip2mul_pd, pipe_skid_ip2mul_pd)
  end

  behavior do
    le_slope_uflow_scale <= cat(reg2dp_lut_le_slope_uflow_scale_sync[15], reg2dp_lut_le_slope_uflow_scale_sync)
    le_slope_oflow_scale <= cat(reg2dp_lut_le_slope_oflow_scale_sync[15], reg2dp_lut_le_slope_oflow_scale_sync)
    lo_slope_uflow_scale <= cat(reg2dp_lut_lo_slope_uflow_scale_sync[15], reg2dp_lut_lo_slope_uflow_scale_sync)
    lo_slope_oflow_scale <= cat(reg2dp_lut_lo_slope_oflow_scale_sync[15], reg2dp_lut_lo_slope_oflow_scale_sync)
    lut2intp_pd <= cat(
      lut2intp_X_data_00, lut2intp_X_data_00_17b, lut2intp_X_data_01, lut2intp_X_info_0,
      lut2intp_X_sel, lut2intp_Y_sel
    )
    skid_lut2intp_pvld <= mux(skid_flop_lut2intp_prdy, lut2intp_pvld, skid_flop_lut2intp_pvld)
    skid_lut2intp_pd <= mux(skid_flop_lut2intp_prdy, lut2intp_pd, skid_flop_lut2intp_pd)
    skid_lut2intp_prdy <= (pipe_skid_lut2intp_prdy | (~pipe_skid_lut2intp_pvld))
    pipe_skid_lut2intp_prdy <= lut2intp_ready
    lut2intp_valid <= pipe_skid_lut2intp_pvld
    lut2intp_data <= pipe_skid_lut2intp_pd
    lut2ip_Y_sel <= lut2intp_data[0]
    lut2ip_X_sel <= lut2intp_data[1]
    lut2ip_X_info_0 <= lut2intp_data[21..2]
    lut2ip_X_data_01 <= lut2intp_data[53..22]
    lut2ip_X_data_00_17b <= lut2intp_data[70..54]
    lut2ip_X_data_00 <= lut2intp_data[102..71]
    lut2intp_ready <= (intp_in_prdy & sync2itp_pvld)
    sync2itp_prdy <= (intp_in_prdy & lut2intp_valid)
    intp_in_pvld <= (sync2itp_pvld & lut2intp_valid)
    intp_in_prdy <= (reduce_and(self.Xinterp_in_rdy) & info_in_rdy)
    hit_in1_pd_0 <= mux(sqsum_bypass_enable, cat(sync2itp_pd[20].replicate(17), sync2itp_pd), cat(lit(0, width: 17), sync2itp_pd))
    lut_le_end <= cat(reg2dp_lut_le_end_high, reg2dp_lut_le_end_low)
    lut_le_start <= cat(reg2dp_lut_le_start_high, reg2dp_lut_le_start_low)
    lut_lo_end <= cat(reg2dp_lut_lo_end_high, reg2dp_lut_lo_end_low)
    lut_lo_start <= cat(reg2dp_lut_lo_start_high, reg2dp_lut_lo_start_low)
    le_offset_use <= reg2dp_lut_le_index_offset[6..0]
    le_offset_exp <= mux(reg2dp_lut_le_index_offset[7], lit(0, width: 128), (lit(1, width: 128) << le_offset_use))
    _lut_le_min_int_9 = (cat(lut_le_start[37].replicate(91), lut_le_start).resize(130) + cat(lit(0, width: 1), le_offset_exp).resize(130)).resize(130)
    lut_le_min_int <= mux(self.X_exp, _lut_le_min_int_9, cat(lut_le_start[37].replicate(92), lut_le_start))[38..0]
    mon_lut_le_min_int <= mux(self.X_exp, _lut_le_min_int_9, cat(lut_le_start[37].replicate(92), lut_le_start))[129..39]
    self.X_uflow_0 <= lut2ip_X_info_0[16]
    self.X_oflow_0 <= lut2ip_X_info_0[17]
    self.Y_uflow_0 <= lut2ip_X_info_0[18]
    self.Y_oflow_0 <= lut2ip_X_info_0[19]
    _xinterp_in0_pd_0_10 = mux(self.X_oflow_0, cat(lut_le_max[37], lut_le_max), cat(lut2ip_X_data_00[31].replicate(7), lut2ip_X_data_00))
    _xinterp_in0_pd_0_11 = mux(self.Y_oflow_0, cat(lut_lo_max[37], lut_lo_max), cat(lut2ip_X_data_00[31].replicate(7), lut2ip_X_data_00))
    _xinterp_in0_pd_0_12 = mux(lut2ip_Y_sel, mux(self.Y_uflow_0, cat(lut_lo_min[37], lut_lo_min), _xinterp_in0_pd_0_11), lit(0, width: 39))
    self.Xinterp_in0_pd_0 <= mux(lut2ip_X_sel, mux(self.X_uflow_0, lut_le_min, _xinterp_in0_pd_0_10), _xinterp_in0_pd_0_12)
    _xinterp_in1_pd_0_13 = mux((self.X_uflow_0 | self.X_oflow_0), hit_in1_pd_0, cat(lut2ip_X_data_01[31].replicate(6), lut2ip_X_data_01))
    _xinterp_in1_pd_0_14 = mux((self.Y_uflow_0 | self.Y_oflow_0), hit_in1_pd_0, cat(lut2ip_X_data_01[31].replicate(6), lut2ip_X_data_01))
    self.Xinterp_in1_pd_0 <= mux(lut2ip_X_sel, _xinterp_in1_pd_0_13, mux(lut2ip_Y_sel, _xinterp_in1_pd_0_14, lit(0, width: 38)))
    self.Xinterp_in_pd_0 <= mux((lut2ip_X_sel | lut2ip_Y_sel), lut2ip_X_data_00_17b, lit(0, width: 17))
    _xinterp_in_scale_0_15 = mux(self.X_uflow_0, le_slope_uflow_scale, mux(self.X_oflow_0, le_slope_oflow_scale, cat(lit(0, width: 1), lut2ip_X_info_0[15..0])))
    _xinterp_in_scale_0_16 = mux(self.Y_uflow_0, lo_slope_uflow_scale, mux(self.Y_oflow_0, lo_slope_oflow_scale, cat(lit(0, width: 1), lut2ip_X_info_0[15..0])))
    self.Xinterp_in_scale_0 <= mux(lut2ip_X_sel, _xinterp_in_scale_0_15, mux(lut2ip_Y_sel, _xinterp_in_scale_0_16, lit(0, width: 17)))
    _xinterp_in_shift_0_17 = mux(self.X_oflow_0, cat(reg2dp_lut_le_slope_oflow_shift_sync[4].replicate(1), reg2dp_lut_le_slope_oflow_shift_sync), lit(16, width: 6))
    _xinterp_in_shift_0_18 = mux(self.X_uflow_0, cat(reg2dp_lut_le_slope_uflow_shift_sync[4].replicate(1), reg2dp_lut_le_slope_uflow_shift_sync), _xinterp_in_shift_0_17)
    _xinterp_in_shift_0_19 = mux(self.Y_oflow_0, cat(reg2dp_lut_lo_slope_oflow_shift_sync[4].replicate(1), reg2dp_lut_lo_slope_oflow_shift_sync), lit(16, width: 6))
    _xinterp_in_shift_0_20 = mux(self.Y_uflow_0, cat(reg2dp_lut_lo_slope_uflow_shift_sync[4].replicate(1), reg2dp_lut_lo_slope_uflow_shift_sync), _xinterp_in_shift_0_19)
    self.Xinterp_in_shift_0 <= mux(lut2ip_X_sel, _xinterp_in_shift_0_18, mux(lut2ip_Y_sel, _xinterp_in_shift_0_20, lit(0, width: 6)))
    self.Xinterp_in_vld <= (intp_in_pvld & info_in_rdy)
    self.Xinterp_out_rdy <= (intp_prdy & info_o_vld)
    info_o_rdy <= (intp_prdy & reduce_and(self.Xinterp_out_vld))
    info_in_vld <= (intp_in_pvld & reduce_and(self.Xinterp_in_rdy))
    info_Xin_pd <= lut2ip_X_info_0[17..16]
    info_Yin_pd <= lut2ip_X_info_0[19..18]
    dat_info_in <= cat(info_Yin_pd, info_Xin_pd)
    info_in_pd <= dat_info_in
    self.X_info_0 <= info_o_pd[1..0]
    self.Y_info_0 <= info_o_pd[3..2]
    intp_pvld <= (info_o_vld & reduce_and(self.Xinterp_out_vld))
    intp_prdy <= ((~intp_pvld_d) | intp_prdy_d)
    ip2mul_pvld <= intp_pvld_d
    layer_done <= dp2reg_done
    _both_hybrid_ele_21 = (cat(lit(0, width: 1).replicate(7), both_hybrid_flag)[0].resize(4) + cat(lit(0, width: 1).replicate(7), both_hybrid_flag)[1].resize(4)).resize(4)
    _both_hybrid_ele_22 = (_both_hybrid_ele_21 + cat(lit(0, width: 1).replicate(7), both_hybrid_flag)[2].resize(4)).resize(4)
    _both_hybrid_ele_23 = (cat(lit(0, width: 1).replicate(7), both_hybrid_flag)[3].resize(4) + cat(lit(0, width: 1).replicate(7), both_hybrid_flag)[4].resize(4)).resize(4)
    _both_hybrid_ele_24 = (_both_hybrid_ele_23 + cat(lit(0, width: 1).replicate(7), both_hybrid_flag)[5].resize(4)).resize(4)
    _both_hybrid_ele_25 = (cat(lit(0, width: 1).replicate(7), both_hybrid_flag)[6].resize(4) + cat(lit(0, width: 1).replicate(7), both_hybrid_flag)[7].resize(4)).resize(4)
    both_hybrid_ele <= ((_both_hybrid_ele_22 + _both_hybrid_ele_24).resize(4) + _both_hybrid_ele_25).resize(4)
    _both_of_ele_26 = (cat(lit(0, width: 1).replicate(7), both_of_flag)[0].resize(4) + cat(lit(0, width: 1).replicate(7), both_of_flag)[1].resize(4)).resize(4)
    _both_of_ele_27 = (cat(lit(0, width: 1).replicate(7), both_of_flag)[3].resize(4) + cat(lit(0, width: 1).replicate(7), both_of_flag)[4].resize(4)).resize(4)
    _both_of_ele_28 = ((_both_of_ele_26 + cat(lit(0, width: 1).replicate(7), both_of_flag)[2].resize(4)).resize(4) + (_both_of_ele_27 + cat(lit(0, width: 1).replicate(7), both_of_flag)[5].resize(4)).resize(4)).resize(4)
    _both_of_ele_29 = (cat(lit(0, width: 1).replicate(7), both_of_flag)[6].resize(4) + cat(lit(0, width: 1).replicate(7), both_of_flag)[7].resize(4)).resize(4)
    both_of_ele <= (_both_of_ele_28 + _both_of_ele_29).resize(4)
    _both_uf_ele_30 = (cat(lit(0, width: 1).replicate(7), both_uf_flag)[0].resize(4) + cat(lit(0, width: 1).replicate(7), both_uf_flag)[1].resize(4)).resize(4)
    _both_uf_ele_31 = (cat(lit(0, width: 1).replicate(7), both_uf_flag)[3].resize(4) + cat(lit(0, width: 1).replicate(7), both_uf_flag)[4].resize(4)).resize(4)
    _both_uf_ele_32 = ((_both_uf_ele_30 + cat(lit(0, width: 1).replicate(7), both_uf_flag)[2].resize(4)).resize(4) + (_both_uf_ele_31 + cat(lit(0, width: 1).replicate(7), both_uf_flag)[5].resize(4)).resize(4)).resize(4)
    _both_uf_ele_33 = (cat(lit(0, width: 1).replicate(7), both_uf_flag)[6].resize(4) + cat(lit(0, width: 1).replicate(7), both_uf_flag)[7].resize(4)).resize(4)
    both_uf_ele <= (_both_uf_ele_32 + _both_uf_ele_33).resize(4)
    _only_le_hit_ele_34 = (cat(lit(0, width: 1).replicate(7), only_le_hit)[0].resize(4) + cat(lit(0, width: 1).replicate(7), only_le_hit)[1].resize(4)).resize(4)
    _only_le_hit_ele_35 = (cat(lit(0, width: 1).replicate(7), only_le_hit)[3].resize(4) + cat(lit(0, width: 1).replicate(7), only_le_hit)[4].resize(4)).resize(4)
    _only_le_hit_ele_36 = ((_only_le_hit_ele_34 + cat(lit(0, width: 1).replicate(7), only_le_hit)[2].resize(4)).resize(4) + (_only_le_hit_ele_35 + cat(lit(0, width: 1).replicate(7), only_le_hit)[5].resize(4)).resize(4)).resize(4)
    _only_le_hit_ele_37 = (cat(lit(0, width: 1).replicate(7), only_le_hit)[6].resize(4) + cat(lit(0, width: 1).replicate(7), only_le_hit)[7].resize(4)).resize(4)
    only_le_hit_ele <= (_only_le_hit_ele_36 + _only_le_hit_ele_37).resize(4)
    _only_lo_hit_ele_38 = (cat(lit(0, width: 1).replicate(7), only_lo_hit)[0].resize(4) + cat(lit(0, width: 1).replicate(7), only_lo_hit)[1].resize(4)).resize(4)
    _only_lo_hit_ele_39 = (cat(lit(0, width: 1).replicate(7), only_lo_hit)[3].resize(4) + cat(lit(0, width: 1).replicate(7), only_lo_hit)[4].resize(4)).resize(4)
    _only_lo_hit_ele_40 = ((_only_lo_hit_ele_38 + cat(lit(0, width: 1).replicate(7), only_lo_hit)[2].resize(4)).resize(4) + (_only_lo_hit_ele_39 + cat(lit(0, width: 1).replicate(7), only_lo_hit)[5].resize(4)).resize(4)).resize(4)
    _only_lo_hit_ele_41 = (cat(lit(0, width: 1).replicate(7), only_lo_hit)[6].resize(4) + cat(lit(0, width: 1).replicate(7), only_lo_hit)[7].resize(4)).resize(4)
    only_lo_hit_ele <= (_only_lo_hit_ele_40 + _only_lo_hit_ele_41).resize(4)
    both_hybrid_counter_nxt <= (both_hybrid_counter.resize(33) + both_hybrid_ele.resize(33)).resize(33)[31..0]
    mon_both_hybrid_counter_nxt <= (both_hybrid_counter.resize(33) + both_hybrid_ele.resize(33)).resize(33)[32]
    both_of_counter_nxt <= (both_of_counter.resize(33) + both_of_ele.resize(33)).resize(33)[31..0]
    mon_both_of_counter_nxt <= (both_of_counter.resize(33) + both_of_ele.resize(33)).resize(33)[32]
    both_uf_counter_nxt <= (both_uf_counter.resize(33) + both_uf_ele.resize(33)).resize(33)[31..0]
    mon_both_uf_counter_nxt <= (both_uf_counter.resize(33) + both_uf_ele.resize(33)).resize(33)[32]
    only_le_hit_counter_nxt <= (only_le_hit_counter.resize(33) + only_le_hit_ele.resize(33)).resize(33)[31..0]
    mon_only_le_hit_counter_nxt <= (only_le_hit_counter.resize(33) + only_le_hit_ele.resize(33)).resize(33)[32]
    only_lo_hit_counter_nxt <= (only_lo_hit_counter.resize(33) + only_lo_hit_ele.resize(33)).resize(33)[31..0]
    mon_only_lo_hit_counter_nxt <= (only_lo_hit_counter.resize(33) + only_lo_hit_ele.resize(33)).resize(33)[32]
    ip2mul_pd <= ip2mul_pd_0
    skid_ip2mul_pvld <= mux(skid_flop_ip2mul_prdy, ip2mul_pvld, skid_flop_ip2mul_pvld)
    skid_ip2mul_pd <= mux(skid_flop_ip2mul_prdy, ip2mul_pd, skid_flop_ip2mul_pd)
    skid_ip2mul_prdy <= (pipe_skid_ip2mul_prdy | (~pipe_skid_ip2mul_pvld))
    pipe_skid_ip2mul_prdy <= intp2mul_prdy
    intp2mul_pvld <= pipe_skid_ip2mul_pvld
    intp2mul_pd <= pipe_skid_ip2mul_pd
    intp_prdy_d <= ip2mul_prdy
    intp2mul_pd_0 <= intp2mul_pd
    self.Xinterp_in_rdy <= u_interp_X0_interp_in_rdy
    self.Xinterp_out_pd_0 <= u_interp_X0_interp_out_pd
    self.Xinterp_out_vld <= u_interp_X0_interp_out_vld
  end
end

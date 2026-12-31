# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/pdp/NV_NVDLA_PDP_CORE_unit1d.v:2 (fixed configuration)
class NvNvdlaPdpCoreUnit1d < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_PDP_CORE_unit1d"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :average_pooling_en
  input :cur_datin_disable
  input :last_out_en
  input :pdma2pdp_pd, width: 20
  input :pdma2pdp_pvld
  input :pdp_din_lc_f
  input :pooling_din_1st
  input :pooling_din_last
  input :pooling_out_prdy
  input :pooling_type_cfg, width: 2
  input :pooling_unit_en
  output :pdma2pdp_prdy
  output :pooling_out, width: 15
  output :pooling_out_pvld

  wire :add_out_rdy
  wire :add_out_vld
  wire :buf_sel, width: 5
  wire :buf_sel_sync, width: 5
  wire :buf_sel_sync_use, width: 5
  wire :buf_sel_sync_use_d4, width: 5
  wire :cur_datin_disable_sync
  wire :cur_datin_disable_sync_use
  wire :cur_datin_disable_sync_use_d4
  wire :data_buf_lc
  wire :data_buf_lc_d4
  wire :datain_ext, width: 11
  wire :datain_ext_sync, width: 11
  wire :int_pool_cur_dat, width: 11
  wire :int_pool_datin_ext, width: 11
  wire :int_pooling, width: 11
  wire :int_pooling_sync, width: 11
  wire :load_din
  wire :pdma2pdp_prdy_f
  wire :pdp_din_cpos, width: 5
  wire :pdp_din_lc_f_sync
  wire :pdp_din_wpos, width: 4
  wire :pipe_in_rdy
  wire :pipe_out_rdy
  wire :pipe_out_vld
  wire :pool_fun_vld
  wire :pooling_din_1st_sync
  wire :pooling_din_last_sync
  wire :pooling_din_last_sync_use
  wire :pooling_din_last_sync_use_d4
  wire :pooling_out_size, width: 3
  wire :pooling_out_size_sync, width: 3
  wire :pooling_out_size_sync_use, width: 3
  wire :pooling_out_size_sync_use_d4, width: 3
  wire :pooling_out_vld
  wire :pooling_result, width: 11
  wire :cur_pooling_dat, width: 11
  wire :latch_result0_d3, width: 11
  wire :flush_out0, width: 15
  wire :data_buf0, width: 11
  wire :latch_result0, width: 11
  wire :latch_result0_d4, width: 11
  wire :latch_result1_d3, width: 11
  wire :flush_out1, width: 15
  wire :data_buf1, width: 11
  wire :latch_result1, width: 11
  wire :latch_result1_d4, width: 11
  wire :latch_result2_d3, width: 11
  wire :flush_out2, width: 15
  wire :data_buf2, width: 11
  wire :latch_result2, width: 11
  wire :latch_result2_d4, width: 11
  wire :latch_result3_d3, width: 11
  wire :flush_out3, width: 15
  wire :data_buf3, width: 11
  wire :latch_result3, width: 11
  wire :latch_result3_d4, width: 11
  wire :latch_result4_d3, width: 11
  wire :flush_out4, width: 15
  wire :data_buf4, width: 11
  wire :latch_result4, width: 11
  wire :latch_result4_d4, width: 11
  wire :latch_result5_d3, width: 11
  wire :flush_out5, width: 15
  wire :data_buf5, width: 11
  wire :latch_result5, width: 11
  wire :latch_result5_d4, width: 11
  wire :latch_result6_d3, width: 11
  wire :flush_out6, width: 15
  wire :data_buf6, width: 11
  wire :latch_result6, width: 11
  wire :latch_result6_d4, width: 11
  wire :latch_result7_d3, width: 11
  wire :flush_out7, width: 15
  wire :data_buf7, width: 11
  wire :latch_result7, width: 11
  wire :latch_result7_d4, width: 11
  wire :pooling_cnt, width: 5
  wire :pooling_size, width: 3
  wire :pipe_out_pd, width: 34
  wire :pipe_dp_0, width: 34
  wire :pipe_vld_0
  wire :pipe_rdy_4
  wire :pipe_rdy_0
  wire :pipe_vld_1
  wire :pipe_dp_1, width: 34
  wire :pipe_rdy_1
  wire :pipe_vld_2
  wire :pipe_dp_2, width: 34
  wire :pipe_rdy_2
  wire :pipe_vld_3
  wire :pipe_dp_3, width: 34
  wire :pipe_rdy_3
  wire :pipe_vld_4
  wire :pipe_dp_4, width: 34

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_size: 0 } do
    _pooling_size_1 = mux(pooling_din_last, lit(0, width: 3), (pooling_size.resize(32) + lit(1, width: 32)).resize(32).resize(3))
    pooling_size <= mux((load_din & pdp_din_lc_f), _pooling_size_1, pooling_size)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_vld_1: 0 } do
    pipe_vld_1 <= mux(pipe_vld_0, lit(1, width: 1), mux(pipe_rdy_1, lit(0, width: 1), pipe_vld_1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_dp_1: 0 } do
    pipe_dp_1 <= mux((pipe_vld_0 & pipe_rdy_0), pipe_dp_0, pipe_dp_1)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_vld_2: 0 } do
    pipe_vld_2 <= mux(pipe_vld_1, lit(1, width: 1), mux(pipe_rdy_2, lit(0, width: 1), pipe_vld_2))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_dp_2: 0 } do
    pipe_dp_2 <= mux((pipe_vld_1 & pipe_rdy_1), pipe_dp_1, pipe_dp_2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_vld_3: 0 } do
    pipe_vld_3 <= mux(pipe_vld_2, lit(1, width: 1), mux(pipe_rdy_3, lit(0, width: 1), pipe_vld_3))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_dp_3: 0 } do
    pipe_dp_3 <= mux((pipe_vld_2 & pipe_rdy_2), pipe_dp_2, pipe_dp_3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_vld_4: 0 } do
    pipe_vld_4 <= mux(pipe_vld_3, lit(1, width: 1), mux(pipe_rdy_4, lit(0, width: 1), pipe_vld_4))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_dp_4: 0 } do
    pipe_dp_4 <= mux((pipe_vld_3 & pipe_rdy_3), pipe_dp_3, pipe_dp_4)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { latch_result0_d3: 0, latch_result1_d3: 0, latch_result2_d3: 0, latch_result3_d3: 0, latch_result4_d3: 0, latch_result5_d3: 0, latch_result6_d3: 0, latch_result7_d3: 0 } do
    latch_result0_d3 <= mux((add_out_vld & add_out_rdy), mux((buf_sel_sync == lit(0, width: 5)), pooling_result, latch_result0_d3), latch_result0_d3)
    _latch_result1_d3_2 = case_expr(buf_sel_sync, {
      0 => latch_result1_d3,
      1 => pooling_result
    }, default: latch_result1_d3, width: 11)
    latch_result1_d3 <= mux((add_out_vld & add_out_rdy), _latch_result1_d3_2, latch_result1_d3)
    _latch_result2_d3_3 = case_expr(buf_sel_sync, {
      0 => latch_result2_d3,
      1 => latch_result2_d3,
      2 => pooling_result
    }, default: latch_result2_d3, width: 11)
    latch_result2_d3 <= mux((add_out_vld & add_out_rdy), _latch_result2_d3_3, latch_result2_d3)
    _latch_result3_d3_4 = case_expr(buf_sel_sync, {
      0 => latch_result3_d3,
      1 => latch_result3_d3,
      2 => latch_result3_d3,
      3 => pooling_result
    }, default: latch_result3_d3, width: 11)
    latch_result3_d3 <= mux((add_out_vld & add_out_rdy), _latch_result3_d3_4, latch_result3_d3)
    _latch_result4_d3_5 = case_expr(buf_sel_sync, {
      0 => latch_result4_d3,
      1 => latch_result4_d3,
      2 => latch_result4_d3,
      3 => latch_result4_d3,
      4 => pooling_result
    }, default: latch_result4_d3, width: 11)
    latch_result4_d3 <= mux((add_out_vld & add_out_rdy), _latch_result4_d3_5, latch_result4_d3)
    _latch_result5_d3_6 = case_expr(buf_sel_sync, {
      0 => latch_result5_d3,
      1 => latch_result5_d3,
      2 => latch_result5_d3,
      3 => latch_result5_d3,
      4 => latch_result5_d3,
      5 => pooling_result
    }, default: latch_result5_d3, width: 11)
    latch_result5_d3 <= mux((add_out_vld & add_out_rdy), _latch_result5_d3_6, latch_result5_d3)
    _latch_result6_d3_7 = case_expr(buf_sel_sync, {
      0 => latch_result6_d3,
      1 => latch_result6_d3,
      2 => latch_result6_d3,
      3 => latch_result6_d3,
      4 => latch_result6_d3,
      5 => latch_result6_d3,
      6 => pooling_result
    }, default: latch_result6_d3, width: 11)
    latch_result6_d3 <= mux((add_out_vld & add_out_rdy), _latch_result6_d3_7, latch_result6_d3)
    _latch_result7_d3_8 = case_expr(buf_sel_sync, {
      0 => latch_result7_d3,
      1 => latch_result7_d3,
      2 => latch_result7_d3,
      3 => latch_result7_d3,
      4 => latch_result7_d3,
      5 => latch_result7_d3,
      6 => latch_result7_d3,
      7 => pooling_result
    }, default: latch_result7_d3, width: 11)
    latch_result7_d3 <= mux((add_out_vld & add_out_rdy), _latch_result7_d3_8, latch_result7_d3)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pooling_cnt: 0 } do
    _pooling_cnt_9 = ((pooling_out_vld & pooling_out_prdy) & ((pooling_din_last_sync_use & (~cur_datin_disable_sync_use)) | last_out_en))
    _pooling_cnt_10 = mux((pooling_cnt.resize(32) == lit(7, width: 32)), lit(0, width: 5), (pooling_cnt + lit(1, width: 5)).resize(5))
    pooling_cnt <= mux(_pooling_cnt_9, _pooling_cnt_10, pooling_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { flush_out0: 0, flush_out1: 0, flush_out2: 0, flush_out3: 0, flush_out4: 0, flush_out5: 0, flush_out6: 0, flush_out7: 0 } do
    _flush_out0_11 = mux((buf_sel_sync_use == lit(0, width: 5)), cat(data_buf_lc, pooling_out_size_sync_use, data_buf0), flush_out0)
    flush_out0 <= mux((pooling_din_last_sync_use & (~cur_datin_disable_sync_use)), _flush_out0_11, flush_out0)
    _flush_out1_12 = case_expr(buf_sel_sync_use, {
      0 => flush_out1,
      1 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf1)
    }, default: flush_out1, width: 15)
    flush_out1 <= mux((pooling_din_last_sync_use & (~cur_datin_disable_sync_use)), _flush_out1_12, flush_out1)
    _flush_out2_13 = case_expr(buf_sel_sync_use, {
      0 => flush_out2,
      1 => flush_out2,
      2 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf2)
    }, default: flush_out2, width: 15)
    flush_out2 <= mux((pooling_din_last_sync_use & (~cur_datin_disable_sync_use)), _flush_out2_13, flush_out2)
    _flush_out3_14 = case_expr(buf_sel_sync_use, {
      0 => flush_out3,
      1 => flush_out3,
      2 => flush_out3,
      3 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf3)
    }, default: flush_out3, width: 15)
    flush_out3 <= mux((pooling_din_last_sync_use & (~cur_datin_disable_sync_use)), _flush_out3_14, flush_out3)
    _flush_out4_15 = case_expr(buf_sel_sync_use, {
      0 => flush_out4,
      1 => flush_out4,
      2 => flush_out4,
      3 => flush_out4,
      4 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf4)
    }, default: flush_out4, width: 15)
    flush_out4 <= mux((pooling_din_last_sync_use & (~cur_datin_disable_sync_use)), _flush_out4_15, flush_out4)
    _flush_out5_16 = case_expr(buf_sel_sync_use, {
      0 => flush_out5,
      1 => flush_out5,
      2 => flush_out5,
      3 => flush_out5,
      4 => flush_out5,
      5 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf5)
    }, default: flush_out5, width: 15)
    flush_out5 <= mux((pooling_din_last_sync_use & (~cur_datin_disable_sync_use)), _flush_out5_16, flush_out5)
    _flush_out6_17 = case_expr(buf_sel_sync_use, {
      0 => flush_out6,
      1 => flush_out6,
      2 => flush_out6,
      3 => flush_out6,
      4 => flush_out6,
      5 => flush_out6,
      6 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf6)
    }, default: flush_out6, width: 15)
    flush_out6 <= mux((pooling_din_last_sync_use & (~cur_datin_disable_sync_use)), _flush_out6_17, flush_out6)
    _flush_out7_18 = case_expr(buf_sel_sync_use, {
      0 => flush_out7,
      1 => flush_out7,
      2 => flush_out7,
      3 => flush_out7,
      4 => flush_out7,
      5 => flush_out7,
      6 => flush_out7,
      7 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf7)
    }, default: flush_out7, width: 15)
    flush_out7 <= mux((pooling_din_last_sync_use & (~cur_datin_disable_sync_use)), _flush_out7_18, flush_out7)
  end

  behavior do
    pdp_din_wpos <= pdma2pdp_pd[14..11]
    pdp_din_cpos <= pdma2pdp_pd[19..15]
    buf_sel <= pdp_din_cpos
    load_din <= (((pdma2pdp_pvld & pdma2pdp_prdy_f) & (~cur_datin_disable)) & pooling_unit_en)
    pdma2pdp_prdy_f <= pipe_in_rdy
    pdma2pdp_prdy <= pdma2pdp_prdy_f
    pooling_out_size <= pooling_size
    datain_ext <= pdma2pdp_pd[10..0]
    cur_pooling_dat <= case_expr(buf_sel, {
      0 => data_buf0,
      1 => data_buf1,
      2 => data_buf2,
      3 => data_buf3,
      4 => data_buf4,
      5 => data_buf5,
      6 => data_buf6,
      7 => data_buf7
    }, default: lit(0, width: 11), width: 11)
    pipe_vld_0 <= pdma2pdp_pvld
    pipe_dp_0 <= cat(
      pooling_din_last, pooling_out_size, cur_datin_disable, buf_sel, pdp_din_lc_f, pooling_din_1st,
      datain_ext, int_pooling
    )
    pipe_rdy_0 <= ((~pipe_vld_1) | pipe_rdy_1)
    pipe_rdy_1 <= ((~pipe_vld_2) | pipe_rdy_2)
    pipe_rdy_2 <= ((~pipe_vld_3) | pipe_rdy_3)
    pipe_rdy_3 <= ((~pipe_vld_4) | pipe_rdy_4)
    pipe_rdy_4 <= pipe_out_rdy
    pipe_out_vld <= pipe_vld_4
    pipe_out_pd <= pipe_dp_4
    pipe_in_rdy <= pipe_rdy_0
    pipe_out_rdy <= add_out_rdy
    add_out_vld <= pipe_out_vld
    add_out_rdy <= ((~pooling_out_vld) | pooling_out_prdy)
    int_pooling_sync <= pipe_out_pd[10..0]
    datain_ext_sync <= pipe_out_pd[21..11]
    pooling_din_1st_sync <= pipe_out_pd[22]
    pdp_din_lc_f_sync <= pipe_out_pd[23]
    buf_sel_sync <= pipe_out_pd[28..24]
    cur_datin_disable_sync <= pipe_out_pd[29]
    pooling_out_size_sync <= pipe_out_pd[32..30]
    pooling_din_last_sync <= pipe_out_pd[33]
    pool_fun_vld <= load_din
    int_pool_datin_ext <= mux(pool_fun_vld, datain_ext.resize(32), lit(0, width: 32)).resize(11)
    int_pool_cur_dat <= mux(pool_fun_vld, cur_pooling_dat.resize(32), lit(0, width: 32)).resize(11)
    _int_pooling_19 = case_expr(pooling_type_cfg, {
      0 => (int_pool_datin_ext + int_pool_cur_dat).resize(11).resize(32),
      2 => mux(int_pool_datin_ext.sgt(int_pool_cur_dat), int_pool_cur_dat, int_pool_datin_ext).resize(32),
      1 => mux(int_pool_cur_dat.sgt(int_pool_datin_ext), int_pool_cur_dat, int_pool_datin_ext).resize(32)
    }, default: lit(0, width: 32), width: 32)
    int_pooling <= _int_pooling_19.resize(11)
    pooling_result <= mux(pooling_din_1st_sync, datain_ext_sync, int_pooling_sync)
    pooling_out_size_sync_use_d4 <= pooling_out_size_sync
    pooling_din_last_sync_use_d4 <= pooling_din_last_sync
    buf_sel_sync_use_d4 <= buf_sel_sync
    cur_datin_disable_sync_use_d4 <= cur_datin_disable_sync
    data_buf_lc_d4 <= pdp_din_lc_f_sync
    latch_result0_d4 <= mux((buf_sel_sync == lit(0, width: 5)), pooling_result, latch_result0_d3)
    latch_result0 <= latch_result0_d4
    data_buf0 <= latch_result0
    latch_result1_d4 <= mux((buf_sel_sync == lit(1, width: 5)), pooling_result, latch_result1_d3)
    latch_result1 <= latch_result1_d4
    data_buf1 <= latch_result1
    latch_result2_d4 <= mux((buf_sel_sync == lit(2, width: 5)), pooling_result, latch_result2_d3)
    latch_result2 <= latch_result2_d4
    data_buf2 <= latch_result2
    latch_result3_d4 <= mux((buf_sel_sync == lit(3, width: 5)), pooling_result, latch_result3_d3)
    latch_result3 <= latch_result3_d4
    data_buf3 <= latch_result3
    latch_result4_d4 <= mux((buf_sel_sync == lit(4, width: 5)), pooling_result, latch_result4_d3)
    latch_result4 <= latch_result4_d4
    data_buf4 <= latch_result4
    latch_result5_d4 <= mux((buf_sel_sync == lit(5, width: 5)), pooling_result, latch_result5_d3)
    latch_result5 <= latch_result5_d4
    data_buf5 <= latch_result5
    latch_result6_d4 <= mux((buf_sel_sync == lit(6, width: 5)), pooling_result, latch_result6_d3)
    latch_result6 <= latch_result6_d4
    data_buf6 <= latch_result6
    latch_result7_d4 <= mux((buf_sel_sync == lit(7, width: 5)), pooling_result, latch_result7_d3)
    latch_result7 <= latch_result7_d4
    data_buf7 <= latch_result7
    pooling_out_size_sync_use <= pooling_out_size_sync_use_d4
    pooling_din_last_sync_use <= pooling_din_last_sync_use_d4
    buf_sel_sync_use <= buf_sel_sync_use_d4
    cur_datin_disable_sync_use <= cur_datin_disable_sync_use_d4
    data_buf_lc <= data_buf_lc_d4
    pooling_out_vld <= add_out_vld
    pooling_out_pvld <= pooling_out_vld
    _pooling_out_20 = case_expr(pooling_cnt, {
      0 => flush_out0,
      1 => flush_out1,
      2 => flush_out2,
      3 => flush_out3,
      4 => flush_out4,
      5 => flush_out5,
      6 => flush_out6,
      7 => flush_out7
    }, default: lit(0, width: 15), width: 15)
    _pooling_out_21 = case_expr(pooling_cnt, {
      0 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf0),
      1 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf1),
      2 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf2),
      3 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf3),
      4 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf4),
      5 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf5),
      6 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf6),
      7 => cat(data_buf_lc, pooling_out_size_sync_use, data_buf7)
    }, default: lit(0, width: 15), width: 15)
    pooling_out <= mux(last_out_en, _pooling_out_20, _pooling_out_21)
  end
end

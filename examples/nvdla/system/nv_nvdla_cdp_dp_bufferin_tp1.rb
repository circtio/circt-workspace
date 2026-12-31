# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_bufferin_tp1.v:2 (fixed configuration)
class NvNvdlaCdpDpBufferinTp1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_bufferin_tp1"
  end

  WAIT = 0
  NORMAL_C = 1
  CUBE_END = 4
  FIRST_C = 2
  SECOND_C = 3

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :cdp_rdma2dp_pd, width: 26
  input :cdp_rdma2dp_valid
  input :normalz_buf_data_prdy
  output :cdp_rdma2dp_ready
  output :normalz_buf_data, width: 98
  output :normalz_buf_data_pvld

  wire :NormalC2CubeEnd
  wire :b_sync_align
  wire :b_sync_dly1
  wire :buf_dat_vld
  wire :buffer_b_sync
  wire :buffer_data, width: 81
  wire :buffer_data_vld
  wire :buffer_last_c
  wire :buffer_last_h
  wire :buffer_last_w
  wire :buffer_pos_c, width: 5
  wire :buffer_pos_w, width: 4
  wire :buffer_width, width: 4
  wire :cube_end_width_cnt, width: 4
  wire :data_shift_00, width: 9
  wire :data_shift_10, width: 9
  wire :data_shift_20, width: 9
  wire :data_shift_30, width: 9
  wire :data_shift_40, width: 9
  wire :data_shift_50, width: 9
  wire :data_shift_60, width: 9
  wire :data_shift_70, width: 9
  wire :data_shift_80, width: 9
  wire :data_shift_01, width: 9
  wire :data_shift_11, width: 9
  wire :data_shift_21, width: 9
  wire :data_shift_31, width: 9
  wire :data_shift_41, width: 9
  wire :data_shift_51, width: 9
  wire :data_shift_61, width: 9
  wire :data_shift_71, width: 9
  wire :data_shift_81, width: 9
  wire :data_shift_02, width: 9
  wire :data_shift_12, width: 9
  wire :data_shift_22, width: 9
  wire :data_shift_32, width: 9
  wire :data_shift_42, width: 9
  wire :data_shift_52, width: 9
  wire :data_shift_62, width: 9
  wire :data_shift_72, width: 9
  wire :data_shift_82, width: 9
  wire :data_shift_03, width: 9
  wire :data_shift_13, width: 9
  wire :data_shift_23, width: 9
  wire :data_shift_33, width: 9
  wire :data_shift_43, width: 9
  wire :data_shift_53, width: 9
  wire :data_shift_63, width: 9
  wire :data_shift_73, width: 9
  wire :data_shift_83, width: 9
  wire :data_shift_04, width: 9
  wire :data_shift_14, width: 9
  wire :data_shift_24, width: 9
  wire :data_shift_34, width: 9
  wire :data_shift_44, width: 9
  wire :data_shift_54, width: 9
  wire :data_shift_64, width: 9
  wire :data_shift_74, width: 9
  wire :data_shift_84, width: 9
  wire :data_shift_05, width: 9
  wire :data_shift_15, width: 9
  wire :data_shift_25, width: 9
  wire :data_shift_35, width: 9
  wire :data_shift_45, width: 9
  wire :data_shift_55, width: 9
  wire :data_shift_65, width: 9
  wire :data_shift_75, width: 9
  wire :data_shift_85, width: 9
  wire :data_shift_06, width: 9
  wire :data_shift_16, width: 9
  wire :data_shift_26, width: 9
  wire :data_shift_36, width: 9
  wire :data_shift_46, width: 9
  wire :data_shift_56, width: 9
  wire :data_shift_66, width: 9
  wire :data_shift_76, width: 9
  wire :data_shift_86, width: 9
  wire :data_shift_07, width: 9
  wire :data_shift_17, width: 9
  wire :data_shift_27, width: 9
  wire :data_shift_37, width: 9
  wire :data_shift_47, width: 9
  wire :data_shift_57, width: 9
  wire :data_shift_67, width: 9
  wire :data_shift_77, width: 9
  wire :data_shift_87, width: 9
  wire :data_1stC_00, width: 9
  wire :data_1stC_10, width: 9
  wire :data_1stC_20, width: 9
  wire :data_1stC_30, width: 9
  wire :data_1stC_01, width: 9
  wire :data_1stC_11, width: 9
  wire :data_1stC_21, width: 9
  wire :data_1stC_31, width: 9
  wire :data_1stC_02, width: 9
  wire :data_1stC_12, width: 9
  wire :data_1stC_22, width: 9
  wire :data_1stC_32, width: 9
  wire :data_1stC_03, width: 9
  wire :data_1stC_13, width: 9
  wire :data_1stC_23, width: 9
  wire :data_1stC_33, width: 9
  wire :data_1stC_04, width: 9
  wire :data_1stC_14, width: 9
  wire :data_1stC_24, width: 9
  wire :data_1stC_34, width: 9
  wire :data_1stC_05, width: 9
  wire :data_1stC_15, width: 9
  wire :data_1stC_25, width: 9
  wire :data_1stC_35, width: 9
  wire :data_1stC_06, width: 9
  wire :data_1stC_16, width: 9
  wire :data_1stC_26, width: 9
  wire :data_1stC_36, width: 9
  wire :data_1stC_07, width: 9
  wire :data_1stC_17, width: 9
  wire :data_1stC_27, width: 9
  wire :data_1stC_37, width: 9
  wire :data_shift_valid
  wire :hold_here
  wire :hold_here_dly
  wire :is_pos_w_dly, width: 4
  wire :is_pos_w_dly2, width: 4
  wire :last_c_align
  wire :last_c_dly1
  wire :last_h_align
  wire :last_h_dly1
  wire :last_w_align
  wire :last_w_dly1
  wire :last_width, width: 4
  wire :less2more_dly
  wire :less2more_dly2
  wire :more2less_dly
  wire :nvdla_cdp_rdma2dp_pd, width: 26
  wire :nvdla_cdp_rdma2dp_valid
  wire :pos_c_align, width: 5
  wire :pos_c_dly1, width: 5
  wire :pos_w_align, width: 4
  wire :pos_w_dly1, width: 4
  wire :stat_cur, width: 3
  wire :stat_cur_dly, width: 3
  wire :stat_cur_dly2, width: 3
  wire :stat_nex, width: 3
  wire :width_align, width: 4
  wire :width_cur_1, width: 4
  wire :width_cur_2, width: 4
  wire :width_dly1, width: 4
  wire :width_pre, width: 4
  wire :width_pre_cnt, width: 4
  wire :width_pre_cnt_dly, width: 4
  wire :width_pre_dly, width: 4
  wire :width_pre_dly2, width: 4
  wire :FIRST_C_bf_end
  wire :FIRST_C_end
  wire :buf_dat_rdy
  wire :buffer_pd, width: 98
  wire :buffer_valid
  wire :cube_done
  wire :data_shift_load
  wire :data_shift_load_all
  wire :data_shift_ready
  wire :dp_b_sync
  wire :dp_data, width: 9
  wire :dp_last_c
  wire :dp_last_h
  wire :dp_last_w
  wire :dp_pos_c, width: 5
  wire :dp_pos_w, width: 4
  wire :dp_width, width: 4
  wire :is_b_sync
  wire :is_last_c
  wire :is_last_h
  wire :is_last_w
  wire :is_pos_c, width: 5
  wire :is_pos_w, width: 4
  wire :is_width, width: 4
  wire :is_width_f, width: 4
  wire :l2m_1stC_vld
  wire :less2more
  wire :load_din
  wire :load_din_full
  wire :more2less
  wire :nvdla_cdp_rdma2dp_ready
  wire :rdma2dp_ready_normal
  wire :rdma2dp_valid_rebuild
  wire :vld
  wire :width_cur, width: 4
  wire :hold_4ele_cnt, width: 2
  wire :is_hold_4ele_done
  wire :is_4ele_here
  wire :is_posc_end
  wire :cube_end_c_cnt, width: 3
  wire :buffer_ready
  wire :skid_flop_buffer_ready
  wire :skid_flop_buffer_valid
  wire :skid_flop_buffer_pd, width: 98
  wire :pipe_skid_buffer_valid
  wire :pipe_skid_buffer_pd, width: 98
  wire :skid_buffer_valid
  wire :skid_buffer_pd, width: 98
  wire :skid_buffer_ready
  wire :pipe_skid_buffer_ready

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { nvdla_cdp_rdma2dp_valid: 0 } do
    nvdla_cdp_rdma2dp_valid <= mux(cdp_rdma2dp_valid, lit(1, width: 1), mux(nvdla_cdp_rdma2dp_ready, lit(0, width: 1), nvdla_cdp_rdma2dp_valid))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { nvdla_cdp_rdma2dp_pd: 0 } do
    nvdla_cdp_rdma2dp_pd <= mux((cdp_rdma2dp_valid & cdp_rdma2dp_ready), cdp_rdma2dp_pd, nvdla_cdp_rdma2dp_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stat_cur: WAIT } do
    stat_cur <= stat_nex
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_shift_valid: 0 } do
    data_shift_valid <= mux(vld, lit(1, width: 1), mux(data_shift_ready, lit(0, width: 1), data_shift_valid))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { data_shift_00: 0, data_shift_10: 0, data_shift_20: 0, data_shift_30: 0, data_shift_40: 0, data_shift_50: 0, data_shift_60: 0, data_shift_70: 0, data_shift_80: 0, data_shift_01: 0, data_shift_11: 0, data_shift_21: 0, data_shift_31: 0, data_shift_41: 0, data_shift_51: 0, data_shift_61: 0, data_shift_71: 0, data_shift_81: 0, data_shift_02: 0, data_shift_12: 0, data_shift_22: 0, data_shift_32: 0, data_shift_42: 0, data_shift_52: 0, data_shift_62: 0, data_shift_72: 0, data_shift_82: 0, data_shift_03: 0, data_shift_13: 0, data_shift_23: 0, data_shift_33: 0, data_shift_43: 0, data_shift_53: 0, data_shift_63: 0, data_shift_73: 0, data_shift_83: 0, data_shift_04: 0, data_shift_14: 0, data_shift_24: 0, data_shift_34: 0, data_shift_44: 0, data_shift_54: 0, data_shift_64: 0, data_shift_74: 0, data_shift_84: 0, data_shift_05: 0, data_shift_15: 0, data_shift_25: 0, data_shift_35: 0, data_shift_45: 0, data_shift_55: 0, data_shift_65: 0, data_shift_75: 0, data_shift_85: 0, data_shift_06: 0, data_shift_16: 0, data_shift_26: 0, data_shift_36: 0, data_shift_46: 0, data_shift_56: 0, data_shift_66: 0, data_shift_76: 0, data_shift_86: 0, data_shift_07: 0, data_shift_17: 0, data_shift_27: 0, data_shift_37: 0, data_shift_47: 0, data_shift_57: 0, data_shift_67: 0, data_shift_77: 0, data_shift_87: 0, data_1stC_00: 0, data_1stC_10: 0, data_1stC_20: 0, data_1stC_30: 0, data_1stC_01: 0, data_1stC_11: 0, data_1stC_21: 0, data_1stC_31: 0, data_1stC_02: 0, data_1stC_12: 0, data_1stC_22: 0, data_1stC_32: 0, data_1stC_03: 0, data_1stC_13: 0, data_1stC_23: 0, data_1stC_33: 0, data_1stC_04: 0, data_1stC_14: 0, data_1stC_24: 0, data_1stC_34: 0, data_1stC_05: 0, data_1stC_15: 0, data_1stC_25: 0, data_1stC_35: 0, data_1stC_06: 0, data_1stC_16: 0, data_1stC_26: 0, data_1stC_36: 0, data_1stC_07: 0, data_1stC_17: 0, data_1stC_27: 0, data_1stC_37: 0 } do
    _data_shift_00_1 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(0, width: 4)), lit(0, width: 9), data_shift_00), mux(((is_pos_w == lit(0, width: 4)) & load_din), lit(0, width: 9), data_shift_00))
    _data_shift_00_2 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(0, width: 4)), lit(0, width: 9), data_shift_00), data_shift_00)
    data_shift_00 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(0, width: 4)), dp_data, data_shift_00), data_shift_00),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), dp_data, data_shift_00), data_shift_00),
      FIRST_C => _data_shift_00_1,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), dp_data, data_shift_00), data_shift_00),
      CUBE_END => _data_shift_00_2
    }, default: lit(0, width: 9), width: 9)
    _data_shift_10_3 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(0, width: 4)), data_shift_00, data_shift_10), mux(((is_pos_w == lit(0, width: 4)) & load_din), data_shift_00, data_shift_10))
    _data_shift_10_4 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(0, width: 4)), data_shift_00, data_shift_10), data_shift_10)
    data_shift_10 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_00, data_shift_10), data_shift_10),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_00, data_shift_10), data_shift_10),
      FIRST_C => _data_shift_10_3,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_1stC_00, data_shift_10), data_shift_10),
      CUBE_END => _data_shift_10_4
    }, default: lit(0, width: 9), width: 9)
    _data_shift_20_5 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(0, width: 4)), data_shift_10, data_shift_20), mux(((is_pos_w == lit(0, width: 4)) & load_din), data_shift_10, data_shift_20))
    _data_shift_20_6 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(0, width: 4)), data_shift_10, data_shift_20), data_shift_20)
    data_shift_20 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_10, data_shift_20), data_shift_20),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_10, data_shift_20), data_shift_20),
      FIRST_C => _data_shift_20_5,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_1stC_10, data_shift_20), data_shift_20),
      CUBE_END => _data_shift_20_6
    }, default: lit(0, width: 9), width: 9)
    _data_shift_30_7 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(0, width: 4)), data_shift_20, data_shift_30), mux(((is_pos_w == lit(0, width: 4)) & load_din), data_shift_20, data_shift_30))
    _data_shift_30_8 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(0, width: 4)), data_shift_20, data_shift_30), data_shift_30)
    data_shift_30 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_20, data_shift_30), data_shift_30),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_20, data_shift_30), data_shift_30),
      FIRST_C => _data_shift_30_7,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_1stC_20, data_shift_30), data_shift_30),
      CUBE_END => _data_shift_30_8
    }, default: lit(0, width: 9), width: 9)
    _data_shift_01_9 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(1, width: 4)), lit(0, width: 9), data_shift_01), mux(((is_pos_w == lit(1, width: 4)) & load_din), lit(0, width: 9), data_shift_01))
    _data_shift_01_10 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(1, width: 4)), lit(0, width: 9), data_shift_01), data_shift_01)
    data_shift_01 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(1, width: 4)), dp_data, data_shift_01), data_shift_01),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), dp_data, data_shift_01), data_shift_01),
      FIRST_C => _data_shift_01_9,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), dp_data, data_shift_01), data_shift_01),
      CUBE_END => _data_shift_01_10
    }, default: lit(0, width: 9), width: 9)
    _data_shift_11_11 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(1, width: 4)), data_shift_01, data_shift_11), mux(((is_pos_w == lit(1, width: 4)) & load_din), data_shift_01, data_shift_11))
    _data_shift_11_12 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(1, width: 4)), data_shift_01, data_shift_11), data_shift_11)
    data_shift_11 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_01, data_shift_11), data_shift_11),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_01, data_shift_11), data_shift_11),
      FIRST_C => _data_shift_11_11,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_1stC_01, data_shift_11), data_shift_11),
      CUBE_END => _data_shift_11_12
    }, default: lit(0, width: 9), width: 9)
    _data_shift_21_13 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(1, width: 4)), data_shift_11, data_shift_21), mux(((is_pos_w == lit(1, width: 4)) & load_din), data_shift_11, data_shift_21))
    _data_shift_21_14 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(1, width: 4)), data_shift_11, data_shift_21), data_shift_21)
    data_shift_21 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_11, data_shift_21), data_shift_21),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_11, data_shift_21), data_shift_21),
      FIRST_C => _data_shift_21_13,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_1stC_11, data_shift_21), data_shift_21),
      CUBE_END => _data_shift_21_14
    }, default: lit(0, width: 9), width: 9)
    _data_shift_31_15 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(1, width: 4)), data_shift_21, data_shift_31), mux(((is_pos_w == lit(1, width: 4)) & load_din), data_shift_21, data_shift_31))
    _data_shift_31_16 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(1, width: 4)), data_shift_21, data_shift_31), data_shift_31)
    data_shift_31 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_21, data_shift_31), data_shift_31),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_21, data_shift_31), data_shift_31),
      FIRST_C => _data_shift_31_15,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_1stC_21, data_shift_31), data_shift_31),
      CUBE_END => _data_shift_31_16
    }, default: lit(0, width: 9), width: 9)
    _data_shift_02_17 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(2, width: 4)), lit(0, width: 9), data_shift_02), mux(((is_pos_w == lit(2, width: 4)) & load_din), lit(0, width: 9), data_shift_02))
    _data_shift_02_18 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(2, width: 4)), lit(0, width: 9), data_shift_02), data_shift_02)
    data_shift_02 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(2, width: 4)), dp_data, data_shift_02), data_shift_02),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), dp_data, data_shift_02), data_shift_02),
      FIRST_C => _data_shift_02_17,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), dp_data, data_shift_02), data_shift_02),
      CUBE_END => _data_shift_02_18
    }, default: lit(0, width: 9), width: 9)
    _data_shift_12_19 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(2, width: 4)), data_shift_02, data_shift_12), mux(((is_pos_w == lit(2, width: 4)) & load_din), data_shift_02, data_shift_12))
    _data_shift_12_20 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(2, width: 4)), data_shift_02, data_shift_12), data_shift_12)
    data_shift_12 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_02, data_shift_12), data_shift_12),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_02, data_shift_12), data_shift_12),
      FIRST_C => _data_shift_12_19,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_1stC_02, data_shift_12), data_shift_12),
      CUBE_END => _data_shift_12_20
    }, default: lit(0, width: 9), width: 9)
    _data_shift_22_21 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(2, width: 4)), data_shift_12, data_shift_22), mux(((is_pos_w == lit(2, width: 4)) & load_din), data_shift_12, data_shift_22))
    _data_shift_22_22 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(2, width: 4)), data_shift_12, data_shift_22), data_shift_22)
    data_shift_22 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_12, data_shift_22), data_shift_22),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_12, data_shift_22), data_shift_22),
      FIRST_C => _data_shift_22_21,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_1stC_12, data_shift_22), data_shift_22),
      CUBE_END => _data_shift_22_22
    }, default: lit(0, width: 9), width: 9)
    _data_shift_32_23 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(2, width: 4)), data_shift_22, data_shift_32), mux(((is_pos_w == lit(2, width: 4)) & load_din), data_shift_22, data_shift_32))
    _data_shift_32_24 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(2, width: 4)), data_shift_22, data_shift_32), data_shift_32)
    data_shift_32 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_22, data_shift_32), data_shift_32),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_22, data_shift_32), data_shift_32),
      FIRST_C => _data_shift_32_23,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_1stC_22, data_shift_32), data_shift_32),
      CUBE_END => _data_shift_32_24
    }, default: lit(0, width: 9), width: 9)
    _data_shift_03_25 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(3, width: 4)), lit(0, width: 9), data_shift_03), mux(((is_pos_w == lit(3, width: 4)) & load_din), lit(0, width: 9), data_shift_03))
    _data_shift_03_26 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(3, width: 4)), lit(0, width: 9), data_shift_03), data_shift_03)
    data_shift_03 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(3, width: 4)), dp_data, data_shift_03), data_shift_03),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), dp_data, data_shift_03), data_shift_03),
      FIRST_C => _data_shift_03_25,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), dp_data, data_shift_03), data_shift_03),
      CUBE_END => _data_shift_03_26
    }, default: lit(0, width: 9), width: 9)
    _data_shift_13_27 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(3, width: 4)), data_shift_03, data_shift_13), mux(((is_pos_w == lit(3, width: 4)) & load_din), data_shift_03, data_shift_13))
    _data_shift_13_28 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(3, width: 4)), data_shift_03, data_shift_13), data_shift_13)
    data_shift_13 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_03, data_shift_13), data_shift_13),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_03, data_shift_13), data_shift_13),
      FIRST_C => _data_shift_13_27,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_1stC_03, data_shift_13), data_shift_13),
      CUBE_END => _data_shift_13_28
    }, default: lit(0, width: 9), width: 9)
    _data_shift_23_29 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(3, width: 4)), data_shift_13, data_shift_23), mux(((is_pos_w == lit(3, width: 4)) & load_din), data_shift_13, data_shift_23))
    _data_shift_23_30 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(3, width: 4)), data_shift_13, data_shift_23), data_shift_23)
    data_shift_23 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_13, data_shift_23), data_shift_23),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_13, data_shift_23), data_shift_23),
      FIRST_C => _data_shift_23_29,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_1stC_13, data_shift_23), data_shift_23),
      CUBE_END => _data_shift_23_30
    }, default: lit(0, width: 9), width: 9)
    _data_shift_33_31 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(3, width: 4)), data_shift_23, data_shift_33), mux(((is_pos_w == lit(3, width: 4)) & load_din), data_shift_23, data_shift_33))
    _data_shift_33_32 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(3, width: 4)), data_shift_23, data_shift_33), data_shift_33)
    data_shift_33 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_23, data_shift_33), data_shift_33),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_23, data_shift_33), data_shift_33),
      FIRST_C => _data_shift_33_31,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_1stC_23, data_shift_33), data_shift_33),
      CUBE_END => _data_shift_33_32
    }, default: lit(0, width: 9), width: 9)
    _data_shift_04_33 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(4, width: 4)), lit(0, width: 9), data_shift_04), mux(((is_pos_w == lit(4, width: 4)) & load_din), lit(0, width: 9), data_shift_04))
    _data_shift_04_34 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(4, width: 4)), lit(0, width: 9), data_shift_04), data_shift_04)
    data_shift_04 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(4, width: 4)), dp_data, data_shift_04), data_shift_04),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), dp_data, data_shift_04), data_shift_04),
      FIRST_C => _data_shift_04_33,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), dp_data, data_shift_04), data_shift_04),
      CUBE_END => _data_shift_04_34
    }, default: lit(0, width: 9), width: 9)
    _data_shift_14_35 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(4, width: 4)), data_shift_04, data_shift_14), mux(((is_pos_w == lit(4, width: 4)) & load_din), data_shift_04, data_shift_14))
    _data_shift_14_36 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(4, width: 4)), data_shift_04, data_shift_14), data_shift_14)
    data_shift_14 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_04, data_shift_14), data_shift_14),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_04, data_shift_14), data_shift_14),
      FIRST_C => _data_shift_14_35,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_1stC_04, data_shift_14), data_shift_14),
      CUBE_END => _data_shift_14_36
    }, default: lit(0, width: 9), width: 9)
    _data_shift_24_37 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(4, width: 4)), data_shift_14, data_shift_24), mux(((is_pos_w == lit(4, width: 4)) & load_din), data_shift_14, data_shift_24))
    _data_shift_24_38 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(4, width: 4)), data_shift_14, data_shift_24), data_shift_24)
    data_shift_24 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_14, data_shift_24), data_shift_24),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_14, data_shift_24), data_shift_24),
      FIRST_C => _data_shift_24_37,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_1stC_14, data_shift_24), data_shift_24),
      CUBE_END => _data_shift_24_38
    }, default: lit(0, width: 9), width: 9)
    _data_shift_34_39 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(4, width: 4)), data_shift_24, data_shift_34), mux(((is_pos_w == lit(4, width: 4)) & load_din), data_shift_24, data_shift_34))
    _data_shift_34_40 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(4, width: 4)), data_shift_24, data_shift_34), data_shift_34)
    data_shift_34 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_24, data_shift_34), data_shift_34),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_24, data_shift_34), data_shift_34),
      FIRST_C => _data_shift_34_39,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_1stC_24, data_shift_34), data_shift_34),
      CUBE_END => _data_shift_34_40
    }, default: lit(0, width: 9), width: 9)
    _data_shift_05_41 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(5, width: 4)), lit(0, width: 9), data_shift_05), mux(((is_pos_w == lit(5, width: 4)) & load_din), lit(0, width: 9), data_shift_05))
    _data_shift_05_42 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(5, width: 4)), lit(0, width: 9), data_shift_05), data_shift_05)
    data_shift_05 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(5, width: 4)), dp_data, data_shift_05), data_shift_05),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), dp_data, data_shift_05), data_shift_05),
      FIRST_C => _data_shift_05_41,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), dp_data, data_shift_05), data_shift_05),
      CUBE_END => _data_shift_05_42
    }, default: lit(0, width: 9), width: 9)
    _data_shift_15_43 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(5, width: 4)), data_shift_05, data_shift_15), mux(((is_pos_w == lit(5, width: 4)) & load_din), data_shift_05, data_shift_15))
    _data_shift_15_44 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(5, width: 4)), data_shift_05, data_shift_15), data_shift_15)
    data_shift_15 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_05, data_shift_15), data_shift_15),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_05, data_shift_15), data_shift_15),
      FIRST_C => _data_shift_15_43,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_1stC_05, data_shift_15), data_shift_15),
      CUBE_END => _data_shift_15_44
    }, default: lit(0, width: 9), width: 9)
    _data_shift_25_45 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(5, width: 4)), data_shift_15, data_shift_25), mux(((is_pos_w == lit(5, width: 4)) & load_din), data_shift_15, data_shift_25))
    _data_shift_25_46 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(5, width: 4)), data_shift_15, data_shift_25), data_shift_25)
    data_shift_25 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_15, data_shift_25), data_shift_25),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_15, data_shift_25), data_shift_25),
      FIRST_C => _data_shift_25_45,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_1stC_15, data_shift_25), data_shift_25),
      CUBE_END => _data_shift_25_46
    }, default: lit(0, width: 9), width: 9)
    _data_shift_35_47 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(5, width: 4)), data_shift_25, data_shift_35), mux(((is_pos_w == lit(5, width: 4)) & load_din), data_shift_25, data_shift_35))
    _data_shift_35_48 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(5, width: 4)), data_shift_25, data_shift_35), data_shift_35)
    data_shift_35 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_25, data_shift_35), data_shift_35),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_25, data_shift_35), data_shift_35),
      FIRST_C => _data_shift_35_47,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_1stC_25, data_shift_35), data_shift_35),
      CUBE_END => _data_shift_35_48
    }, default: lit(0, width: 9), width: 9)
    _data_shift_06_49 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(6, width: 4)), lit(0, width: 9), data_shift_06), mux(((is_pos_w == lit(6, width: 4)) & load_din), lit(0, width: 9), data_shift_06))
    _data_shift_06_50 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(6, width: 4)), lit(0, width: 9), data_shift_06), data_shift_06)
    data_shift_06 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(6, width: 4)), dp_data, data_shift_06), data_shift_06),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), dp_data, data_shift_06), data_shift_06),
      FIRST_C => _data_shift_06_49,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), dp_data, data_shift_06), data_shift_06),
      CUBE_END => _data_shift_06_50
    }, default: lit(0, width: 9), width: 9)
    _data_shift_16_51 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(6, width: 4)), data_shift_06, data_shift_16), mux(((is_pos_w == lit(6, width: 4)) & load_din), data_shift_06, data_shift_16))
    _data_shift_16_52 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(6, width: 4)), data_shift_06, data_shift_16), data_shift_16)
    data_shift_16 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_06, data_shift_16), data_shift_16),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_06, data_shift_16), data_shift_16),
      FIRST_C => _data_shift_16_51,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_1stC_06, data_shift_16), data_shift_16),
      CUBE_END => _data_shift_16_52
    }, default: lit(0, width: 9), width: 9)
    _data_shift_26_53 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(6, width: 4)), data_shift_16, data_shift_26), mux(((is_pos_w == lit(6, width: 4)) & load_din), data_shift_16, data_shift_26))
    _data_shift_26_54 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(6, width: 4)), data_shift_16, data_shift_26), data_shift_26)
    data_shift_26 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_16, data_shift_26), data_shift_26),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_16, data_shift_26), data_shift_26),
      FIRST_C => _data_shift_26_53,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_1stC_16, data_shift_26), data_shift_26),
      CUBE_END => _data_shift_26_54
    }, default: lit(0, width: 9), width: 9)
    _data_shift_36_55 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(6, width: 4)), data_shift_26, data_shift_36), mux(((is_pos_w == lit(6, width: 4)) & load_din), data_shift_26, data_shift_36))
    _data_shift_36_56 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(6, width: 4)), data_shift_26, data_shift_36), data_shift_36)
    data_shift_36 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_26, data_shift_36), data_shift_36),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_26, data_shift_36), data_shift_36),
      FIRST_C => _data_shift_36_55,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_1stC_26, data_shift_36), data_shift_36),
      CUBE_END => _data_shift_36_56
    }, default: lit(0, width: 9), width: 9)
    _data_shift_07_57 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(7, width: 4)), lit(0, width: 9), data_shift_07), mux(((is_pos_w == lit(7, width: 4)) & load_din), lit(0, width: 9), data_shift_07))
    _data_shift_07_58 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(7, width: 4)), lit(0, width: 9), data_shift_07), data_shift_07)
    data_shift_07 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(7, width: 4)), dp_data, data_shift_07), data_shift_07),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), dp_data, data_shift_07), data_shift_07),
      FIRST_C => _data_shift_07_57,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), dp_data, data_shift_07), data_shift_07),
      CUBE_END => _data_shift_07_58
    }, default: lit(0, width: 9), width: 9)
    _data_shift_17_59 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(7, width: 4)), data_shift_07, data_shift_17), mux(((is_pos_w == lit(7, width: 4)) & load_din), data_shift_07, data_shift_17))
    _data_shift_17_60 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(7, width: 4)), data_shift_07, data_shift_17), data_shift_17)
    data_shift_17 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_07, data_shift_17), data_shift_17),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_07, data_shift_17), data_shift_17),
      FIRST_C => _data_shift_17_59,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_1stC_07, data_shift_17), data_shift_17),
      CUBE_END => _data_shift_17_60
    }, default: lit(0, width: 9), width: 9)
    _data_shift_27_61 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(7, width: 4)), data_shift_17, data_shift_27), mux(((is_pos_w == lit(7, width: 4)) & load_din), data_shift_17, data_shift_27))
    _data_shift_27_62 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(7, width: 4)), data_shift_17, data_shift_27), data_shift_27)
    data_shift_27 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_17, data_shift_27), data_shift_27),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_17, data_shift_27), data_shift_27),
      FIRST_C => _data_shift_27_61,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_1stC_17, data_shift_27), data_shift_27),
      CUBE_END => _data_shift_27_62
    }, default: lit(0, width: 9), width: 9)
    _data_shift_37_63 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(7, width: 4)), data_shift_27, data_shift_37), mux(((is_pos_w == lit(7, width: 4)) & load_din), data_shift_27, data_shift_37))
    _data_shift_37_64 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(7, width: 4)), data_shift_27, data_shift_37), data_shift_37)
    data_shift_37 <= case_expr(stat_cur, {
      WAIT => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_27, data_shift_37), data_shift_37),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_27, data_shift_37), data_shift_37),
      FIRST_C => _data_shift_37_63,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_1stC_27, data_shift_37), data_shift_37),
      CUBE_END => _data_shift_37_64
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_00_65 = mux((hold_here & rdma2dp_ready_normal), data_1stC_00, mux(((is_pos_w == lit(0, width: 4)) & load_din), dp_data, data_1stC_00))
    data_1stC_00 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_00),
      NORMAL_C => data_1stC_00,
      FIRST_C => _data_1stc_00_65,
      SECOND_C => data_1stC_00,
      CUBE_END => data_1stC_00
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_10_66 = mux((hold_here & rdma2dp_ready_normal), data_1stC_10, mux(((is_pos_w == lit(0, width: 4)) & load_din), data_1stC_00, data_1stC_10))
    data_1stC_10 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_10),
      NORMAL_C => data_1stC_10,
      FIRST_C => _data_1stc_10_66,
      SECOND_C => data_1stC_10,
      CUBE_END => data_1stC_10
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_20_67 = mux((hold_here & rdma2dp_ready_normal), data_1stC_20, mux(((is_pos_w == lit(0, width: 4)) & load_din), data_1stC_10, data_1stC_20))
    data_1stC_20 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_20),
      NORMAL_C => data_1stC_20,
      FIRST_C => _data_1stc_20_67,
      SECOND_C => data_1stC_20,
      CUBE_END => data_1stC_20
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_30_68 = mux((hold_here & rdma2dp_ready_normal), data_1stC_30, mux(((is_pos_w == lit(0, width: 4)) & load_din), data_1stC_20, data_1stC_30))
    data_1stC_30 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_30),
      NORMAL_C => data_1stC_30,
      FIRST_C => _data_1stc_30_68,
      SECOND_C => data_1stC_30,
      CUBE_END => data_1stC_30
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_01_69 = mux((hold_here & rdma2dp_ready_normal), data_1stC_01, mux(((is_pos_w == lit(1, width: 4)) & load_din), dp_data, data_1stC_01))
    data_1stC_01 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_01),
      NORMAL_C => data_1stC_01,
      FIRST_C => _data_1stc_01_69,
      SECOND_C => data_1stC_01,
      CUBE_END => data_1stC_01
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_11_70 = mux((hold_here & rdma2dp_ready_normal), data_1stC_11, mux(((is_pos_w == lit(1, width: 4)) & load_din), data_1stC_01, data_1stC_11))
    data_1stC_11 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_11),
      NORMAL_C => data_1stC_11,
      FIRST_C => _data_1stc_11_70,
      SECOND_C => data_1stC_11,
      CUBE_END => data_1stC_11
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_21_71 = mux((hold_here & rdma2dp_ready_normal), data_1stC_21, mux(((is_pos_w == lit(1, width: 4)) & load_din), data_1stC_11, data_1stC_21))
    data_1stC_21 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_21),
      NORMAL_C => data_1stC_21,
      FIRST_C => _data_1stc_21_71,
      SECOND_C => data_1stC_21,
      CUBE_END => data_1stC_21
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_31_72 = mux((hold_here & rdma2dp_ready_normal), data_1stC_31, mux(((is_pos_w == lit(1, width: 4)) & load_din), data_1stC_21, data_1stC_31))
    data_1stC_31 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_31),
      NORMAL_C => data_1stC_31,
      FIRST_C => _data_1stc_31_72,
      SECOND_C => data_1stC_31,
      CUBE_END => data_1stC_31
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_02_73 = mux((hold_here & rdma2dp_ready_normal), data_1stC_02, mux(((is_pos_w == lit(2, width: 4)) & load_din), dp_data, data_1stC_02))
    data_1stC_02 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_02),
      NORMAL_C => data_1stC_02,
      FIRST_C => _data_1stc_02_73,
      SECOND_C => data_1stC_02,
      CUBE_END => data_1stC_02
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_12_74 = mux((hold_here & rdma2dp_ready_normal), data_1stC_12, mux(((is_pos_w == lit(2, width: 4)) & load_din), data_1stC_02, data_1stC_12))
    data_1stC_12 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_12),
      NORMAL_C => data_1stC_12,
      FIRST_C => _data_1stc_12_74,
      SECOND_C => data_1stC_12,
      CUBE_END => data_1stC_12
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_22_75 = mux((hold_here & rdma2dp_ready_normal), data_1stC_22, mux(((is_pos_w == lit(2, width: 4)) & load_din), data_1stC_12, data_1stC_22))
    data_1stC_22 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_22),
      NORMAL_C => data_1stC_22,
      FIRST_C => _data_1stc_22_75,
      SECOND_C => data_1stC_22,
      CUBE_END => data_1stC_22
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_32_76 = mux((hold_here & rdma2dp_ready_normal), data_1stC_32, mux(((is_pos_w == lit(2, width: 4)) & load_din), data_1stC_22, data_1stC_32))
    data_1stC_32 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_32),
      NORMAL_C => data_1stC_32,
      FIRST_C => _data_1stc_32_76,
      SECOND_C => data_1stC_32,
      CUBE_END => data_1stC_32
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_03_77 = mux((hold_here & rdma2dp_ready_normal), data_1stC_03, mux(((is_pos_w == lit(3, width: 4)) & load_din), dp_data, data_1stC_03))
    data_1stC_03 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_03),
      NORMAL_C => data_1stC_03,
      FIRST_C => _data_1stc_03_77,
      SECOND_C => data_1stC_03,
      CUBE_END => data_1stC_03
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_13_78 = mux((hold_here & rdma2dp_ready_normal), data_1stC_13, mux(((is_pos_w == lit(3, width: 4)) & load_din), data_1stC_03, data_1stC_13))
    data_1stC_13 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_13),
      NORMAL_C => data_1stC_13,
      FIRST_C => _data_1stc_13_78,
      SECOND_C => data_1stC_13,
      CUBE_END => data_1stC_13
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_23_79 = mux((hold_here & rdma2dp_ready_normal), data_1stC_23, mux(((is_pos_w == lit(3, width: 4)) & load_din), data_1stC_13, data_1stC_23))
    data_1stC_23 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_23),
      NORMAL_C => data_1stC_23,
      FIRST_C => _data_1stc_23_79,
      SECOND_C => data_1stC_23,
      CUBE_END => data_1stC_23
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_33_80 = mux((hold_here & rdma2dp_ready_normal), data_1stC_33, mux(((is_pos_w == lit(3, width: 4)) & load_din), data_1stC_23, data_1stC_33))
    data_1stC_33 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_33),
      NORMAL_C => data_1stC_33,
      FIRST_C => _data_1stc_33_80,
      SECOND_C => data_1stC_33,
      CUBE_END => data_1stC_33
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_04_81 = mux((hold_here & rdma2dp_ready_normal), data_1stC_04, mux(((is_pos_w == lit(4, width: 4)) & load_din), dp_data, data_1stC_04))
    data_1stC_04 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_04),
      NORMAL_C => data_1stC_04,
      FIRST_C => _data_1stc_04_81,
      SECOND_C => data_1stC_04,
      CUBE_END => data_1stC_04
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_14_82 = mux((hold_here & rdma2dp_ready_normal), data_1stC_14, mux(((is_pos_w == lit(4, width: 4)) & load_din), data_1stC_04, data_1stC_14))
    data_1stC_14 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_14),
      NORMAL_C => data_1stC_14,
      FIRST_C => _data_1stc_14_82,
      SECOND_C => data_1stC_14,
      CUBE_END => data_1stC_14
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_24_83 = mux((hold_here & rdma2dp_ready_normal), data_1stC_24, mux(((is_pos_w == lit(4, width: 4)) & load_din), data_1stC_14, data_1stC_24))
    data_1stC_24 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_24),
      NORMAL_C => data_1stC_24,
      FIRST_C => _data_1stc_24_83,
      SECOND_C => data_1stC_24,
      CUBE_END => data_1stC_24
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_34_84 = mux((hold_here & rdma2dp_ready_normal), data_1stC_34, mux(((is_pos_w == lit(4, width: 4)) & load_din), data_1stC_24, data_1stC_34))
    data_1stC_34 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_34),
      NORMAL_C => data_1stC_34,
      FIRST_C => _data_1stc_34_84,
      SECOND_C => data_1stC_34,
      CUBE_END => data_1stC_34
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_05_85 = mux((hold_here & rdma2dp_ready_normal), data_1stC_05, mux(((is_pos_w == lit(5, width: 4)) & load_din), dp_data, data_1stC_05))
    data_1stC_05 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_05),
      NORMAL_C => data_1stC_05,
      FIRST_C => _data_1stc_05_85,
      SECOND_C => data_1stC_05,
      CUBE_END => data_1stC_05
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_15_86 = mux((hold_here & rdma2dp_ready_normal), data_1stC_15, mux(((is_pos_w == lit(5, width: 4)) & load_din), data_1stC_05, data_1stC_15))
    data_1stC_15 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_15),
      NORMAL_C => data_1stC_15,
      FIRST_C => _data_1stc_15_86,
      SECOND_C => data_1stC_15,
      CUBE_END => data_1stC_15
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_25_87 = mux((hold_here & rdma2dp_ready_normal), data_1stC_25, mux(((is_pos_w == lit(5, width: 4)) & load_din), data_1stC_15, data_1stC_25))
    data_1stC_25 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_25),
      NORMAL_C => data_1stC_25,
      FIRST_C => _data_1stc_25_87,
      SECOND_C => data_1stC_25,
      CUBE_END => data_1stC_25
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_35_88 = mux((hold_here & rdma2dp_ready_normal), data_1stC_35, mux(((is_pos_w == lit(5, width: 4)) & load_din), data_1stC_25, data_1stC_35))
    data_1stC_35 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_35),
      NORMAL_C => data_1stC_35,
      FIRST_C => _data_1stc_35_88,
      SECOND_C => data_1stC_35,
      CUBE_END => data_1stC_35
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_06_89 = mux((hold_here & rdma2dp_ready_normal), data_1stC_06, mux(((is_pos_w == lit(6, width: 4)) & load_din), dp_data, data_1stC_06))
    data_1stC_06 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_06),
      NORMAL_C => data_1stC_06,
      FIRST_C => _data_1stc_06_89,
      SECOND_C => data_1stC_06,
      CUBE_END => data_1stC_06
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_16_90 = mux((hold_here & rdma2dp_ready_normal), data_1stC_16, mux(((is_pos_w == lit(6, width: 4)) & load_din), data_1stC_06, data_1stC_16))
    data_1stC_16 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_16),
      NORMAL_C => data_1stC_16,
      FIRST_C => _data_1stc_16_90,
      SECOND_C => data_1stC_16,
      CUBE_END => data_1stC_16
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_26_91 = mux((hold_here & rdma2dp_ready_normal), data_1stC_26, mux(((is_pos_w == lit(6, width: 4)) & load_din), data_1stC_16, data_1stC_26))
    data_1stC_26 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_26),
      NORMAL_C => data_1stC_26,
      FIRST_C => _data_1stc_26_91,
      SECOND_C => data_1stC_26,
      CUBE_END => data_1stC_26
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_36_92 = mux((hold_here & rdma2dp_ready_normal), data_1stC_36, mux(((is_pos_w == lit(6, width: 4)) & load_din), data_1stC_26, data_1stC_36))
    data_1stC_36 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_36),
      NORMAL_C => data_1stC_36,
      FIRST_C => _data_1stc_36_92,
      SECOND_C => data_1stC_36,
      CUBE_END => data_1stC_36
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_07_93 = mux((hold_here & rdma2dp_ready_normal), data_1stC_07, mux(((is_pos_w == lit(7, width: 4)) & load_din), dp_data, data_1stC_07))
    data_1stC_07 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_07),
      NORMAL_C => data_1stC_07,
      FIRST_C => _data_1stc_07_93,
      SECOND_C => data_1stC_07,
      CUBE_END => data_1stC_07
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_17_94 = mux((hold_here & rdma2dp_ready_normal), data_1stC_17, mux(((is_pos_w == lit(7, width: 4)) & load_din), data_1stC_07, data_1stC_17))
    data_1stC_17 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_17),
      NORMAL_C => data_1stC_17,
      FIRST_C => _data_1stc_17_94,
      SECOND_C => data_1stC_17,
      CUBE_END => data_1stC_17
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_27_95 = mux((hold_here & rdma2dp_ready_normal), data_1stC_27, mux(((is_pos_w == lit(7, width: 4)) & load_din), data_1stC_17, data_1stC_27))
    data_1stC_27 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_27),
      NORMAL_C => data_1stC_27,
      FIRST_C => _data_1stc_27_95,
      SECOND_C => data_1stC_27,
      CUBE_END => data_1stC_27
    }, default: lit(0, width: 9), width: 9)
    _data_1stc_37_96 = mux((hold_here & rdma2dp_ready_normal), data_1stC_37, mux(((is_pos_w == lit(7, width: 4)) & load_din), data_1stC_27, data_1stC_37))
    data_1stC_37 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_1stC_37),
      NORMAL_C => data_1stC_37,
      FIRST_C => _data_1stc_37_96,
      SECOND_C => data_1stC_37,
      CUBE_END => data_1stC_37
    }, default: lit(0, width: 9), width: 9)
    _data_shift_40_97 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(0, width: 4)), data_shift_30, data_shift_40), mux(((is_pos_w == lit(0, width: 4)) & load_din), data_shift_30, data_shift_40))
    _data_shift_40_98 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(0, width: 4)), data_shift_30, data_shift_40), data_shift_40)
    data_shift_40 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_40),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_30, data_shift_40), data_shift_40),
      FIRST_C => _data_shift_40_97,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_1stC_30, data_shift_40), data_shift_40),
      CUBE_END => _data_shift_40_98
    }, default: lit(0, width: 9), width: 9)
    _data_shift_50_99 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(0, width: 4)), data_shift_40, data_shift_50), mux(((is_pos_w == lit(0, width: 4)) & load_din), data_shift_40, data_shift_50))
    _data_shift_50_100 = mux(load_din, mux((is_pos_w == lit(0, width: 4)), lit(0, width: 9), data_shift_50), data_shift_50)
    _data_shift_50_101 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(0, width: 4)), data_shift_40, data_shift_50), data_shift_50)
    data_shift_50 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_50),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_40, data_shift_50), data_shift_50),
      FIRST_C => _data_shift_50_99,
      SECOND_C => _data_shift_50_100,
      CUBE_END => _data_shift_50_101
    }, default: lit(0, width: 9), width: 9)
    _data_shift_60_102 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(0, width: 4)), data_shift_50, data_shift_60), mux(((is_pos_w == lit(0, width: 4)) & load_din), data_shift_50, data_shift_60))
    _data_shift_60_103 = mux(load_din, mux((is_pos_w == lit(0, width: 4)), lit(0, width: 9), data_shift_60), data_shift_60)
    _data_shift_60_104 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(0, width: 4)), data_shift_50, data_shift_60), data_shift_60)
    data_shift_60 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_60),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_50, data_shift_60), data_shift_60),
      FIRST_C => _data_shift_60_102,
      SECOND_C => _data_shift_60_103,
      CUBE_END => _data_shift_60_104
    }, default: lit(0, width: 9), width: 9)
    _data_shift_70_105 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(0, width: 4)), data_shift_60, data_shift_70), mux(((is_pos_w == lit(0, width: 4)) & load_din), data_shift_60, data_shift_70))
    _data_shift_70_106 = mux(load_din, mux((is_pos_w == lit(0, width: 4)), lit(0, width: 9), data_shift_70), data_shift_70)
    _data_shift_70_107 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(0, width: 4)), data_shift_60, data_shift_70), data_shift_70)
    data_shift_70 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_70),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_60, data_shift_70), data_shift_70),
      FIRST_C => _data_shift_70_105,
      SECOND_C => _data_shift_70_106,
      CUBE_END => _data_shift_70_107
    }, default: lit(0, width: 9), width: 9)
    _data_shift_80_108 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(0, width: 4)), data_shift_70, data_shift_80), mux(((is_pos_w == lit(0, width: 4)) & load_din), data_shift_70, data_shift_80))
    _data_shift_80_109 = mux(load_din, mux((is_pos_w == lit(0, width: 4)), lit(0, width: 9), data_shift_80), data_shift_80)
    _data_shift_80_110 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(0, width: 4)), data_shift_70, data_shift_80), data_shift_80)
    data_shift_80 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_80),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(0, width: 4)), data_shift_70, data_shift_80), data_shift_80),
      FIRST_C => _data_shift_80_108,
      SECOND_C => _data_shift_80_109,
      CUBE_END => _data_shift_80_110
    }, default: lit(0, width: 9), width: 9)
    _data_shift_41_111 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(1, width: 4)), data_shift_31, data_shift_41), mux(((is_pos_w == lit(1, width: 4)) & load_din), data_shift_31, data_shift_41))
    _data_shift_41_112 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(1, width: 4)), data_shift_31, data_shift_41), data_shift_41)
    data_shift_41 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_41),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_31, data_shift_41), data_shift_41),
      FIRST_C => _data_shift_41_111,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_1stC_31, data_shift_41), data_shift_41),
      CUBE_END => _data_shift_41_112
    }, default: lit(0, width: 9), width: 9)
    _data_shift_51_113 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(1, width: 4)), data_shift_41, data_shift_51), mux(((is_pos_w == lit(1, width: 4)) & load_din), data_shift_41, data_shift_51))
    _data_shift_51_114 = mux(load_din, mux((is_pos_w == lit(1, width: 4)), lit(0, width: 9), data_shift_51), data_shift_51)
    _data_shift_51_115 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(1, width: 4)), data_shift_41, data_shift_51), data_shift_51)
    data_shift_51 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_51),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_41, data_shift_51), data_shift_51),
      FIRST_C => _data_shift_51_113,
      SECOND_C => _data_shift_51_114,
      CUBE_END => _data_shift_51_115
    }, default: lit(0, width: 9), width: 9)
    _data_shift_61_116 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(1, width: 4)), data_shift_51, data_shift_61), mux(((is_pos_w == lit(1, width: 4)) & load_din), data_shift_51, data_shift_61))
    _data_shift_61_117 = mux(load_din, mux((is_pos_w == lit(1, width: 4)), lit(0, width: 9), data_shift_61), data_shift_61)
    _data_shift_61_118 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(1, width: 4)), data_shift_51, data_shift_61), data_shift_61)
    data_shift_61 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_61),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_51, data_shift_61), data_shift_61),
      FIRST_C => _data_shift_61_116,
      SECOND_C => _data_shift_61_117,
      CUBE_END => _data_shift_61_118
    }, default: lit(0, width: 9), width: 9)
    _data_shift_71_119 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(1, width: 4)), data_shift_61, data_shift_71), mux(((is_pos_w == lit(1, width: 4)) & load_din), data_shift_61, data_shift_71))
    _data_shift_71_120 = mux(load_din, mux((is_pos_w == lit(1, width: 4)), lit(0, width: 9), data_shift_71), data_shift_71)
    _data_shift_71_121 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(1, width: 4)), data_shift_61, data_shift_71), data_shift_71)
    data_shift_71 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_71),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_61, data_shift_71), data_shift_71),
      FIRST_C => _data_shift_71_119,
      SECOND_C => _data_shift_71_120,
      CUBE_END => _data_shift_71_121
    }, default: lit(0, width: 9), width: 9)
    _data_shift_81_122 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(1, width: 4)), data_shift_71, data_shift_81), mux(((is_pos_w == lit(1, width: 4)) & load_din), data_shift_71, data_shift_81))
    _data_shift_81_123 = mux(load_din, mux((is_pos_w == lit(1, width: 4)), lit(0, width: 9), data_shift_81), data_shift_81)
    _data_shift_81_124 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(1, width: 4)), data_shift_71, data_shift_81), data_shift_81)
    data_shift_81 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_81),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(1, width: 4)), data_shift_71, data_shift_81), data_shift_81),
      FIRST_C => _data_shift_81_122,
      SECOND_C => _data_shift_81_123,
      CUBE_END => _data_shift_81_124
    }, default: lit(0, width: 9), width: 9)
    _data_shift_42_125 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(2, width: 4)), data_shift_32, data_shift_42), mux(((is_pos_w == lit(2, width: 4)) & load_din), data_shift_32, data_shift_42))
    _data_shift_42_126 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(2, width: 4)), data_shift_32, data_shift_42), data_shift_42)
    data_shift_42 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_42),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_32, data_shift_42), data_shift_42),
      FIRST_C => _data_shift_42_125,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_1stC_32, data_shift_42), data_shift_42),
      CUBE_END => _data_shift_42_126
    }, default: lit(0, width: 9), width: 9)
    _data_shift_52_127 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(2, width: 4)), data_shift_42, data_shift_52), mux(((is_pos_w == lit(2, width: 4)) & load_din), data_shift_42, data_shift_52))
    _data_shift_52_128 = mux(load_din, mux((is_pos_w == lit(2, width: 4)), lit(0, width: 9), data_shift_52), data_shift_52)
    _data_shift_52_129 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(2, width: 4)), data_shift_42, data_shift_52), data_shift_52)
    data_shift_52 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_52),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_42, data_shift_52), data_shift_52),
      FIRST_C => _data_shift_52_127,
      SECOND_C => _data_shift_52_128,
      CUBE_END => _data_shift_52_129
    }, default: lit(0, width: 9), width: 9)
    _data_shift_62_130 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(2, width: 4)), data_shift_52, data_shift_62), mux(((is_pos_w == lit(2, width: 4)) & load_din), data_shift_52, data_shift_62))
    _data_shift_62_131 = mux(load_din, mux((is_pos_w == lit(2, width: 4)), lit(0, width: 9), data_shift_62), data_shift_62)
    _data_shift_62_132 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(2, width: 4)), data_shift_52, data_shift_62), data_shift_62)
    data_shift_62 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_62),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_52, data_shift_62), data_shift_62),
      FIRST_C => _data_shift_62_130,
      SECOND_C => _data_shift_62_131,
      CUBE_END => _data_shift_62_132
    }, default: lit(0, width: 9), width: 9)
    _data_shift_72_133 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(2, width: 4)), data_shift_62, data_shift_72), mux(((is_pos_w == lit(2, width: 4)) & load_din), data_shift_62, data_shift_72))
    _data_shift_72_134 = mux(load_din, mux((is_pos_w == lit(2, width: 4)), lit(0, width: 9), data_shift_72), data_shift_72)
    _data_shift_72_135 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(2, width: 4)), data_shift_62, data_shift_72), data_shift_72)
    data_shift_72 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_72),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_62, data_shift_72), data_shift_72),
      FIRST_C => _data_shift_72_133,
      SECOND_C => _data_shift_72_134,
      CUBE_END => _data_shift_72_135
    }, default: lit(0, width: 9), width: 9)
    _data_shift_82_136 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(2, width: 4)), data_shift_72, data_shift_82), mux(((is_pos_w == lit(2, width: 4)) & load_din), data_shift_72, data_shift_82))
    _data_shift_82_137 = mux(load_din, mux((is_pos_w == lit(2, width: 4)), lit(0, width: 9), data_shift_82), data_shift_82)
    _data_shift_82_138 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(2, width: 4)), data_shift_72, data_shift_82), data_shift_82)
    data_shift_82 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_82),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(2, width: 4)), data_shift_72, data_shift_82), data_shift_82),
      FIRST_C => _data_shift_82_136,
      SECOND_C => _data_shift_82_137,
      CUBE_END => _data_shift_82_138
    }, default: lit(0, width: 9), width: 9)
    _data_shift_43_139 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(3, width: 4)), data_shift_33, data_shift_43), mux(((is_pos_w == lit(3, width: 4)) & load_din), data_shift_33, data_shift_43))
    _data_shift_43_140 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(3, width: 4)), data_shift_33, data_shift_43), data_shift_43)
    data_shift_43 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_43),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_33, data_shift_43), data_shift_43),
      FIRST_C => _data_shift_43_139,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_1stC_33, data_shift_43), data_shift_43),
      CUBE_END => _data_shift_43_140
    }, default: lit(0, width: 9), width: 9)
    _data_shift_53_141 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(3, width: 4)), data_shift_43, data_shift_53), mux(((is_pos_w == lit(3, width: 4)) & load_din), data_shift_43, data_shift_53))
    _data_shift_53_142 = mux(load_din, mux((is_pos_w == lit(3, width: 4)), lit(0, width: 9), data_shift_53), data_shift_53)
    _data_shift_53_143 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(3, width: 4)), data_shift_43, data_shift_53), data_shift_53)
    data_shift_53 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_53),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_43, data_shift_53), data_shift_53),
      FIRST_C => _data_shift_53_141,
      SECOND_C => _data_shift_53_142,
      CUBE_END => _data_shift_53_143
    }, default: lit(0, width: 9), width: 9)
    _data_shift_63_144 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(3, width: 4)), data_shift_53, data_shift_63), mux(((is_pos_w == lit(3, width: 4)) & load_din), data_shift_53, data_shift_63))
    _data_shift_63_145 = mux(load_din, mux((is_pos_w == lit(3, width: 4)), lit(0, width: 9), data_shift_63), data_shift_63)
    _data_shift_63_146 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(3, width: 4)), data_shift_53, data_shift_63), data_shift_63)
    data_shift_63 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_63),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_53, data_shift_63), data_shift_63),
      FIRST_C => _data_shift_63_144,
      SECOND_C => _data_shift_63_145,
      CUBE_END => _data_shift_63_146
    }, default: lit(0, width: 9), width: 9)
    _data_shift_73_147 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(3, width: 4)), data_shift_63, data_shift_73), mux(((is_pos_w == lit(3, width: 4)) & load_din), data_shift_63, data_shift_73))
    _data_shift_73_148 = mux(load_din, mux((is_pos_w == lit(3, width: 4)), lit(0, width: 9), data_shift_73), data_shift_73)
    _data_shift_73_149 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(3, width: 4)), data_shift_63, data_shift_73), data_shift_73)
    data_shift_73 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_73),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_63, data_shift_73), data_shift_73),
      FIRST_C => _data_shift_73_147,
      SECOND_C => _data_shift_73_148,
      CUBE_END => _data_shift_73_149
    }, default: lit(0, width: 9), width: 9)
    _data_shift_83_150 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(3, width: 4)), data_shift_73, data_shift_83), mux(((is_pos_w == lit(3, width: 4)) & load_din), data_shift_73, data_shift_83))
    _data_shift_83_151 = mux(load_din, mux((is_pos_w == lit(3, width: 4)), lit(0, width: 9), data_shift_83), data_shift_83)
    _data_shift_83_152 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(3, width: 4)), data_shift_73, data_shift_83), data_shift_83)
    data_shift_83 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_83),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(3, width: 4)), data_shift_73, data_shift_83), data_shift_83),
      FIRST_C => _data_shift_83_150,
      SECOND_C => _data_shift_83_151,
      CUBE_END => _data_shift_83_152
    }, default: lit(0, width: 9), width: 9)
    _data_shift_44_153 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(4, width: 4)), data_shift_34, data_shift_44), mux(((is_pos_w == lit(4, width: 4)) & load_din), data_shift_34, data_shift_44))
    _data_shift_44_154 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(4, width: 4)), data_shift_34, data_shift_44), data_shift_44)
    data_shift_44 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_44),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_34, data_shift_44), data_shift_44),
      FIRST_C => _data_shift_44_153,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_1stC_34, data_shift_44), data_shift_44),
      CUBE_END => _data_shift_44_154
    }, default: lit(0, width: 9), width: 9)
    _data_shift_54_155 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(4, width: 4)), data_shift_44, data_shift_54), mux(((is_pos_w == lit(4, width: 4)) & load_din), data_shift_44, data_shift_54))
    _data_shift_54_156 = mux(load_din, mux((is_pos_w == lit(4, width: 4)), lit(0, width: 9), data_shift_54), data_shift_54)
    _data_shift_54_157 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(4, width: 4)), data_shift_44, data_shift_54), data_shift_54)
    data_shift_54 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_54),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_44, data_shift_54), data_shift_54),
      FIRST_C => _data_shift_54_155,
      SECOND_C => _data_shift_54_156,
      CUBE_END => _data_shift_54_157
    }, default: lit(0, width: 9), width: 9)
    _data_shift_64_158 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(4, width: 4)), data_shift_54, data_shift_64), mux(((is_pos_w == lit(4, width: 4)) & load_din), data_shift_54, data_shift_64))
    _data_shift_64_159 = mux(load_din, mux((is_pos_w == lit(4, width: 4)), lit(0, width: 9), data_shift_64), data_shift_64)
    _data_shift_64_160 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(4, width: 4)), data_shift_54, data_shift_64), data_shift_64)
    data_shift_64 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_64),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_54, data_shift_64), data_shift_64),
      FIRST_C => _data_shift_64_158,
      SECOND_C => _data_shift_64_159,
      CUBE_END => _data_shift_64_160
    }, default: lit(0, width: 9), width: 9)
    _data_shift_74_161 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(4, width: 4)), data_shift_64, data_shift_74), mux(((is_pos_w == lit(4, width: 4)) & load_din), data_shift_64, data_shift_74))
    _data_shift_74_162 = mux(load_din, mux((is_pos_w == lit(4, width: 4)), lit(0, width: 9), data_shift_74), data_shift_74)
    _data_shift_74_163 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(4, width: 4)), data_shift_64, data_shift_74), data_shift_74)
    data_shift_74 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_74),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_64, data_shift_74), data_shift_74),
      FIRST_C => _data_shift_74_161,
      SECOND_C => _data_shift_74_162,
      CUBE_END => _data_shift_74_163
    }, default: lit(0, width: 9), width: 9)
    _data_shift_84_164 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(4, width: 4)), data_shift_74, data_shift_84), mux(((is_pos_w == lit(4, width: 4)) & load_din), data_shift_74, data_shift_84))
    _data_shift_84_165 = mux(load_din, mux((is_pos_w == lit(4, width: 4)), lit(0, width: 9), data_shift_84), data_shift_84)
    _data_shift_84_166 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(4, width: 4)), data_shift_74, data_shift_84), data_shift_84)
    data_shift_84 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_84),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(4, width: 4)), data_shift_74, data_shift_84), data_shift_84),
      FIRST_C => _data_shift_84_164,
      SECOND_C => _data_shift_84_165,
      CUBE_END => _data_shift_84_166
    }, default: lit(0, width: 9), width: 9)
    _data_shift_45_167 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(5, width: 4)), data_shift_35, data_shift_45), mux(((is_pos_w == lit(5, width: 4)) & load_din), data_shift_35, data_shift_45))
    _data_shift_45_168 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(5, width: 4)), data_shift_35, data_shift_45), data_shift_45)
    data_shift_45 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_45),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_35, data_shift_45), data_shift_45),
      FIRST_C => _data_shift_45_167,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_1stC_35, data_shift_45), data_shift_45),
      CUBE_END => _data_shift_45_168
    }, default: lit(0, width: 9), width: 9)
    _data_shift_55_169 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(5, width: 4)), data_shift_45, data_shift_55), mux(((is_pos_w == lit(5, width: 4)) & load_din), data_shift_45, data_shift_55))
    _data_shift_55_170 = mux(load_din, mux((is_pos_w == lit(5, width: 4)), lit(0, width: 9), data_shift_55), data_shift_55)
    _data_shift_55_171 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(5, width: 4)), data_shift_45, data_shift_55), data_shift_55)
    data_shift_55 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_55),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_45, data_shift_55), data_shift_55),
      FIRST_C => _data_shift_55_169,
      SECOND_C => _data_shift_55_170,
      CUBE_END => _data_shift_55_171
    }, default: lit(0, width: 9), width: 9)
    _data_shift_65_172 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(5, width: 4)), data_shift_55, data_shift_65), mux(((is_pos_w == lit(5, width: 4)) & load_din), data_shift_55, data_shift_65))
    _data_shift_65_173 = mux(load_din, mux((is_pos_w == lit(5, width: 4)), lit(0, width: 9), data_shift_65), data_shift_65)
    _data_shift_65_174 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(5, width: 4)), data_shift_55, data_shift_65), data_shift_65)
    data_shift_65 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_65),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_55, data_shift_65), data_shift_65),
      FIRST_C => _data_shift_65_172,
      SECOND_C => _data_shift_65_173,
      CUBE_END => _data_shift_65_174
    }, default: lit(0, width: 9), width: 9)
    _data_shift_75_175 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(5, width: 4)), data_shift_65, data_shift_75), mux(((is_pos_w == lit(5, width: 4)) & load_din), data_shift_65, data_shift_75))
    _data_shift_75_176 = mux(load_din, mux((is_pos_w == lit(5, width: 4)), lit(0, width: 9), data_shift_75), data_shift_75)
    _data_shift_75_177 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(5, width: 4)), data_shift_65, data_shift_75), data_shift_75)
    data_shift_75 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_75),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_65, data_shift_75), data_shift_75),
      FIRST_C => _data_shift_75_175,
      SECOND_C => _data_shift_75_176,
      CUBE_END => _data_shift_75_177
    }, default: lit(0, width: 9), width: 9)
    _data_shift_85_178 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(5, width: 4)), data_shift_75, data_shift_85), mux(((is_pos_w == lit(5, width: 4)) & load_din), data_shift_75, data_shift_85))
    _data_shift_85_179 = mux(load_din, mux((is_pos_w == lit(5, width: 4)), lit(0, width: 9), data_shift_85), data_shift_85)
    _data_shift_85_180 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(5, width: 4)), data_shift_75, data_shift_85), data_shift_85)
    data_shift_85 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_85),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(5, width: 4)), data_shift_75, data_shift_85), data_shift_85),
      FIRST_C => _data_shift_85_178,
      SECOND_C => _data_shift_85_179,
      CUBE_END => _data_shift_85_180
    }, default: lit(0, width: 9), width: 9)
    _data_shift_46_181 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(6, width: 4)), data_shift_36, data_shift_46), mux(((is_pos_w == lit(6, width: 4)) & load_din), data_shift_36, data_shift_46))
    _data_shift_46_182 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(6, width: 4)), data_shift_36, data_shift_46), data_shift_46)
    data_shift_46 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_46),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_36, data_shift_46), data_shift_46),
      FIRST_C => _data_shift_46_181,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_1stC_36, data_shift_46), data_shift_46),
      CUBE_END => _data_shift_46_182
    }, default: lit(0, width: 9), width: 9)
    _data_shift_56_183 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(6, width: 4)), data_shift_46, data_shift_56), mux(((is_pos_w == lit(6, width: 4)) & load_din), data_shift_46, data_shift_56))
    _data_shift_56_184 = mux(load_din, mux((is_pos_w == lit(6, width: 4)), lit(0, width: 9), data_shift_56), data_shift_56)
    _data_shift_56_185 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(6, width: 4)), data_shift_46, data_shift_56), data_shift_56)
    data_shift_56 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_56),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_46, data_shift_56), data_shift_56),
      FIRST_C => _data_shift_56_183,
      SECOND_C => _data_shift_56_184,
      CUBE_END => _data_shift_56_185
    }, default: lit(0, width: 9), width: 9)
    _data_shift_66_186 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(6, width: 4)), data_shift_56, data_shift_66), mux(((is_pos_w == lit(6, width: 4)) & load_din), data_shift_56, data_shift_66))
    _data_shift_66_187 = mux(load_din, mux((is_pos_w == lit(6, width: 4)), lit(0, width: 9), data_shift_66), data_shift_66)
    _data_shift_66_188 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(6, width: 4)), data_shift_56, data_shift_66), data_shift_66)
    data_shift_66 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_66),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_56, data_shift_66), data_shift_66),
      FIRST_C => _data_shift_66_186,
      SECOND_C => _data_shift_66_187,
      CUBE_END => _data_shift_66_188
    }, default: lit(0, width: 9), width: 9)
    _data_shift_76_189 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(6, width: 4)), data_shift_66, data_shift_76), mux(((is_pos_w == lit(6, width: 4)) & load_din), data_shift_66, data_shift_76))
    _data_shift_76_190 = mux(load_din, mux((is_pos_w == lit(6, width: 4)), lit(0, width: 9), data_shift_76), data_shift_76)
    _data_shift_76_191 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(6, width: 4)), data_shift_66, data_shift_76), data_shift_76)
    data_shift_76 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_76),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_66, data_shift_76), data_shift_76),
      FIRST_C => _data_shift_76_189,
      SECOND_C => _data_shift_76_190,
      CUBE_END => _data_shift_76_191
    }, default: lit(0, width: 9), width: 9)
    _data_shift_86_192 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(6, width: 4)), data_shift_76, data_shift_86), mux(((is_pos_w == lit(6, width: 4)) & load_din), data_shift_76, data_shift_86))
    _data_shift_86_193 = mux(load_din, mux((is_pos_w == lit(6, width: 4)), lit(0, width: 9), data_shift_86), data_shift_86)
    _data_shift_86_194 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(6, width: 4)), data_shift_76, data_shift_86), data_shift_86)
    data_shift_86 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_86),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(6, width: 4)), data_shift_76, data_shift_86), data_shift_86),
      FIRST_C => _data_shift_86_192,
      SECOND_C => _data_shift_86_193,
      CUBE_END => _data_shift_86_194
    }, default: lit(0, width: 9), width: 9)
    _data_shift_47_195 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(7, width: 4)), data_shift_37, data_shift_47), mux(((is_pos_w == lit(7, width: 4)) & load_din), data_shift_37, data_shift_47))
    _data_shift_47_196 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(7, width: 4)), data_shift_37, data_shift_47), data_shift_47)
    data_shift_47 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_47),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_37, data_shift_47), data_shift_47),
      FIRST_C => _data_shift_47_195,
      SECOND_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_1stC_37, data_shift_47), data_shift_47),
      CUBE_END => _data_shift_47_196
    }, default: lit(0, width: 9), width: 9)
    _data_shift_57_197 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(7, width: 4)), data_shift_47, data_shift_57), mux(((is_pos_w == lit(7, width: 4)) & load_din), data_shift_47, data_shift_57))
    _data_shift_57_198 = mux(load_din, mux((is_pos_w == lit(7, width: 4)), lit(0, width: 9), data_shift_57), data_shift_57)
    _data_shift_57_199 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(7, width: 4)), data_shift_47, data_shift_57), data_shift_57)
    data_shift_57 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_57),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_47, data_shift_57), data_shift_57),
      FIRST_C => _data_shift_57_197,
      SECOND_C => _data_shift_57_198,
      CUBE_END => _data_shift_57_199
    }, default: lit(0, width: 9), width: 9)
    _data_shift_67_200 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(7, width: 4)), data_shift_57, data_shift_67), mux(((is_pos_w == lit(7, width: 4)) & load_din), data_shift_57, data_shift_67))
    _data_shift_67_201 = mux(load_din, mux((is_pos_w == lit(7, width: 4)), lit(0, width: 9), data_shift_67), data_shift_67)
    _data_shift_67_202 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(7, width: 4)), data_shift_57, data_shift_67), data_shift_67)
    data_shift_67 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_67),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_57, data_shift_67), data_shift_67),
      FIRST_C => _data_shift_67_200,
      SECOND_C => _data_shift_67_201,
      CUBE_END => _data_shift_67_202
    }, default: lit(0, width: 9), width: 9)
    _data_shift_77_203 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(7, width: 4)), data_shift_67, data_shift_77), mux(((is_pos_w == lit(7, width: 4)) & load_din), data_shift_67, data_shift_77))
    _data_shift_77_204 = mux(load_din, mux((is_pos_w == lit(7, width: 4)), lit(0, width: 9), data_shift_77), data_shift_77)
    _data_shift_77_205 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(7, width: 4)), data_shift_67, data_shift_77), data_shift_77)
    data_shift_77 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_77),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_67, data_shift_77), data_shift_77),
      FIRST_C => _data_shift_77_203,
      SECOND_C => _data_shift_77_204,
      CUBE_END => _data_shift_77_205
    }, default: lit(0, width: 9), width: 9)
    _data_shift_87_206 = mux((hold_here & rdma2dp_ready_normal), mux((width_pre_cnt == lit(7, width: 4)), data_shift_77, data_shift_87), mux(((is_pos_w == lit(7, width: 4)) & load_din), data_shift_77, data_shift_87))
    _data_shift_87_207 = mux(load_din, mux((is_pos_w == lit(7, width: 4)), lit(0, width: 9), data_shift_87), data_shift_87)
    _data_shift_87_208 = mux(rdma2dp_ready_normal, mux((cube_end_width_cnt == lit(7, width: 4)), data_shift_77, data_shift_87), data_shift_87)
    data_shift_87 <= case_expr(stat_cur, {
      WAIT => mux(load_din, lit(0, width: 9), data_shift_87),
      NORMAL_C => mux(load_din, mux((is_pos_w == lit(7, width: 4)), data_shift_77, data_shift_87), data_shift_87),
      FIRST_C => _data_shift_87_206,
      SECOND_C => _data_shift_87_207,
      CUBE_END => _data_shift_87_208
    }, default: lit(0, width: 9), width: 9)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_pre: 0 } do
    width_pre <= mux((((((stat_cur == lit(NORMAL_C, width: 3)) & is_last_c) & is_b_sync) & is_posc_end) & load_din), is_width, width_pre)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_cur_2: 0 } do
    _width_cur_2_209 = (((stat_cur == lit(FIRST_C, width: 3)) & (is_pos_w.resize(32) == lit(0, width: 32))) & load_din)
    width_cur_2 <= mux(_width_cur_2_209, is_width, width_cur_2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { hold_here: 0 } do
    _hold_here_210 = mux(((is_pos_w == is_width) & load_din), lit(1, width: 1), mux(((width_pre_cnt == width_pre) & rdma2dp_ready_normal), lit(0, width: 1), hold_here))
    hold_here <= mux(((stat_cur == lit(FIRST_C, width: 3)) & more2less), _hold_here_210, mux(self.NormalC2CubeEnd, lit(1, width: 1), mux(cube_done, lit(0, width: 1), hold_here)))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_pre_cnt: 0 } do
    _width_pre_cnt_211 = mux((hold_here & rdma2dp_ready_normal), (width_pre_cnt + lit(1, width: 4)).resize(4), width_pre_cnt)
    _width_pre_cnt_212 = mux(((is_pos_w == is_width) & load_din), (is_width + lit(1, width: 4)).resize(4), _width_pre_cnt_211)
    width_pre_cnt <= mux(((stat_cur == lit(FIRST_C, width: 3)) & more2less), _width_pre_cnt_212, lit(0, width: 4))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { hold_4ele_cnt: 0 } do
    _hold_4ele_cnt_213 = ((((stat_cur == lit(FIRST_C, width: 3)) & more2less) & hold_here) & (width_pre_cnt == width_pre))
    hold_4ele_cnt <= mux((_hold_4ele_cnt_213 & rdma2dp_ready_normal), mux(is_hold_4ele_done, lit(0, width: 2), (hold_4ele_cnt + lit(1, width: 2)).resize(2)), hold_4ele_cnt)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_width: 0 } do
    last_width <= mux((self.NormalC2CubeEnd & load_din), is_width, last_width)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cube_end_width_cnt: 0 } do
    _cube_end_width_cnt_214 = mux((cube_end_width_cnt == last_width), lit(0, width: 4), (cube_end_width_cnt.resize(32) + lit(1, width: 32)).resize(32).resize(4))
    cube_end_width_cnt <= mux((stat_cur == lit(CUBE_END, width: 3)), mux(rdma2dp_ready_normal, _cube_end_width_cnt_214, cube_end_width_cnt), lit(0, width: 4))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { cube_end_c_cnt: 0 } do
    _cube_end_c_cnt_215 = mux((cube_end_width_cnt == last_width), (cube_end_c_cnt + lit(1, width: 3)).resize(3), cube_end_c_cnt)
    cube_end_c_cnt <= mux((stat_cur == lit(CUBE_END, width: 3)), mux(rdma2dp_ready_normal, _cube_end_c_cnt_215, cube_end_c_cnt), lit(0, width: 3))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stat_cur_dly: 0 } do
    stat_cur_dly <= mux((load_din_full == lit(1, width: 1)), stat_cur, stat_cur_dly)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { more2less_dly: 0 } do
    more2less_dly <= mux((load_din_full == lit(1, width: 1)), more2less, more2less_dly)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { less2more_dly: 0 } do
    less2more_dly <= mux((load_din_full == lit(1, width: 1)), less2more, less2more_dly)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { hold_here_dly: 0 } do
    hold_here_dly <= mux((load_din_full == lit(1, width: 1)), hold_here, hold_here_dly)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_pos_w_dly: 0 } do
    is_pos_w_dly <= mux(((stat_cur == lit(CUBE_END, width: 3)) & rdma2dp_ready_normal), cube_end_width_cnt, mux(load_din, is_pos_w, is_pos_w_dly))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_pre_cnt_dly: 0 } do
    width_pre_cnt_dly <= mux((load_din_full == lit(1, width: 1)), width_pre_cnt, width_pre_cnt_dly)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_pre_dly: 0 } do
    width_pre_dly <= mux((load_din_full == lit(1, width: 1)), width_pre, width_pre_dly)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_data: 0 } do
    _buffer_data_216 = (((stat_cur_dly == lit(NORMAL_C, width: 3)) | (stat_cur_dly == lit(SECOND_C, width: 3))) | (stat_cur_dly == lit(CUBE_END, width: 3)))
    _buffer_data_217 = cat(
      data_shift_07, data_shift_17, data_shift_27, data_shift_37, data_shift_47, data_shift_57,
      data_shift_67, data_shift_77, data_shift_87
    )
    _buffer_data_218 = cat(
      data_shift_06, data_shift_16, data_shift_26, data_shift_36, data_shift_46, data_shift_56,
      data_shift_66, data_shift_76, data_shift_86
    )
    _buffer_data_219 = cat(
      data_shift_05, data_shift_15, data_shift_25, data_shift_35, data_shift_45, data_shift_55,
      data_shift_65, data_shift_75, data_shift_85
    )
    _buffer_data_220 = cat(
      data_shift_04, data_shift_14, data_shift_24, data_shift_34, data_shift_44, data_shift_54,
      data_shift_64, data_shift_74, data_shift_84
    )
    _buffer_data_221 = cat(
      data_shift_03, data_shift_13, data_shift_23, data_shift_33, data_shift_43, data_shift_53,
      data_shift_63, data_shift_73, data_shift_83
    )
    _buffer_data_222 = cat(
      data_shift_02, data_shift_12, data_shift_22, data_shift_32, data_shift_42, data_shift_52,
      data_shift_62, data_shift_72, data_shift_82
    )
    _buffer_data_223 = cat(
      data_shift_01, data_shift_11, data_shift_21, data_shift_31, data_shift_41, data_shift_51,
      data_shift_61, data_shift_71, data_shift_81
    )
    _buffer_data_224 = cat(
      data_shift_00, data_shift_10, data_shift_20, data_shift_30, data_shift_40, data_shift_50,
      data_shift_60, data_shift_70, data_shift_80
    )
    _buffer_data_225 = case_expr(is_pos_w_dly, {
      7 => _buffer_data_217,
      6 => _buffer_data_218,
      5 => _buffer_data_219,
      4 => _buffer_data_220,
      3 => _buffer_data_221,
      2 => _buffer_data_222,
      1 => _buffer_data_223,
      0 => _buffer_data_224
    }, default: buffer_data, width: 81)
    _buffer_data_226 = case_expr(width_pre_cnt_dly, {
      7 => _buffer_data_217,
      6 => _buffer_data_218,
      5 => _buffer_data_219,
      4 => _buffer_data_220,
      3 => _buffer_data_221,
      2 => _buffer_data_222,
      1 => _buffer_data_223,
      0 => _buffer_data_224
    }, default: buffer_data, width: 81)
    _buffer_data_227 = mux(data_shift_load, _buffer_data_225, mux((hold_here_dly & data_shift_ready), _buffer_data_226, buffer_data))
    _buffer_data_228 = mux((is_pos_w_dly.ule(width_pre_dly) & data_shift_load), _buffer_data_225, mux(data_shift_load, lit(0, width: 81), buffer_data))
    _buffer_data_229 = mux((stat_cur_dly == lit(FIRST_C, width: 3)), mux(more2less_dly, _buffer_data_227, _buffer_data_228), mux(data_shift_ready, lit(0, width: 81), buffer_data))
    buffer_data <= mux((_buffer_data_216 & data_shift_load), _buffer_data_225, _buffer_data_229)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buf_dat_vld: 0 } do
    buf_dat_vld <= mux(data_shift_valid, lit(1, width: 1), mux(buf_dat_rdy, lit(0, width: 1), buf_dat_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { stat_cur_dly2: 0 } do
    stat_cur_dly2 <= mux((data_shift_load_all == lit(1, width: 1)), stat_cur_dly, stat_cur_dly2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { less2more_dly2: 0 } do
    less2more_dly2 <= mux((data_shift_load_all == lit(1, width: 1)), less2more_dly, less2more_dly2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { is_pos_w_dly2: 0 } do
    is_pos_w_dly2 <= mux((data_shift_load_all == lit(1, width: 1)), is_pos_w_dly, is_pos_w_dly2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_pre_dly2: 0 } do
    width_pre_dly2 <= mux((data_shift_load_all == lit(1, width: 1)), width_pre_dly, width_pre_dly2)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { width_align: 0 } do
    width_align <= mux(((((is_b_sync & load_din) & (~self.FIRST_C_bf_end)) | self.FIRST_C_end) == lit(1, width: 1)), is_width, width_align)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_w_align: 0 } do
    last_w_align <= mux(((((is_b_sync & load_din) & (~self.FIRST_C_bf_end)) | self.FIRST_C_end) == lit(1, width: 1)), is_last_w, last_w_align)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_h_align: 0 } do
    last_h_align <= mux(((((is_b_sync & load_din) & (~self.FIRST_C_bf_end)) | self.FIRST_C_end) == lit(1, width: 1)), is_last_h, last_h_align)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { last_c_align: 0 } do
    last_c_align <= mux(((((is_b_sync & load_din) & (~self.FIRST_C_bf_end)) | self.FIRST_C_end) == lit(1, width: 1)), is_last_c, last_c_align)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pos_c_align: 0 } do
    pos_c_align <= mux(self.FIRST_C_end, lit(0, width: 5), mux(((is_b_sync & load_din) & (~self.FIRST_C_bf_end)), is_pos_c, pos_c_align))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pos_w_dly1: 0, width_dly1: 0, pos_c_dly1: 0, b_sync_dly1: 0, last_w_dly1: 0, last_h_dly1: 0, last_c_dly1: 0 } do
    _pos_w_dly1_230 = ((((stat_cur == lit(NORMAL_C, width: 3)) | (stat_cur == lit(SECOND_C, width: 3))) & load_din) | ((stat_cur == lit(CUBE_END, width: 3)) & rdma2dp_ready_normal))
    _pos_w_dly1_231 = mux(less2more, mux((l2m_1stC_vld & load_din), pos_w_align, pos_w_dly1), mux(load_din, pos_w_align, pos_w_dly1))
    _pos_w_dly1_232 = mux((more2less & rdma2dp_ready_normal), mux(hold_here, pos_w_align, mux(load_din, pos_w_align, pos_w_dly1)), _pos_w_dly1_231)
    pos_w_dly1 <= mux(_pos_w_dly1_230, pos_w_align, mux((stat_cur == lit(FIRST_C, width: 3)), _pos_w_dly1_232, pos_w_dly1))
    _width_dly1_233 = mux(less2more, mux((l2m_1stC_vld & load_din), width_align, width_dly1), mux(load_din, width_align, width_dly1))
    _width_dly1_234 = mux((more2less & rdma2dp_ready_normal), mux(hold_here, width_align, mux(load_din, width_align, width_dly1)), _width_dly1_233)
    width_dly1 <= mux(_pos_w_dly1_230, width_align, mux((stat_cur == lit(FIRST_C, width: 3)), _width_dly1_234, width_dly1))
    _pos_c_dly1_235 = mux(less2more, mux((l2m_1stC_vld & load_din), pos_c_align, pos_c_dly1), mux(load_din, pos_c_align, pos_c_dly1))
    _pos_c_dly1_236 = mux((more2less & rdma2dp_ready_normal), mux(hold_here, pos_c_align, mux(load_din, pos_c_align, pos_c_dly1)), _pos_c_dly1_235)
    pos_c_dly1 <= mux(_pos_w_dly1_230, pos_c_align, mux((stat_cur == lit(FIRST_C, width: 3)), _pos_c_dly1_236, pos_c_dly1))
    _b_sync_dly1_237 = mux(less2more, mux((l2m_1stC_vld & load_din), b_sync_align, b_sync_dly1), mux(load_din, b_sync_align, b_sync_dly1))
    _b_sync_dly1_238 = mux((more2less & rdma2dp_ready_normal), mux(hold_here, b_sync_align, mux(load_din, b_sync_align, b_sync_dly1)), _b_sync_dly1_237)
    b_sync_dly1 <= mux(_pos_w_dly1_230, b_sync_align, mux((stat_cur == lit(FIRST_C, width: 3)), _b_sync_dly1_238, b_sync_dly1))
    _last_w_dly1_239 = mux(less2more, mux((l2m_1stC_vld & load_din), last_w_align, last_w_dly1), mux(load_din, last_w_align, last_w_dly1))
    _last_w_dly1_240 = mux((more2less & rdma2dp_ready_normal), mux(hold_here, last_w_align, mux(load_din, last_w_align, last_w_dly1)), _last_w_dly1_239)
    last_w_dly1 <= mux(_pos_w_dly1_230, last_w_align, mux((stat_cur == lit(FIRST_C, width: 3)), _last_w_dly1_240, last_w_dly1))
    _last_h_dly1_241 = mux(less2more, mux((l2m_1stC_vld & load_din), last_h_align, last_h_dly1), mux(load_din, last_h_align, last_h_dly1))
    _last_h_dly1_242 = mux((more2less & rdma2dp_ready_normal), mux(hold_here, last_h_align, mux(load_din, last_h_align, last_h_dly1)), _last_h_dly1_241)
    last_h_dly1 <= mux(_pos_w_dly1_230, last_h_align, mux((stat_cur == lit(FIRST_C, width: 3)), _last_h_dly1_242, last_h_dly1))
    _last_c_dly1_243 = mux(less2more, mux((l2m_1stC_vld & load_din), last_c_align, last_c_dly1), mux(load_din, last_c_align, last_c_dly1))
    _last_c_dly1_244 = mux((more2less & rdma2dp_ready_normal), mux(hold_here, last_c_align, mux(load_din, last_c_align, last_c_dly1)), _last_c_dly1_243)
    last_c_dly1 <= mux(_pos_w_dly1_230, last_c_align, mux((stat_cur == lit(FIRST_C, width: 3)), _last_c_dly1_244, last_c_dly1))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_pos_w: 0 } do
    buffer_pos_w <= mux((data_shift_load_all == lit(1, width: 1)), pos_w_dly1, buffer_pos_w)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_width: 0 } do
    buffer_width <= mux((data_shift_load_all == lit(1, width: 1)), width_dly1, buffer_width)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_pos_c: 0 } do
    buffer_pos_c <= mux((data_shift_load_all == lit(1, width: 1)), pos_c_dly1, buffer_pos_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_b_sync: 0 } do
    buffer_b_sync <= mux((data_shift_load_all == lit(1, width: 1)), b_sync_dly1, buffer_b_sync)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_last_w: 0 } do
    buffer_last_w <= mux((data_shift_load_all == lit(1, width: 1)), last_w_dly1, buffer_last_w)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_last_h: 0 } do
    buffer_last_h <= mux((data_shift_load_all == lit(1, width: 1)), last_h_dly1, buffer_last_h)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_last_c: 0 } do
    buffer_last_c <= mux((data_shift_load_all == lit(1, width: 1)), last_c_dly1, buffer_last_c)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buffer_ready: 1, skid_flop_buffer_ready: 1 } do
    buffer_ready <= skid_buffer_ready
    skid_flop_buffer_ready <= skid_buffer_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_buffer_valid: 0 } do
    skid_flop_buffer_valid <= mux(skid_flop_buffer_ready, buffer_valid, skid_flop_buffer_valid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_buffer_pd <= mux((skid_flop_buffer_ready & buffer_valid), buffer_pd, skid_flop_buffer_pd)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_buffer_valid: 0 } do
    pipe_skid_buffer_valid <= mux(skid_buffer_ready, skid_buffer_valid, pipe_skid_buffer_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_buffer_pd <= mux((skid_buffer_ready & skid_buffer_valid), skid_buffer_pd, pipe_skid_buffer_pd)
  end

  behavior do
    cdp_rdma2dp_ready <= (nvdla_cdp_rdma2dp_ready | (~nvdla_cdp_rdma2dp_valid))
    dp_data <= nvdla_cdp_rdma2dp_pd[8..0]
    dp_pos_w <= nvdla_cdp_rdma2dp_pd[12..9]
    dp_width <= nvdla_cdp_rdma2dp_pd[16..13]
    dp_pos_c <= nvdla_cdp_rdma2dp_pd[21..17]
    dp_b_sync <= nvdla_cdp_rdma2dp_pd[22]
    dp_last_w <= nvdla_cdp_rdma2dp_pd[23]
    dp_last_h <= nvdla_cdp_rdma2dp_pd[24]
    dp_last_c <= nvdla_cdp_rdma2dp_pd[25]
    is_pos_w <= dp_pos_w
    is_width_f <= dp_width
    is_width <= (is_width_f - lit(1, width: 4))
    is_pos_c <= dp_pos_c
    is_b_sync <= dp_b_sync
    is_last_w <= dp_last_w
    is_last_h <= dp_last_h
    is_last_c <= dp_last_c
    nvdla_cdp_rdma2dp_ready <= (rdma2dp_ready_normal & (~hold_here))
    rdma2dp_valid_rebuild <= (nvdla_cdp_rdma2dp_valid | hold_here)
    vld <= rdma2dp_valid_rebuild
    load_din <= (vld & nvdla_cdp_rdma2dp_ready)
    load_din_full <= (rdma2dp_valid_rebuild & rdma2dp_ready_normal)
    is_4ele_here <= (is_pos_c.resize(32) == lit(3, width: 32))
    is_posc_end <= (is_pos_c.resize(32) == lit(7, width: 32))
    _stat_nex_245 = mux((((((is_b_sync & is_posc_end) & is_last_c) & is_last_h) & is_last_w) & load_din), lit(CUBE_END, width: 3), mux((((is_b_sync & is_posc_end) & is_last_c) & load_din), lit(FIRST_C, width: 3), stat_cur))
    _stat_nex_246 = ((((more2less & (width_pre_cnt == width_pre)) & is_hold_4ele_done) & hold_here) & rdma2dp_ready_normal)
    _stat_nex_247 = mux(((((is_4ele_here & (is_pos_w == is_width)) & (~more2less)) & load_din) | _stat_nex_246), lit(SECOND_C, width: 3), stat_cur)
    stat_nex <= case_expr(stat_cur, {
      WAIT => mux(((is_b_sync & is_4ele_here) & load_din), lit(NORMAL_C, width: 3), stat_cur),
      NORMAL_C => _stat_nex_245,
      FIRST_C => _stat_nex_247,
      SECOND_C => mux((is_b_sync & load_din), lit(NORMAL_C, width: 3), stat_cur),
      CUBE_END => mux(cube_done, lit(WAIT, width: 3), stat_cur)
    }, default: lit(WAIT, width: 3), width: 3)
    self.NormalC2CubeEnd <= case_expr(stat_cur, {
      WAIT => lit(0, width: 1),
      NORMAL_C => (((((is_b_sync & is_posc_end) & is_last_c) & is_last_h) & is_last_w) & load_din)
    }, default: lit(0, width: 1), width: 1)
    rdma2dp_ready_normal <= ((~data_shift_valid) | data_shift_ready)
    data_shift_ready <= ((~buf_dat_vld) | buf_dat_rdy)
    data_shift_load_all <= (data_shift_ready & data_shift_valid)
    data_shift_load <= (data_shift_load_all & ((~hold_here_dly) | (stat_cur_dly == lit(CUBE_END, width: 3))))
    _width_cur_1_248 = (((stat_cur == lit(FIRST_C, width: 3)) & (is_pos_w.resize(32) == lit(0, width: 32))) & (is_pos_c.resize(32) == lit(0, width: 32)))
    width_cur_1 <= mux(_width_cur_1_248, is_width, lit(0, width: 4))
    width_cur <= mux(((stat_cur == lit(FIRST_C, width: 3)) & (is_pos_w.resize(32) == lit(0, width: 32))), width_cur_1, width_cur_2)
    more2less <= ((stat_cur == lit(FIRST_C, width: 3)) & (width_cur < width_pre))
    less2more <= ((stat_cur == lit(FIRST_C, width: 3)) & (width_cur > width_pre))
    l2m_1stC_vld <= (((stat_cur == lit(FIRST_C, width: 3)) & less2more) & is_pos_w.ule(width_pre))
    is_hold_4ele_done <= (hold_4ele_cnt.resize(32) == lit(3, width: 32))
    _cube_done_249 = (((stat_cur == lit(CUBE_END, width: 3)) & (cube_end_width_cnt == last_width)) & (cube_end_c_cnt == lit(3, width: 3)))
    cube_done <= (_cube_done_249 & rdma2dp_ready_normal)
    _buffer_data_vld_250 = (((stat_cur_dly2 == lit(FIRST_C, width: 3)) & less2more_dly2) & (is_pos_w_dly2 > width_pre_dly2))
    buffer_data_vld <= mux((_buffer_data_vld_250 | (stat_cur_dly2 == lit(WAIT, width: 3))), lit(0, width: 1), buf_dat_vld)
    self.FIRST_C_end <= ((((stat_cur == lit(FIRST_C, width: 3)) & (width_pre_cnt == width_pre)) & more2less) & rdma2dp_ready_normal)
    self.FIRST_C_bf_end <= (((stat_cur == lit(FIRST_C, width: 3)) & (width_pre_cnt < width_pre)) & more2less)
    _pos_w_align_251 = mux(more2less, mux(hold_here, width_pre_cnt, is_pos_w), mux(less2more, mux(is_pos_w.ule(width_pre), is_pos_w, lit(0, width: 4)), is_pos_w))
    pos_w_align <= case_expr(stat_cur, {
      CUBE_END => cube_end_width_cnt,
      WAIT => lit(0, width: 4),
      FIRST_C => _pos_w_align_251
    }, default: is_pos_w, width: 4)
    _b_sync_align_252 = mux(more2less, (width_pre_cnt == width_pre), mux(less2more, ((is_pos_w == width_pre) & load_din), (is_b_sync & load_din)))
    b_sync_align <= case_expr(stat_cur, {
      CUBE_END => cube_done,
      WAIT => lit(0, width: 1),
      FIRST_C => _b_sync_align_252
    }, default: (is_b_sync & load_din), width: 1)
    buffer_valid <= buffer_data_vld
    skid_buffer_valid <= mux(skid_flop_buffer_ready, buffer_valid, skid_flop_buffer_valid)
    skid_buffer_pd <= mux(skid_flop_buffer_ready, buffer_pd, skid_flop_buffer_pd)
    skid_buffer_ready <= (pipe_skid_buffer_ready | (~pipe_skid_buffer_valid))
    pipe_skid_buffer_ready <= normalz_buf_data_prdy
    normalz_buf_data_pvld <= pipe_skid_buffer_valid
    normalz_buf_data <= pipe_skid_buffer_pd
    buf_dat_rdy <= buffer_ready
    buffer_pd <= cat(
      buffer_last_c, buffer_last_h, buffer_last_w, buffer_b_sync, buffer_pos_c, buffer_width,
      buffer_pos_w, buffer_data
    )
  end
end

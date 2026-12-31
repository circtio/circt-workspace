# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_sum.v:2 (fixed configuration)
class NvNvdlaCdpDpSum < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_sum"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :normalz_buf_data, width: 98
  input :normalz_buf_data_pvld
  input :reg2dp_normalz_len, width: 2
  input :sum2itp_prdy
  output :normalz_buf_data_prdy
  output :sum2itp_pd, width: 21
  output :sum2itp_pvld

  wire :buf2sum_2d_vld
  wire :buf2sum_3d_vld
  wire :buf2sum_d_vld
  wire :buf2sum_2d_rdy
  wire :buf2sum_3d_rdy
  wire :buf2sum_d_rdy
  wire :buf2sum_din_prdy
  wire :buf2sum_rdy_f
  wire :cdp_buf2sum_ready
  wire :buf2sum_int8_0, width: 9
  wire :inv_0, width: 9
  wire :int8_abs_0, width: 9
  wire :int8_sq_0, width: 17
  wire :mon_int8_sq_0
  wire :buf2sum_int8_1, width: 9
  wire :inv_1, width: 9
  wire :int8_abs_1, width: 9
  wire :int8_sq_1, width: 17
  wire :mon_int8_sq_1
  wire :buf2sum_int8_2, width: 9
  wire :inv_2, width: 9
  wire :int8_abs_2, width: 9
  wire :int8_sq_2, width: 17
  wire :mon_int8_sq_2
  wire :buf2sum_int8_3, width: 9
  wire :inv_3, width: 9
  wire :int8_abs_3, width: 9
  wire :int8_sq_3, width: 17
  wire :mon_int8_sq_3
  wire :buf2sum_int8_4, width: 9
  wire :inv_4, width: 9
  wire :int8_abs_4, width: 9
  wire :int8_sq_4, width: 17
  wire :mon_int8_sq_4
  wire :buf2sum_int8_5, width: 9
  wire :inv_5, width: 9
  wire :int8_abs_5, width: 9
  wire :int8_sq_5, width: 17
  wire :mon_int8_sq_5
  wire :buf2sum_int8_6, width: 9
  wire :inv_6, width: 9
  wire :int8_abs_6, width: 9
  wire :int8_sq_6, width: 17
  wire :mon_int8_sq_6
  wire :buf2sum_int8_7, width: 9
  wire :inv_7, width: 9
  wire :int8_abs_7, width: 9
  wire :int8_sq_7, width: 17
  wire :mon_int8_sq_7
  wire :buf2sum_int8_8, width: 9
  wire :inv_8, width: 9
  wire :int8_abs_8, width: 9
  wire :int8_sq_8, width: 17
  wire :mon_int8_sq_8
  wire :int8_inv_2, width: 8
  wire :int8_inv_3, width: 8
  wire :int8_inv_4, width: 8
  wire :int8_inv_5, width: 8
  wire :int8_inv_6, width: 8
  wire :int8_inv_7, width: 8
  wire :int8_inv_8, width: 8
  wire :int8_inv_9, width: 8
  wire :sum_out_pd, width: 21
  wire :sum2itp_data, width: 21
  wire :int8_sum_0, width: 21
  wire :int8_sum_1st, width: 42
  wire :int8_sum_2nd, width: 42
  wire :int8_sum_3rd, width: 42
  wire :int8_sum_4th, width: 42
  wire :int_ivt_2, width: 16
  wire :int_ivt_3, width: 16
  wire :int_ivt_4, width: 16
  wire :int_ivt_5, width: 16
  wire :int_ivt_6, width: 16
  wire :int_ivt_7, width: 16
  wire :int_ivt_8, width: 16
  wire :int_ivt_9, width: 16
  wire :int_sq_datin_2, width: 17
  wire :int_sq_datin_3, width: 17
  wire :int_sq_datin_4, width: 17
  wire :int_sq_datin_5, width: 17
  wire :int_sq_datin_6, width: 17
  wire :int_sq_datin_7, width: 17
  wire :int_sq_datin_8, width: 17
  wire :int_sq_datin_9, width: 17
  wire :int_sq_datin_abs_2, width: 17
  wire :int_sq_datin_abs_3, width: 17
  wire :int_sq_datin_abs_4, width: 17
  wire :int_sq_datin_abs_5, width: 17
  wire :int_sq_datin_abs_6, width: 17
  wire :int_sq_datin_abs_7, width: 17
  wire :int_sq_datin_abs_8, width: 17
  wire :int_sq_datin_abs_9, width: 17
  wire :len3
  wire :len5
  wire :len7
  wire :len9
  wire :load_din
  wire :load_din_2d
  wire :load_din_d
  wire :sum2itp_valid
  wire :sum_out_prdy
  wire :sum_out_pvld
  wire :pipe_normalz_buf_data_pvld
  wire :pipe_normalz_buf_data, width: 98
  wire :pipe_normalz_buf_data_prdy
  wire :cdp_buf2sum_valid
  wire :cdp_buf2sum_pd, width: 98
  wire :sum2itp_ready
  wire :skid_flop_sum2itp_ready
  wire :skid_flop_sum2itp_valid
  wire :skid_flop_sum2itp_data, width: 21
  wire :pipe_skid_sum2itp_valid
  wire :pipe_skid_sum2itp_data, width: 21
  wire :skid_sum2itp_valid
  wire :skid_sum2itp_data, width: 21
  wire :skid_sum2itp_ready
  wire :pipe_skid_sum2itp_ready

  instance :u_sum_block_0, IntSumBlockTp1
  port :nvdla_core_clk => [:u_sum_block_0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_sum_block_0, :nvdla_core_rstn]
  port :len5 => [:u_sum_block_0, :len5]
  port :len7 => [:u_sum_block_0, :len7]
  port :len9 => [:u_sum_block_0, :len9]
  port :load_din_2d => [:u_sum_block_0, :load_din_2d]
  port :load_din_d => [:u_sum_block_0, :load_din_d]
  port :reg2dp_normalz_len => [:u_sum_block_0, :reg2dp_normalz_len]
  port :int8_sq_0 => [:u_sum_block_0, :sq_pd_int8_0]
  port :int8_sq_1 => [:u_sum_block_0, :sq_pd_int8_1]
  port :int8_sq_2 => [:u_sum_block_0, :sq_pd_int8_2]
  port :int8_sq_3 => [:u_sum_block_0, :sq_pd_int8_3]
  port :int8_sq_4 => [:u_sum_block_0, :sq_pd_int8_4]
  port :int8_sq_5 => [:u_sum_block_0, :sq_pd_int8_5]
  port :int8_sq_6 => [:u_sum_block_0, :sq_pd_int8_6]
  port :int8_sq_7 => [:u_sum_block_0, :sq_pd_int8_7]
  port :int8_sq_8 => [:u_sum_block_0, :sq_pd_int8_8]
  port [:u_sum_block_0, :int8_sum] => :int8_sum_0

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_normalz_buf_data_pvld: 0 } do
    pipe_normalz_buf_data_pvld <= mux(normalz_buf_data_prdy, normalz_buf_data_pvld, pipe_normalz_buf_data_pvld)
  end

  sequential clock: :nvdla_core_clk do
    pipe_normalz_buf_data <= mux((normalz_buf_data_prdy & normalz_buf_data_pvld), normalz_buf_data, pipe_normalz_buf_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { int8_sq_0: 0, mon_int8_sq_0: 0, int8_sq_1: 0, mon_int8_sq_1: 0, int8_sq_2: 0, mon_int8_sq_2: 0, int8_sq_3: 0, mon_int8_sq_3: 0, int8_sq_4: 0, mon_int8_sq_4: 0, int8_sq_5: 0, mon_int8_sq_5: 0, int8_sq_6: 0, mon_int8_sq_6: 0, int8_sq_7: 0, mon_int8_sq_7: 0, int8_sq_8: 0, mon_int8_sq_8: 0 } do
    int8_sq_0 <= mux(load_din, mux(len9, (int8_abs_0.resize(18) * int8_abs_0.resize(18)).resize(18), lit(0, width: 18))[16..0], int8_sq_0)
    mon_int8_sq_0 <= mux(load_din, mux(len9, (int8_abs_0.resize(18) * int8_abs_0.resize(18)).resize(18), lit(0, width: 18))[17], mon_int8_sq_0)
    _int8_sq_1_1 = mux((len7 | len9), (int8_abs_1.resize(18) * int8_abs_1.resize(18)).resize(18), lit(0, width: 18))
    int8_sq_1 <= mux(load_din, _int8_sq_1_1[16..0], int8_sq_1)
    mon_int8_sq_1 <= mux(load_din, _int8_sq_1_1[17], mon_int8_sq_1)
    _int8_sq_2_2 = mux(((len5 | len7) | len9), (int8_abs_2.resize(18) * int8_abs_2.resize(18)).resize(18), lit(0, width: 18))
    int8_sq_2 <= mux(load_din, _int8_sq_2_2[16..0], int8_sq_2)
    mon_int8_sq_2 <= mux(load_din, _int8_sq_2_2[17], mon_int8_sq_2)
    int8_sq_3 <= mux(load_din, (int8_abs_3.resize(18) * int8_abs_3.resize(18)).resize(18)[16..0], int8_sq_3)
    mon_int8_sq_3 <= mux(load_din, (int8_abs_3.resize(18) * int8_abs_3.resize(18)).resize(18)[17], mon_int8_sq_3)
    int8_sq_4 <= mux(load_din, (int8_abs_4.resize(18) * int8_abs_4.resize(18)).resize(18)[16..0], int8_sq_4)
    mon_int8_sq_4 <= mux(load_din, (int8_abs_4.resize(18) * int8_abs_4.resize(18)).resize(18)[17], mon_int8_sq_4)
    int8_sq_5 <= mux(load_din, (int8_abs_5.resize(18) * int8_abs_5.resize(18)).resize(18)[16..0], int8_sq_5)
    mon_int8_sq_5 <= mux(load_din, (int8_abs_5.resize(18) * int8_abs_5.resize(18)).resize(18)[17], mon_int8_sq_5)
    _int8_sq_6_3 = mux(((len5 | len7) | len9), (int8_abs_6.resize(18) * int8_abs_6.resize(18)).resize(18), lit(0, width: 18))
    int8_sq_6 <= mux(load_din, _int8_sq_6_3[16..0], int8_sq_6)
    mon_int8_sq_6 <= mux(load_din, _int8_sq_6_3[17], mon_int8_sq_6)
    _int8_sq_7_4 = mux((len7 | len9), (int8_abs_7.resize(18) * int8_abs_7.resize(18)).resize(18), lit(0, width: 18))
    int8_sq_7 <= mux(load_din, _int8_sq_7_4[16..0], int8_sq_7)
    mon_int8_sq_7 <= mux(load_din, _int8_sq_7_4[17], mon_int8_sq_7)
    int8_sq_8 <= mux(load_din, mux(len9, (int8_abs_8.resize(18) * int8_abs_8.resize(18)).resize(18), lit(0, width: 18))[16..0], int8_sq_8)
    mon_int8_sq_8 <= mux(load_din, mux(len9, (int8_abs_8.resize(18) * int8_abs_8.resize(18)).resize(18), lit(0, width: 18))[17], mon_int8_sq_8)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buf2sum_d_vld: 0 } do
    buf2sum_d_vld <= mux(cdp_buf2sum_valid, lit(1, width: 1), mux(buf2sum_d_rdy, lit(0, width: 1), buf2sum_d_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buf2sum_2d_vld: 0 } do
    buf2sum_2d_vld <= mux(buf2sum_d_vld, lit(1, width: 1), mux(buf2sum_2d_rdy, lit(0, width: 1), buf2sum_2d_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { buf2sum_3d_vld: 0 } do
    buf2sum_3d_vld <= mux(buf2sum_2d_vld, lit(1, width: 1), mux(buf2sum_3d_rdy, lit(0, width: 1), buf2sum_3d_vld))
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { sum2itp_ready: 1, skid_flop_sum2itp_ready: 1 } do
    sum2itp_ready <= skid_sum2itp_ready
    skid_flop_sum2itp_ready <= skid_sum2itp_ready
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_sum2itp_valid: 0 } do
    skid_flop_sum2itp_valid <= mux(skid_flop_sum2itp_ready, sum2itp_valid, skid_flop_sum2itp_valid)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_sum2itp_data <= mux((skid_flop_sum2itp_ready & sum2itp_valid), sum2itp_data, skid_flop_sum2itp_data)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_sum2itp_valid: 0 } do
    pipe_skid_sum2itp_valid <= mux(skid_sum2itp_ready, skid_sum2itp_valid, pipe_skid_sum2itp_valid)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_sum2itp_data <= mux((skid_sum2itp_ready & skid_sum2itp_valid), skid_sum2itp_data, pipe_skid_sum2itp_data)
  end

  behavior do
    normalz_buf_data_prdy <= (pipe_normalz_buf_data_prdy | (~pipe_normalz_buf_data_pvld))
    pipe_normalz_buf_data_prdy <= cdp_buf2sum_ready
    cdp_buf2sum_valid <= pipe_normalz_buf_data_pvld
    cdp_buf2sum_pd <= pipe_normalz_buf_data
    load_din <= (cdp_buf2sum_valid & buf2sum_rdy_f)
    cdp_buf2sum_ready <= buf2sum_rdy_f
    buf2sum_rdy_f <= buf2sum_din_prdy
    buf2sum_int8_0 <= cdp_buf2sum_pd[8..0]
    buf2sum_int8_1 <= cdp_buf2sum_pd[17..9]
    buf2sum_int8_2 <= cdp_buf2sum_pd[26..18]
    buf2sum_int8_3 <= cdp_buf2sum_pd[35..27]
    buf2sum_int8_4 <= cdp_buf2sum_pd[44..36]
    buf2sum_int8_5 <= cdp_buf2sum_pd[53..45]
    buf2sum_int8_6 <= cdp_buf2sum_pd[62..54]
    buf2sum_int8_7 <= cdp_buf2sum_pd[71..63]
    buf2sum_int8_8 <= cdp_buf2sum_pd[80..72]
    inv_0 <= mux(buf2sum_int8_0[8], (~buf2sum_int8_0[7..0].resize(9)), lit(0, width: 9))
    int8_abs_0 <= mux(buf2sum_int8_0[8], (inv_0[7..0].resize(9) + lit(1, width: 9)).resize(9), buf2sum_int8_0)
    inv_1 <= mux(buf2sum_int8_1[8], (~buf2sum_int8_1[7..0].resize(9)), lit(0, width: 9))
    int8_abs_1 <= mux(buf2sum_int8_1[8], (inv_1[7..0].resize(9) + lit(1, width: 9)).resize(9), buf2sum_int8_1)
    inv_2 <= mux(buf2sum_int8_2[8], (~buf2sum_int8_2[7..0].resize(9)), lit(0, width: 9))
    int8_abs_2 <= mux(buf2sum_int8_2[8], (inv_2[7..0].resize(9) + lit(1, width: 9)).resize(9), buf2sum_int8_2)
    inv_3 <= mux(buf2sum_int8_3[8], (~buf2sum_int8_3[7..0].resize(9)), lit(0, width: 9))
    int8_abs_3 <= mux(buf2sum_int8_3[8], (inv_3[7..0].resize(9) + lit(1, width: 9)).resize(9), buf2sum_int8_3)
    inv_4 <= mux(buf2sum_int8_4[8], (~buf2sum_int8_4[7..0].resize(9)), lit(0, width: 9))
    int8_abs_4 <= mux(buf2sum_int8_4[8], (inv_4[7..0].resize(9) + lit(1, width: 9)).resize(9), buf2sum_int8_4)
    inv_5 <= mux(buf2sum_int8_5[8], (~buf2sum_int8_5[7..0].resize(9)), lit(0, width: 9))
    int8_abs_5 <= mux(buf2sum_int8_5[8], (inv_5[7..0].resize(9) + lit(1, width: 9)).resize(9), buf2sum_int8_5)
    inv_6 <= mux(buf2sum_int8_6[8], (~buf2sum_int8_6[7..0].resize(9)), lit(0, width: 9))
    int8_abs_6 <= mux(buf2sum_int8_6[8], (inv_6[7..0].resize(9) + lit(1, width: 9)).resize(9), buf2sum_int8_6)
    inv_7 <= mux(buf2sum_int8_7[8], (~buf2sum_int8_7[7..0].resize(9)), lit(0, width: 9))
    int8_abs_7 <= mux(buf2sum_int8_7[8], (inv_7[7..0].resize(9) + lit(1, width: 9)).resize(9), buf2sum_int8_7)
    inv_8 <= mux(buf2sum_int8_8[8], (~buf2sum_int8_8[7..0].resize(9)), lit(0, width: 9))
    int8_abs_8 <= mux(buf2sum_int8_8[8], (inv_8[7..0].resize(9) + lit(1, width: 9)).resize(9), buf2sum_int8_8)
    buf2sum_din_prdy <= ((~buf2sum_d_vld) | buf2sum_d_rdy)
    buf2sum_d_rdy <= ((~buf2sum_2d_vld) | buf2sum_2d_rdy)
    len3 <= (reg2dp_normalz_len == lit(0, width: 2))
    len5 <= (reg2dp_normalz_len == lit(1, width: 2))
    len7 <= (reg2dp_normalz_len == lit(2, width: 2))
    len9 <= (reg2dp_normalz_len == lit(3, width: 2))
    load_din_d <= (buf2sum_d_vld & buf2sum_d_rdy)
    buf2sum_2d_rdy <= ((~buf2sum_3d_vld) | buf2sum_3d_rdy)
    load_din_2d <= (buf2sum_2d_vld & buf2sum_2d_rdy)
    buf2sum_3d_rdy <= sum_out_prdy
    sum_out_pd <= int8_sum_0
    sum_out_pvld <= buf2sum_3d_vld
    sum2itp_valid <= sum_out_pvld
    sum2itp_data <= sum_out_pd
    skid_sum2itp_valid <= mux(skid_flop_sum2itp_ready, sum2itp_valid, skid_flop_sum2itp_valid)
    skid_sum2itp_data <= mux(skid_flop_sum2itp_ready, sum2itp_data, skid_flop_sum2itp_data)
    skid_sum2itp_ready <= (pipe_skid_sum2itp_ready | (~pipe_skid_sum2itp_valid))
    pipe_skid_sum2itp_ready <= sum2itp_prdy
    sum2itp_pvld <= pipe_skid_sum2itp_valid
    sum2itp_pd <= pipe_skid_sum2itp_data
    sum_out_prdy <= sum2itp_ready
  end
end

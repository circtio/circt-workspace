# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_XXIF_libs.v:1255 (fixed configuration)
class WriteIgArb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "write_ig_arb"
  end

  input :req0
  input :req1
  input :req2
  input :req3
  input :req4
  input :wt0, width: 8
  input :wt1, width: 8
  input :wt2, width: 8
  input :wt3, width: 8
  input :wt4, width: 8
  input :gnt_busy
  input :clk
  input :reset_
  output :gnt0
  output :gnt1
  output :gnt2
  output :gnt3
  output :gnt4

  wire :gnt, width: 5
  wire :gnt_pre, width: 5
  wire :wrr_gnt, width: 5
  wire :wt_left, width: 8
  wire :wt_left_nxt, width: 8
  wire :new_wt_left0, width: 8
  wire :new_wt_left1, width: 8
  wire :new_wt_left2, width: 8
  wire :new_wt_left3, width: 8
  wire :new_wt_left4, width: 8
  wire :req, width: 5

  sequential clock: :clk, reset: :reset_, reset_active_low: true,
             reset_values: { wrr_gnt: 0, wt_left: 0 } do
    wrr_gnt <= mux(((~gnt_busy) & (req != lit(0, width: 5))), gnt, wrr_gnt)
    wt_left <= mux(((~gnt_busy) & (req != lit(0, width: 5))), wt_left_nxt, wt_left)
  end

  behavior do
    req <= cat(
      (req4 & reduce_or(wt4)), (req3 & reduce_or(wt3)), (req2 & reduce_or(wt2)),
      (req1 & reduce_or(wt1)), (req0 & reduce_or(wt0))
    )
    gnt0 <= gnt[0]
    gnt1 <= gnt[1]
    gnt2 <= gnt[2]
    gnt3 <= gnt[3]
    gnt4 <= gnt[4]
    gnt <= ((~gnt_busy).replicate(5) & gnt_pre)
    new_wt_left0 <= (wt0 - lit(1, width: 8))
    new_wt_left1 <= (wt1 - lit(1, width: 8))
    new_wt_left2 <= (wt2 - lit(1, width: 8))
    new_wt_left3 <= (wt3 - lit(1, width: 8))
    new_wt_left4 <= (wt4 - lit(1, width: 8))
    _gnt_pre_1 = mux(req[2], lit(4, width: 5), mux(req[3], lit(8, width: 5), mux(req[4], lit(16, width: 5), lit(0, width: 5))))
    _gnt_pre_2 = mux(req[3], lit(8, width: 5), mux(req[4], lit(16, width: 5), mux(req[0], lit(1, width: 5), lit(0, width: 5))))
    _gnt_pre_3 = mux(req[4], lit(16, width: 5), mux(req[0], lit(1, width: 5), mux(req[1], lit(2, width: 5), lit(0, width: 5))))
    _gnt_pre_4 = mux(req[0], lit(1, width: 5), mux(req[1], lit(2, width: 5), mux(req[2], lit(4, width: 5), lit(0, width: 5))))
    _gnt_pre_5 = mux(req[1], lit(2, width: 5), mux(req[2], lit(4, width: 5), mux(req[3], lit(8, width: 5), lit(0, width: 5))))
    _gnt_pre_6 = case_expr(wrr_gnt, {
      0 => mux(req[0], lit(1, width: 5), mux(req[1], lit(2, width: 5), _gnt_pre_1)),
      1 => mux(req[1], lit(2, width: 5), mux(req[2], lit(4, width: 5), _gnt_pre_2)),
      2 => mux(req[2], lit(4, width: 5), mux(req[3], lit(8, width: 5), _gnt_pre_3)),
      4 => mux(req[3], lit(8, width: 5), mux(req[4], lit(16, width: 5), _gnt_pre_4)),
      8 => mux(req[4], lit(16, width: 5), mux(req[0], lit(1, width: 5), _gnt_pre_5)),
      16 => mux(req[0], lit(1, width: 5), mux(req[1], lit(2, width: 5), _gnt_pre_1))
    }, default: lit(0, width: 5), width: 5)
    gnt_pre <= mux(((wt_left.resize(32) == lit(0, width: 32)) | (~reduce_or((req & wrr_gnt)))), _gnt_pre_6, wrr_gnt)
    _wt_left_nxt_7 = mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, wt_left))))
    _wt_left_nxt_8 = mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, mux(req[0], new_wt_left0, wt_left))))
    _wt_left_nxt_9 = mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, wt_left))))
    _wt_left_nxt_10 = mux(req[4], new_wt_left4, mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, wt_left))))
    _wt_left_nxt_11 = mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, wt_left))))
    _wt_left_nxt_12 = case_expr(wrr_gnt, {
      0 => mux(req[0], new_wt_left0, _wt_left_nxt_7),
      1 => mux(req[1], new_wt_left1, _wt_left_nxt_8),
      2 => mux(req[2], new_wt_left2, _wt_left_nxt_9),
      4 => mux(req[3], new_wt_left3, _wt_left_nxt_10),
      8 => mux(req[4], new_wt_left4, _wt_left_nxt_11),
      16 => mux(req[0], new_wt_left0, _wt_left_nxt_7)
    }, default: lit(0, width: 8), width: 8)
    wt_left_nxt <= mux(((wt_left.resize(32) == lit(0, width: 32)) | (~reduce_or((req & wrr_gnt)))), _wt_left_nxt_12, (wt_left - lit(1, width: 8)))
  end
end

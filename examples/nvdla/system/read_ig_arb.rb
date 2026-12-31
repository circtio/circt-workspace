# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/nocif/NV_NVDLA_XXIF_libs.v:2 (fixed configuration)
class ReadIgArb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "read_ig_arb"
  end

  input :req0
  input :req1
  input :req2
  input :req3
  input :req4
  input :req5
  input :req6
  input :req7
  input :req8
  input :req9
  input :wt0, width: 8
  input :wt1, width: 8
  input :wt2, width: 8
  input :wt3, width: 8
  input :wt4, width: 8
  input :wt5, width: 8
  input :wt6, width: 8
  input :wt7, width: 8
  input :wt8, width: 8
  input :wt9, width: 8
  input :gnt_busy
  input :clk
  input :reset_
  output :gnt0
  output :gnt1
  output :gnt2
  output :gnt3
  output :gnt4
  output :gnt5
  output :gnt6
  output :gnt7
  output :gnt8
  output :gnt9

  wire :gnt, width: 10
  wire :gnt_pre, width: 10
  wire :wrr_gnt, width: 10
  wire :wt_left, width: 8
  wire :wt_left_nxt, width: 8
  wire :new_wt_left0, width: 8
  wire :new_wt_left1, width: 8
  wire :new_wt_left2, width: 8
  wire :new_wt_left3, width: 8
  wire :new_wt_left4, width: 8
  wire :new_wt_left5, width: 8
  wire :new_wt_left6, width: 8
  wire :new_wt_left7, width: 8
  wire :new_wt_left8, width: 8
  wire :new_wt_left9, width: 8
  wire :req, width: 10

  sequential clock: :clk, reset: :reset_, reset_active_low: true,
             reset_values: { wrr_gnt: 0, wt_left: 0 } do
    wrr_gnt <= mux(((~gnt_busy) & (req != lit(0, width: 10))), gnt, wrr_gnt)
    wt_left <= mux(((~gnt_busy) & (req != lit(0, width: 10))), wt_left_nxt, wt_left)
  end

  behavior do
    req <= cat(
      (req9 & reduce_or(wt9)), (req8 & reduce_or(wt8)), (req7 & reduce_or(wt7)),
      (req6 & reduce_or(wt6)), (req5 & reduce_or(wt5)), (req4 & reduce_or(wt4)),
      (req3 & reduce_or(wt3)), (req2 & reduce_or(wt2)), (req1 & reduce_or(wt1)),
      (req0 & reduce_or(wt0))
    )
    gnt0 <= gnt[0]
    gnt1 <= gnt[1]
    gnt2 <= gnt[2]
    gnt3 <= gnt[3]
    gnt4 <= gnt[4]
    gnt5 <= gnt[5]
    gnt6 <= gnt[6]
    gnt7 <= gnt[7]
    gnt8 <= gnt[8]
    gnt9 <= gnt[9]
    gnt <= ((~gnt_busy).replicate(10) & gnt_pre)
    new_wt_left0 <= (wt0 - lit(1, width: 8))
    new_wt_left1 <= (wt1 - lit(1, width: 8))
    new_wt_left2 <= (wt2 - lit(1, width: 8))
    new_wt_left3 <= (wt3 - lit(1, width: 8))
    new_wt_left4 <= (wt4 - lit(1, width: 8))
    new_wt_left5 <= (wt5 - lit(1, width: 8))
    new_wt_left6 <= (wt6 - lit(1, width: 8))
    new_wt_left7 <= (wt7 - lit(1, width: 8))
    new_wt_left8 <= (wt8 - lit(1, width: 8))
    new_wt_left9 <= (wt9 - lit(1, width: 8))
    _gnt_pre_1 = mux(req[7], lit(128, width: 10), mux(req[8], lit(0x100, width: 10), mux(req[9], lit(0x200, width: 10), lit(0, width: 10))))
    _gnt_pre_2 = mux(req[4], lit(16, width: 10), mux(req[5], lit(32, width: 10), mux(req[6], lit(64, width: 10), _gnt_pre_1)))
    _gnt_pre_3 = mux(req[1], lit(2, width: 10), mux(req[2], lit(4, width: 10), mux(req[3], lit(8, width: 10), _gnt_pre_2)))
    _gnt_pre_4 = mux(req[8], lit(0x100, width: 10), mux(req[9], lit(0x200, width: 10), mux(req[0], lit(1, width: 10), lit(0, width: 10))))
    _gnt_pre_5 = mux(req[5], lit(32, width: 10), mux(req[6], lit(64, width: 10), mux(req[7], lit(128, width: 10), _gnt_pre_4)))
    _gnt_pre_6 = mux(req[2], lit(4, width: 10), mux(req[3], lit(8, width: 10), mux(req[4], lit(16, width: 10), _gnt_pre_5)))
    _gnt_pre_7 = mux(req[9], lit(0x200, width: 10), mux(req[0], lit(1, width: 10), mux(req[1], lit(2, width: 10), lit(0, width: 10))))
    _gnt_pre_8 = mux(req[6], lit(64, width: 10), mux(req[7], lit(128, width: 10), mux(req[8], lit(0x100, width: 10), _gnt_pre_7)))
    _gnt_pre_9 = mux(req[3], lit(8, width: 10), mux(req[4], lit(16, width: 10), mux(req[5], lit(32, width: 10), _gnt_pre_8)))
    _gnt_pre_10 = mux(req[0], lit(1, width: 10), mux(req[1], lit(2, width: 10), mux(req[2], lit(4, width: 10), lit(0, width: 10))))
    _gnt_pre_11 = mux(req[7], lit(128, width: 10), mux(req[8], lit(0x100, width: 10), mux(req[9], lit(0x200, width: 10), _gnt_pre_10)))
    _gnt_pre_12 = mux(req[4], lit(16, width: 10), mux(req[5], lit(32, width: 10), mux(req[6], lit(64, width: 10), _gnt_pre_11)))
    _gnt_pre_13 = mux(req[1], lit(2, width: 10), mux(req[2], lit(4, width: 10), mux(req[3], lit(8, width: 10), lit(0, width: 10))))
    _gnt_pre_14 = mux(req[8], lit(0x100, width: 10), mux(req[9], lit(0x200, width: 10), mux(req[0], lit(1, width: 10), _gnt_pre_13)))
    _gnt_pre_15 = mux(req[5], lit(32, width: 10), mux(req[6], lit(64, width: 10), mux(req[7], lit(128, width: 10), _gnt_pre_14)))
    _gnt_pre_16 = mux(req[2], lit(4, width: 10), mux(req[3], lit(8, width: 10), mux(req[4], lit(16, width: 10), lit(0, width: 10))))
    _gnt_pre_17 = mux(req[9], lit(0x200, width: 10), mux(req[0], lit(1, width: 10), mux(req[1], lit(2, width: 10), _gnt_pre_16)))
    _gnt_pre_18 = mux(req[6], lit(64, width: 10), mux(req[7], lit(128, width: 10), mux(req[8], lit(0x100, width: 10), _gnt_pre_17)))
    _gnt_pre_19 = mux(req[3], lit(8, width: 10), mux(req[4], lit(16, width: 10), mux(req[5], lit(32, width: 10), lit(0, width: 10))))
    _gnt_pre_20 = mux(req[0], lit(1, width: 10), mux(req[1], lit(2, width: 10), mux(req[2], lit(4, width: 10), _gnt_pre_19)))
    _gnt_pre_21 = mux(req[7], lit(128, width: 10), mux(req[8], lit(0x100, width: 10), mux(req[9], lit(0x200, width: 10), _gnt_pre_20)))
    _gnt_pre_22 = mux(req[4], lit(16, width: 10), mux(req[5], lit(32, width: 10), mux(req[6], lit(64, width: 10), lit(0, width: 10))))
    _gnt_pre_23 = mux(req[1], lit(2, width: 10), mux(req[2], lit(4, width: 10), mux(req[3], lit(8, width: 10), _gnt_pre_22)))
    _gnt_pre_24 = mux(req[8], lit(0x100, width: 10), mux(req[9], lit(0x200, width: 10), mux(req[0], lit(1, width: 10), _gnt_pre_23)))
    _gnt_pre_25 = mux(req[5], lit(32, width: 10), mux(req[6], lit(64, width: 10), mux(req[7], lit(128, width: 10), lit(0, width: 10))))
    _gnt_pre_26 = mux(req[2], lit(4, width: 10), mux(req[3], lit(8, width: 10), mux(req[4], lit(16, width: 10), _gnt_pre_25)))
    _gnt_pre_27 = mux(req[9], lit(0x200, width: 10), mux(req[0], lit(1, width: 10), mux(req[1], lit(2, width: 10), _gnt_pre_26)))
    _gnt_pre_28 = mux(req[6], lit(64, width: 10), mux(req[7], lit(128, width: 10), mux(req[8], lit(0x100, width: 10), lit(0, width: 10))))
    _gnt_pre_29 = mux(req[3], lit(8, width: 10), mux(req[4], lit(16, width: 10), mux(req[5], lit(32, width: 10), _gnt_pre_28)))
    _gnt_pre_30 = mux(req[0], lit(1, width: 10), mux(req[1], lit(2, width: 10), mux(req[2], lit(4, width: 10), _gnt_pre_29)))
    _gnt_pre_31 = case_expr(wrr_gnt, {
      0 => mux(req[0], lit(1, width: 10), _gnt_pre_3),
      1 => mux(req[1], lit(2, width: 10), _gnt_pre_6),
      2 => mux(req[2], lit(4, width: 10), _gnt_pre_9),
      4 => mux(req[3], lit(8, width: 10), _gnt_pre_12),
      8 => mux(req[4], lit(16, width: 10), _gnt_pre_15),
      16 => mux(req[5], lit(32, width: 10), _gnt_pre_18),
      32 => mux(req[6], lit(64, width: 10), _gnt_pre_21),
      64 => mux(req[7], lit(128, width: 10), _gnt_pre_24),
      128 => mux(req[8], lit(0x100, width: 10), _gnt_pre_27),
      0x100 => mux(req[9], lit(0x200, width: 10), _gnt_pre_30),
      0x200 => mux(req[0], lit(1, width: 10), _gnt_pre_3)
    }, default: lit(0, width: 10), width: 10)
    gnt_pre <= mux(((wt_left.resize(32) == lit(0, width: 32)) | (~reduce_or((req & wrr_gnt)))), _gnt_pre_31, wrr_gnt)
    _wt_left_nxt_32 = mux(req[6], new_wt_left6, mux(req[7], new_wt_left7, mux(req[8], new_wt_left8, mux(req[9], new_wt_left9, wt_left))))
    _wt_left_nxt_33 = mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, mux(req[5], new_wt_left5, _wt_left_nxt_32)))
    _wt_left_nxt_34 = mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, _wt_left_nxt_33)))
    _wt_left_nxt_35 = mux(req[7], new_wt_left7, mux(req[8], new_wt_left8, mux(req[9], new_wt_left9, mux(req[0], new_wt_left0, wt_left))))
    _wt_left_nxt_36 = mux(req[4], new_wt_left4, mux(req[5], new_wt_left5, mux(req[6], new_wt_left6, _wt_left_nxt_35)))
    _wt_left_nxt_37 = mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, _wt_left_nxt_36)))
    _wt_left_nxt_38 = mux(req[8], new_wt_left8, mux(req[9], new_wt_left9, mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, wt_left))))
    _wt_left_nxt_39 = mux(req[5], new_wt_left5, mux(req[6], new_wt_left6, mux(req[7], new_wt_left7, _wt_left_nxt_38)))
    _wt_left_nxt_40 = mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, _wt_left_nxt_39)))
    _wt_left_nxt_41 = mux(req[9], new_wt_left9, mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, wt_left))))
    _wt_left_nxt_42 = mux(req[6], new_wt_left6, mux(req[7], new_wt_left7, mux(req[8], new_wt_left8, _wt_left_nxt_41)))
    _wt_left_nxt_43 = mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, mux(req[5], new_wt_left5, _wt_left_nxt_42)))
    _wt_left_nxt_44 = mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, wt_left))))
    _wt_left_nxt_45 = mux(req[7], new_wt_left7, mux(req[8], new_wt_left8, mux(req[9], new_wt_left9, _wt_left_nxt_44)))
    _wt_left_nxt_46 = mux(req[4], new_wt_left4, mux(req[5], new_wt_left5, mux(req[6], new_wt_left6, _wt_left_nxt_45)))
    _wt_left_nxt_47 = mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, wt_left))))
    _wt_left_nxt_48 = mux(req[8], new_wt_left8, mux(req[9], new_wt_left9, mux(req[0], new_wt_left0, _wt_left_nxt_47)))
    _wt_left_nxt_49 = mux(req[5], new_wt_left5, mux(req[6], new_wt_left6, mux(req[7], new_wt_left7, _wt_left_nxt_48)))
    _wt_left_nxt_50 = mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, mux(req[5], new_wt_left5, wt_left))))
    _wt_left_nxt_51 = mux(req[9], new_wt_left9, mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, _wt_left_nxt_50)))
    _wt_left_nxt_52 = mux(req[6], new_wt_left6, mux(req[7], new_wt_left7, mux(req[8], new_wt_left8, _wt_left_nxt_51)))
    _wt_left_nxt_53 = mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, mux(req[5], new_wt_left5, mux(req[6], new_wt_left6, wt_left))))
    _wt_left_nxt_54 = mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, _wt_left_nxt_53)))
    _wt_left_nxt_55 = mux(req[7], new_wt_left7, mux(req[8], new_wt_left8, mux(req[9], new_wt_left9, _wt_left_nxt_54)))
    _wt_left_nxt_56 = mux(req[4], new_wt_left4, mux(req[5], new_wt_left5, mux(req[6], new_wt_left6, mux(req[7], new_wt_left7, wt_left))))
    _wt_left_nxt_57 = mux(req[1], new_wt_left1, mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, _wt_left_nxt_56)))
    _wt_left_nxt_58 = mux(req[8], new_wt_left8, mux(req[9], new_wt_left9, mux(req[0], new_wt_left0, _wt_left_nxt_57)))
    _wt_left_nxt_59 = mux(req[5], new_wt_left5, mux(req[6], new_wt_left6, mux(req[7], new_wt_left7, mux(req[8], new_wt_left8, wt_left))))
    _wt_left_nxt_60 = mux(req[2], new_wt_left2, mux(req[3], new_wt_left3, mux(req[4], new_wt_left4, _wt_left_nxt_59)))
    _wt_left_nxt_61 = mux(req[9], new_wt_left9, mux(req[0], new_wt_left0, mux(req[1], new_wt_left1, _wt_left_nxt_60)))
    _wt_left_nxt_62 = case_expr(wrr_gnt, {
      0 => _wt_left_nxt_34,
      1 => _wt_left_nxt_37,
      2 => _wt_left_nxt_40,
      4 => _wt_left_nxt_43,
      8 => _wt_left_nxt_46,
      16 => _wt_left_nxt_49,
      32 => _wt_left_nxt_52,
      64 => _wt_left_nxt_55,
      128 => _wt_left_nxt_58,
      0x100 => _wt_left_nxt_61,
      0x200 => _wt_left_nxt_34
    }, default: lit(0, width: 8), width: 8)
    wt_left_nxt <= mux(((wt_left.resize(32) == lit(0, width: 32)) | (~reduce_or((req & wrr_gnt)))), _wt_left_nxt_62, (wt_left - lit(1, width: 8)))
  end
end

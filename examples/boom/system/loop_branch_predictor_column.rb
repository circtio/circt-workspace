# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/LoopBranchPredictorColumn.sv:46 (fixed configuration)
class LoopBranchPredictorColumn < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "LoopBranchPredictorColumn"
  end

  input :clock
  input :reset
  input :io_f2_req_idx, width: 37
  input :io_f3_req_fire
  input :io_f3_pred_in
  output :io_f3_pred
  output :io_f3_meta_s_cnt, width: 10
  input :io_update_mispredict
  input :io_update_repair
  input :io_update_idx, width: 37
  input :io_update_meta_s_cnt, width: 10

  wire :doing_reset
  wire :reset_idx, width: 4
  wire :entries_0_tag, width: 10
  wire :entries_0_conf, width: 3
  wire :entries_0_age, width: 3
  wire :entries_0_p_cnt, width: 10
  wire :entries_0_s_cnt, width: 10
  wire :entries_1_tag, width: 10
  wire :entries_1_conf, width: 3
  wire :entries_1_age, width: 3
  wire :entries_1_p_cnt, width: 10
  wire :entries_1_s_cnt, width: 10
  wire :entries_2_tag, width: 10
  wire :entries_2_conf, width: 3
  wire :entries_2_age, width: 3
  wire :entries_2_p_cnt, width: 10
  wire :entries_2_s_cnt, width: 10
  wire :entries_3_tag, width: 10
  wire :entries_3_conf, width: 3
  wire :entries_3_age, width: 3
  wire :entries_3_p_cnt, width: 10
  wire :entries_3_s_cnt, width: 10
  wire :entries_4_tag, width: 10
  wire :entries_4_conf, width: 3
  wire :entries_4_age, width: 3
  wire :entries_4_p_cnt, width: 10
  wire :entries_4_s_cnt, width: 10
  wire :entries_5_tag, width: 10
  wire :entries_5_conf, width: 3
  wire :entries_5_age, width: 3
  wire :entries_5_p_cnt, width: 10
  wire :entries_5_s_cnt, width: 10
  wire :entries_6_tag, width: 10
  wire :entries_6_conf, width: 3
  wire :entries_6_age, width: 3
  wire :entries_6_p_cnt, width: 10
  wire :entries_6_s_cnt, width: 10
  wire :entries_7_tag, width: 10
  wire :entries_7_conf, width: 3
  wire :entries_7_age, width: 3
  wire :entries_7_p_cnt, width: 10
  wire :entries_7_s_cnt, width: 10
  wire :entries_8_tag, width: 10
  wire :entries_8_conf, width: 3
  wire :entries_8_age, width: 3
  wire :entries_8_p_cnt, width: 10
  wire :entries_8_s_cnt, width: 10
  wire :entries_9_tag, width: 10
  wire :entries_9_conf, width: 3
  wire :entries_9_age, width: 3
  wire :entries_9_p_cnt, width: 10
  wire :entries_9_s_cnt, width: 10
  wire :entries_10_tag, width: 10
  wire :entries_10_conf, width: 3
  wire :entries_10_age, width: 3
  wire :entries_10_p_cnt, width: 10
  wire :entries_10_s_cnt, width: 10
  wire :entries_11_tag, width: 10
  wire :entries_11_conf, width: 3
  wire :entries_11_age, width: 3
  wire :entries_11_p_cnt, width: 10
  wire :entries_11_s_cnt, width: 10
  wire :entries_12_tag, width: 10
  wire :entries_12_conf, width: 3
  wire :entries_12_age, width: 3
  wire :entries_12_p_cnt, width: 10
  wire :entries_12_s_cnt, width: 10
  wire :entries_13_tag, width: 10
  wire :entries_13_conf, width: 3
  wire :entries_13_age, width: 3
  wire :entries_13_p_cnt, width: 10
  wire :entries_13_s_cnt, width: 10
  wire :entries_14_tag, width: 10
  wire :entries_14_conf, width: 3
  wire :entries_14_age, width: 3
  wire :entries_14_p_cnt, width: 10
  wire :entries_14_s_cnt, width: 10
  wire :entries_15_tag, width: 10
  wire :entries_15_conf, width: 3
  wire :entries_15_age, width: 3
  wire :entries_15_p_cnt, width: 10
  wire :entries_15_s_cnt, width: 10
  wire :f3_entry_tag, width: 10
  wire :f3_entry_conf, width: 3
  wire :f3_entry_age, width: 3
  wire :f3_entry_p_cnt, width: 10
  wire :f3_entry_s_cnt, width: 10
  wire :f3_scnt_REG, width: 37
  wire :f3_scnt, width: 10
  wire :f3_tag, width: 10
  wire :f4_fire
  wire :f4_entry_tag, width: 10
  wire :f4_entry_conf, width: 3
  wire :f4_entry_age, width: 3
  wire :f4_entry_p_cnt, width: 10
  wire :f4_tag, width: 10
  wire :f4_scnt, width: 10
  wire :f4_idx_REG, width: 37
  wire :f4_idx, width: 37
  wire :_GEN, width: 160
  wire :_GEN_0, width: 48
  wire :_GEN_1, width: 48
  wire :_GEN_2, width: 160
  wire :_GEN_3, width: 160
  wire :_GEN_4
  wire :_GEN_5
  wire :_GEN_6, width: 10
  wire :_GEN_7
  wire :_GEN_8, width: 3
  wire :_GEN_9, width: 10
  wire :_GEN_10, width: 3
  wire :_GEN_11, width: 3
  wire :_GEN_12, width: 10
  wire :_GEN_13, width: 10
  wire :tag_match
  wire :ctr_match
  wire :_GEN_14
  wire :_GEN_15
  wire :_GEN_16
  wire :_GEN_17
  wire :_GEN_18
  wire :_GEN_19
  wire :_wentry_conf_T, width: 3
  wire :_GEN_20
  wire :_GEN_21
  wire :_GEN_22
  wire :_GEN_23
  wire :_GEN_24
  wire :_wentry_age_T, width: 3
  wire :_GEN_25
  wire :_GEN_26
  wire :_GEN_27
  wire :_GEN_28
  wire :_GEN_29
  wire :_GEN_30
  wire :_GEN_31
  wire :_GEN_32
  wire :_GEN_33
  wire :_GEN_34
  wire :_GEN_35
  wire :_GEN_36
  wire :_GEN_37
  wire :_GEN_38
  wire :_GEN_39
  wire :_GEN_40
  wire :_GEN_41
  wire :_GEN_42

  sequential clock: :clock do
    doing_reset <= mux(reset, lit(1, width: 1), ((~reduce_and(reset_idx)) & doing_reset))
    reset_idx <= mux(reset, lit(0, width: 4), (reset_idx + cat(lit(0, width: 3), doing_reset)).resize(4))
    _entries_0_tag_1 = mux((_GEN_42 & (io_update_idx[3..0] == lit(0, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_0_tag)
    entries_0_tag <= mux((doing_reset & (reset_idx == lit(0, width: 4))), lit(0, width: 10), _entries_0_tag_1)
    _entries_0_conf_2 = mux(_GEN_19, _wentry_conf_T, mux(_GEN_21, lit(0, width: 3), mux(_GEN_32, lit(1, width: 3), _GEN_10)))
    _entries_0_conf_3 = mux((_GEN_42 & (io_update_idx[3..0] == lit(0, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_0_conf)
    entries_0_conf <= mux((doing_reset & (reset_idx == lit(0, width: 4))), lit(0, width: 3), _entries_0_conf_3)
    _entries_0_age_4 = mux((_GEN_42 & (io_update_idx[3..0] == lit(0, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(0, width: 4))), _GEN_8, entries_0_age))
    entries_0_age <= mux((doing_reset & (reset_idx == lit(0, width: 4))), lit(0, width: 3), _entries_0_age_4)
    _entries_0_p_cnt_5 = mux((_GEN_42 & (io_update_idx[3..0] == lit(0, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_0_p_cnt)
    entries_0_p_cnt <= mux((doing_reset & (reset_idx == lit(0, width: 4))), lit(0, width: 10), _entries_0_p_cnt_5)
    _entries_0_s_cnt_6 = mux(_GEN_14, mux(_GEN_37, lit(0, width: 10), _GEN_13), mux(_GEN_41, io_update_meta_s_cnt, _GEN_13))
    _entries_0_s_cnt_7 = mux((_GEN_42 & (io_update_idx[3..0] == lit(0, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(0, width: 4))), _GEN_6, entries_0_s_cnt))
    entries_0_s_cnt <= mux((doing_reset & (reset_idx == lit(0, width: 4))), lit(0, width: 10), _entries_0_s_cnt_7)
    _entries_1_tag_8 = mux((_GEN_42 & (io_update_idx[3..0] == lit(1, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_1_tag)
    entries_1_tag <= mux((doing_reset & (reset_idx == lit(1, width: 4))), lit(0, width: 10), _entries_1_tag_8)
    _entries_1_conf_9 = mux((_GEN_42 & (io_update_idx[3..0] == lit(1, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_1_conf)
    entries_1_conf <= mux((doing_reset & (reset_idx == lit(1, width: 4))), lit(0, width: 3), _entries_1_conf_9)
    _entries_1_age_10 = mux((_GEN_42 & (io_update_idx[3..0] == lit(1, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(1, width: 4))), _GEN_8, entries_1_age))
    entries_1_age <= mux((doing_reset & (reset_idx == lit(1, width: 4))), lit(0, width: 3), _entries_1_age_10)
    _entries_1_p_cnt_11 = mux((_GEN_42 & (io_update_idx[3..0] == lit(1, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_1_p_cnt)
    entries_1_p_cnt <= mux((doing_reset & (reset_idx == lit(1, width: 4))), lit(0, width: 10), _entries_1_p_cnt_11)
    _entries_1_s_cnt_12 = mux((_GEN_42 & (io_update_idx[3..0] == lit(1, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(1, width: 4))), _GEN_6, entries_1_s_cnt))
    entries_1_s_cnt <= mux((doing_reset & (reset_idx == lit(1, width: 4))), lit(0, width: 10), _entries_1_s_cnt_12)
    _entries_2_tag_13 = mux((_GEN_42 & (io_update_idx[3..0] == lit(2, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_2_tag)
    entries_2_tag <= mux((doing_reset & (reset_idx == lit(2, width: 4))), lit(0, width: 10), _entries_2_tag_13)
    _entries_2_conf_14 = mux((_GEN_42 & (io_update_idx[3..0] == lit(2, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_2_conf)
    entries_2_conf <= mux((doing_reset & (reset_idx == lit(2, width: 4))), lit(0, width: 3), _entries_2_conf_14)
    _entries_2_age_15 = mux((_GEN_42 & (io_update_idx[3..0] == lit(2, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(2, width: 4))), _GEN_8, entries_2_age))
    entries_2_age <= mux((doing_reset & (reset_idx == lit(2, width: 4))), lit(0, width: 3), _entries_2_age_15)
    _entries_2_p_cnt_16 = mux((_GEN_42 & (io_update_idx[3..0] == lit(2, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_2_p_cnt)
    entries_2_p_cnt <= mux((doing_reset & (reset_idx == lit(2, width: 4))), lit(0, width: 10), _entries_2_p_cnt_16)
    _entries_2_s_cnt_17 = mux((_GEN_42 & (io_update_idx[3..0] == lit(2, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(2, width: 4))), _GEN_6, entries_2_s_cnt))
    entries_2_s_cnt <= mux((doing_reset & (reset_idx == lit(2, width: 4))), lit(0, width: 10), _entries_2_s_cnt_17)
    _entries_3_tag_18 = mux((_GEN_42 & (io_update_idx[3..0] == lit(3, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_3_tag)
    entries_3_tag <= mux((doing_reset & (reset_idx == lit(3, width: 4))), lit(0, width: 10), _entries_3_tag_18)
    _entries_3_conf_19 = mux((_GEN_42 & (io_update_idx[3..0] == lit(3, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_3_conf)
    entries_3_conf <= mux((doing_reset & (reset_idx == lit(3, width: 4))), lit(0, width: 3), _entries_3_conf_19)
    _entries_3_age_20 = mux((_GEN_42 & (io_update_idx[3..0] == lit(3, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(3, width: 4))), _GEN_8, entries_3_age))
    entries_3_age <= mux((doing_reset & (reset_idx == lit(3, width: 4))), lit(0, width: 3), _entries_3_age_20)
    _entries_3_p_cnt_21 = mux((_GEN_42 & (io_update_idx[3..0] == lit(3, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_3_p_cnt)
    entries_3_p_cnt <= mux((doing_reset & (reset_idx == lit(3, width: 4))), lit(0, width: 10), _entries_3_p_cnt_21)
    _entries_3_s_cnt_22 = mux((_GEN_42 & (io_update_idx[3..0] == lit(3, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(3, width: 4))), _GEN_6, entries_3_s_cnt))
    entries_3_s_cnt <= mux((doing_reset & (reset_idx == lit(3, width: 4))), lit(0, width: 10), _entries_3_s_cnt_22)
    _entries_4_tag_23 = mux((_GEN_42 & (io_update_idx[3..0] == lit(4, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_4_tag)
    entries_4_tag <= mux((doing_reset & (reset_idx == lit(4, width: 4))), lit(0, width: 10), _entries_4_tag_23)
    _entries_4_conf_24 = mux((_GEN_42 & (io_update_idx[3..0] == lit(4, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_4_conf)
    entries_4_conf <= mux((doing_reset & (reset_idx == lit(4, width: 4))), lit(0, width: 3), _entries_4_conf_24)
    _entries_4_age_25 = mux((_GEN_42 & (io_update_idx[3..0] == lit(4, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(4, width: 4))), _GEN_8, entries_4_age))
    entries_4_age <= mux((doing_reset & (reset_idx == lit(4, width: 4))), lit(0, width: 3), _entries_4_age_25)
    _entries_4_p_cnt_26 = mux((_GEN_42 & (io_update_idx[3..0] == lit(4, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_4_p_cnt)
    entries_4_p_cnt <= mux((doing_reset & (reset_idx == lit(4, width: 4))), lit(0, width: 10), _entries_4_p_cnt_26)
    _entries_4_s_cnt_27 = mux((_GEN_42 & (io_update_idx[3..0] == lit(4, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(4, width: 4))), _GEN_6, entries_4_s_cnt))
    entries_4_s_cnt <= mux((doing_reset & (reset_idx == lit(4, width: 4))), lit(0, width: 10), _entries_4_s_cnt_27)
    _entries_5_tag_28 = mux((_GEN_42 & (io_update_idx[3..0] == lit(5, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_5_tag)
    entries_5_tag <= mux((doing_reset & (reset_idx == lit(5, width: 4))), lit(0, width: 10), _entries_5_tag_28)
    _entries_5_conf_29 = mux((_GEN_42 & (io_update_idx[3..0] == lit(5, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_5_conf)
    entries_5_conf <= mux((doing_reset & (reset_idx == lit(5, width: 4))), lit(0, width: 3), _entries_5_conf_29)
    _entries_5_age_30 = mux((_GEN_42 & (io_update_idx[3..0] == lit(5, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(5, width: 4))), _GEN_8, entries_5_age))
    entries_5_age <= mux((doing_reset & (reset_idx == lit(5, width: 4))), lit(0, width: 3), _entries_5_age_30)
    _entries_5_p_cnt_31 = mux((_GEN_42 & (io_update_idx[3..0] == lit(5, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_5_p_cnt)
    entries_5_p_cnt <= mux((doing_reset & (reset_idx == lit(5, width: 4))), lit(0, width: 10), _entries_5_p_cnt_31)
    _entries_5_s_cnt_32 = mux((_GEN_42 & (io_update_idx[3..0] == lit(5, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(5, width: 4))), _GEN_6, entries_5_s_cnt))
    entries_5_s_cnt <= mux((doing_reset & (reset_idx == lit(5, width: 4))), lit(0, width: 10), _entries_5_s_cnt_32)
    _entries_6_tag_33 = mux((_GEN_42 & (io_update_idx[3..0] == lit(6, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_6_tag)
    entries_6_tag <= mux((doing_reset & (reset_idx == lit(6, width: 4))), lit(0, width: 10), _entries_6_tag_33)
    _entries_6_conf_34 = mux((_GEN_42 & (io_update_idx[3..0] == lit(6, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_6_conf)
    entries_6_conf <= mux((doing_reset & (reset_idx == lit(6, width: 4))), lit(0, width: 3), _entries_6_conf_34)
    _entries_6_age_35 = mux((_GEN_42 & (io_update_idx[3..0] == lit(6, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(6, width: 4))), _GEN_8, entries_6_age))
    entries_6_age <= mux((doing_reset & (reset_idx == lit(6, width: 4))), lit(0, width: 3), _entries_6_age_35)
    _entries_6_p_cnt_36 = mux((_GEN_42 & (io_update_idx[3..0] == lit(6, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_6_p_cnt)
    entries_6_p_cnt <= mux((doing_reset & (reset_idx == lit(6, width: 4))), lit(0, width: 10), _entries_6_p_cnt_36)
    _entries_6_s_cnt_37 = mux((_GEN_42 & (io_update_idx[3..0] == lit(6, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(6, width: 4))), _GEN_6, entries_6_s_cnt))
    entries_6_s_cnt <= mux((doing_reset & (reset_idx == lit(6, width: 4))), lit(0, width: 10), _entries_6_s_cnt_37)
    _entries_7_tag_38 = mux((_GEN_42 & (io_update_idx[3..0] == lit(7, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_7_tag)
    entries_7_tag <= mux((doing_reset & (reset_idx == lit(7, width: 4))), lit(0, width: 10), _entries_7_tag_38)
    _entries_7_conf_39 = mux((_GEN_42 & (io_update_idx[3..0] == lit(7, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_7_conf)
    entries_7_conf <= mux((doing_reset & (reset_idx == lit(7, width: 4))), lit(0, width: 3), _entries_7_conf_39)
    _entries_7_age_40 = mux((_GEN_42 & (io_update_idx[3..0] == lit(7, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(7, width: 4))), _GEN_8, entries_7_age))
    entries_7_age <= mux((doing_reset & (reset_idx == lit(7, width: 4))), lit(0, width: 3), _entries_7_age_40)
    _entries_7_p_cnt_41 = mux((_GEN_42 & (io_update_idx[3..0] == lit(7, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_7_p_cnt)
    entries_7_p_cnt <= mux((doing_reset & (reset_idx == lit(7, width: 4))), lit(0, width: 10), _entries_7_p_cnt_41)
    _entries_7_s_cnt_42 = mux((_GEN_42 & (io_update_idx[3..0] == lit(7, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(7, width: 4))), _GEN_6, entries_7_s_cnt))
    entries_7_s_cnt <= mux((doing_reset & (reset_idx == lit(7, width: 4))), lit(0, width: 10), _entries_7_s_cnt_42)
    _entries_8_tag_43 = mux((_GEN_42 & (io_update_idx[3..0] == lit(8, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_8_tag)
    entries_8_tag <= mux((doing_reset & (reset_idx == lit(8, width: 4))), lit(0, width: 10), _entries_8_tag_43)
    _entries_8_conf_44 = mux((_GEN_42 & (io_update_idx[3..0] == lit(8, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_8_conf)
    entries_8_conf <= mux((doing_reset & (reset_idx == lit(8, width: 4))), lit(0, width: 3), _entries_8_conf_44)
    _entries_8_age_45 = mux((_GEN_42 & (io_update_idx[3..0] == lit(8, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(8, width: 4))), _GEN_8, entries_8_age))
    entries_8_age <= mux((doing_reset & (reset_idx == lit(8, width: 4))), lit(0, width: 3), _entries_8_age_45)
    _entries_8_p_cnt_46 = mux((_GEN_42 & (io_update_idx[3..0] == lit(8, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_8_p_cnt)
    entries_8_p_cnt <= mux((doing_reset & (reset_idx == lit(8, width: 4))), lit(0, width: 10), _entries_8_p_cnt_46)
    _entries_8_s_cnt_47 = mux((_GEN_42 & (io_update_idx[3..0] == lit(8, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(8, width: 4))), _GEN_6, entries_8_s_cnt))
    entries_8_s_cnt <= mux((doing_reset & (reset_idx == lit(8, width: 4))), lit(0, width: 10), _entries_8_s_cnt_47)
    _entries_9_tag_48 = mux((_GEN_42 & (io_update_idx[3..0] == lit(9, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_9_tag)
    entries_9_tag <= mux((doing_reset & (reset_idx == lit(9, width: 4))), lit(0, width: 10), _entries_9_tag_48)
    _entries_9_conf_49 = mux((_GEN_42 & (io_update_idx[3..0] == lit(9, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_9_conf)
    entries_9_conf <= mux((doing_reset & (reset_idx == lit(9, width: 4))), lit(0, width: 3), _entries_9_conf_49)
    _entries_9_age_50 = mux((_GEN_42 & (io_update_idx[3..0] == lit(9, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(9, width: 4))), _GEN_8, entries_9_age))
    entries_9_age <= mux((doing_reset & (reset_idx == lit(9, width: 4))), lit(0, width: 3), _entries_9_age_50)
    _entries_9_p_cnt_51 = mux((_GEN_42 & (io_update_idx[3..0] == lit(9, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_9_p_cnt)
    entries_9_p_cnt <= mux((doing_reset & (reset_idx == lit(9, width: 4))), lit(0, width: 10), _entries_9_p_cnt_51)
    _entries_9_s_cnt_52 = mux((_GEN_42 & (io_update_idx[3..0] == lit(9, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(9, width: 4))), _GEN_6, entries_9_s_cnt))
    entries_9_s_cnt <= mux((doing_reset & (reset_idx == lit(9, width: 4))), lit(0, width: 10), _entries_9_s_cnt_52)
    _entries_10_tag_53 = mux((_GEN_42 & (io_update_idx[3..0] == lit(10, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_10_tag)
    entries_10_tag <= mux((doing_reset & (reset_idx == lit(10, width: 4))), lit(0, width: 10), _entries_10_tag_53)
    _entries_10_conf_54 = mux((_GEN_42 & (io_update_idx[3..0] == lit(10, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_10_conf)
    entries_10_conf <= mux((doing_reset & (reset_idx == lit(10, width: 4))), lit(0, width: 3), _entries_10_conf_54)
    _entries_10_age_55 = mux((_GEN_42 & (io_update_idx[3..0] == lit(10, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(10, width: 4))), _GEN_8, entries_10_age))
    entries_10_age <= mux((doing_reset & (reset_idx == lit(10, width: 4))), lit(0, width: 3), _entries_10_age_55)
    _entries_10_p_cnt_56 = mux((_GEN_42 & (io_update_idx[3..0] == lit(10, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_10_p_cnt)
    entries_10_p_cnt <= mux((doing_reset & (reset_idx == lit(10, width: 4))), lit(0, width: 10), _entries_10_p_cnt_56)
    _entries_10_s_cnt_57 = mux((_GEN_42 & (io_update_idx[3..0] == lit(10, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(10, width: 4))), _GEN_6, entries_10_s_cnt))
    entries_10_s_cnt <= mux((doing_reset & (reset_idx == lit(10, width: 4))), lit(0, width: 10), _entries_10_s_cnt_57)
    _entries_11_tag_58 = mux((_GEN_42 & (io_update_idx[3..0] == lit(11, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_11_tag)
    entries_11_tag <= mux((doing_reset & (reset_idx == lit(11, width: 4))), lit(0, width: 10), _entries_11_tag_58)
    _entries_11_conf_59 = mux((_GEN_42 & (io_update_idx[3..0] == lit(11, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_11_conf)
    entries_11_conf <= mux((doing_reset & (reset_idx == lit(11, width: 4))), lit(0, width: 3), _entries_11_conf_59)
    _entries_11_age_60 = mux((_GEN_42 & (io_update_idx[3..0] == lit(11, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(11, width: 4))), _GEN_8, entries_11_age))
    entries_11_age <= mux((doing_reset & (reset_idx == lit(11, width: 4))), lit(0, width: 3), _entries_11_age_60)
    _entries_11_p_cnt_61 = mux((_GEN_42 & (io_update_idx[3..0] == lit(11, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_11_p_cnt)
    entries_11_p_cnt <= mux((doing_reset & (reset_idx == lit(11, width: 4))), lit(0, width: 10), _entries_11_p_cnt_61)
    _entries_11_s_cnt_62 = mux((_GEN_42 & (io_update_idx[3..0] == lit(11, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(11, width: 4))), _GEN_6, entries_11_s_cnt))
    entries_11_s_cnt <= mux((doing_reset & (reset_idx == lit(11, width: 4))), lit(0, width: 10), _entries_11_s_cnt_62)
    _entries_12_tag_63 = mux((_GEN_42 & (io_update_idx[3..0] == lit(12, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_12_tag)
    entries_12_tag <= mux((doing_reset & (reset_idx == lit(12, width: 4))), lit(0, width: 10), _entries_12_tag_63)
    _entries_12_conf_64 = mux((_GEN_42 & (io_update_idx[3..0] == lit(12, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_12_conf)
    entries_12_conf <= mux((doing_reset & (reset_idx == lit(12, width: 4))), lit(0, width: 3), _entries_12_conf_64)
    _entries_12_age_65 = mux((_GEN_42 & (io_update_idx[3..0] == lit(12, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(12, width: 4))), _GEN_8, entries_12_age))
    entries_12_age <= mux((doing_reset & (reset_idx == lit(12, width: 4))), lit(0, width: 3), _entries_12_age_65)
    _entries_12_p_cnt_66 = mux((_GEN_42 & (io_update_idx[3..0] == lit(12, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_12_p_cnt)
    entries_12_p_cnt <= mux((doing_reset & (reset_idx == lit(12, width: 4))), lit(0, width: 10), _entries_12_p_cnt_66)
    _entries_12_s_cnt_67 = mux((_GEN_42 & (io_update_idx[3..0] == lit(12, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(12, width: 4))), _GEN_6, entries_12_s_cnt))
    entries_12_s_cnt <= mux((doing_reset & (reset_idx == lit(12, width: 4))), lit(0, width: 10), _entries_12_s_cnt_67)
    _entries_13_tag_68 = mux((_GEN_42 & (io_update_idx[3..0] == lit(13, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_13_tag)
    entries_13_tag <= mux((doing_reset & (reset_idx == lit(13, width: 4))), lit(0, width: 10), _entries_13_tag_68)
    _entries_13_conf_69 = mux((_GEN_42 & (io_update_idx[3..0] == lit(13, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_13_conf)
    entries_13_conf <= mux((doing_reset & (reset_idx == lit(13, width: 4))), lit(0, width: 3), _entries_13_conf_69)
    _entries_13_age_70 = mux((_GEN_42 & (io_update_idx[3..0] == lit(13, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(13, width: 4))), _GEN_8, entries_13_age))
    entries_13_age <= mux((doing_reset & (reset_idx == lit(13, width: 4))), lit(0, width: 3), _entries_13_age_70)
    _entries_13_p_cnt_71 = mux((_GEN_42 & (io_update_idx[3..0] == lit(13, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_13_p_cnt)
    entries_13_p_cnt <= mux((doing_reset & (reset_idx == lit(13, width: 4))), lit(0, width: 10), _entries_13_p_cnt_71)
    _entries_13_s_cnt_72 = mux((_GEN_42 & (io_update_idx[3..0] == lit(13, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(13, width: 4))), _GEN_6, entries_13_s_cnt))
    entries_13_s_cnt <= mux((doing_reset & (reset_idx == lit(13, width: 4))), lit(0, width: 10), _entries_13_s_cnt_72)
    _entries_14_tag_73 = mux((_GEN_42 & (io_update_idx[3..0] == lit(14, width: 4))), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_14_tag)
    entries_14_tag <= mux((doing_reset & (reset_idx == lit(14, width: 4))), lit(0, width: 10), _entries_14_tag_73)
    _entries_14_conf_74 = mux((_GEN_42 & (io_update_idx[3..0] == lit(14, width: 4))), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_14_conf)
    entries_14_conf <= mux((doing_reset & (reset_idx == lit(14, width: 4))), lit(0, width: 3), _entries_14_conf_74)
    _entries_14_age_75 = mux((_GEN_42 & (io_update_idx[3..0] == lit(14, width: 4))), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & (f4_idx[3..0] == lit(14, width: 4))), _GEN_8, entries_14_age))
    entries_14_age <= mux((doing_reset & (reset_idx == lit(14, width: 4))), lit(0, width: 3), _entries_14_age_75)
    _entries_14_p_cnt_76 = mux((_GEN_42 & (io_update_idx[3..0] == lit(14, width: 4))), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_14_p_cnt)
    entries_14_p_cnt <= mux((doing_reset & (reset_idx == lit(14, width: 4))), lit(0, width: 10), _entries_14_p_cnt_76)
    _entries_14_s_cnt_77 = mux((_GEN_42 & (io_update_idx[3..0] == lit(14, width: 4))), _entries_0_s_cnt_6, mux((_GEN_7 & (f4_idx[3..0] == lit(14, width: 4))), _GEN_6, entries_14_s_cnt))
    entries_14_s_cnt <= mux((doing_reset & (reset_idx == lit(14, width: 4))), lit(0, width: 10), _entries_14_s_cnt_77)
    _entries_15_tag_78 = mux((_GEN_42 & reduce_and(io_update_idx[3..0])), mux(_GEN_31, _GEN_9, io_update_idx[13..4]), entries_15_tag)
    entries_15_tag <= mux((doing_reset & reduce_and(reset_idx)), lit(0, width: 10), _entries_15_tag_78)
    _entries_15_conf_79 = mux((_GEN_42 & reduce_and(io_update_idx[3..0])), mux(_GEN_14, mux(_GEN_15, lit(0, width: 3), mux(_GEN_17, _GEN_10, _entries_0_conf_2)), _GEN_10), entries_15_conf)
    entries_15_conf <= mux((doing_reset & reduce_and(reset_idx)), lit(0, width: 3), _entries_15_conf_79)
    _entries_15_age_80 = mux((_GEN_42 & reduce_and(io_update_idx[3..0])), mux(_GEN_36, _GEN_11, mux(_GEN_24, _wentry_age_T, mux(_GEN_34, lit(7, width: 3), _GEN_11))), mux((_GEN_7 & reduce_and(f4_idx[3..0])), _GEN_8, entries_15_age))
    entries_15_age <= mux((doing_reset & reduce_and(reset_idx)), lit(0, width: 3), _entries_15_age_80)
    _entries_15_p_cnt_81 = mux((_GEN_42 & reduce_and(io_update_idx[3..0])), mux(_GEN_38, _GEN_12, io_update_meta_s_cnt), entries_15_p_cnt)
    entries_15_p_cnt <= mux((doing_reset & reduce_and(reset_idx)), lit(0, width: 10), _entries_15_p_cnt_81)
    _entries_15_s_cnt_82 = mux((_GEN_42 & reduce_and(io_update_idx[3..0])), _entries_0_s_cnt_6, mux((_GEN_7 & reduce_and(f4_idx[3..0])), _GEN_6, entries_15_s_cnt))
    entries_15_s_cnt <= mux((doing_reset & reduce_and(reset_idx)), lit(0, width: 10), _entries_15_s_cnt_82)
    f3_entry_tag <= (_GEN >> (io_f2_req_idx[3..0].resize(9) * lit(10, width: 9)).resize(9))[9..0]
    f3_entry_conf <= (_GEN_0 >> (io_f2_req_idx[3..0].resize(7) * lit(3, width: 7)).resize(7))[2..0]
    f3_entry_age <= (_GEN_1 >> (io_f2_req_idx[3..0].resize(7) * lit(3, width: 7)).resize(7))[2..0]
    f3_entry_p_cnt <= (_GEN_2 >> (io_f2_req_idx[3..0].resize(9) * lit(10, width: 9)).resize(9))[9..0]
    _f3_entry_s_cnt_83 = mux((io_update_mispredict & _GEN_4), lit(0, width: 10), (_GEN_3 >> (io_f2_req_idx[3..0].resize(9) * lit(10, width: 9)).resize(9))[9..0])
    f3_entry_s_cnt <= mux((io_update_repair & _GEN_4), io_update_meta_s_cnt, _f3_entry_s_cnt_83)
    f3_scnt_REG <= io_f2_req_idx
    f3_tag <= io_f2_req_idx[13..4]
    f4_fire <= io_f3_req_fire
    f4_entry_tag <= f3_entry_tag
    f4_entry_conf <= f3_entry_conf
    f4_entry_age <= f3_entry_age
    f4_entry_p_cnt <= f3_entry_p_cnt
    f4_tag <= f3_tag
    f4_scnt <= f3_scnt
    f4_idx_REG <= io_f2_req_idx
    f4_idx <= f4_idx_REG
  end

  behavior do
    f3_scnt <= mux((io_update_repair & (io_update_idx == f3_scnt_REG)), io_update_meta_s_cnt, f3_entry_s_cnt)
    _GEN <= cat(
      entries_15_tag, entries_14_tag, entries_13_tag, entries_12_tag, entries_11_tag, entries_10_tag,
      entries_9_tag, entries_8_tag, entries_7_tag, entries_6_tag, entries_5_tag, entries_4_tag,
      entries_3_tag, entries_2_tag, entries_1_tag, entries_0_tag
    )
    _GEN_0 <= cat(
      entries_15_conf, entries_14_conf, entries_13_conf, entries_12_conf, entries_11_conf,
      entries_10_conf, entries_9_conf, entries_8_conf, entries_7_conf, entries_6_conf, entries_5_conf,
      entries_4_conf, entries_3_conf, entries_2_conf, entries_1_conf, entries_0_conf
    )
    _GEN_1 <= cat(
      entries_15_age, entries_14_age, entries_13_age, entries_12_age, entries_11_age, entries_10_age,
      entries_9_age, entries_8_age, entries_7_age, entries_6_age, entries_5_age, entries_4_age,
      entries_3_age, entries_2_age, entries_1_age, entries_0_age
    )
    _GEN_2 <= cat(
      entries_15_p_cnt, entries_14_p_cnt, entries_13_p_cnt, entries_12_p_cnt, entries_11_p_cnt,
      entries_10_p_cnt, entries_9_p_cnt, entries_8_p_cnt, entries_7_p_cnt, entries_6_p_cnt,
      entries_5_p_cnt, entries_4_p_cnt, entries_3_p_cnt, entries_2_p_cnt, entries_1_p_cnt,
      entries_0_p_cnt
    )
    _GEN_3 <= cat(
      entries_15_s_cnt, entries_14_s_cnt, entries_13_s_cnt, entries_12_s_cnt, entries_11_s_cnt,
      entries_10_s_cnt, entries_9_s_cnt, entries_8_s_cnt, entries_7_s_cnt, entries_6_s_cnt,
      entries_5_s_cnt, entries_4_s_cnt, entries_3_s_cnt, entries_2_s_cnt, entries_1_s_cnt,
      entries_0_s_cnt
    )
    _GEN_4 <= (io_update_idx == io_f2_req_idx)
    _GEN_5 <= ((f4_scnt == f4_entry_p_cnt) & reduce_and(f4_entry_conf))
    _GEN_6 <= mux(_GEN_5, lit(0, width: 10), (f4_scnt + lit(1, width: 10)).resize(10))
    _GEN_7 <= (f4_fire & (f4_entry_tag == f4_tag))
    _GEN_8 <= mux((_GEN_5 | reduce_and(f4_entry_age)), lit(7, width: 3), (f4_entry_age + lit(1, width: 3)).resize(3))
    _GEN_9 <= (_GEN >> (io_update_idx[3..0].resize(9) * lit(10, width: 9)).resize(9))[9..0]
    _GEN_10 <= (_GEN_0 >> (io_update_idx[3..0].resize(7) * lit(3, width: 7)).resize(7))[2..0]
    _GEN_11 <= (_GEN_1 >> (io_update_idx[3..0].resize(7) * lit(3, width: 7)).resize(7))[2..0]
    _GEN_12 <= (_GEN_2 >> (io_update_idx[3..0].resize(9) * lit(10, width: 9)).resize(9))[9..0]
    _GEN_13 <= (_GEN_3 >> (io_update_idx[3..0].resize(9) * lit(10, width: 9)).resize(9))[9..0]
    tag_match <= (_GEN_9 == io_update_idx[13..4])
    ctr_match <= (_GEN_12 == io_update_meta_s_cnt)
    _GEN_14 <= (io_update_mispredict & (~doing_reset))
    _GEN_15 <= (reduce_and(_GEN_10) & tag_match)
    _GEN_16 <= (_GEN_9 != io_update_idx[13..4])
    _GEN_17 <= (reduce_and(_GEN_10) & _GEN_16)
    _GEN_18 <= (reduce_or(_GEN_10) & tag_match)
    _GEN_19 <= (_GEN_18 & ctr_match)
    _wentry_conf_T <= (_GEN_10 + lit(1, width: 3)).resize(3)
    _GEN_20 <= (_GEN_12 != io_update_meta_s_cnt)
    _GEN_21 <= (_GEN_18 & _GEN_20)
    _GEN_22 <= (reduce_or(_GEN_10) & _GEN_16)
    _GEN_23 <= (_GEN_22 & (~reduce_or(_GEN_11)))
    _GEN_24 <= (_GEN_22 & reduce_or(_GEN_11))
    _wentry_age_T <= (_GEN_11 - lit(1, width: 3))
    _GEN_25 <= ((~reduce_or(_GEN_10)) & tag_match)
    _GEN_26 <= (_GEN_25 & ctr_match)
    _GEN_27 <= (_GEN_25 & _GEN_20)
    _GEN_28 <= ((~reduce_or(_GEN_10)) & _GEN_16)
    _GEN_29 <= (_GEN_26 | _GEN_27)
    _GEN_30 <= (_GEN_19 | _GEN_21)
    _GEN_31 <= (((((~_GEN_14) | _GEN_15) | _GEN_17) | _GEN_30) | (~(_GEN_23 | (~((_GEN_24 | _GEN_29) | (~_GEN_28))))))
    _GEN_32 <= (_GEN_23 | (~(_GEN_24 | (~(_GEN_26 | (~(_GEN_27 | (~_GEN_28))))))))
    _GEN_33 <= (_GEN_27 | _GEN_28)
    _GEN_34 <= (_GEN_26 | _GEN_33)
    _GEN_35 <= (_GEN_21 | _GEN_23)
    _GEN_36 <= (((((~_GEN_14) | _GEN_15) | _GEN_17) | _GEN_19) | _GEN_35)
    _GEN_37 <= (_GEN_15 | (~(_GEN_17 | (~((_GEN_30 | _GEN_23) | (~(_GEN_24 | (~(_GEN_29 | _GEN_28)))))))))
    _GEN_38 <= (((((~_GEN_14) | _GEN_15) | _GEN_17) | _GEN_19) | (~(_GEN_35 | (~((_GEN_24 | _GEN_26) | (~_GEN_33))))))
    _GEN_39 <= (io_update_repair & (~doing_reset))
    _GEN_40 <= (tag_match & (~(f4_fire & (io_update_idx == f4_idx))))
    _GEN_41 <= (_GEN_39 & _GEN_40)
    _GEN_42 <= (_GEN_14 | (_GEN_39 & _GEN_40))
    io_f3_pred <= ((((f3_entry_tag == f3_tag) & (f3_scnt == f3_entry_p_cnt)) & reduce_and(f3_entry_conf)) ^ io_f3_pred_in)
    io_f3_meta_s_cnt <= f3_scnt
  end
end

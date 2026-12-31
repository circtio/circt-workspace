# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RenameMapTable_1.sv:64 (fixed configuration)
class RenameMapTable1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "RenameMapTable_1"
  end

  input :clock
  input :reset
  input :io_map_reqs_0_lrs1, width: 6
  input :io_map_reqs_0_lrs2, width: 6
  input :io_map_reqs_0_lrs3, width: 6
  input :io_map_reqs_0_ldst, width: 6
  output :io_map_resps_0_prs1, width: 6
  output :io_map_resps_0_prs2, width: 6
  output :io_map_resps_0_prs3, width: 6
  output :io_map_resps_0_stale_pdst, width: 6
  input :io_remap_reqs_0_ldst, width: 6
  input :io_remap_reqs_0_pdst, width: 6
  input :io_remap_reqs_0_valid
  input :io_ren_br_tags_0_valid
  input :io_ren_br_tags_0_bits, width: 3
  input :io_brupdate_b2_uop_br_tag, width: 3
  input :io_brupdate_b2_mispredict
  input :io_rollback

  wire :map_table_0, width: 6
  wire :map_table_1, width: 6
  wire :map_table_2, width: 6
  wire :map_table_3, width: 6
  wire :map_table_4, width: 6
  wire :map_table_5, width: 6
  wire :map_table_6, width: 6
  wire :map_table_7, width: 6
  wire :map_table_8, width: 6
  wire :map_table_9, width: 6
  wire :map_table_10, width: 6
  wire :map_table_11, width: 6
  wire :map_table_12, width: 6
  wire :map_table_13, width: 6
  wire :map_table_14, width: 6
  wire :map_table_15, width: 6
  wire :map_table_16, width: 6
  wire :map_table_17, width: 6
  wire :map_table_18, width: 6
  wire :map_table_19, width: 6
  wire :map_table_20, width: 6
  wire :map_table_21, width: 6
  wire :map_table_22, width: 6
  wire :map_table_23, width: 6
  wire :map_table_24, width: 6
  wire :map_table_25, width: 6
  wire :map_table_26, width: 6
  wire :map_table_27, width: 6
  wire :map_table_28, width: 6
  wire :map_table_29, width: 6
  wire :map_table_30, width: 6
  wire :map_table_31, width: 6
  wire :br_snapshots_0_0, width: 6
  wire :br_snapshots_0_1, width: 6
  wire :br_snapshots_0_2, width: 6
  wire :br_snapshots_0_3, width: 6
  wire :br_snapshots_0_4, width: 6
  wire :br_snapshots_0_5, width: 6
  wire :br_snapshots_0_6, width: 6
  wire :br_snapshots_0_7, width: 6
  wire :br_snapshots_0_8, width: 6
  wire :br_snapshots_0_9, width: 6
  wire :br_snapshots_0_10, width: 6
  wire :br_snapshots_0_11, width: 6
  wire :br_snapshots_0_12, width: 6
  wire :br_snapshots_0_13, width: 6
  wire :br_snapshots_0_14, width: 6
  wire :br_snapshots_0_15, width: 6
  wire :br_snapshots_0_16, width: 6
  wire :br_snapshots_0_17, width: 6
  wire :br_snapshots_0_18, width: 6
  wire :br_snapshots_0_19, width: 6
  wire :br_snapshots_0_20, width: 6
  wire :br_snapshots_0_21, width: 6
  wire :br_snapshots_0_22, width: 6
  wire :br_snapshots_0_23, width: 6
  wire :br_snapshots_0_24, width: 6
  wire :br_snapshots_0_25, width: 6
  wire :br_snapshots_0_26, width: 6
  wire :br_snapshots_0_27, width: 6
  wire :br_snapshots_0_28, width: 6
  wire :br_snapshots_0_29, width: 6
  wire :br_snapshots_0_30, width: 6
  wire :br_snapshots_0_31, width: 6
  wire :br_snapshots_1_0, width: 6
  wire :br_snapshots_1_1, width: 6
  wire :br_snapshots_1_2, width: 6
  wire :br_snapshots_1_3, width: 6
  wire :br_snapshots_1_4, width: 6
  wire :br_snapshots_1_5, width: 6
  wire :br_snapshots_1_6, width: 6
  wire :br_snapshots_1_7, width: 6
  wire :br_snapshots_1_8, width: 6
  wire :br_snapshots_1_9, width: 6
  wire :br_snapshots_1_10, width: 6
  wire :br_snapshots_1_11, width: 6
  wire :br_snapshots_1_12, width: 6
  wire :br_snapshots_1_13, width: 6
  wire :br_snapshots_1_14, width: 6
  wire :br_snapshots_1_15, width: 6
  wire :br_snapshots_1_16, width: 6
  wire :br_snapshots_1_17, width: 6
  wire :br_snapshots_1_18, width: 6
  wire :br_snapshots_1_19, width: 6
  wire :br_snapshots_1_20, width: 6
  wire :br_snapshots_1_21, width: 6
  wire :br_snapshots_1_22, width: 6
  wire :br_snapshots_1_23, width: 6
  wire :br_snapshots_1_24, width: 6
  wire :br_snapshots_1_25, width: 6
  wire :br_snapshots_1_26, width: 6
  wire :br_snapshots_1_27, width: 6
  wire :br_snapshots_1_28, width: 6
  wire :br_snapshots_1_29, width: 6
  wire :br_snapshots_1_30, width: 6
  wire :br_snapshots_1_31, width: 6
  wire :br_snapshots_2_0, width: 6
  wire :br_snapshots_2_1, width: 6
  wire :br_snapshots_2_2, width: 6
  wire :br_snapshots_2_3, width: 6
  wire :br_snapshots_2_4, width: 6
  wire :br_snapshots_2_5, width: 6
  wire :br_snapshots_2_6, width: 6
  wire :br_snapshots_2_7, width: 6
  wire :br_snapshots_2_8, width: 6
  wire :br_snapshots_2_9, width: 6
  wire :br_snapshots_2_10, width: 6
  wire :br_snapshots_2_11, width: 6
  wire :br_snapshots_2_12, width: 6
  wire :br_snapshots_2_13, width: 6
  wire :br_snapshots_2_14, width: 6
  wire :br_snapshots_2_15, width: 6
  wire :br_snapshots_2_16, width: 6
  wire :br_snapshots_2_17, width: 6
  wire :br_snapshots_2_18, width: 6
  wire :br_snapshots_2_19, width: 6
  wire :br_snapshots_2_20, width: 6
  wire :br_snapshots_2_21, width: 6
  wire :br_snapshots_2_22, width: 6
  wire :br_snapshots_2_23, width: 6
  wire :br_snapshots_2_24, width: 6
  wire :br_snapshots_2_25, width: 6
  wire :br_snapshots_2_26, width: 6
  wire :br_snapshots_2_27, width: 6
  wire :br_snapshots_2_28, width: 6
  wire :br_snapshots_2_29, width: 6
  wire :br_snapshots_2_30, width: 6
  wire :br_snapshots_2_31, width: 6
  wire :br_snapshots_3_0, width: 6
  wire :br_snapshots_3_1, width: 6
  wire :br_snapshots_3_2, width: 6
  wire :br_snapshots_3_3, width: 6
  wire :br_snapshots_3_4, width: 6
  wire :br_snapshots_3_5, width: 6
  wire :br_snapshots_3_6, width: 6
  wire :br_snapshots_3_7, width: 6
  wire :br_snapshots_3_8, width: 6
  wire :br_snapshots_3_9, width: 6
  wire :br_snapshots_3_10, width: 6
  wire :br_snapshots_3_11, width: 6
  wire :br_snapshots_3_12, width: 6
  wire :br_snapshots_3_13, width: 6
  wire :br_snapshots_3_14, width: 6
  wire :br_snapshots_3_15, width: 6
  wire :br_snapshots_3_16, width: 6
  wire :br_snapshots_3_17, width: 6
  wire :br_snapshots_3_18, width: 6
  wire :br_snapshots_3_19, width: 6
  wire :br_snapshots_3_20, width: 6
  wire :br_snapshots_3_21, width: 6
  wire :br_snapshots_3_22, width: 6
  wire :br_snapshots_3_23, width: 6
  wire :br_snapshots_3_24, width: 6
  wire :br_snapshots_3_25, width: 6
  wire :br_snapshots_3_26, width: 6
  wire :br_snapshots_3_27, width: 6
  wire :br_snapshots_3_28, width: 6
  wire :br_snapshots_3_29, width: 6
  wire :br_snapshots_3_30, width: 6
  wire :br_snapshots_3_31, width: 6
  wire :br_snapshots_4_0, width: 6
  wire :br_snapshots_4_1, width: 6
  wire :br_snapshots_4_2, width: 6
  wire :br_snapshots_4_3, width: 6
  wire :br_snapshots_4_4, width: 6
  wire :br_snapshots_4_5, width: 6
  wire :br_snapshots_4_6, width: 6
  wire :br_snapshots_4_7, width: 6
  wire :br_snapshots_4_8, width: 6
  wire :br_snapshots_4_9, width: 6
  wire :br_snapshots_4_10, width: 6
  wire :br_snapshots_4_11, width: 6
  wire :br_snapshots_4_12, width: 6
  wire :br_snapshots_4_13, width: 6
  wire :br_snapshots_4_14, width: 6
  wire :br_snapshots_4_15, width: 6
  wire :br_snapshots_4_16, width: 6
  wire :br_snapshots_4_17, width: 6
  wire :br_snapshots_4_18, width: 6
  wire :br_snapshots_4_19, width: 6
  wire :br_snapshots_4_20, width: 6
  wire :br_snapshots_4_21, width: 6
  wire :br_snapshots_4_22, width: 6
  wire :br_snapshots_4_23, width: 6
  wire :br_snapshots_4_24, width: 6
  wire :br_snapshots_4_25, width: 6
  wire :br_snapshots_4_26, width: 6
  wire :br_snapshots_4_27, width: 6
  wire :br_snapshots_4_28, width: 6
  wire :br_snapshots_4_29, width: 6
  wire :br_snapshots_4_30, width: 6
  wire :br_snapshots_4_31, width: 6
  wire :br_snapshots_5_0, width: 6
  wire :br_snapshots_5_1, width: 6
  wire :br_snapshots_5_2, width: 6
  wire :br_snapshots_5_3, width: 6
  wire :br_snapshots_5_4, width: 6
  wire :br_snapshots_5_5, width: 6
  wire :br_snapshots_5_6, width: 6
  wire :br_snapshots_5_7, width: 6
  wire :br_snapshots_5_8, width: 6
  wire :br_snapshots_5_9, width: 6
  wire :br_snapshots_5_10, width: 6
  wire :br_snapshots_5_11, width: 6
  wire :br_snapshots_5_12, width: 6
  wire :br_snapshots_5_13, width: 6
  wire :br_snapshots_5_14, width: 6
  wire :br_snapshots_5_15, width: 6
  wire :br_snapshots_5_16, width: 6
  wire :br_snapshots_5_17, width: 6
  wire :br_snapshots_5_18, width: 6
  wire :br_snapshots_5_19, width: 6
  wire :br_snapshots_5_20, width: 6
  wire :br_snapshots_5_21, width: 6
  wire :br_snapshots_5_22, width: 6
  wire :br_snapshots_5_23, width: 6
  wire :br_snapshots_5_24, width: 6
  wire :br_snapshots_5_25, width: 6
  wire :br_snapshots_5_26, width: 6
  wire :br_snapshots_5_27, width: 6
  wire :br_snapshots_5_28, width: 6
  wire :br_snapshots_5_29, width: 6
  wire :br_snapshots_5_30, width: 6
  wire :br_snapshots_5_31, width: 6
  wire :br_snapshots_6_0, width: 6
  wire :br_snapshots_6_1, width: 6
  wire :br_snapshots_6_2, width: 6
  wire :br_snapshots_6_3, width: 6
  wire :br_snapshots_6_4, width: 6
  wire :br_snapshots_6_5, width: 6
  wire :br_snapshots_6_6, width: 6
  wire :br_snapshots_6_7, width: 6
  wire :br_snapshots_6_8, width: 6
  wire :br_snapshots_6_9, width: 6
  wire :br_snapshots_6_10, width: 6
  wire :br_snapshots_6_11, width: 6
  wire :br_snapshots_6_12, width: 6
  wire :br_snapshots_6_13, width: 6
  wire :br_snapshots_6_14, width: 6
  wire :br_snapshots_6_15, width: 6
  wire :br_snapshots_6_16, width: 6
  wire :br_snapshots_6_17, width: 6
  wire :br_snapshots_6_18, width: 6
  wire :br_snapshots_6_19, width: 6
  wire :br_snapshots_6_20, width: 6
  wire :br_snapshots_6_21, width: 6
  wire :br_snapshots_6_22, width: 6
  wire :br_snapshots_6_23, width: 6
  wire :br_snapshots_6_24, width: 6
  wire :br_snapshots_6_25, width: 6
  wire :br_snapshots_6_26, width: 6
  wire :br_snapshots_6_27, width: 6
  wire :br_snapshots_6_28, width: 6
  wire :br_snapshots_6_29, width: 6
  wire :br_snapshots_6_30, width: 6
  wire :br_snapshots_6_31, width: 6
  wire :br_snapshots_7_0, width: 6
  wire :br_snapshots_7_1, width: 6
  wire :br_snapshots_7_2, width: 6
  wire :br_snapshots_7_3, width: 6
  wire :br_snapshots_7_4, width: 6
  wire :br_snapshots_7_5, width: 6
  wire :br_snapshots_7_6, width: 6
  wire :br_snapshots_7_7, width: 6
  wire :br_snapshots_7_8, width: 6
  wire :br_snapshots_7_9, width: 6
  wire :br_snapshots_7_10, width: 6
  wire :br_snapshots_7_11, width: 6
  wire :br_snapshots_7_12, width: 6
  wire :br_snapshots_7_13, width: 6
  wire :br_snapshots_7_14, width: 6
  wire :br_snapshots_7_15, width: 6
  wire :br_snapshots_7_16, width: 6
  wire :br_snapshots_7_17, width: 6
  wire :br_snapshots_7_18, width: 6
  wire :br_snapshots_7_19, width: 6
  wire :br_snapshots_7_20, width: 6
  wire :br_snapshots_7_21, width: 6
  wire :br_snapshots_7_22, width: 6
  wire :br_snapshots_7_23, width: 6
  wire :br_snapshots_7_24, width: 6
  wire :br_snapshots_7_25, width: 6
  wire :br_snapshots_7_26, width: 6
  wire :br_snapshots_7_27, width: 6
  wire :br_snapshots_7_28, width: 6
  wire :br_snapshots_7_29, width: 6
  wire :br_snapshots_7_30, width: 6
  wire :br_snapshots_7_31, width: 6
  wire :_GEN, width: 192
  wire :_GEN_0, width: 48
  wire :_GEN_1, width: 48
  wire :_GEN_2, width: 48
  wire :_GEN_3, width: 48
  wire :_GEN_4, width: 48
  wire :_GEN_5, width: 48
  wire :_GEN_6, width: 48
  wire :_GEN_7, width: 48
  wire :_GEN_8, width: 48
  wire :_GEN_9, width: 48
  wire :_GEN_10, width: 48
  wire :_GEN_11, width: 48
  wire :_GEN_12, width: 48
  wire :_GEN_13, width: 48
  wire :_GEN_14, width: 48
  wire :_GEN_15, width: 48
  wire :_GEN_16, width: 48
  wire :_GEN_17, width: 48
  wire :_GEN_18, width: 48
  wire :_GEN_19, width: 48
  wire :_GEN_20, width: 48
  wire :_GEN_21, width: 48
  wire :_GEN_22, width: 48
  wire :_GEN_23, width: 48
  wire :_GEN_24, width: 48
  wire :_GEN_25, width: 48
  wire :_GEN_26, width: 48
  wire :_GEN_27, width: 48
  wire :_GEN_28, width: 48
  wire :_GEN_29, width: 48
  wire :_GEN_30, width: 48
  wire :_GEN_31, width: 48
  wire :_remap_ldsts_oh_T, width: 64
  wire :_GEN_32, width: 32
  wire :remapped_row_1, width: 6
  wire :remap_table_1_1, width: 6
  wire :remap_table_1_2, width: 6
  wire :remap_table_1_3, width: 6
  wire :remap_table_1_4, width: 6
  wire :remap_table_1_5, width: 6
  wire :remap_table_1_6, width: 6
  wire :remap_table_1_7, width: 6
  wire :remap_table_1_8, width: 6
  wire :remap_table_1_9, width: 6
  wire :remap_table_1_10, width: 6
  wire :remap_table_1_11, width: 6
  wire :remap_table_1_12, width: 6
  wire :remap_table_1_13, width: 6
  wire :remap_table_1_14, width: 6
  wire :remap_table_1_15, width: 6
  wire :remap_table_1_16, width: 6
  wire :remap_table_1_17, width: 6
  wire :remap_table_1_18, width: 6
  wire :remap_table_1_19, width: 6
  wire :remap_table_1_20, width: 6
  wire :remap_table_1_21, width: 6
  wire :remap_table_1_22, width: 6
  wire :remap_table_1_23, width: 6
  wire :remap_table_1_24, width: 6
  wire :remap_table_1_25, width: 6
  wire :remap_table_1_26, width: 6
  wire :remap_table_1_27, width: 6
  wire :remap_table_1_28, width: 6
  wire :remap_table_1_29, width: 6
  wire :remap_table_1_30, width: 6
  wire :remap_table_1_31, width: 6

  sequential clock: :clock do
    _map_table_0_1 = mux(io_brupdate_b2_mispredict, (_GEN_0 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[0], io_remap_reqs_0_pdst, map_table_0))
    map_table_0 <= mux(reset, lit(0, width: 6), _map_table_0_1)
    _map_table_1_2 = mux(io_brupdate_b2_mispredict, (_GEN_1 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[1], io_remap_reqs_0_pdst, map_table_1))
    map_table_1 <= mux(reset, lit(0, width: 6), _map_table_1_2)
    _map_table_2_3 = mux(io_brupdate_b2_mispredict, (_GEN_2 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[2], io_remap_reqs_0_pdst, map_table_2))
    map_table_2 <= mux(reset, lit(0, width: 6), _map_table_2_3)
    _map_table_3_4 = mux(io_brupdate_b2_mispredict, (_GEN_3 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[3], io_remap_reqs_0_pdst, map_table_3))
    map_table_3 <= mux(reset, lit(0, width: 6), _map_table_3_4)
    _map_table_4_5 = mux(io_brupdate_b2_mispredict, (_GEN_4 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[4], io_remap_reqs_0_pdst, map_table_4))
    map_table_4 <= mux(reset, lit(0, width: 6), _map_table_4_5)
    _map_table_5_6 = mux(io_brupdate_b2_mispredict, (_GEN_5 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[5], io_remap_reqs_0_pdst, map_table_5))
    map_table_5 <= mux(reset, lit(0, width: 6), _map_table_5_6)
    _map_table_6_7 = mux(io_brupdate_b2_mispredict, (_GEN_6 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[6], io_remap_reqs_0_pdst, map_table_6))
    map_table_6 <= mux(reset, lit(0, width: 6), _map_table_6_7)
    _map_table_7_8 = mux(io_brupdate_b2_mispredict, (_GEN_7 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[7], io_remap_reqs_0_pdst, map_table_7))
    map_table_7 <= mux(reset, lit(0, width: 6), _map_table_7_8)
    _map_table_8_9 = mux(io_brupdate_b2_mispredict, (_GEN_8 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[8], io_remap_reqs_0_pdst, map_table_8))
    map_table_8 <= mux(reset, lit(0, width: 6), _map_table_8_9)
    _map_table_9_10 = mux(io_brupdate_b2_mispredict, (_GEN_9 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[9], io_remap_reqs_0_pdst, map_table_9))
    map_table_9 <= mux(reset, lit(0, width: 6), _map_table_9_10)
    _map_table_10_11 = mux(io_brupdate_b2_mispredict, (_GEN_10 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[10], io_remap_reqs_0_pdst, map_table_10))
    map_table_10 <= mux(reset, lit(0, width: 6), _map_table_10_11)
    _map_table_11_12 = mux(io_brupdate_b2_mispredict, (_GEN_11 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[11], io_remap_reqs_0_pdst, map_table_11))
    map_table_11 <= mux(reset, lit(0, width: 6), _map_table_11_12)
    _map_table_12_13 = mux(io_brupdate_b2_mispredict, (_GEN_12 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[12], io_remap_reqs_0_pdst, map_table_12))
    map_table_12 <= mux(reset, lit(0, width: 6), _map_table_12_13)
    _map_table_13_14 = mux(io_brupdate_b2_mispredict, (_GEN_13 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[13], io_remap_reqs_0_pdst, map_table_13))
    map_table_13 <= mux(reset, lit(0, width: 6), _map_table_13_14)
    _map_table_14_15 = mux(io_brupdate_b2_mispredict, (_GEN_14 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[14], io_remap_reqs_0_pdst, map_table_14))
    map_table_14 <= mux(reset, lit(0, width: 6), _map_table_14_15)
    _map_table_15_16 = mux(io_brupdate_b2_mispredict, (_GEN_15 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[15], io_remap_reqs_0_pdst, map_table_15))
    map_table_15 <= mux(reset, lit(0, width: 6), _map_table_15_16)
    _map_table_16_17 = mux(io_brupdate_b2_mispredict, (_GEN_16 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[16], io_remap_reqs_0_pdst, map_table_16))
    map_table_16 <= mux(reset, lit(0, width: 6), _map_table_16_17)
    _map_table_17_18 = mux(io_brupdate_b2_mispredict, (_GEN_17 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[17], io_remap_reqs_0_pdst, map_table_17))
    map_table_17 <= mux(reset, lit(0, width: 6), _map_table_17_18)
    _map_table_18_19 = mux(io_brupdate_b2_mispredict, (_GEN_18 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[18], io_remap_reqs_0_pdst, map_table_18))
    map_table_18 <= mux(reset, lit(0, width: 6), _map_table_18_19)
    _map_table_19_20 = mux(io_brupdate_b2_mispredict, (_GEN_19 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[19], io_remap_reqs_0_pdst, map_table_19))
    map_table_19 <= mux(reset, lit(0, width: 6), _map_table_19_20)
    _map_table_20_21 = mux(io_brupdate_b2_mispredict, (_GEN_20 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[20], io_remap_reqs_0_pdst, map_table_20))
    map_table_20 <= mux(reset, lit(0, width: 6), _map_table_20_21)
    _map_table_21_22 = mux(io_brupdate_b2_mispredict, (_GEN_21 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[21], io_remap_reqs_0_pdst, map_table_21))
    map_table_21 <= mux(reset, lit(0, width: 6), _map_table_21_22)
    _map_table_22_23 = mux(io_brupdate_b2_mispredict, (_GEN_22 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[22], io_remap_reqs_0_pdst, map_table_22))
    map_table_22 <= mux(reset, lit(0, width: 6), _map_table_22_23)
    _map_table_23_24 = mux(io_brupdate_b2_mispredict, (_GEN_23 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[23], io_remap_reqs_0_pdst, map_table_23))
    map_table_23 <= mux(reset, lit(0, width: 6), _map_table_23_24)
    _map_table_24_25 = mux(io_brupdate_b2_mispredict, (_GEN_24 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[24], io_remap_reqs_0_pdst, map_table_24))
    map_table_24 <= mux(reset, lit(0, width: 6), _map_table_24_25)
    _map_table_25_26 = mux(io_brupdate_b2_mispredict, (_GEN_25 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[25], io_remap_reqs_0_pdst, map_table_25))
    map_table_25 <= mux(reset, lit(0, width: 6), _map_table_25_26)
    _map_table_26_27 = mux(io_brupdate_b2_mispredict, (_GEN_26 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[26], io_remap_reqs_0_pdst, map_table_26))
    map_table_26 <= mux(reset, lit(0, width: 6), _map_table_26_27)
    _map_table_27_28 = mux(io_brupdate_b2_mispredict, (_GEN_27 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[27], io_remap_reqs_0_pdst, map_table_27))
    map_table_27 <= mux(reset, lit(0, width: 6), _map_table_27_28)
    _map_table_28_29 = mux(io_brupdate_b2_mispredict, (_GEN_28 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[28], io_remap_reqs_0_pdst, map_table_28))
    map_table_28 <= mux(reset, lit(0, width: 6), _map_table_28_29)
    _map_table_29_30 = mux(io_brupdate_b2_mispredict, (_GEN_29 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[29], io_remap_reqs_0_pdst, map_table_29))
    map_table_29 <= mux(reset, lit(0, width: 6), _map_table_29_30)
    _map_table_30_31 = mux(io_brupdate_b2_mispredict, (_GEN_30 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[30], io_remap_reqs_0_pdst, map_table_30))
    map_table_30 <= mux(reset, lit(0, width: 6), _map_table_30_31)
    _map_table_31_32 = mux(io_brupdate_b2_mispredict, (_GEN_31 >> (io_brupdate_b2_uop_br_tag.resize(7) * lit(6, width: 7)).resize(7))[5..0], mux(_GEN_32[31], io_remap_reqs_0_pdst, map_table_31))
    map_table_31 <= mux(reset, lit(0, width: 6), _map_table_31_32)
    br_snapshots_0_0 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remapped_row_1, br_snapshots_0_0)
    br_snapshots_0_1 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_1, br_snapshots_0_1)
    br_snapshots_0_2 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_2, br_snapshots_0_2)
    br_snapshots_0_3 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_3, br_snapshots_0_3)
    br_snapshots_0_4 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_4, br_snapshots_0_4)
    br_snapshots_0_5 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_5, br_snapshots_0_5)
    br_snapshots_0_6 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_6, br_snapshots_0_6)
    br_snapshots_0_7 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_7, br_snapshots_0_7)
    br_snapshots_0_8 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_8, br_snapshots_0_8)
    br_snapshots_0_9 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_9, br_snapshots_0_9)
    br_snapshots_0_10 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_10, br_snapshots_0_10)
    br_snapshots_0_11 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_11, br_snapshots_0_11)
    br_snapshots_0_12 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_12, br_snapshots_0_12)
    br_snapshots_0_13 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_13, br_snapshots_0_13)
    br_snapshots_0_14 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_14, br_snapshots_0_14)
    br_snapshots_0_15 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_15, br_snapshots_0_15)
    br_snapshots_0_16 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_16, br_snapshots_0_16)
    br_snapshots_0_17 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_17, br_snapshots_0_17)
    br_snapshots_0_18 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_18, br_snapshots_0_18)
    br_snapshots_0_19 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_19, br_snapshots_0_19)
    br_snapshots_0_20 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_20, br_snapshots_0_20)
    br_snapshots_0_21 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_21, br_snapshots_0_21)
    br_snapshots_0_22 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_22, br_snapshots_0_22)
    br_snapshots_0_23 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_23, br_snapshots_0_23)
    br_snapshots_0_24 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_24, br_snapshots_0_24)
    br_snapshots_0_25 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_25, br_snapshots_0_25)
    br_snapshots_0_26 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_26, br_snapshots_0_26)
    br_snapshots_0_27 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_27, br_snapshots_0_27)
    br_snapshots_0_28 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_28, br_snapshots_0_28)
    br_snapshots_0_29 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_29, br_snapshots_0_29)
    br_snapshots_0_30 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_30, br_snapshots_0_30)
    br_snapshots_0_31 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(0, width: 3))), remap_table_1_31, br_snapshots_0_31)
    br_snapshots_1_0 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remapped_row_1, br_snapshots_1_0)
    br_snapshots_1_1 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_1, br_snapshots_1_1)
    br_snapshots_1_2 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_2, br_snapshots_1_2)
    br_snapshots_1_3 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_3, br_snapshots_1_3)
    br_snapshots_1_4 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_4, br_snapshots_1_4)
    br_snapshots_1_5 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_5, br_snapshots_1_5)
    br_snapshots_1_6 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_6, br_snapshots_1_6)
    br_snapshots_1_7 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_7, br_snapshots_1_7)
    br_snapshots_1_8 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_8, br_snapshots_1_8)
    br_snapshots_1_9 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_9, br_snapshots_1_9)
    br_snapshots_1_10 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_10, br_snapshots_1_10)
    br_snapshots_1_11 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_11, br_snapshots_1_11)
    br_snapshots_1_12 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_12, br_snapshots_1_12)
    br_snapshots_1_13 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_13, br_snapshots_1_13)
    br_snapshots_1_14 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_14, br_snapshots_1_14)
    br_snapshots_1_15 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_15, br_snapshots_1_15)
    br_snapshots_1_16 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_16, br_snapshots_1_16)
    br_snapshots_1_17 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_17, br_snapshots_1_17)
    br_snapshots_1_18 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_18, br_snapshots_1_18)
    br_snapshots_1_19 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_19, br_snapshots_1_19)
    br_snapshots_1_20 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_20, br_snapshots_1_20)
    br_snapshots_1_21 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_21, br_snapshots_1_21)
    br_snapshots_1_22 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_22, br_snapshots_1_22)
    br_snapshots_1_23 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_23, br_snapshots_1_23)
    br_snapshots_1_24 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_24, br_snapshots_1_24)
    br_snapshots_1_25 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_25, br_snapshots_1_25)
    br_snapshots_1_26 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_26, br_snapshots_1_26)
    br_snapshots_1_27 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_27, br_snapshots_1_27)
    br_snapshots_1_28 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_28, br_snapshots_1_28)
    br_snapshots_1_29 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_29, br_snapshots_1_29)
    br_snapshots_1_30 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_30, br_snapshots_1_30)
    br_snapshots_1_31 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(1, width: 3))), remap_table_1_31, br_snapshots_1_31)
    br_snapshots_2_0 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remapped_row_1, br_snapshots_2_0)
    br_snapshots_2_1 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_1, br_snapshots_2_1)
    br_snapshots_2_2 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_2, br_snapshots_2_2)
    br_snapshots_2_3 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_3, br_snapshots_2_3)
    br_snapshots_2_4 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_4, br_snapshots_2_4)
    br_snapshots_2_5 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_5, br_snapshots_2_5)
    br_snapshots_2_6 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_6, br_snapshots_2_6)
    br_snapshots_2_7 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_7, br_snapshots_2_7)
    br_snapshots_2_8 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_8, br_snapshots_2_8)
    br_snapshots_2_9 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_9, br_snapshots_2_9)
    br_snapshots_2_10 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_10, br_snapshots_2_10)
    br_snapshots_2_11 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_11, br_snapshots_2_11)
    br_snapshots_2_12 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_12, br_snapshots_2_12)
    br_snapshots_2_13 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_13, br_snapshots_2_13)
    br_snapshots_2_14 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_14, br_snapshots_2_14)
    br_snapshots_2_15 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_15, br_snapshots_2_15)
    br_snapshots_2_16 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_16, br_snapshots_2_16)
    br_snapshots_2_17 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_17, br_snapshots_2_17)
    br_snapshots_2_18 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_18, br_snapshots_2_18)
    br_snapshots_2_19 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_19, br_snapshots_2_19)
    br_snapshots_2_20 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_20, br_snapshots_2_20)
    br_snapshots_2_21 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_21, br_snapshots_2_21)
    br_snapshots_2_22 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_22, br_snapshots_2_22)
    br_snapshots_2_23 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_23, br_snapshots_2_23)
    br_snapshots_2_24 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_24, br_snapshots_2_24)
    br_snapshots_2_25 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_25, br_snapshots_2_25)
    br_snapshots_2_26 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_26, br_snapshots_2_26)
    br_snapshots_2_27 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_27, br_snapshots_2_27)
    br_snapshots_2_28 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_28, br_snapshots_2_28)
    br_snapshots_2_29 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_29, br_snapshots_2_29)
    br_snapshots_2_30 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_30, br_snapshots_2_30)
    br_snapshots_2_31 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(2, width: 3))), remap_table_1_31, br_snapshots_2_31)
    br_snapshots_3_0 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remapped_row_1, br_snapshots_3_0)
    br_snapshots_3_1 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_1, br_snapshots_3_1)
    br_snapshots_3_2 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_2, br_snapshots_3_2)
    br_snapshots_3_3 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_3, br_snapshots_3_3)
    br_snapshots_3_4 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_4, br_snapshots_3_4)
    br_snapshots_3_5 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_5, br_snapshots_3_5)
    br_snapshots_3_6 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_6, br_snapshots_3_6)
    br_snapshots_3_7 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_7, br_snapshots_3_7)
    br_snapshots_3_8 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_8, br_snapshots_3_8)
    br_snapshots_3_9 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_9, br_snapshots_3_9)
    br_snapshots_3_10 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_10, br_snapshots_3_10)
    br_snapshots_3_11 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_11, br_snapshots_3_11)
    br_snapshots_3_12 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_12, br_snapshots_3_12)
    br_snapshots_3_13 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_13, br_snapshots_3_13)
    br_snapshots_3_14 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_14, br_snapshots_3_14)
    br_snapshots_3_15 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_15, br_snapshots_3_15)
    br_snapshots_3_16 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_16, br_snapshots_3_16)
    br_snapshots_3_17 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_17, br_snapshots_3_17)
    br_snapshots_3_18 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_18, br_snapshots_3_18)
    br_snapshots_3_19 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_19, br_snapshots_3_19)
    br_snapshots_3_20 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_20, br_snapshots_3_20)
    br_snapshots_3_21 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_21, br_snapshots_3_21)
    br_snapshots_3_22 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_22, br_snapshots_3_22)
    br_snapshots_3_23 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_23, br_snapshots_3_23)
    br_snapshots_3_24 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_24, br_snapshots_3_24)
    br_snapshots_3_25 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_25, br_snapshots_3_25)
    br_snapshots_3_26 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_26, br_snapshots_3_26)
    br_snapshots_3_27 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_27, br_snapshots_3_27)
    br_snapshots_3_28 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_28, br_snapshots_3_28)
    br_snapshots_3_29 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_29, br_snapshots_3_29)
    br_snapshots_3_30 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_30, br_snapshots_3_30)
    br_snapshots_3_31 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(3, width: 3))), remap_table_1_31, br_snapshots_3_31)
    br_snapshots_4_0 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remapped_row_1, br_snapshots_4_0)
    br_snapshots_4_1 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_1, br_snapshots_4_1)
    br_snapshots_4_2 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_2, br_snapshots_4_2)
    br_snapshots_4_3 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_3, br_snapshots_4_3)
    br_snapshots_4_4 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_4, br_snapshots_4_4)
    br_snapshots_4_5 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_5, br_snapshots_4_5)
    br_snapshots_4_6 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_6, br_snapshots_4_6)
    br_snapshots_4_7 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_7, br_snapshots_4_7)
    br_snapshots_4_8 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_8, br_snapshots_4_8)
    br_snapshots_4_9 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_9, br_snapshots_4_9)
    br_snapshots_4_10 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_10, br_snapshots_4_10)
    br_snapshots_4_11 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_11, br_snapshots_4_11)
    br_snapshots_4_12 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_12, br_snapshots_4_12)
    br_snapshots_4_13 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_13, br_snapshots_4_13)
    br_snapshots_4_14 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_14, br_snapshots_4_14)
    br_snapshots_4_15 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_15, br_snapshots_4_15)
    br_snapshots_4_16 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_16, br_snapshots_4_16)
    br_snapshots_4_17 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_17, br_snapshots_4_17)
    br_snapshots_4_18 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_18, br_snapshots_4_18)
    br_snapshots_4_19 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_19, br_snapshots_4_19)
    br_snapshots_4_20 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_20, br_snapshots_4_20)
    br_snapshots_4_21 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_21, br_snapshots_4_21)
    br_snapshots_4_22 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_22, br_snapshots_4_22)
    br_snapshots_4_23 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_23, br_snapshots_4_23)
    br_snapshots_4_24 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_24, br_snapshots_4_24)
    br_snapshots_4_25 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_25, br_snapshots_4_25)
    br_snapshots_4_26 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_26, br_snapshots_4_26)
    br_snapshots_4_27 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_27, br_snapshots_4_27)
    br_snapshots_4_28 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_28, br_snapshots_4_28)
    br_snapshots_4_29 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_29, br_snapshots_4_29)
    br_snapshots_4_30 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_30, br_snapshots_4_30)
    br_snapshots_4_31 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(4, width: 3))), remap_table_1_31, br_snapshots_4_31)
    br_snapshots_5_0 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remapped_row_1, br_snapshots_5_0)
    br_snapshots_5_1 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_1, br_snapshots_5_1)
    br_snapshots_5_2 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_2, br_snapshots_5_2)
    br_snapshots_5_3 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_3, br_snapshots_5_3)
    br_snapshots_5_4 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_4, br_snapshots_5_4)
    br_snapshots_5_5 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_5, br_snapshots_5_5)
    br_snapshots_5_6 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_6, br_snapshots_5_6)
    br_snapshots_5_7 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_7, br_snapshots_5_7)
    br_snapshots_5_8 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_8, br_snapshots_5_8)
    br_snapshots_5_9 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_9, br_snapshots_5_9)
    br_snapshots_5_10 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_10, br_snapshots_5_10)
    br_snapshots_5_11 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_11, br_snapshots_5_11)
    br_snapshots_5_12 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_12, br_snapshots_5_12)
    br_snapshots_5_13 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_13, br_snapshots_5_13)
    br_snapshots_5_14 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_14, br_snapshots_5_14)
    br_snapshots_5_15 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_15, br_snapshots_5_15)
    br_snapshots_5_16 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_16, br_snapshots_5_16)
    br_snapshots_5_17 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_17, br_snapshots_5_17)
    br_snapshots_5_18 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_18, br_snapshots_5_18)
    br_snapshots_5_19 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_19, br_snapshots_5_19)
    br_snapshots_5_20 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_20, br_snapshots_5_20)
    br_snapshots_5_21 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_21, br_snapshots_5_21)
    br_snapshots_5_22 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_22, br_snapshots_5_22)
    br_snapshots_5_23 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_23, br_snapshots_5_23)
    br_snapshots_5_24 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_24, br_snapshots_5_24)
    br_snapshots_5_25 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_25, br_snapshots_5_25)
    br_snapshots_5_26 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_26, br_snapshots_5_26)
    br_snapshots_5_27 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_27, br_snapshots_5_27)
    br_snapshots_5_28 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_28, br_snapshots_5_28)
    br_snapshots_5_29 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_29, br_snapshots_5_29)
    br_snapshots_5_30 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_30, br_snapshots_5_30)
    br_snapshots_5_31 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(5, width: 3))), remap_table_1_31, br_snapshots_5_31)
    br_snapshots_6_0 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remapped_row_1, br_snapshots_6_0)
    br_snapshots_6_1 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_1, br_snapshots_6_1)
    br_snapshots_6_2 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_2, br_snapshots_6_2)
    br_snapshots_6_3 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_3, br_snapshots_6_3)
    br_snapshots_6_4 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_4, br_snapshots_6_4)
    br_snapshots_6_5 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_5, br_snapshots_6_5)
    br_snapshots_6_6 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_6, br_snapshots_6_6)
    br_snapshots_6_7 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_7, br_snapshots_6_7)
    br_snapshots_6_8 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_8, br_snapshots_6_8)
    br_snapshots_6_9 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_9, br_snapshots_6_9)
    br_snapshots_6_10 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_10, br_snapshots_6_10)
    br_snapshots_6_11 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_11, br_snapshots_6_11)
    br_snapshots_6_12 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_12, br_snapshots_6_12)
    br_snapshots_6_13 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_13, br_snapshots_6_13)
    br_snapshots_6_14 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_14, br_snapshots_6_14)
    br_snapshots_6_15 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_15, br_snapshots_6_15)
    br_snapshots_6_16 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_16, br_snapshots_6_16)
    br_snapshots_6_17 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_17, br_snapshots_6_17)
    br_snapshots_6_18 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_18, br_snapshots_6_18)
    br_snapshots_6_19 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_19, br_snapshots_6_19)
    br_snapshots_6_20 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_20, br_snapshots_6_20)
    br_snapshots_6_21 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_21, br_snapshots_6_21)
    br_snapshots_6_22 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_22, br_snapshots_6_22)
    br_snapshots_6_23 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_23, br_snapshots_6_23)
    br_snapshots_6_24 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_24, br_snapshots_6_24)
    br_snapshots_6_25 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_25, br_snapshots_6_25)
    br_snapshots_6_26 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_26, br_snapshots_6_26)
    br_snapshots_6_27 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_27, br_snapshots_6_27)
    br_snapshots_6_28 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_28, br_snapshots_6_28)
    br_snapshots_6_29 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_29, br_snapshots_6_29)
    br_snapshots_6_30 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_30, br_snapshots_6_30)
    br_snapshots_6_31 <= mux((io_ren_br_tags_0_valid & (io_ren_br_tags_0_bits == lit(6, width: 3))), remap_table_1_31, br_snapshots_6_31)
    br_snapshots_7_0 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remapped_row_1, br_snapshots_7_0)
    br_snapshots_7_1 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_1, br_snapshots_7_1)
    br_snapshots_7_2 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_2, br_snapshots_7_2)
    br_snapshots_7_3 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_3, br_snapshots_7_3)
    br_snapshots_7_4 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_4, br_snapshots_7_4)
    br_snapshots_7_5 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_5, br_snapshots_7_5)
    br_snapshots_7_6 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_6, br_snapshots_7_6)
    br_snapshots_7_7 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_7, br_snapshots_7_7)
    br_snapshots_7_8 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_8, br_snapshots_7_8)
    br_snapshots_7_9 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_9, br_snapshots_7_9)
    br_snapshots_7_10 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_10, br_snapshots_7_10)
    br_snapshots_7_11 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_11, br_snapshots_7_11)
    br_snapshots_7_12 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_12, br_snapshots_7_12)
    br_snapshots_7_13 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_13, br_snapshots_7_13)
    br_snapshots_7_14 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_14, br_snapshots_7_14)
    br_snapshots_7_15 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_15, br_snapshots_7_15)
    br_snapshots_7_16 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_16, br_snapshots_7_16)
    br_snapshots_7_17 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_17, br_snapshots_7_17)
    br_snapshots_7_18 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_18, br_snapshots_7_18)
    br_snapshots_7_19 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_19, br_snapshots_7_19)
    br_snapshots_7_20 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_20, br_snapshots_7_20)
    br_snapshots_7_21 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_21, br_snapshots_7_21)
    br_snapshots_7_22 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_22, br_snapshots_7_22)
    br_snapshots_7_23 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_23, br_snapshots_7_23)
    br_snapshots_7_24 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_24, br_snapshots_7_24)
    br_snapshots_7_25 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_25, br_snapshots_7_25)
    br_snapshots_7_26 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_26, br_snapshots_7_26)
    br_snapshots_7_27 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_27, br_snapshots_7_27)
    br_snapshots_7_28 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_28, br_snapshots_7_28)
    br_snapshots_7_29 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_29, br_snapshots_7_29)
    br_snapshots_7_30 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_30, br_snapshots_7_30)
    br_snapshots_7_31 <= mux((io_ren_br_tags_0_valid & reduce_and(io_ren_br_tags_0_bits)), remap_table_1_31, br_snapshots_7_31)
  end

  behavior do
    _GEN <= cat(
      map_table_31, map_table_30, map_table_29, map_table_28, map_table_27, map_table_26,
      map_table_25, map_table_24, map_table_23, map_table_22, map_table_21, map_table_20,
      map_table_19, map_table_18, map_table_17, map_table_16, map_table_15, map_table_14,
      map_table_13, map_table_12, map_table_11, map_table_10, map_table_9, map_table_8, map_table_7,
      map_table_6, map_table_5, map_table_4, map_table_3, map_table_2, map_table_1, map_table_0
    )
    _GEN_0 <= cat(
      br_snapshots_7_0, br_snapshots_6_0, br_snapshots_5_0, br_snapshots_4_0, br_snapshots_3_0,
      br_snapshots_2_0, br_snapshots_1_0, br_snapshots_0_0
    )
    _GEN_1 <= cat(
      br_snapshots_7_1, br_snapshots_6_1, br_snapshots_5_1, br_snapshots_4_1, br_snapshots_3_1,
      br_snapshots_2_1, br_snapshots_1_1, br_snapshots_0_1
    )
    _GEN_2 <= cat(
      br_snapshots_7_2, br_snapshots_6_2, br_snapshots_5_2, br_snapshots_4_2, br_snapshots_3_2,
      br_snapshots_2_2, br_snapshots_1_2, br_snapshots_0_2
    )
    _GEN_3 <= cat(
      br_snapshots_7_3, br_snapshots_6_3, br_snapshots_5_3, br_snapshots_4_3, br_snapshots_3_3,
      br_snapshots_2_3, br_snapshots_1_3, br_snapshots_0_3
    )
    _GEN_4 <= cat(
      br_snapshots_7_4, br_snapshots_6_4, br_snapshots_5_4, br_snapshots_4_4, br_snapshots_3_4,
      br_snapshots_2_4, br_snapshots_1_4, br_snapshots_0_4
    )
    _GEN_5 <= cat(
      br_snapshots_7_5, br_snapshots_6_5, br_snapshots_5_5, br_snapshots_4_5, br_snapshots_3_5,
      br_snapshots_2_5, br_snapshots_1_5, br_snapshots_0_5
    )
    _GEN_6 <= cat(
      br_snapshots_7_6, br_snapshots_6_6, br_snapshots_5_6, br_snapshots_4_6, br_snapshots_3_6,
      br_snapshots_2_6, br_snapshots_1_6, br_snapshots_0_6
    )
    _GEN_7 <= cat(
      br_snapshots_7_7, br_snapshots_6_7, br_snapshots_5_7, br_snapshots_4_7, br_snapshots_3_7,
      br_snapshots_2_7, br_snapshots_1_7, br_snapshots_0_7
    )
    _GEN_8 <= cat(
      br_snapshots_7_8, br_snapshots_6_8, br_snapshots_5_8, br_snapshots_4_8, br_snapshots_3_8,
      br_snapshots_2_8, br_snapshots_1_8, br_snapshots_0_8
    )
    _GEN_9 <= cat(
      br_snapshots_7_9, br_snapshots_6_9, br_snapshots_5_9, br_snapshots_4_9, br_snapshots_3_9,
      br_snapshots_2_9, br_snapshots_1_9, br_snapshots_0_9
    )
    _GEN_10 <= cat(
      br_snapshots_7_10, br_snapshots_6_10, br_snapshots_5_10, br_snapshots_4_10, br_snapshots_3_10,
      br_snapshots_2_10, br_snapshots_1_10, br_snapshots_0_10
    )
    _GEN_11 <= cat(
      br_snapshots_7_11, br_snapshots_6_11, br_snapshots_5_11, br_snapshots_4_11, br_snapshots_3_11,
      br_snapshots_2_11, br_snapshots_1_11, br_snapshots_0_11
    )
    _GEN_12 <= cat(
      br_snapshots_7_12, br_snapshots_6_12, br_snapshots_5_12, br_snapshots_4_12, br_snapshots_3_12,
      br_snapshots_2_12, br_snapshots_1_12, br_snapshots_0_12
    )
    _GEN_13 <= cat(
      br_snapshots_7_13, br_snapshots_6_13, br_snapshots_5_13, br_snapshots_4_13, br_snapshots_3_13,
      br_snapshots_2_13, br_snapshots_1_13, br_snapshots_0_13
    )
    _GEN_14 <= cat(
      br_snapshots_7_14, br_snapshots_6_14, br_snapshots_5_14, br_snapshots_4_14, br_snapshots_3_14,
      br_snapshots_2_14, br_snapshots_1_14, br_snapshots_0_14
    )
    _GEN_15 <= cat(
      br_snapshots_7_15, br_snapshots_6_15, br_snapshots_5_15, br_snapshots_4_15, br_snapshots_3_15,
      br_snapshots_2_15, br_snapshots_1_15, br_snapshots_0_15
    )
    _GEN_16 <= cat(
      br_snapshots_7_16, br_snapshots_6_16, br_snapshots_5_16, br_snapshots_4_16, br_snapshots_3_16,
      br_snapshots_2_16, br_snapshots_1_16, br_snapshots_0_16
    )
    _GEN_17 <= cat(
      br_snapshots_7_17, br_snapshots_6_17, br_snapshots_5_17, br_snapshots_4_17, br_snapshots_3_17,
      br_snapshots_2_17, br_snapshots_1_17, br_snapshots_0_17
    )
    _GEN_18 <= cat(
      br_snapshots_7_18, br_snapshots_6_18, br_snapshots_5_18, br_snapshots_4_18, br_snapshots_3_18,
      br_snapshots_2_18, br_snapshots_1_18, br_snapshots_0_18
    )
    _GEN_19 <= cat(
      br_snapshots_7_19, br_snapshots_6_19, br_snapshots_5_19, br_snapshots_4_19, br_snapshots_3_19,
      br_snapshots_2_19, br_snapshots_1_19, br_snapshots_0_19
    )
    _GEN_20 <= cat(
      br_snapshots_7_20, br_snapshots_6_20, br_snapshots_5_20, br_snapshots_4_20, br_snapshots_3_20,
      br_snapshots_2_20, br_snapshots_1_20, br_snapshots_0_20
    )
    _GEN_21 <= cat(
      br_snapshots_7_21, br_snapshots_6_21, br_snapshots_5_21, br_snapshots_4_21, br_snapshots_3_21,
      br_snapshots_2_21, br_snapshots_1_21, br_snapshots_0_21
    )
    _GEN_22 <= cat(
      br_snapshots_7_22, br_snapshots_6_22, br_snapshots_5_22, br_snapshots_4_22, br_snapshots_3_22,
      br_snapshots_2_22, br_snapshots_1_22, br_snapshots_0_22
    )
    _GEN_23 <= cat(
      br_snapshots_7_23, br_snapshots_6_23, br_snapshots_5_23, br_snapshots_4_23, br_snapshots_3_23,
      br_snapshots_2_23, br_snapshots_1_23, br_snapshots_0_23
    )
    _GEN_24 <= cat(
      br_snapshots_7_24, br_snapshots_6_24, br_snapshots_5_24, br_snapshots_4_24, br_snapshots_3_24,
      br_snapshots_2_24, br_snapshots_1_24, br_snapshots_0_24
    )
    _GEN_25 <= cat(
      br_snapshots_7_25, br_snapshots_6_25, br_snapshots_5_25, br_snapshots_4_25, br_snapshots_3_25,
      br_snapshots_2_25, br_snapshots_1_25, br_snapshots_0_25
    )
    _GEN_26 <= cat(
      br_snapshots_7_26, br_snapshots_6_26, br_snapshots_5_26, br_snapshots_4_26, br_snapshots_3_26,
      br_snapshots_2_26, br_snapshots_1_26, br_snapshots_0_26
    )
    _GEN_27 <= cat(
      br_snapshots_7_27, br_snapshots_6_27, br_snapshots_5_27, br_snapshots_4_27, br_snapshots_3_27,
      br_snapshots_2_27, br_snapshots_1_27, br_snapshots_0_27
    )
    _GEN_28 <= cat(
      br_snapshots_7_28, br_snapshots_6_28, br_snapshots_5_28, br_snapshots_4_28, br_snapshots_3_28,
      br_snapshots_2_28, br_snapshots_1_28, br_snapshots_0_28
    )
    _GEN_29 <= cat(
      br_snapshots_7_29, br_snapshots_6_29, br_snapshots_5_29, br_snapshots_4_29, br_snapshots_3_29,
      br_snapshots_2_29, br_snapshots_1_29, br_snapshots_0_29
    )
    _GEN_30 <= cat(
      br_snapshots_7_30, br_snapshots_6_30, br_snapshots_5_30, br_snapshots_4_30, br_snapshots_3_30,
      br_snapshots_2_30, br_snapshots_1_30, br_snapshots_0_30
    )
    _GEN_31 <= cat(
      br_snapshots_7_31, br_snapshots_6_31, br_snapshots_5_31, br_snapshots_4_31, br_snapshots_3_31,
      br_snapshots_2_31, br_snapshots_1_31, br_snapshots_0_31
    )
    _remap_ldsts_oh_T <= (lit(1, width: 64) << io_remap_reqs_0_ldst)
    _GEN_32 <= (_remap_ldsts_oh_T[31..0] & io_remap_reqs_0_valid.replicate(32))
    remapped_row_1 <= mux(_GEN_32[0], io_remap_reqs_0_pdst, map_table_0)
    remap_table_1_1 <= mux(_GEN_32[1], io_remap_reqs_0_pdst, map_table_1)
    remap_table_1_2 <= mux(_GEN_32[2], io_remap_reqs_0_pdst, map_table_2)
    remap_table_1_3 <= mux(_GEN_32[3], io_remap_reqs_0_pdst, map_table_3)
    remap_table_1_4 <= mux(_GEN_32[4], io_remap_reqs_0_pdst, map_table_4)
    remap_table_1_5 <= mux(_GEN_32[5], io_remap_reqs_0_pdst, map_table_5)
    remap_table_1_6 <= mux(_GEN_32[6], io_remap_reqs_0_pdst, map_table_6)
    remap_table_1_7 <= mux(_GEN_32[7], io_remap_reqs_0_pdst, map_table_7)
    remap_table_1_8 <= mux(_GEN_32[8], io_remap_reqs_0_pdst, map_table_8)
    remap_table_1_9 <= mux(_GEN_32[9], io_remap_reqs_0_pdst, map_table_9)
    remap_table_1_10 <= mux(_GEN_32[10], io_remap_reqs_0_pdst, map_table_10)
    remap_table_1_11 <= mux(_GEN_32[11], io_remap_reqs_0_pdst, map_table_11)
    remap_table_1_12 <= mux(_GEN_32[12], io_remap_reqs_0_pdst, map_table_12)
    remap_table_1_13 <= mux(_GEN_32[13], io_remap_reqs_0_pdst, map_table_13)
    remap_table_1_14 <= mux(_GEN_32[14], io_remap_reqs_0_pdst, map_table_14)
    remap_table_1_15 <= mux(_GEN_32[15], io_remap_reqs_0_pdst, map_table_15)
    remap_table_1_16 <= mux(_GEN_32[16], io_remap_reqs_0_pdst, map_table_16)
    remap_table_1_17 <= mux(_GEN_32[17], io_remap_reqs_0_pdst, map_table_17)
    remap_table_1_18 <= mux(_GEN_32[18], io_remap_reqs_0_pdst, map_table_18)
    remap_table_1_19 <= mux(_GEN_32[19], io_remap_reqs_0_pdst, map_table_19)
    remap_table_1_20 <= mux(_GEN_32[20], io_remap_reqs_0_pdst, map_table_20)
    remap_table_1_21 <= mux(_GEN_32[21], io_remap_reqs_0_pdst, map_table_21)
    remap_table_1_22 <= mux(_GEN_32[22], io_remap_reqs_0_pdst, map_table_22)
    remap_table_1_23 <= mux(_GEN_32[23], io_remap_reqs_0_pdst, map_table_23)
    remap_table_1_24 <= mux(_GEN_32[24], io_remap_reqs_0_pdst, map_table_24)
    remap_table_1_25 <= mux(_GEN_32[25], io_remap_reqs_0_pdst, map_table_25)
    remap_table_1_26 <= mux(_GEN_32[26], io_remap_reqs_0_pdst, map_table_26)
    remap_table_1_27 <= mux(_GEN_32[27], io_remap_reqs_0_pdst, map_table_27)
    remap_table_1_28 <= mux(_GEN_32[28], io_remap_reqs_0_pdst, map_table_28)
    remap_table_1_29 <= mux(_GEN_32[29], io_remap_reqs_0_pdst, map_table_29)
    remap_table_1_30 <= mux(_GEN_32[30], io_remap_reqs_0_pdst, map_table_30)
    remap_table_1_31 <= mux(_GEN_32[31], io_remap_reqs_0_pdst, map_table_31)
    io_map_resps_0_prs1 <= (_GEN >> (io_map_reqs_0_lrs1[4..0].resize(9) * lit(6, width: 9)).resize(9))[5..0]
    io_map_resps_0_prs2 <= (_GEN >> (io_map_reqs_0_lrs2[4..0].resize(9) * lit(6, width: 9)).resize(9))[5..0]
    io_map_resps_0_prs3 <= (_GEN >> (io_map_reqs_0_lrs3[4..0].resize(9) * lit(6, width: 9)).resize(9))[5..0]
    io_map_resps_0_stale_pdst <= (_GEN >> (io_map_reqs_0_ldst[4..0].resize(9) * lit(6, width: 9)).resize(9))[5..0]
  end
end

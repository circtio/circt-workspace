# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/TageTable_4.sv:46 (fixed configuration)
class TageTable4 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "TageTable_4"
  end

  input :clock
  input :reset
  input :io_f1_req_valid
  input :io_f1_req_pc, width: 40
  input :io_f1_req_ghist, width: 64
  output :io_f3_resp_0_valid
  output :io_f3_resp_0_bits_ctr, width: 3
  output :io_f3_resp_0_bits_u, width: 2
  output :io_f3_resp_1_valid
  output :io_f3_resp_1_bits_ctr, width: 3
  output :io_f3_resp_1_bits_u, width: 2
  output :io_f3_resp_2_valid
  output :io_f3_resp_2_bits_ctr, width: 3
  output :io_f3_resp_2_bits_u, width: 2
  output :io_f3_resp_3_valid
  output :io_f3_resp_3_bits_ctr, width: 3
  output :io_f3_resp_3_bits_u, width: 2
  input :io_update_mask_0
  input :io_update_mask_1
  input :io_update_mask_2
  input :io_update_mask_3
  input :io_update_taken_0
  input :io_update_taken_1
  input :io_update_taken_2
  input :io_update_taken_3
  input :io_update_alloc_0
  input :io_update_alloc_1
  input :io_update_alloc_2
  input :io_update_alloc_3
  input :io_update_old_ctr_0, width: 3
  input :io_update_old_ctr_1, width: 3
  input :io_update_old_ctr_2, width: 3
  input :io_update_old_ctr_3, width: 3
  input :io_update_pc, width: 40
  input :io_update_hist, width: 64
  input :io_update_u_mask_0
  input :io_update_u_mask_1
  input :io_update_u_mask_2
  input :io_update_u_mask_3
  input :io_update_u_0, width: 2
  input :io_update_u_1, width: 2
  input :io_update_u_2, width: 2
  input :io_update_u_3, width: 2

  wire :update_lo_wdata_3
  wire :update_hi_wdata_3
  wire :update_wdata_3_ctr, width: 3
  wire :update_lo_wdata_2
  wire :update_hi_wdata_2
  wire :update_wdata_2_ctr, width: 3
  wire :update_lo_wdata_1
  wire :update_hi_wdata_1
  wire :update_wdata_1_ctr, width: 3
  wire :update_lo_wdata_0
  wire :update_hi_wdata_0
  wire :update_wdata_0_ctr, width: 3
  wire :lo_us_MPORT_2_data_3
  wire :lo_us_MPORT_2_data_2
  wire :lo_us_MPORT_2_data_1
  wire :lo_us_MPORT_2_data_0
  wire :hi_us_MPORT_1_data_3
  wire :hi_us_MPORT_1_data_2
  wire :hi_us_MPORT_1_data_1
  wire :hi_us_MPORT_1_data_0
  wire :table_MPORT_data_3, width: 13
  wire :table_MPORT_data_2, width: 13
  wire :table_MPORT_data_1, width: 13
  wire :table_MPORT_data_0, width: 13
  wire :_table_R0_data, width: 52
  wire :_lo_us_R0_data, width: 4
  wire :_hi_us_R0_data, width: 4
  wire :doing_reset
  wire :reset_idx, width: 7
  wire :_idx_history_T_2, width: 7
  wire :s1_hashed_idx, width: 7
  wire :s2_tag, width: 9
  wire :io_f3_resp_0_valid_REG
  wire :io_f3_resp_0_bits_u_REG, width: 2
  wire :io_f3_resp_0_bits_ctr_REG, width: 3
  wire :io_f3_resp_1_valid_REG
  wire :io_f3_resp_1_bits_u_REG, width: 2
  wire :io_f3_resp_1_bits_ctr_REG, width: 3
  wire :io_f3_resp_2_valid_REG
  wire :io_f3_resp_2_bits_u_REG, width: 2
  wire :io_f3_resp_2_bits_ctr_REG, width: 3
  wire :io_f3_resp_3_valid_REG
  wire :io_f3_resp_3_bits_u_REG, width: 2
  wire :io_f3_resp_3_bits_ctr_REG, width: 3
  wire :clear_u_ctr, width: 19
  wire :doing_clear_u
  wire :doing_clear_u_hi
  wire :doing_clear_u_lo
  wire :_idx_history_T_5, width: 7
  wire :update_idx, width: 7
  wire :_tag_history_T_3, width: 9
  wire :update_tag, width: 9
  wire :_GEN
  wire :_GEN_0, width: 4
  wire :_GEN_1
  wire :wrbypass_tags_0, width: 9
  wire :wrbypass_tags_1, width: 9
  wire :wrbypass_idxs_0, width: 7
  wire :wrbypass_idxs_1, width: 7
  wire :wrbypass_0_0, width: 3
  wire :wrbypass_0_1, width: 3
  wire :wrbypass_0_2, width: 3
  wire :wrbypass_0_3, width: 3
  wire :wrbypass_1_0, width: 3
  wire :wrbypass_1_1, width: 3
  wire :wrbypass_1_2, width: 3
  wire :wrbypass_1_3, width: 3
  wire :wrbypass_enq_idx
  wire :wrbypass_hits_0
  wire :wrbypass_hit
  wire :_GEN_2, width: 3
  wire :_GEN_3, width: 3
  wire :_GEN_4, width: 3
  wire :_GEN_5, width: 3
  wire :_tag_history_T_1, width: 9
  wire :_GEN_6
  wire :_GEN_7
  wire :_GEN_8
  wire :hi_us_W0_addr, width: 7
  wire :hi_us_W0_data, width: 4
  wire :hi_us_W0_mask, width: 4
  wire :lo_us_W0_addr, width: 7
  wire :lo_us_W0_data, width: 4
  wire :lo_us_W0_mask, width: 4
  wire :table_0_W0_addr, width: 7
  wire :table_0_W0_data, width: 52
  wire :table_0_W0_mask, width: 4

  instance :hi_us, HiUs3
  port :s1_hashed_idx => [:hi_us, :R0_addr]
  port :io_f1_req_valid => [:hi_us, :R0_en]
  port :clock => [:hi_us, :R0_clk]
  port [:hi_us, :R0_data] => :_hi_us_R0_data
  port :hi_us_W0_addr => [:hi_us, :W0_addr]
  port :clock => [:hi_us, :W0_clk]
  port :hi_us_W0_data => [:hi_us, :W0_data]
  port :hi_us_W0_mask => [:hi_us, :W0_mask]

  instance :lo_us, LoUs3
  port :s1_hashed_idx => [:lo_us, :R0_addr]
  port :io_f1_req_valid => [:lo_us, :R0_en]
  port :clock => [:lo_us, :R0_clk]
  port [:lo_us, :R0_data] => :_lo_us_R0_data
  port :lo_us_W0_addr => [:lo_us, :W0_addr]
  port :clock => [:lo_us, :W0_clk]
  port :lo_us_W0_data => [:lo_us, :W0_data]
  port :lo_us_W0_mask => [:lo_us, :W0_mask]

  instance :table_0, Table3
  port :s1_hashed_idx => [:table_0, :R0_addr]
  port :io_f1_req_valid => [:table_0, :R0_en]
  port :clock => [:table_0, :R0_clk]
  port [:table_0, :R0_data] => :_table_R0_data
  port :table_0_W0_addr => [:table_0, :W0_addr]
  port :clock => [:table_0, :W0_clk]
  port :table_0_W0_data => [:table_0, :W0_data]
  port :table_0_W0_mask => [:table_0, :W0_mask]

  sequential clock: :clock do
    doing_reset <= mux(reset, lit(1, width: 1), ((reset_idx != lit(127, width: 7)) & doing_reset))
    reset_idx <= mux(reset, lit(0, width: 7), (reset_idx + cat(lit(0, width: 6), doing_reset)).resize(7))
    clear_u_ctr <= mux(reset, lit(0, width: 19), mux(doing_reset, lit(1, width: 19), (clear_u_ctr + lit(1, width: 19)).resize(19)))
    wrbypass_enq_idx <= mux(reset, lit(0, width: 1), mux(((~_GEN_6) | wrbypass_hit), wrbypass_enq_idx, (wrbypass_enq_idx - lit(1, width: 1))))
    s2_tag <= (io_f1_req_pc[18..10] ^ cat(_tag_history_T_1[8..5], (_tag_history_T_1[4..0] ^ io_f1_req_ghist[31..27])))
    io_f3_resp_0_valid_REG <= ((_table_R0_data[12] & (_table_R0_data[11..3] == s2_tag)) & (~doing_reset))
    io_f3_resp_0_bits_u_REG <= cat(_hi_us_R0_data[0], _lo_us_R0_data[0])
    io_f3_resp_0_bits_ctr_REG <= _table_R0_data[2..0]
    io_f3_resp_1_valid_REG <= ((_table_R0_data[25] & (_table_R0_data[24..16] == s2_tag)) & (~doing_reset))
    io_f3_resp_1_bits_u_REG <= cat(_hi_us_R0_data[1], _lo_us_R0_data[1])
    io_f3_resp_1_bits_ctr_REG <= _table_R0_data[15..13]
    io_f3_resp_2_valid_REG <= ((_table_R0_data[38] & (_table_R0_data[37..29] == s2_tag)) & (~doing_reset))
    io_f3_resp_2_bits_u_REG <= cat(_hi_us_R0_data[2], _lo_us_R0_data[2])
    io_f3_resp_2_bits_ctr_REG <= _table_R0_data[28..26]
    io_f3_resp_3_valid_REG <= ((_table_R0_data[51] & (_table_R0_data[50..42] == s2_tag)) & (~doing_reset))
    io_f3_resp_3_bits_u_REG <= cat(_hi_us_R0_data[3], _lo_us_R0_data[3])
    io_f3_resp_3_bits_ctr_REG <= _table_R0_data[41..39]
    wrbypass_tags_0 <= mux(_GEN_7, wrbypass_tags_0, update_tag)
    wrbypass_tags_1 <= mux(_GEN_8, wrbypass_tags_1, update_tag)
    wrbypass_idxs_0 <= mux(_GEN_7, wrbypass_idxs_0, update_idx)
    wrbypass_idxs_1 <= mux(_GEN_8, wrbypass_idxs_1, update_idx)
    _wrbypass_0_0_1 = mux(wrbypass_hit, mux(wrbypass_hits_0, update_wdata_0_ctr, wrbypass_0_0), mux(wrbypass_enq_idx, wrbypass_0_0, update_wdata_0_ctr))
    wrbypass_0_0 <= mux(_GEN_6, _wrbypass_0_0_1, wrbypass_0_0)
    _wrbypass_0_1_2 = mux(wrbypass_hit, mux(wrbypass_hits_0, update_wdata_1_ctr, wrbypass_0_1), mux(wrbypass_enq_idx, wrbypass_0_1, update_wdata_1_ctr))
    wrbypass_0_1 <= mux(_GEN_6, _wrbypass_0_1_2, wrbypass_0_1)
    _wrbypass_0_2_3 = mux(wrbypass_hit, mux(wrbypass_hits_0, update_wdata_2_ctr, wrbypass_0_2), mux(wrbypass_enq_idx, wrbypass_0_2, update_wdata_2_ctr))
    wrbypass_0_2 <= mux(_GEN_6, _wrbypass_0_2_3, wrbypass_0_2)
    _wrbypass_0_3_4 = mux(wrbypass_hit, mux(wrbypass_hits_0, update_wdata_3_ctr, wrbypass_0_3), mux(wrbypass_enq_idx, wrbypass_0_3, update_wdata_3_ctr))
    wrbypass_0_3 <= mux(_GEN_6, _wrbypass_0_3_4, wrbypass_0_3)
    _wrbypass_1_0_5 = mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_1_0, update_wdata_0_ctr), mux(wrbypass_enq_idx, update_wdata_0_ctr, wrbypass_1_0))
    wrbypass_1_0 <= mux(_GEN_6, _wrbypass_1_0_5, wrbypass_1_0)
    _wrbypass_1_1_6 = mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_1_1, update_wdata_1_ctr), mux(wrbypass_enq_idx, update_wdata_1_ctr, wrbypass_1_1))
    wrbypass_1_1 <= mux(_GEN_6, _wrbypass_1_1_6, wrbypass_1_1)
    _wrbypass_1_2_7 = mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_1_2, update_wdata_2_ctr), mux(wrbypass_enq_idx, update_wdata_2_ctr, wrbypass_1_2))
    wrbypass_1_2 <= mux(_GEN_6, _wrbypass_1_2_7, wrbypass_1_2)
    _wrbypass_1_3_8 = mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_1_3, update_wdata_3_ctr), mux(wrbypass_enq_idx, update_wdata_3_ctr, wrbypass_1_3))
    wrbypass_1_3 <= mux(_GEN_6, _wrbypass_1_3_8, wrbypass_1_3)
  end

  behavior do
    _idx_history_T_2 <= (((io_f1_req_ghist[6..0] ^ io_f1_req_ghist[13..7]) ^ io_f1_req_ghist[20..14]) ^ io_f1_req_ghist[27..21])
    s1_hashed_idx <= (io_f1_req_pc[9..3] ^ cat(_idx_history_T_2[6..4], (_idx_history_T_2[3..0] ^ io_f1_req_ghist[31..28])))
    doing_clear_u <= (clear_u_ctr[10..0] == lit(0, width: 11))
    doing_clear_u_hi <= (doing_clear_u & clear_u_ctr[18])
    doing_clear_u_lo <= (doing_clear_u & (~clear_u_ctr[18]))
    _idx_history_T_5 <= (((io_update_hist[6..0] ^ io_update_hist[13..7]) ^ io_update_hist[20..14]) ^ io_update_hist[27..21])
    update_idx <= (io_update_pc[9..3] ^ cat(_idx_history_T_5[6..4], (_idx_history_T_5[3..0] ^ io_update_hist[31..28])))
    _tag_history_T_3 <= ((io_update_hist[8..0] ^ io_update_hist[17..9]) ^ io_update_hist[26..18])
    update_tag <= (io_update_pc[18..10] ^ cat(_tag_history_T_3[8..5], (_tag_history_T_3[4..0] ^ io_update_hist[31..27])))
    table_MPORT_data_0 <= mux(doing_reset, lit(0, width: 13), cat(lit(1, width: 1), update_tag, update_wdata_0_ctr))
    table_MPORT_data_1 <= mux(doing_reset, lit(0, width: 13), cat(lit(1, width: 1), update_tag, update_wdata_1_ctr))
    table_MPORT_data_2 <= mux(doing_reset, lit(0, width: 13), cat(lit(1, width: 1), update_tag, update_wdata_2_ctr))
    table_MPORT_data_3 <= mux(doing_reset, lit(0, width: 13), cat(lit(1, width: 1), update_tag, update_wdata_3_ctr))
    _GEN <= (doing_reset | doing_clear_u_hi)
    hi_us_MPORT_1_data_0 <= ((~_GEN) & update_hi_wdata_0)
    hi_us_MPORT_1_data_1 <= ((~_GEN) & update_hi_wdata_1)
    hi_us_MPORT_1_data_2 <= ((~_GEN) & update_hi_wdata_2)
    hi_us_MPORT_1_data_3 <= ((~_GEN) & update_hi_wdata_3)
    _GEN_0 <= cat(io_update_u_mask_3, io_update_u_mask_2, io_update_u_mask_1, io_update_u_mask_0)
    _GEN_1 <= (doing_reset | doing_clear_u_lo)
    lo_us_MPORT_2_data_0 <= ((~_GEN_1) & update_lo_wdata_0)
    lo_us_MPORT_2_data_1 <= ((~_GEN_1) & update_lo_wdata_1)
    lo_us_MPORT_2_data_2 <= ((~_GEN_1) & update_lo_wdata_2)
    lo_us_MPORT_2_data_3 <= ((~_GEN_1) & update_lo_wdata_3)
    wrbypass_hits_0 <= (((~doing_reset) & (wrbypass_tags_0 == update_tag)) & (wrbypass_idxs_0 == update_idx))
    wrbypass_hit <= (wrbypass_hits_0 | (((~doing_reset) & (wrbypass_tags_1 == update_tag)) & (wrbypass_idxs_1 == update_idx)))
    _GEN_2 <= mux(wrbypass_hits_0, wrbypass_0_0, wrbypass_1_0)
    _GEN_3 <= mux(wrbypass_hits_0, wrbypass_0_1, wrbypass_1_1)
    _GEN_4 <= mux(wrbypass_hits_0, wrbypass_0_2, wrbypass_1_2)
    _GEN_5 <= mux(wrbypass_hits_0, wrbypass_0_3, wrbypass_1_3)
    _update_wdata_0_ctr_9 = mux(io_update_taken_0, mux(reduce_and(_GEN_2), lit(7, width: 3), (_GEN_2 + lit(1, width: 3)).resize(3)), mux((_GEN_2 == lit(0, width: 3)), lit(0, width: 3), (_GEN_2 - lit(1, width: 3))))
    _update_wdata_0_ctr_10 = mux(reduce_and(io_update_old_ctr_0), lit(7, width: 3), (io_update_old_ctr_0 + lit(1, width: 3)).resize(3))
    _update_wdata_0_ctr_11 = mux((io_update_old_ctr_0 == lit(0, width: 3)), lit(0, width: 3), (io_update_old_ctr_0 - lit(1, width: 3)))
    _update_wdata_0_ctr_12 = mux(wrbypass_hit, _update_wdata_0_ctr_9, mux(io_update_taken_0, _update_wdata_0_ctr_10, _update_wdata_0_ctr_11))
    update_wdata_0_ctr <= mux(io_update_alloc_0, mux(io_update_taken_0, lit(4, width: 3), lit(3, width: 3)), _update_wdata_0_ctr_12)
    update_hi_wdata_0 <= io_update_u_0[1]
    update_lo_wdata_0 <= io_update_u_0[0]
    _update_wdata_1_ctr_13 = mux(io_update_taken_1, mux(reduce_and(_GEN_3), lit(7, width: 3), (_GEN_3 + lit(1, width: 3)).resize(3)), mux((_GEN_3 == lit(0, width: 3)), lit(0, width: 3), (_GEN_3 - lit(1, width: 3))))
    _update_wdata_1_ctr_14 = mux(reduce_and(io_update_old_ctr_1), lit(7, width: 3), (io_update_old_ctr_1 + lit(1, width: 3)).resize(3))
    _update_wdata_1_ctr_15 = mux((io_update_old_ctr_1 == lit(0, width: 3)), lit(0, width: 3), (io_update_old_ctr_1 - lit(1, width: 3)))
    _update_wdata_1_ctr_16 = mux(wrbypass_hit, _update_wdata_1_ctr_13, mux(io_update_taken_1, _update_wdata_1_ctr_14, _update_wdata_1_ctr_15))
    update_wdata_1_ctr <= mux(io_update_alloc_1, mux(io_update_taken_1, lit(4, width: 3), lit(3, width: 3)), _update_wdata_1_ctr_16)
    update_hi_wdata_1 <= io_update_u_1[1]
    update_lo_wdata_1 <= io_update_u_1[0]
    _update_wdata_2_ctr_17 = mux(io_update_taken_2, mux(reduce_and(_GEN_4), lit(7, width: 3), (_GEN_4 + lit(1, width: 3)).resize(3)), mux((_GEN_4 == lit(0, width: 3)), lit(0, width: 3), (_GEN_4 - lit(1, width: 3))))
    _update_wdata_2_ctr_18 = mux(reduce_and(io_update_old_ctr_2), lit(7, width: 3), (io_update_old_ctr_2 + lit(1, width: 3)).resize(3))
    _update_wdata_2_ctr_19 = mux((io_update_old_ctr_2 == lit(0, width: 3)), lit(0, width: 3), (io_update_old_ctr_2 - lit(1, width: 3)))
    _update_wdata_2_ctr_20 = mux(wrbypass_hit, _update_wdata_2_ctr_17, mux(io_update_taken_2, _update_wdata_2_ctr_18, _update_wdata_2_ctr_19))
    update_wdata_2_ctr <= mux(io_update_alloc_2, mux(io_update_taken_2, lit(4, width: 3), lit(3, width: 3)), _update_wdata_2_ctr_20)
    update_hi_wdata_2 <= io_update_u_2[1]
    update_lo_wdata_2 <= io_update_u_2[0]
    _update_wdata_3_ctr_21 = mux(io_update_taken_3, mux(reduce_and(_GEN_5), lit(7, width: 3), (_GEN_5 + lit(1, width: 3)).resize(3)), mux((_GEN_5 == lit(0, width: 3)), lit(0, width: 3), (_GEN_5 - lit(1, width: 3))))
    _update_wdata_3_ctr_22 = mux(reduce_and(io_update_old_ctr_3), lit(7, width: 3), (io_update_old_ctr_3 + lit(1, width: 3)).resize(3))
    _update_wdata_3_ctr_23 = mux((io_update_old_ctr_3 == lit(0, width: 3)), lit(0, width: 3), (io_update_old_ctr_3 - lit(1, width: 3)))
    _update_wdata_3_ctr_24 = mux(wrbypass_hit, _update_wdata_3_ctr_21, mux(io_update_taken_3, _update_wdata_3_ctr_22, _update_wdata_3_ctr_23))
    update_wdata_3_ctr <= mux(io_update_alloc_3, mux(io_update_taken_3, lit(4, width: 3), lit(3, width: 3)), _update_wdata_3_ctr_24)
    update_hi_wdata_3 <= io_update_u_3[1]
    update_lo_wdata_3 <= io_update_u_3[0]
    _tag_history_T_1 <= ((io_f1_req_ghist[8..0] ^ io_f1_req_ghist[17..9]) ^ io_f1_req_ghist[26..18])
    _GEN_6 <= (((io_update_mask_0 | io_update_mask_1) | io_update_mask_2) | io_update_mask_3)
    _GEN_7 <= (((~_GEN_6) | wrbypass_hit) | wrbypass_enq_idx)
    _GEN_8 <= (((~_GEN_6) | wrbypass_hit) | (~wrbypass_enq_idx))
    io_f3_resp_0_valid <= io_f3_resp_0_valid_REG
    io_f3_resp_0_bits_ctr <= io_f3_resp_0_bits_ctr_REG
    io_f3_resp_0_bits_u <= io_f3_resp_0_bits_u_REG
    io_f3_resp_1_valid <= io_f3_resp_1_valid_REG
    io_f3_resp_1_bits_ctr <= io_f3_resp_1_bits_ctr_REG
    io_f3_resp_1_bits_u <= io_f3_resp_1_bits_u_REG
    io_f3_resp_2_valid <= io_f3_resp_2_valid_REG
    io_f3_resp_2_bits_ctr <= io_f3_resp_2_bits_ctr_REG
    io_f3_resp_2_bits_u <= io_f3_resp_2_bits_u_REG
    io_f3_resp_3_valid <= io_f3_resp_3_valid_REG
    io_f3_resp_3_bits_ctr <= io_f3_resp_3_bits_ctr_REG
    io_f3_resp_3_bits_u <= io_f3_resp_3_bits_u_REG
    hi_us_W0_addr <= mux(doing_reset, reset_idx, mux(doing_clear_u_hi, clear_u_ctr[17..11], update_idx))
    hi_us_W0_data <= cat(hi_us_MPORT_1_data_3, hi_us_MPORT_1_data_2, hi_us_MPORT_1_data_1, hi_us_MPORT_1_data_0)
    hi_us_W0_mask <= mux(_GEN, lit(15, width: 4), _GEN_0)
    lo_us_W0_addr <= mux(doing_reset, reset_idx, mux(doing_clear_u_lo, clear_u_ctr[17..11], update_idx))
    lo_us_W0_data <= cat(lo_us_MPORT_2_data_3, lo_us_MPORT_2_data_2, lo_us_MPORT_2_data_1, lo_us_MPORT_2_data_0)
    lo_us_W0_mask <= mux(_GEN_1, lit(15, width: 4), _GEN_0)
    table_0_W0_addr <= mux(doing_reset, reset_idx, update_idx)
    table_0_W0_data <= cat(table_MPORT_data_3, table_MPORT_data_2, table_MPORT_data_1, table_MPORT_data_0)
    table_0_W0_mask <= mux(doing_reset, lit(15, width: 4), cat(io_update_mask_3, io_update_mask_2, io_update_mask_1, io_update_mask_0))
  end
end

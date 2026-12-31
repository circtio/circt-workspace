# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BIMBranchPredictorBank.sv:46 (fixed configuration)
class BimBranchPredictorBank < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BIMBranchPredictorBank"
  end

  input :clock
  input :reset
  input :io_f0_valid
  input :io_f0_pc, width: 40
  input :io_resp_in_0_f1_0_taken
  input :io_resp_in_0_f1_0_is_br
  input :io_resp_in_0_f1_0_is_jal
  input :io_resp_in_0_f1_0_predicted_pc_valid
  input :io_resp_in_0_f1_0_predicted_pc_bits, width: 40
  input :io_resp_in_0_f1_1_taken
  input :io_resp_in_0_f1_1_is_br
  input :io_resp_in_0_f1_1_is_jal
  input :io_resp_in_0_f1_1_predicted_pc_valid
  input :io_resp_in_0_f1_1_predicted_pc_bits, width: 40
  input :io_resp_in_0_f1_2_taken
  input :io_resp_in_0_f1_2_is_br
  input :io_resp_in_0_f1_2_is_jal
  input :io_resp_in_0_f1_2_predicted_pc_valid
  input :io_resp_in_0_f1_2_predicted_pc_bits, width: 40
  input :io_resp_in_0_f1_3_taken
  input :io_resp_in_0_f1_3_is_br
  input :io_resp_in_0_f1_3_is_jal
  input :io_resp_in_0_f1_3_predicted_pc_valid
  input :io_resp_in_0_f1_3_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_0_is_br
  input :io_resp_in_0_f2_0_is_jal
  input :io_resp_in_0_f2_0_predicted_pc_valid
  input :io_resp_in_0_f2_0_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_1_is_br
  input :io_resp_in_0_f2_1_is_jal
  input :io_resp_in_0_f2_1_predicted_pc_valid
  input :io_resp_in_0_f2_1_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_2_is_br
  input :io_resp_in_0_f2_2_is_jal
  input :io_resp_in_0_f2_2_predicted_pc_valid
  input :io_resp_in_0_f2_2_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_3_is_br
  input :io_resp_in_0_f2_3_is_jal
  input :io_resp_in_0_f2_3_predicted_pc_valid
  input :io_resp_in_0_f2_3_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_0_is_br
  input :io_resp_in_0_f3_0_is_jal
  input :io_resp_in_0_f3_0_predicted_pc_valid
  input :io_resp_in_0_f3_0_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_1_is_br
  input :io_resp_in_0_f3_1_is_jal
  input :io_resp_in_0_f3_1_predicted_pc_valid
  input :io_resp_in_0_f3_1_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_2_is_br
  input :io_resp_in_0_f3_2_is_jal
  input :io_resp_in_0_f3_2_predicted_pc_valid
  input :io_resp_in_0_f3_2_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_3_is_br
  input :io_resp_in_0_f3_3_is_jal
  input :io_resp_in_0_f3_3_predicted_pc_valid
  input :io_resp_in_0_f3_3_predicted_pc_bits, width: 40
  output :io_resp_f1_0_taken
  output :io_resp_f1_0_is_br
  output :io_resp_f1_0_is_jal
  output :io_resp_f1_0_predicted_pc_valid
  output :io_resp_f1_0_predicted_pc_bits, width: 40
  output :io_resp_f1_1_taken
  output :io_resp_f1_1_is_br
  output :io_resp_f1_1_is_jal
  output :io_resp_f1_1_predicted_pc_valid
  output :io_resp_f1_1_predicted_pc_bits, width: 40
  output :io_resp_f1_2_taken
  output :io_resp_f1_2_is_br
  output :io_resp_f1_2_is_jal
  output :io_resp_f1_2_predicted_pc_valid
  output :io_resp_f1_2_predicted_pc_bits, width: 40
  output :io_resp_f1_3_taken
  output :io_resp_f1_3_is_br
  output :io_resp_f1_3_is_jal
  output :io_resp_f1_3_predicted_pc_valid
  output :io_resp_f1_3_predicted_pc_bits, width: 40
  output :io_resp_f2_0_taken
  output :io_resp_f2_0_is_br
  output :io_resp_f2_0_is_jal
  output :io_resp_f2_0_predicted_pc_valid
  output :io_resp_f2_0_predicted_pc_bits, width: 40
  output :io_resp_f2_1_taken
  output :io_resp_f2_1_is_br
  output :io_resp_f2_1_is_jal
  output :io_resp_f2_1_predicted_pc_valid
  output :io_resp_f2_1_predicted_pc_bits, width: 40
  output :io_resp_f2_2_taken
  output :io_resp_f2_2_is_br
  output :io_resp_f2_2_is_jal
  output :io_resp_f2_2_predicted_pc_valid
  output :io_resp_f2_2_predicted_pc_bits, width: 40
  output :io_resp_f2_3_taken
  output :io_resp_f2_3_is_br
  output :io_resp_f2_3_is_jal
  output :io_resp_f2_3_predicted_pc_valid
  output :io_resp_f2_3_predicted_pc_bits, width: 40
  output :io_resp_f3_0_taken
  output :io_resp_f3_0_is_br
  output :io_resp_f3_0_is_jal
  output :io_resp_f3_0_predicted_pc_valid
  output :io_resp_f3_0_predicted_pc_bits, width: 40
  output :io_resp_f3_1_taken
  output :io_resp_f3_1_is_br
  output :io_resp_f3_1_is_jal
  output :io_resp_f3_1_predicted_pc_valid
  output :io_resp_f3_1_predicted_pc_bits, width: 40
  output :io_resp_f3_2_taken
  output :io_resp_f3_2_is_br
  output :io_resp_f3_2_is_jal
  output :io_resp_f3_2_predicted_pc_valid
  output :io_resp_f3_2_predicted_pc_bits, width: 40
  output :io_resp_f3_3_taken
  output :io_resp_f3_3_is_br
  output :io_resp_f3_3_is_jal
  output :io_resp_f3_3_predicted_pc_valid
  output :io_resp_f3_3_predicted_pc_bits, width: 40
  output :io_f3_meta, width: 120
  input :io_update_valid
  input :io_update_bits_is_mispredict_update
  input :io_update_bits_is_repair_update
  input :io_update_bits_btb_mispredicts, width: 4
  input :io_update_bits_pc, width: 40
  input :io_update_bits_br_mask, width: 4
  input :io_update_bits_cfi_idx_valid
  input :io_update_bits_cfi_idx_bits, width: 2
  input :io_update_bits_cfi_taken
  input :io_update_bits_cfi_is_br
  input :io_update_bits_cfi_is_jal
  input :io_update_bits_meta, width: 120

  wire :data_MPORT_data_3, width: 2
  wire :data_MPORT_data_2, width: 2
  wire :data_MPORT_data_1, width: 2
  wire :data_MPORT_data_0, width: 2
  wire :_data_R0_data, width: 8
  wire :s1_valid
  wire :s2_valid
  wire :s1_update_valid
  wire :s1_update_bits_is_mispredict_update
  wire :s1_update_bits_is_repair_update
  wire :s1_update_bits_btb_mispredicts, width: 4
  wire :s1_update_bits_br_mask, width: 4
  wire :s1_update_bits_cfi_idx_valid
  wire :s1_update_bits_cfi_idx_bits, width: 2
  wire :s1_update_bits_cfi_taken
  wire :s1_update_bits_cfi_is_br
  wire :s1_update_bits_cfi_is_jal
  wire :s1_update_bits_meta, width: 120
  wire :s1_update_idx, width: 37
  wire :doing_reset
  wire :reset_idx, width: 11
  wire :s2_req_rdata_0, width: 2
  wire :s2_req_rdata_1, width: 2
  wire :s2_req_rdata_2, width: 2
  wire :s2_req_rdata_3, width: 2
  wire :s2_resp_0
  wire :s2_resp_1
  wire :s2_resp_2
  wire :s2_resp_3
  wire :wrbypass_idxs_0, width: 11
  wire :wrbypass_idxs_1, width: 11
  wire :wrbypass_0_0, width: 2
  wire :wrbypass_0_1, width: 2
  wire :wrbypass_0_2, width: 2
  wire :wrbypass_0_3, width: 2
  wire :wrbypass_1_0, width: 2
  wire :wrbypass_1_1, width: 2
  wire :wrbypass_1_2, width: 2
  wire :wrbypass_1_3, width: 2
  wire :wrbypass_enq_idx
  wire :wrbypass_hits_0
  wire :wrbypass_hit
  wire :_was_taken_T
  wire :s1_update_wmask_0
  wire :was_taken
  wire :old_bim_value, width: 2
  wire :s1_update_wdata_0, width: 2
  wire :_was_taken_T_6
  wire :s1_update_wmask_1
  wire :was_taken_1
  wire :old_bim_value_1, width: 2
  wire :s1_update_wdata_1, width: 2
  wire :_was_taken_T_12
  wire :s1_update_wmask_2
  wire :was_taken_2
  wire :old_bim_value_2, width: 2
  wire :s1_update_wdata_2, width: 2
  wire :s1_update_wmask_3
  wire :was_taken_3
  wire :old_bim_value_3, width: 2
  wire :s1_update_wdata_3, width: 2
  wire :_GEN
  wire :io_resp_f3_0_taken_REG
  wire :io_resp_f3_1_taken_REG
  wire :io_resp_f3_2_taken_REG
  wire :io_resp_f3_3_taken_REG
  wire :io_f3_meta_REG, width: 8
  wire :_GEN_0
  wire :data_R0_addr, width: 11
  wire :data_W0_addr, width: 11
  wire :data_W0_en
  wire :data_W0_data, width: 8
  wire :data_W0_mask, width: 4

  instance :data, Data
  port :data_R0_addr => [:data, :R0_addr]
  port :io_f0_valid => [:data, :R0_en]
  port :clock => [:data, :R0_clk]
  port [:data, :R0_data] => :_data_R0_data
  port :data_W0_addr => [:data, :W0_addr]
  port :data_W0_en => [:data, :W0_en]
  port :clock => [:data, :W0_clk]
  port :data_W0_data => [:data, :W0_data]
  port :data_W0_mask => [:data, :W0_mask]

  sequential clock: :clock do
    s1_valid <= io_f0_valid
    s2_valid <= s1_valid
    s1_update_valid <= io_update_valid
    s1_update_bits_is_mispredict_update <= io_update_bits_is_mispredict_update
    s1_update_bits_is_repair_update <= io_update_bits_is_repair_update
    s1_update_bits_btb_mispredicts <= io_update_bits_btb_mispredicts
    s1_update_bits_br_mask <= io_update_bits_br_mask
    s1_update_bits_cfi_idx_valid <= io_update_bits_cfi_idx_valid
    s1_update_bits_cfi_idx_bits <= io_update_bits_cfi_idx_bits
    s1_update_bits_cfi_taken <= io_update_bits_cfi_taken
    s1_update_bits_cfi_is_br <= io_update_bits_cfi_is_br
    s1_update_bits_cfi_is_jal <= io_update_bits_cfi_is_jal
    s1_update_bits_meta <= io_update_bits_meta
    s1_update_idx <= io_update_bits_pc[39..3]
    s2_req_rdata_0 <= _data_R0_data[1..0]
    s2_req_rdata_1 <= _data_R0_data[3..2]
    s2_req_rdata_2 <= _data_R0_data[5..4]
    s2_req_rdata_3 <= _data_R0_data[7..6]
    wrbypass_idxs_0 <= mux((((~_GEN_0) | wrbypass_hit) | wrbypass_enq_idx), wrbypass_idxs_0, s1_update_idx[10..0])
    wrbypass_idxs_1 <= mux((((~_GEN_0) | wrbypass_hit) | (~wrbypass_enq_idx)), wrbypass_idxs_1, s1_update_idx[10..0])
    _wrbypass_0_0_1 = mux(wrbypass_hit, mux(wrbypass_hits_0, s1_update_wdata_0, wrbypass_0_0), mux(wrbypass_enq_idx, wrbypass_0_0, s1_update_wdata_0))
    wrbypass_0_0 <= mux(_GEN_0, _wrbypass_0_0_1, wrbypass_0_0)
    _wrbypass_0_1_2 = mux(wrbypass_hit, mux(wrbypass_hits_0, s1_update_wdata_1, wrbypass_0_1), mux(wrbypass_enq_idx, wrbypass_0_1, s1_update_wdata_1))
    wrbypass_0_1 <= mux(_GEN_0, _wrbypass_0_1_2, wrbypass_0_1)
    _wrbypass_0_2_3 = mux(wrbypass_hit, mux(wrbypass_hits_0, s1_update_wdata_2, wrbypass_0_2), mux(wrbypass_enq_idx, wrbypass_0_2, s1_update_wdata_2))
    wrbypass_0_2 <= mux(_GEN_0, _wrbypass_0_2_3, wrbypass_0_2)
    _wrbypass_0_3_4 = mux(wrbypass_hit, mux(wrbypass_hits_0, s1_update_wdata_3, wrbypass_0_3), mux(wrbypass_enq_idx, wrbypass_0_3, s1_update_wdata_3))
    wrbypass_0_3 <= mux(_GEN_0, _wrbypass_0_3_4, wrbypass_0_3)
    _wrbypass_1_0_5 = mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_1_0, s1_update_wdata_0), mux(wrbypass_enq_idx, s1_update_wdata_0, wrbypass_1_0))
    wrbypass_1_0 <= mux(_GEN_0, _wrbypass_1_0_5, wrbypass_1_0)
    _wrbypass_1_1_6 = mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_1_1, s1_update_wdata_1), mux(wrbypass_enq_idx, s1_update_wdata_1, wrbypass_1_1))
    wrbypass_1_1 <= mux(_GEN_0, _wrbypass_1_1_6, wrbypass_1_1)
    _wrbypass_1_2_7 = mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_1_2, s1_update_wdata_2), mux(wrbypass_enq_idx, s1_update_wdata_2, wrbypass_1_2))
    wrbypass_1_2 <= mux(_GEN_0, _wrbypass_1_2_7, wrbypass_1_2)
    _wrbypass_1_3_8 = mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_1_3, s1_update_wdata_3), mux(wrbypass_enq_idx, s1_update_wdata_3, wrbypass_1_3))
    wrbypass_1_3 <= mux(_GEN_0, _wrbypass_1_3_8, wrbypass_1_3)
    io_resp_f3_0_taken_REG <= s2_resp_0
    io_resp_f3_1_taken_REG <= s2_resp_1
    io_resp_f3_2_taken_REG <= s2_resp_2
    io_resp_f3_3_taken_REG <= s2_resp_3
    io_f3_meta_REG <= cat(s2_req_rdata_3, s2_req_rdata_2, s2_req_rdata_1, s2_req_rdata_0)
    doing_reset <= mux(reset, lit(1, width: 1), ((reset_idx != lit(0x7ff, width: 11)) & doing_reset))
    reset_idx <= mux(reset, lit(0, width: 11), (reset_idx + cat(lit(0, width: 10), doing_reset)).resize(11))
    wrbypass_enq_idx <= mux(reset, lit(0, width: 1), mux(((~_GEN_0) | wrbypass_hit), wrbypass_enq_idx, (wrbypass_enq_idx - lit(1, width: 1))))
  end

  behavior do
    s2_resp_0 <= ((s2_valid & s2_req_rdata_0[1]) & (~doing_reset))
    s2_resp_1 <= ((s2_valid & s2_req_rdata_1[1]) & (~doing_reset))
    s2_resp_2 <= ((s2_valid & s2_req_rdata_2[1]) & (~doing_reset))
    s2_resp_3 <= ((s2_valid & s2_req_rdata_3[1]) & (~doing_reset))
    wrbypass_hits_0 <= ((~doing_reset) & (wrbypass_idxs_0 == s1_update_idx[10..0]))
    wrbypass_hit <= (wrbypass_hits_0 | ((~doing_reset) & (wrbypass_idxs_1 == s1_update_idx[10..0])))
    _was_taken_T <= (s1_update_bits_cfi_idx_bits == lit(0, width: 2))
    s1_update_wmask_0 <= (s1_update_bits_br_mask[0] | (s1_update_bits_cfi_idx_valid & _was_taken_T))
    _was_taken_9 = (((s1_update_bits_cfi_is_br & s1_update_bits_br_mask[0]) & s1_update_bits_cfi_taken) | s1_update_bits_cfi_is_jal)
    was_taken <= ((s1_update_bits_cfi_idx_valid & _was_taken_T) & _was_taken_9)
    old_bim_value <= mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_0_0, wrbypass_1_0), s1_update_bits_meta[1..0])
    _s1_update_wdata_0_10 = mux(was_taken, (old_bim_value + lit(1, width: 2)).resize(2), (old_bim_value - lit(1, width: 2)))
    _s1_update_wdata_0_11 = mux(((old_bim_value == lit(0, width: 2)) & (~was_taken)), lit(0, width: 2), _s1_update_wdata_0_10)
    s1_update_wdata_0 <= mux((reduce_and(old_bim_value) & was_taken), lit(3, width: 2), _s1_update_wdata_0_11)
    _was_taken_T_6 <= (s1_update_bits_cfi_idx_bits == lit(1, width: 2))
    s1_update_wmask_1 <= (s1_update_bits_br_mask[1] | (s1_update_bits_cfi_idx_valid & _was_taken_T_6))
    _was_taken_1_12 = (((s1_update_bits_cfi_is_br & s1_update_bits_br_mask[1]) & s1_update_bits_cfi_taken) | s1_update_bits_cfi_is_jal)
    was_taken_1 <= ((s1_update_bits_cfi_idx_valid & _was_taken_T_6) & _was_taken_1_12)
    old_bim_value_1 <= mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_0_1, wrbypass_1_1), s1_update_bits_meta[3..2])
    _s1_update_wdata_1_13 = mux(was_taken_1, (old_bim_value_1 + lit(1, width: 2)).resize(2), (old_bim_value_1 - lit(1, width: 2)))
    _s1_update_wdata_1_14 = mux(((old_bim_value_1 == lit(0, width: 2)) & (~was_taken_1)), lit(0, width: 2), _s1_update_wdata_1_13)
    s1_update_wdata_1 <= mux((reduce_and(old_bim_value_1) & was_taken_1), lit(3, width: 2), _s1_update_wdata_1_14)
    _was_taken_T_12 <= (s1_update_bits_cfi_idx_bits == lit(2, width: 2))
    s1_update_wmask_2 <= (s1_update_bits_br_mask[2] | (s1_update_bits_cfi_idx_valid & _was_taken_T_12))
    _was_taken_2_15 = (((s1_update_bits_cfi_is_br & s1_update_bits_br_mask[2]) & s1_update_bits_cfi_taken) | s1_update_bits_cfi_is_jal)
    was_taken_2 <= ((s1_update_bits_cfi_idx_valid & _was_taken_T_12) & _was_taken_2_15)
    old_bim_value_2 <= mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_0_2, wrbypass_1_2), s1_update_bits_meta[5..4])
    _s1_update_wdata_2_16 = mux(was_taken_2, (old_bim_value_2 + lit(1, width: 2)).resize(2), (old_bim_value_2 - lit(1, width: 2)))
    _s1_update_wdata_2_17 = mux(((old_bim_value_2 == lit(0, width: 2)) & (~was_taken_2)), lit(0, width: 2), _s1_update_wdata_2_16)
    s1_update_wdata_2 <= mux((reduce_and(old_bim_value_2) & was_taken_2), lit(3, width: 2), _s1_update_wdata_2_17)
    s1_update_wmask_3 <= (s1_update_bits_br_mask[3] | (s1_update_bits_cfi_idx_valid & reduce_and(s1_update_bits_cfi_idx_bits)))
    _was_taken_3_18 = (((s1_update_bits_cfi_is_br & s1_update_bits_br_mask[3]) & s1_update_bits_cfi_taken) | s1_update_bits_cfi_is_jal)
    was_taken_3 <= ((s1_update_bits_cfi_idx_valid & reduce_and(s1_update_bits_cfi_idx_bits)) & _was_taken_3_18)
    old_bim_value_3 <= mux(wrbypass_hit, mux(wrbypass_hits_0, wrbypass_0_3, wrbypass_1_3), s1_update_bits_meta[7..6])
    _s1_update_wdata_3_19 = mux(was_taken_3, (old_bim_value_3 + lit(1, width: 2)).resize(2), (old_bim_value_3 - lit(1, width: 2)))
    _s1_update_wdata_3_20 = mux(((old_bim_value_3 == lit(0, width: 2)) & (~was_taken_3)), lit(0, width: 2), _s1_update_wdata_3_19)
    s1_update_wdata_3 <= mux((reduce_and(old_bim_value_3) & was_taken_3), lit(3, width: 2), _s1_update_wdata_3_20)
    __gen_21 = cat(
      (s1_update_bits_is_mispredict_update | s1_update_bits_is_repair_update),
      s1_update_bits_btb_mispredicts
    )
    _GEN <= (__gen_21 == lit(0, width: 5))
    data_MPORT_data_0 <= mux(doing_reset, lit(2, width: 2), s1_update_wdata_0)
    data_MPORT_data_1 <= mux(doing_reset, lit(2, width: 2), s1_update_wdata_1)
    data_MPORT_data_2 <= mux(doing_reset, lit(2, width: 2), s1_update_wdata_2)
    data_MPORT_data_3 <= mux(doing_reset, lit(2, width: 2), s1_update_wdata_3)
    __gen_0_22 = ((((s1_update_wmask_0 | s1_update_wmask_1) | s1_update_wmask_2) | s1_update_wmask_3) & s1_update_valid)
    _GEN_0 <= (__gen_0_22 & _GEN)
    io_resp_f1_0_taken <= io_resp_in_0_f1_0_taken
    io_resp_f1_0_is_br <= io_resp_in_0_f1_0_is_br
    io_resp_f1_0_is_jal <= io_resp_in_0_f1_0_is_jal
    io_resp_f1_0_predicted_pc_valid <= io_resp_in_0_f1_0_predicted_pc_valid
    io_resp_f1_0_predicted_pc_bits <= io_resp_in_0_f1_0_predicted_pc_bits
    io_resp_f1_1_taken <= io_resp_in_0_f1_1_taken
    io_resp_f1_1_is_br <= io_resp_in_0_f1_1_is_br
    io_resp_f1_1_is_jal <= io_resp_in_0_f1_1_is_jal
    io_resp_f1_1_predicted_pc_valid <= io_resp_in_0_f1_1_predicted_pc_valid
    io_resp_f1_1_predicted_pc_bits <= io_resp_in_0_f1_1_predicted_pc_bits
    io_resp_f1_2_taken <= io_resp_in_0_f1_2_taken
    io_resp_f1_2_is_br <= io_resp_in_0_f1_2_is_br
    io_resp_f1_2_is_jal <= io_resp_in_0_f1_2_is_jal
    io_resp_f1_2_predicted_pc_valid <= io_resp_in_0_f1_2_predicted_pc_valid
    io_resp_f1_2_predicted_pc_bits <= io_resp_in_0_f1_2_predicted_pc_bits
    io_resp_f1_3_taken <= io_resp_in_0_f1_3_taken
    io_resp_f1_3_is_br <= io_resp_in_0_f1_3_is_br
    io_resp_f1_3_is_jal <= io_resp_in_0_f1_3_is_jal
    io_resp_f1_3_predicted_pc_valid <= io_resp_in_0_f1_3_predicted_pc_valid
    io_resp_f1_3_predicted_pc_bits <= io_resp_in_0_f1_3_predicted_pc_bits
    io_resp_f2_0_taken <= s2_resp_0
    io_resp_f2_0_is_br <= io_resp_in_0_f2_0_is_br
    io_resp_f2_0_is_jal <= io_resp_in_0_f2_0_is_jal
    io_resp_f2_0_predicted_pc_valid <= io_resp_in_0_f2_0_predicted_pc_valid
    io_resp_f2_0_predicted_pc_bits <= io_resp_in_0_f2_0_predicted_pc_bits
    io_resp_f2_1_taken <= s2_resp_1
    io_resp_f2_1_is_br <= io_resp_in_0_f2_1_is_br
    io_resp_f2_1_is_jal <= io_resp_in_0_f2_1_is_jal
    io_resp_f2_1_predicted_pc_valid <= io_resp_in_0_f2_1_predicted_pc_valid
    io_resp_f2_1_predicted_pc_bits <= io_resp_in_0_f2_1_predicted_pc_bits
    io_resp_f2_2_taken <= s2_resp_2
    io_resp_f2_2_is_br <= io_resp_in_0_f2_2_is_br
    io_resp_f2_2_is_jal <= io_resp_in_0_f2_2_is_jal
    io_resp_f2_2_predicted_pc_valid <= io_resp_in_0_f2_2_predicted_pc_valid
    io_resp_f2_2_predicted_pc_bits <= io_resp_in_0_f2_2_predicted_pc_bits
    io_resp_f2_3_taken <= s2_resp_3
    io_resp_f2_3_is_br <= io_resp_in_0_f2_3_is_br
    io_resp_f2_3_is_jal <= io_resp_in_0_f2_3_is_jal
    io_resp_f2_3_predicted_pc_valid <= io_resp_in_0_f2_3_predicted_pc_valid
    io_resp_f2_3_predicted_pc_bits <= io_resp_in_0_f2_3_predicted_pc_bits
    io_resp_f3_0_taken <= io_resp_f3_0_taken_REG
    io_resp_f3_0_is_br <= io_resp_in_0_f3_0_is_br
    io_resp_f3_0_is_jal <= io_resp_in_0_f3_0_is_jal
    io_resp_f3_0_predicted_pc_valid <= io_resp_in_0_f3_0_predicted_pc_valid
    io_resp_f3_0_predicted_pc_bits <= io_resp_in_0_f3_0_predicted_pc_bits
    io_resp_f3_1_taken <= io_resp_f3_1_taken_REG
    io_resp_f3_1_is_br <= io_resp_in_0_f3_1_is_br
    io_resp_f3_1_is_jal <= io_resp_in_0_f3_1_is_jal
    io_resp_f3_1_predicted_pc_valid <= io_resp_in_0_f3_1_predicted_pc_valid
    io_resp_f3_1_predicted_pc_bits <= io_resp_in_0_f3_1_predicted_pc_bits
    io_resp_f3_2_taken <= io_resp_f3_2_taken_REG
    io_resp_f3_2_is_br <= io_resp_in_0_f3_2_is_br
    io_resp_f3_2_is_jal <= io_resp_in_0_f3_2_is_jal
    io_resp_f3_2_predicted_pc_valid <= io_resp_in_0_f3_2_predicted_pc_valid
    io_resp_f3_2_predicted_pc_bits <= io_resp_in_0_f3_2_predicted_pc_bits
    io_resp_f3_3_taken <= io_resp_f3_3_taken_REG
    io_resp_f3_3_is_br <= io_resp_in_0_f3_3_is_br
    io_resp_f3_3_is_jal <= io_resp_in_0_f3_3_is_jal
    io_resp_f3_3_predicted_pc_valid <= io_resp_in_0_f3_3_predicted_pc_valid
    io_resp_f3_3_predicted_pc_bits <= io_resp_in_0_f3_3_predicted_pc_bits
    io_f3_meta <= cat(lit(0, width: 112), io_f3_meta_REG)
    data_R0_addr <= io_f0_pc[13..3]
    data_W0_addr <= mux(doing_reset, reset_idx, s1_update_idx[10..0])
    data_W0_en <= (doing_reset | (s1_update_valid & _GEN))
    data_W0_data <= cat(data_MPORT_data_3, data_MPORT_data_2, data_MPORT_data_1, data_MPORT_data_0)
    data_W0_mask <= mux(doing_reset, lit(15, width: 4), cat(s1_update_wmask_3, s1_update_wmask_2, s1_update_wmask_1, s1_update_wmask_0))
  end
end

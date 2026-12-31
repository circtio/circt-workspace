# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BTBBranchPredictorBank.sv:46 (fixed configuration)
class BtbBranchPredictorBank < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BTBBranchPredictorBank"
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
  input :io_resp_in_0_f2_0_taken
  input :io_resp_in_0_f2_0_is_br
  input :io_resp_in_0_f2_0_is_jal
  input :io_resp_in_0_f2_0_predicted_pc_valid
  input :io_resp_in_0_f2_0_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_1_taken
  input :io_resp_in_0_f2_1_is_br
  input :io_resp_in_0_f2_1_is_jal
  input :io_resp_in_0_f2_1_predicted_pc_valid
  input :io_resp_in_0_f2_1_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_2_taken
  input :io_resp_in_0_f2_2_is_br
  input :io_resp_in_0_f2_2_is_jal
  input :io_resp_in_0_f2_2_predicted_pc_valid
  input :io_resp_in_0_f2_2_predicted_pc_bits, width: 40
  input :io_resp_in_0_f2_3_taken
  input :io_resp_in_0_f2_3_is_br
  input :io_resp_in_0_f2_3_is_jal
  input :io_resp_in_0_f2_3_predicted_pc_valid
  input :io_resp_in_0_f2_3_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_0_taken
  input :io_resp_in_0_f3_0_is_br
  input :io_resp_in_0_f3_0_is_jal
  input :io_resp_in_0_f3_0_predicted_pc_valid
  input :io_resp_in_0_f3_0_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_1_taken
  input :io_resp_in_0_f3_1_is_br
  input :io_resp_in_0_f3_1_is_jal
  input :io_resp_in_0_f3_1_predicted_pc_valid
  input :io_resp_in_0_f3_1_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_2_taken
  input :io_resp_in_0_f3_2_is_br
  input :io_resp_in_0_f3_2_is_jal
  input :io_resp_in_0_f3_2_predicted_pc_valid
  input :io_resp_in_0_f3_2_predicted_pc_bits, width: 40
  input :io_resp_in_0_f3_3_taken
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
  input :io_update_bits_target, width: 40
  input :io_update_bits_meta, width: 120

  wire :meta_1_MPORT_3_data_3, width: 31
  wire :meta_1_MPORT_3_data_2, width: 31
  wire :meta_1_MPORT_3_data_1, width: 31
  wire :meta_1_MPORT_3_data_0, width: 31
  wire :btb_1_MPORT_2_data_3, width: 14
  wire :btb_1_MPORT_2_data_2, width: 14
  wire :btb_1_MPORT_2_data_1, width: 14
  wire :btb_1_MPORT_2_data_0, width: 14
  wire :meta_0_MPORT_1_data_3, width: 31
  wire :meta_0_MPORT_1_data_2, width: 31
  wire :meta_0_MPORT_1_data_1, width: 31
  wire :meta_0_MPORT_1_data_0, width: 31
  wire :btb_0_MPORT_data_3, width: 14
  wire :btb_0_MPORT_data_2, width: 14
  wire :btb_0_MPORT_data_1, width: 14
  wire :btb_0_MPORT_data_0, width: 14
  wire :_ebtb_R0_data, width: 40
  wire :_btb_1_R0_data, width: 56
  wire :_btb_0_R0_data, width: 56
  wire :_meta_1_R0_data, width: 124
  wire :_meta_0_R0_data, width: 124
  wire :s1_idx, width: 37
  wire :s1_valid
  wire :s1_pc, width: 40
  wire :s1_update_valid
  wire :s1_update_bits_is_mispredict_update
  wire :s1_update_bits_is_repair_update
  wire :s1_update_bits_btb_mispredicts, width: 4
  wire :s1_update_bits_pc, width: 40
  wire :s1_update_bits_br_mask, width: 4
  wire :s1_update_bits_cfi_idx_valid
  wire :s1_update_bits_cfi_idx_bits, width: 2
  wire :s1_update_bits_cfi_taken
  wire :s1_update_bits_target, width: 40
  wire :s1_update_bits_meta, width: 120
  wire :s1_update_idx, width: 37
  wire :f3_meta_REG_write_way
  wire :f3_meta_write_way
  wire :doing_reset
  wire :reset_idx, width: 7
  wire :REG
  wire :io_resp_f2_0_predicted_pc_REG_valid
  wire :io_resp_f2_0_predicted_pc_REG_bits, width: 40
  wire :io_resp_f2_0_predicted_pc_valid_0
  wire :io_resp_f2_0_predicted_pc_bits_0, width: 40
  wire :io_resp_f2_0_is_br_REG
  wire :io_resp_f2_0_is_br_0
  wire :io_resp_f2_0_is_jal_REG
  wire :io_resp_f2_0_is_jal_0
  wire :REG_1
  wire :REG_2
  wire :REG_3
  wire :io_resp_f3_0_predicted_pc_REG_valid
  wire :io_resp_f3_0_predicted_pc_REG_bits, width: 40
  wire :io_resp_f3_0_is_br_REG
  wire :io_resp_f3_0_is_jal_REG
  wire :REG_4
  wire :REG_5
  wire :REG_6
  wire :io_resp_f2_1_predicted_pc_REG_valid
  wire :io_resp_f2_1_predicted_pc_REG_bits, width: 40
  wire :io_resp_f2_1_predicted_pc_valid_0
  wire :io_resp_f2_1_predicted_pc_bits_0, width: 40
  wire :io_resp_f2_1_is_br_REG
  wire :io_resp_f2_1_is_br_0
  wire :io_resp_f2_1_is_jal_REG
  wire :io_resp_f2_1_is_jal_0
  wire :REG_7
  wire :REG_8
  wire :REG_9
  wire :io_resp_f3_1_predicted_pc_REG_valid
  wire :io_resp_f3_1_predicted_pc_REG_bits, width: 40
  wire :io_resp_f3_1_is_br_REG
  wire :io_resp_f3_1_is_jal_REG
  wire :REG_10
  wire :REG_11
  wire :REG_12
  wire :io_resp_f2_2_predicted_pc_REG_valid
  wire :io_resp_f2_2_predicted_pc_REG_bits, width: 40
  wire :io_resp_f2_2_predicted_pc_valid_0
  wire :io_resp_f2_2_predicted_pc_bits_0, width: 40
  wire :io_resp_f2_2_is_br_REG
  wire :io_resp_f2_2_is_br_0
  wire :io_resp_f2_2_is_jal_REG
  wire :io_resp_f2_2_is_jal_0
  wire :REG_13
  wire :REG_14
  wire :REG_15
  wire :io_resp_f3_2_predicted_pc_REG_valid
  wire :io_resp_f3_2_predicted_pc_REG_bits, width: 40
  wire :io_resp_f3_2_is_br_REG
  wire :io_resp_f3_2_is_jal_REG
  wire :REG_16
  wire :REG_17
  wire :REG_18
  wire :io_resp_f2_3_predicted_pc_REG_valid
  wire :io_resp_f2_3_predicted_pc_REG_bits, width: 40
  wire :io_resp_f2_3_predicted_pc_valid_0
  wire :io_resp_f2_3_predicted_pc_bits_0, width: 40
  wire :io_resp_f2_3_is_br_REG
  wire :io_resp_f2_3_is_br_0
  wire :io_resp_f2_3_is_jal_REG
  wire :io_resp_f2_3_is_jal_0
  wire :REG_19
  wire :REG_20
  wire :REG_21
  wire :io_resp_f3_3_predicted_pc_REG_valid
  wire :io_resp_f3_3_predicted_pc_REG_bits, width: 40
  wire :io_resp_f3_3_is_br_REG
  wire :io_resp_f3_3_is_jal_REG
  wire :REG_22
  wire :REG_23
  wire :_new_offset_value_T_5, width: 40
  wire :offset_is_extended
  wire :_GEN, width: 5
  wire :s1_update_wbtb_mask, width: 4
  wire :btb_0_MPORT_en
  wire :btb_0_MPORT_addr, width: 7
  wire :_GEN_0, width: 14
  wire :_GEN_1, width: 4
  wire :_GEN_2, width: 31
  wire :_GEN_3, width: 31
  wire :_GEN_4, width: 31
  wire :_GEN_5, width: 31
  wire :_GEN_6, width: 4
  wire :btb_1_MPORT_2_en
  wire :s1_hit_ohs_0_0
  wire :s1_hit_ohs_1_0
  wire :s1_hit_ohs_2_0
  wire :s1_hit_ohs_3_0
  wire :s1_hits_0
  wire :s1_hits_1
  wire :s1_hits_2
  wire :s1_hits_3
  wire :s1_resp_0_valid
  wire :_GEN_7, width: 13
  wire :_GEN_8
  wire :s1_is_jal_0
  wire :s1_resp_1_valid
  wire :_GEN_9, width: 13
  wire :_GEN_10
  wire :s1_is_jal_1
  wire :s1_resp_2_valid
  wire :_GEN_11, width: 13
  wire :_GEN_12
  wire :s1_is_jal_2
  wire :s1_resp_3_valid
  wire :_GEN_13, width: 13
  wire :_GEN_14
  wire :s1_is_jal_3
  wire :alloc_way
  wire :meta_0_R0_addr, width: 7
  wire :meta_0_W0_data, width: 124
  wire :meta_1_R0_addr, width: 7
  wire :meta_1_W0_data, width: 124
  wire :btb_0_R0_addr, width: 7
  wire :btb_0_W0_data, width: 56
  wire :btb_1_R0_addr, width: 7
  wire :btb_1_W0_data, width: 56
  wire :ebtb_R0_addr, width: 7
  wire :ebtb_W0_addr, width: 7
  wire :ebtb_W0_en

  instance :meta_0, Meta0
  port :meta_0_R0_addr => [:meta_0, :R0_addr]
  port :io_f0_valid => [:meta_0, :R0_en]
  port :clock => [:meta_0, :R0_clk]
  port [:meta_0, :R0_data] => :_meta_0_R0_data
  port :btb_0_MPORT_addr => [:meta_0, :W0_addr]
  port :btb_0_MPORT_en => [:meta_0, :W0_en]
  port :clock => [:meta_0, :W0_clk]
  port :meta_0_W0_data => [:meta_0, :W0_data]
  port :_GEN_6 => [:meta_0, :W0_mask]

  instance :meta_1, Meta1
  port :meta_1_R0_addr => [:meta_1, :R0_addr]
  port :io_f0_valid => [:meta_1, :R0_en]
  port :clock => [:meta_1, :R0_clk]
  port [:meta_1, :R0_data] => :_meta_1_R0_data
  port :btb_0_MPORT_addr => [:meta_1, :W0_addr]
  port :btb_1_MPORT_2_en => [:meta_1, :W0_en]
  port :clock => [:meta_1, :W0_clk]
  port :meta_1_W0_data => [:meta_1, :W0_data]
  port :_GEN_6 => [:meta_1, :W0_mask]

  instance :btb_0, Btb0
  port :btb_0_R0_addr => [:btb_0, :R0_addr]
  port :io_f0_valid => [:btb_0, :R0_en]
  port :clock => [:btb_0, :R0_clk]
  port [:btb_0, :R0_data] => :_btb_0_R0_data
  port :btb_0_MPORT_addr => [:btb_0, :W0_addr]
  port :btb_0_MPORT_en => [:btb_0, :W0_en]
  port :clock => [:btb_0, :W0_clk]
  port :btb_0_W0_data => [:btb_0, :W0_data]
  port :_GEN_1 => [:btb_0, :W0_mask]

  instance :btb_1, Btb1
  port :btb_1_R0_addr => [:btb_1, :R0_addr]
  port :io_f0_valid => [:btb_1, :R0_en]
  port :clock => [:btb_1, :R0_clk]
  port [:btb_1, :R0_data] => :_btb_1_R0_data
  port :btb_0_MPORT_addr => [:btb_1, :W0_addr]
  port :btb_1_MPORT_2_en => [:btb_1, :W0_en]
  port :clock => [:btb_1, :W0_clk]
  port :btb_1_W0_data => [:btb_1, :W0_data]
  port :_GEN_1 => [:btb_1, :W0_mask]

  instance :ebtb, Ebtb
  port :ebtb_R0_addr => [:ebtb, :R0_addr]
  port :io_f0_valid => [:ebtb, :R0_en]
  port :clock => [:ebtb, :R0_clk]
  port [:ebtb, :R0_data] => :_ebtb_R0_data
  port :ebtb_W0_addr => [:ebtb, :W0_addr]
  port :ebtb_W0_en => [:ebtb, :W0_en]
  port :clock => [:ebtb, :W0_clk]
  port :s1_update_bits_target => [:ebtb, :W0_data]

  sequential clock: :clock do
    s1_idx <= io_f0_pc[39..3]
    s1_valid <= io_f0_valid
    s1_pc <= io_f0_pc
    s1_update_valid <= io_update_valid
    s1_update_bits_is_mispredict_update <= io_update_bits_is_mispredict_update
    s1_update_bits_is_repair_update <= io_update_bits_is_repair_update
    s1_update_bits_btb_mispredicts <= io_update_bits_btb_mispredicts
    s1_update_bits_pc <= io_update_bits_pc
    s1_update_bits_br_mask <= io_update_bits_br_mask
    s1_update_bits_cfi_idx_valid <= io_update_bits_cfi_idx_valid
    s1_update_bits_cfi_idx_bits <= io_update_bits_cfi_idx_bits
    s1_update_bits_cfi_taken <= io_update_bits_cfi_taken
    s1_update_bits_target <= io_update_bits_target
    s1_update_bits_meta <= io_update_bits_meta
    s1_update_idx <= io_update_bits_pc[39..3]
    f3_meta_REG_write_way <= mux((((s1_hits_0 | s1_hits_1) | s1_hits_2) | s1_hits_3), (~(((s1_hit_ohs_0_0 | s1_hit_ohs_1_0) | s1_hit_ohs_2_0) | s1_hit_ohs_3_0)), alloc_way)
    f3_meta_write_way <= f3_meta_REG_write_way
    self.REG <= s1_hits_0
    io_resp_f2_0_predicted_pc_REG_valid <= s1_resp_0_valid
    io_resp_f2_0_predicted_pc_REG_bits <= mux(mux(s1_hit_ohs_0_0, _btb_0_R0_data[0], _btb_1_R0_data[0]), _ebtb_R0_data, (s1_pc + cat(_GEN_7[12].replicate(27), _GEN_7)).resize(40))
    io_resp_f2_0_is_br_REG <= (s1_resp_0_valid & _GEN_8)
    io_resp_f2_0_is_jal_REG <= s1_is_jal_0
    self.REG_1 <= s1_is_jal_0
    self.REG_2 <= s1_hits_0
    self.REG_3 <= self.REG_2
    io_resp_f3_0_predicted_pc_REG_valid <= io_resp_f2_0_predicted_pc_valid_0
    io_resp_f3_0_predicted_pc_REG_bits <= io_resp_f2_0_predicted_pc_bits_0
    io_resp_f3_0_is_br_REG <= io_resp_f2_0_is_br_0
    io_resp_f3_0_is_jal_REG <= io_resp_f2_0_is_jal_0
    self.REG_4 <= s1_is_jal_0
    self.REG_5 <= self.REG_4
    self.REG_6 <= s1_hits_1
    io_resp_f2_1_predicted_pc_REG_valid <= s1_resp_1_valid
    io_resp_f2_1_predicted_pc_REG_bits <= mux(mux(s1_hit_ohs_1_0, _btb_0_R0_data[14], _btb_1_R0_data[14]), _ebtb_R0_data, ((s1_pc + cat(_GEN_9[12].replicate(27), _GEN_9)).resize(40) + lit(2, width: 40)).resize(40))
    io_resp_f2_1_is_br_REG <= (s1_resp_1_valid & _GEN_10)
    io_resp_f2_1_is_jal_REG <= s1_is_jal_1
    self.REG_7 <= s1_is_jal_1
    self.REG_8 <= s1_hits_1
    self.REG_9 <= self.REG_8
    io_resp_f3_1_predicted_pc_REG_valid <= io_resp_f2_1_predicted_pc_valid_0
    io_resp_f3_1_predicted_pc_REG_bits <= io_resp_f2_1_predicted_pc_bits_0
    io_resp_f3_1_is_br_REG <= io_resp_f2_1_is_br_0
    io_resp_f3_1_is_jal_REG <= io_resp_f2_1_is_jal_0
    self.REG_10 <= s1_is_jal_1
    self.REG_11 <= self.REG_10
    self.REG_12 <= s1_hits_2
    io_resp_f2_2_predicted_pc_REG_valid <= s1_resp_2_valid
    io_resp_f2_2_predicted_pc_REG_bits <= mux(mux(s1_hit_ohs_2_0, _btb_0_R0_data[28], _btb_1_R0_data[28]), _ebtb_R0_data, ((s1_pc + cat(_GEN_11[12].replicate(27), _GEN_11)).resize(40) + lit(4, width: 40)).resize(40))
    io_resp_f2_2_is_br_REG <= (s1_resp_2_valid & _GEN_12)
    io_resp_f2_2_is_jal_REG <= s1_is_jal_2
    self.REG_13 <= s1_is_jal_2
    self.REG_14 <= s1_hits_2
    self.REG_15 <= self.REG_14
    io_resp_f3_2_predicted_pc_REG_valid <= io_resp_f2_2_predicted_pc_valid_0
    io_resp_f3_2_predicted_pc_REG_bits <= io_resp_f2_2_predicted_pc_bits_0
    io_resp_f3_2_is_br_REG <= io_resp_f2_2_is_br_0
    io_resp_f3_2_is_jal_REG <= io_resp_f2_2_is_jal_0
    self.REG_16 <= s1_is_jal_2
    self.REG_17 <= self.REG_16
    self.REG_18 <= s1_hits_3
    io_resp_f2_3_predicted_pc_REG_valid <= s1_resp_3_valid
    io_resp_f2_3_predicted_pc_REG_bits <= mux(mux(s1_hit_ohs_3_0, _btb_0_R0_data[42], _btb_1_R0_data[42]), _ebtb_R0_data, ((s1_pc + cat(_GEN_13[12].replicate(27), _GEN_13)).resize(40) + lit(6, width: 40)).resize(40))
    io_resp_f2_3_is_br_REG <= (s1_resp_3_valid & _GEN_14)
    io_resp_f2_3_is_jal_REG <= s1_is_jal_3
    self.REG_19 <= s1_is_jal_3
    self.REG_20 <= s1_hits_3
    self.REG_21 <= self.REG_20
    io_resp_f3_3_predicted_pc_REG_valid <= io_resp_f2_3_predicted_pc_valid_0
    io_resp_f3_3_predicted_pc_REG_bits <= io_resp_f2_3_predicted_pc_bits_0
    io_resp_f3_3_is_br_REG <= io_resp_f2_3_is_br_0
    io_resp_f3_3_is_jal_REG <= io_resp_f2_3_is_jal_0
    self.REG_22 <= s1_is_jal_3
    self.REG_23 <= self.REG_22
    doing_reset <= mux(reset, lit(1, width: 1), ((reset_idx != lit(127, width: 7)) & doing_reset))
    reset_idx <= mux(reset, lit(0, width: 7), (reset_idx + cat(lit(0, width: 6), doing_reset)).resize(7))
  end

  behavior do
    io_resp_f2_0_predicted_pc_valid_0 <= mux(self.REG, io_resp_f2_0_predicted_pc_REG_valid, io_resp_in_0_f2_0_predicted_pc_valid)
    io_resp_f2_0_predicted_pc_bits_0 <= mux(self.REG, io_resp_f2_0_predicted_pc_REG_bits, io_resp_in_0_f2_0_predicted_pc_bits)
    io_resp_f2_0_is_br_0 <= mux(self.REG, io_resp_f2_0_is_br_REG, io_resp_in_0_f2_0_is_br)
    io_resp_f2_0_is_jal_0 <= mux(self.REG, io_resp_f2_0_is_jal_REG, io_resp_in_0_f2_0_is_jal)
    io_resp_f2_1_predicted_pc_valid_0 <= mux(self.REG_6, io_resp_f2_1_predicted_pc_REG_valid, io_resp_in_0_f2_1_predicted_pc_valid)
    io_resp_f2_1_predicted_pc_bits_0 <= mux(self.REG_6, io_resp_f2_1_predicted_pc_REG_bits, io_resp_in_0_f2_1_predicted_pc_bits)
    io_resp_f2_1_is_br_0 <= mux(self.REG_6, io_resp_f2_1_is_br_REG, io_resp_in_0_f2_1_is_br)
    io_resp_f2_1_is_jal_0 <= mux(self.REG_6, io_resp_f2_1_is_jal_REG, io_resp_in_0_f2_1_is_jal)
    io_resp_f2_2_predicted_pc_valid_0 <= mux(self.REG_12, io_resp_f2_2_predicted_pc_REG_valid, io_resp_in_0_f2_2_predicted_pc_valid)
    io_resp_f2_2_predicted_pc_bits_0 <= mux(self.REG_12, io_resp_f2_2_predicted_pc_REG_bits, io_resp_in_0_f2_2_predicted_pc_bits)
    io_resp_f2_2_is_br_0 <= mux(self.REG_12, io_resp_f2_2_is_br_REG, io_resp_in_0_f2_2_is_br)
    io_resp_f2_2_is_jal_0 <= mux(self.REG_12, io_resp_f2_2_is_jal_REG, io_resp_in_0_f2_2_is_jal)
    io_resp_f2_3_predicted_pc_valid_0 <= mux(self.REG_18, io_resp_f2_3_predicted_pc_REG_valid, io_resp_in_0_f2_3_predicted_pc_valid)
    io_resp_f2_3_predicted_pc_bits_0 <= mux(self.REG_18, io_resp_f2_3_predicted_pc_REG_bits, io_resp_in_0_f2_3_predicted_pc_bits)
    io_resp_f2_3_is_br_0 <= mux(self.REG_18, io_resp_f2_3_is_br_REG, io_resp_in_0_f2_3_is_br)
    io_resp_f2_3_is_jal_0 <= mux(self.REG_18, io_resp_f2_3_is_jal_REG, io_resp_in_0_f2_3_is_jal)
    __new_offset_value_t_5_1 = (s1_update_bits_pc + cat(lit(0, width: 37), s1_update_bits_cfi_idx_bits, lit(0, width: 1))).resize(40)
    _new_offset_value_T_5 <= (s1_update_bits_target - __new_offset_value_t_5_1)
    offset_is_extended <= (_new_offset_value_T_5.sgt(lit(0xfff, width: 40)) | _new_offset_value_T_5.slt(lit(0xfffffff000, width: 40)))
    _GEN <= cat(
      (s1_update_bits_is_mispredict_update | s1_update_bits_is_repair_update),
      s1_update_bits_btb_mispredicts
    )
    _s1_update_wbtb_mask_2 = (((s1_update_bits_cfi_idx_valid & s1_update_valid) & s1_update_bits_cfi_taken) & (_GEN == lit(0, width: 5)))
    s1_update_wbtb_mask <= ((lit(1, width: 4) << s1_update_bits_cfi_idx_bits) & _s1_update_wbtb_mask_2.replicate(4))
    btb_0_MPORT_en <= (doing_reset | (~s1_update_bits_meta[0]))
    btb_0_MPORT_addr <= mux(doing_reset, reset_idx, s1_update_idx[6..0])
    _GEN_0 <= cat(_new_offset_value_T_5[12..0], offset_is_extended)
    btb_0_MPORT_data_0 <= mux(doing_reset, lit(0, width: 14), _GEN_0)
    btb_0_MPORT_data_1 <= mux(doing_reset, lit(0, width: 14), _GEN_0)
    btb_0_MPORT_data_2 <= mux(doing_reset, lit(0, width: 14), _GEN_0)
    btb_0_MPORT_data_3 <= mux(doing_reset, lit(0, width: 14), _GEN_0)
    _GEN_1 <= mux(doing_reset, lit(15, width: 4), s1_update_wbtb_mask)
    _GEN_2 <= cat(
      s1_update_bits_br_mask[0],
      mux(s1_update_bits_btb_mispredicts[0], lit(0, width: 30), s1_update_idx[36..7])
    )
    _GEN_3 <= cat(
      s1_update_bits_br_mask[1],
      mux(s1_update_bits_btb_mispredicts[1], lit(0, width: 30), s1_update_idx[36..7])
    )
    _GEN_4 <= cat(
      s1_update_bits_br_mask[2],
      mux(s1_update_bits_btb_mispredicts[2], lit(0, width: 30), s1_update_idx[36..7])
    )
    _GEN_5 <= cat(
      s1_update_bits_br_mask[3],
      mux(s1_update_bits_btb_mispredicts[3], lit(0, width: 30), s1_update_idx[36..7])
    )
    meta_0_MPORT_1_data_0 <= mux(doing_reset, lit(0, width: 31), _GEN_2)
    meta_0_MPORT_1_data_1 <= mux(doing_reset, lit(0, width: 31), _GEN_3)
    meta_0_MPORT_1_data_2 <= mux(doing_reset, lit(0, width: 31), _GEN_4)
    meta_0_MPORT_1_data_3 <= mux(doing_reset, lit(0, width: 31), _GEN_5)
    __gen_6_3 = ((s1_update_valid & (_GEN == lit(0, width: 5))).replicate(4) | (s1_update_valid.replicate(4) & s1_update_bits_btb_mispredicts))
    _GEN_6 <= mux(doing_reset, lit(15, width: 4), ((s1_update_wbtb_mask | s1_update_bits_br_mask) & __gen_6_3))
    btb_1_MPORT_2_en <= (doing_reset | s1_update_bits_meta[0])
    btb_1_MPORT_2_data_0 <= mux(doing_reset, lit(0, width: 14), _GEN_0)
    btb_1_MPORT_2_data_1 <= mux(doing_reset, lit(0, width: 14), _GEN_0)
    btb_1_MPORT_2_data_2 <= mux(doing_reset, lit(0, width: 14), _GEN_0)
    btb_1_MPORT_2_data_3 <= mux(doing_reset, lit(0, width: 14), _GEN_0)
    meta_1_MPORT_3_data_0 <= mux(doing_reset, lit(0, width: 31), _GEN_2)
    meta_1_MPORT_3_data_1 <= mux(doing_reset, lit(0, width: 31), _GEN_3)
    meta_1_MPORT_3_data_2 <= mux(doing_reset, lit(0, width: 31), _GEN_4)
    meta_1_MPORT_3_data_3 <= mux(doing_reset, lit(0, width: 31), _GEN_5)
    s1_hit_ohs_0_0 <= (_meta_0_R0_data[29..0] == s1_idx[36..7])
    s1_hit_ohs_1_0 <= (_meta_0_R0_data[60..31] == s1_idx[36..7])
    s1_hit_ohs_2_0 <= (_meta_0_R0_data[91..62] == s1_idx[36..7])
    s1_hit_ohs_3_0 <= (_meta_0_R0_data[122..93] == s1_idx[36..7])
    s1_hits_0 <= (s1_hit_ohs_0_0 | (_meta_1_R0_data[29..0] == s1_idx[36..7]))
    s1_hits_1 <= (s1_hit_ohs_1_0 | (_meta_1_R0_data[60..31] == s1_idx[36..7]))
    s1_hits_2 <= (s1_hit_ohs_2_0 | (_meta_1_R0_data[91..62] == s1_idx[36..7]))
    s1_hits_3 <= (s1_hit_ohs_3_0 | (_meta_1_R0_data[122..93] == s1_idx[36..7]))
    s1_resp_0_valid <= (((~doing_reset) & s1_valid) & s1_hits_0)
    _GEN_7 <= mux(s1_hit_ohs_0_0, _btb_0_R0_data[13..1], _btb_1_R0_data[13..1])
    _GEN_8 <= mux(s1_hit_ohs_0_0, _meta_0_R0_data[30], _meta_1_R0_data[30])
    s1_is_jal_0 <= (s1_resp_0_valid & (~_GEN_8))
    s1_resp_1_valid <= (((~doing_reset) & s1_valid) & s1_hits_1)
    _GEN_9 <= mux(s1_hit_ohs_1_0, _btb_0_R0_data[27..15], _btb_1_R0_data[27..15])
    _GEN_10 <= mux(s1_hit_ohs_1_0, _meta_0_R0_data[61], _meta_1_R0_data[61])
    s1_is_jal_1 <= (s1_resp_1_valid & (~_GEN_10))
    s1_resp_2_valid <= (((~doing_reset) & s1_valid) & s1_hits_2)
    _GEN_11 <= mux(s1_hit_ohs_2_0, _btb_0_R0_data[41..29], _btb_1_R0_data[41..29])
    _GEN_12 <= mux(s1_hit_ohs_2_0, _meta_0_R0_data[92], _meta_1_R0_data[92])
    s1_is_jal_2 <= (s1_resp_2_valid & (~_GEN_12))
    s1_resp_3_valid <= (((~doing_reset) & s1_valid) & s1_hits_3)
    _GEN_13 <= mux(s1_hit_ohs_3_0, _btb_0_R0_data[55..43], _btb_1_R0_data[55..43])
    _GEN_14 <= mux(s1_hit_ohs_3_0, _meta_0_R0_data[123], _meta_1_R0_data[123])
    s1_is_jal_3 <= (s1_resp_3_valid & (~_GEN_14))
    _alloc_way_4 = ((((((s1_idx[7] ^ s1_idx[8]) ^ s1_idx[9]) ^ s1_idx[10]) ^ s1_idx[11]) ^ s1_idx[12]) ^ s1_idx[13])
    _alloc_way_5 = ((((((_alloc_way_4 ^ s1_idx[14]) ^ s1_idx[15]) ^ s1_idx[16]) ^ s1_idx[17]) ^ s1_idx[18]) ^ s1_idx[19])
    _alloc_way_6 = ((((((_alloc_way_5 ^ s1_idx[20]) ^ s1_idx[21]) ^ s1_idx[22]) ^ s1_idx[23]) ^ s1_idx[24]) ^ s1_idx[25])
    _alloc_way_7 = ((((((_alloc_way_6 ^ s1_idx[26]) ^ s1_idx[27]) ^ s1_idx[28]) ^ s1_idx[29]) ^ s1_idx[30]) ^ s1_idx[31])
    _alloc_way_8 = ((((((_alloc_way_7 ^ s1_idx[32]) ^ s1_idx[33]) ^ s1_idx[34]) ^ s1_idx[35]) ^ s1_idx[36]) ^ _meta_0_R0_data[0])
    _alloc_way_9 = ((((_alloc_way_8 ^ _meta_0_R0_data[1]) ^ _meta_0_R0_data[2]) ^ _meta_0_R0_data[3]) ^ _meta_0_R0_data[4])
    _alloc_way_10 = ((((_alloc_way_9 ^ _meta_0_R0_data[5]) ^ _meta_0_R0_data[6]) ^ _meta_0_R0_data[7]) ^ _meta_0_R0_data[8])
    _alloc_way_11 = ((((_alloc_way_10 ^ _meta_0_R0_data[9]) ^ _meta_0_R0_data[10]) ^ _meta_0_R0_data[11]) ^ _meta_0_R0_data[12])
    _alloc_way_12 = ((((_alloc_way_11 ^ _meta_0_R0_data[13]) ^ _meta_0_R0_data[14]) ^ _meta_0_R0_data[15]) ^ _meta_0_R0_data[16])
    _alloc_way_13 = ((((_alloc_way_12 ^ _meta_0_R0_data[17]) ^ _meta_0_R0_data[18]) ^ _meta_0_R0_data[19]) ^ _meta_0_R0_data[20])
    _alloc_way_14 = ((((_alloc_way_13 ^ _meta_0_R0_data[21]) ^ _meta_0_R0_data[22]) ^ _meta_0_R0_data[23]) ^ _meta_0_R0_data[24])
    _alloc_way_15 = ((((_alloc_way_14 ^ _meta_0_R0_data[25]) ^ _meta_0_R0_data[26]) ^ _meta_0_R0_data[27]) ^ _meta_0_R0_data[28])
    _alloc_way_16 = ((((_alloc_way_15 ^ _meta_0_R0_data[29]) ^ _meta_0_R0_data[31]) ^ _meta_0_R0_data[32]) ^ _meta_0_R0_data[33])
    _alloc_way_17 = ((((_alloc_way_16 ^ _meta_0_R0_data[34]) ^ _meta_0_R0_data[35]) ^ _meta_0_R0_data[36]) ^ _meta_0_R0_data[37])
    _alloc_way_18 = ((((_alloc_way_17 ^ _meta_0_R0_data[38]) ^ _meta_0_R0_data[39]) ^ _meta_0_R0_data[40]) ^ _meta_0_R0_data[41])
    _alloc_way_19 = ((((_alloc_way_18 ^ _meta_0_R0_data[42]) ^ _meta_0_R0_data[43]) ^ _meta_0_R0_data[44]) ^ _meta_0_R0_data[45])
    _alloc_way_20 = ((((_alloc_way_19 ^ _meta_0_R0_data[46]) ^ _meta_0_R0_data[47]) ^ _meta_0_R0_data[48]) ^ _meta_0_R0_data[49])
    _alloc_way_21 = ((((_alloc_way_20 ^ _meta_0_R0_data[50]) ^ _meta_0_R0_data[51]) ^ _meta_0_R0_data[52]) ^ _meta_0_R0_data[53])
    _alloc_way_22 = ((((_alloc_way_21 ^ _meta_0_R0_data[54]) ^ _meta_0_R0_data[55]) ^ _meta_0_R0_data[56]) ^ _meta_0_R0_data[57])
    _alloc_way_23 = ((((_alloc_way_22 ^ _meta_0_R0_data[58]) ^ _meta_0_R0_data[59]) ^ _meta_0_R0_data[60]) ^ _meta_0_R0_data[62])
    _alloc_way_24 = ((((_alloc_way_23 ^ _meta_0_R0_data[63]) ^ _meta_0_R0_data[64]) ^ _meta_0_R0_data[65]) ^ _meta_0_R0_data[66])
    _alloc_way_25 = ((((_alloc_way_24 ^ _meta_0_R0_data[67]) ^ _meta_0_R0_data[68]) ^ _meta_0_R0_data[69]) ^ _meta_0_R0_data[70])
    _alloc_way_26 = ((((_alloc_way_25 ^ _meta_0_R0_data[71]) ^ _meta_0_R0_data[72]) ^ _meta_0_R0_data[73]) ^ _meta_0_R0_data[74])
    _alloc_way_27 = ((((_alloc_way_26 ^ _meta_0_R0_data[75]) ^ _meta_0_R0_data[76]) ^ _meta_0_R0_data[77]) ^ _meta_0_R0_data[78])
    _alloc_way_28 = ((((_alloc_way_27 ^ _meta_0_R0_data[79]) ^ _meta_0_R0_data[80]) ^ _meta_0_R0_data[81]) ^ _meta_0_R0_data[82])
    _alloc_way_29 = ((((_alloc_way_28 ^ _meta_0_R0_data[83]) ^ _meta_0_R0_data[84]) ^ _meta_0_R0_data[85]) ^ _meta_0_R0_data[86])
    _alloc_way_30 = ((((_alloc_way_29 ^ _meta_0_R0_data[87]) ^ _meta_0_R0_data[88]) ^ _meta_0_R0_data[89]) ^ _meta_0_R0_data[90])
    _alloc_way_31 = ((((_alloc_way_30 ^ _meta_0_R0_data[91]) ^ _meta_0_R0_data[93]) ^ _meta_0_R0_data[94]) ^ _meta_0_R0_data[95])
    _alloc_way_32 = ((((_alloc_way_31 ^ _meta_0_R0_data[96]) ^ _meta_0_R0_data[97]) ^ _meta_0_R0_data[98]) ^ _meta_0_R0_data[99])
    _alloc_way_33 = ((((_alloc_way_32 ^ _meta_0_R0_data[100]) ^ _meta_0_R0_data[101]) ^ _meta_0_R0_data[102]) ^ _meta_0_R0_data[103])
    _alloc_way_34 = ((((_alloc_way_33 ^ _meta_0_R0_data[104]) ^ _meta_0_R0_data[105]) ^ _meta_0_R0_data[106]) ^ _meta_0_R0_data[107])
    _alloc_way_35 = ((((_alloc_way_34 ^ _meta_0_R0_data[108]) ^ _meta_0_R0_data[109]) ^ _meta_0_R0_data[110]) ^ _meta_0_R0_data[111])
    _alloc_way_36 = ((((_alloc_way_35 ^ _meta_0_R0_data[112]) ^ _meta_0_R0_data[113]) ^ _meta_0_R0_data[114]) ^ _meta_0_R0_data[115])
    _alloc_way_37 = ((((_alloc_way_36 ^ _meta_0_R0_data[116]) ^ _meta_0_R0_data[117]) ^ _meta_0_R0_data[118]) ^ _meta_0_R0_data[119])
    _alloc_way_38 = ((((_alloc_way_37 ^ _meta_0_R0_data[120]) ^ _meta_0_R0_data[121]) ^ _meta_0_R0_data[122]) ^ _meta_1_R0_data[0])
    _alloc_way_39 = ((((_alloc_way_38 ^ _meta_1_R0_data[1]) ^ _meta_1_R0_data[2]) ^ _meta_1_R0_data[3]) ^ _meta_1_R0_data[4])
    _alloc_way_40 = ((((_alloc_way_39 ^ _meta_1_R0_data[5]) ^ _meta_1_R0_data[6]) ^ _meta_1_R0_data[7]) ^ _meta_1_R0_data[8])
    _alloc_way_41 = ((((_alloc_way_40 ^ _meta_1_R0_data[9]) ^ _meta_1_R0_data[10]) ^ _meta_1_R0_data[11]) ^ _meta_1_R0_data[12])
    _alloc_way_42 = ((((_alloc_way_41 ^ _meta_1_R0_data[13]) ^ _meta_1_R0_data[14]) ^ _meta_1_R0_data[15]) ^ _meta_1_R0_data[16])
    _alloc_way_43 = ((((_alloc_way_42 ^ _meta_1_R0_data[17]) ^ _meta_1_R0_data[18]) ^ _meta_1_R0_data[19]) ^ _meta_1_R0_data[20])
    _alloc_way_44 = ((((_alloc_way_43 ^ _meta_1_R0_data[21]) ^ _meta_1_R0_data[22]) ^ _meta_1_R0_data[23]) ^ _meta_1_R0_data[24])
    _alloc_way_45 = ((((_alloc_way_44 ^ _meta_1_R0_data[25]) ^ _meta_1_R0_data[26]) ^ _meta_1_R0_data[27]) ^ _meta_1_R0_data[28])
    _alloc_way_46 = ((((_alloc_way_45 ^ _meta_1_R0_data[29]) ^ _meta_1_R0_data[31]) ^ _meta_1_R0_data[32]) ^ _meta_1_R0_data[33])
    _alloc_way_47 = ((((_alloc_way_46 ^ _meta_1_R0_data[34]) ^ _meta_1_R0_data[35]) ^ _meta_1_R0_data[36]) ^ _meta_1_R0_data[37])
    _alloc_way_48 = ((((_alloc_way_47 ^ _meta_1_R0_data[38]) ^ _meta_1_R0_data[39]) ^ _meta_1_R0_data[40]) ^ _meta_1_R0_data[41])
    _alloc_way_49 = ((((_alloc_way_48 ^ _meta_1_R0_data[42]) ^ _meta_1_R0_data[43]) ^ _meta_1_R0_data[44]) ^ _meta_1_R0_data[45])
    _alloc_way_50 = ((((_alloc_way_49 ^ _meta_1_R0_data[46]) ^ _meta_1_R0_data[47]) ^ _meta_1_R0_data[48]) ^ _meta_1_R0_data[49])
    _alloc_way_51 = ((((_alloc_way_50 ^ _meta_1_R0_data[50]) ^ _meta_1_R0_data[51]) ^ _meta_1_R0_data[52]) ^ _meta_1_R0_data[53])
    _alloc_way_52 = ((((_alloc_way_51 ^ _meta_1_R0_data[54]) ^ _meta_1_R0_data[55]) ^ _meta_1_R0_data[56]) ^ _meta_1_R0_data[57])
    _alloc_way_53 = ((((_alloc_way_52 ^ _meta_1_R0_data[58]) ^ _meta_1_R0_data[59]) ^ _meta_1_R0_data[60]) ^ _meta_1_R0_data[62])
    _alloc_way_54 = ((((_alloc_way_53 ^ _meta_1_R0_data[63]) ^ _meta_1_R0_data[64]) ^ _meta_1_R0_data[65]) ^ _meta_1_R0_data[66])
    _alloc_way_55 = ((((_alloc_way_54 ^ _meta_1_R0_data[67]) ^ _meta_1_R0_data[68]) ^ _meta_1_R0_data[69]) ^ _meta_1_R0_data[70])
    _alloc_way_56 = ((((_alloc_way_55 ^ _meta_1_R0_data[71]) ^ _meta_1_R0_data[72]) ^ _meta_1_R0_data[73]) ^ _meta_1_R0_data[74])
    _alloc_way_57 = ((((_alloc_way_56 ^ _meta_1_R0_data[75]) ^ _meta_1_R0_data[76]) ^ _meta_1_R0_data[77]) ^ _meta_1_R0_data[78])
    _alloc_way_58 = ((((_alloc_way_57 ^ _meta_1_R0_data[79]) ^ _meta_1_R0_data[80]) ^ _meta_1_R0_data[81]) ^ _meta_1_R0_data[82])
    _alloc_way_59 = ((((_alloc_way_58 ^ _meta_1_R0_data[83]) ^ _meta_1_R0_data[84]) ^ _meta_1_R0_data[85]) ^ _meta_1_R0_data[86])
    _alloc_way_60 = ((((_alloc_way_59 ^ _meta_1_R0_data[87]) ^ _meta_1_R0_data[88]) ^ _meta_1_R0_data[89]) ^ _meta_1_R0_data[90])
    _alloc_way_61 = ((((_alloc_way_60 ^ _meta_1_R0_data[91]) ^ _meta_1_R0_data[93]) ^ _meta_1_R0_data[94]) ^ _meta_1_R0_data[95])
    _alloc_way_62 = ((((_alloc_way_61 ^ _meta_1_R0_data[96]) ^ _meta_1_R0_data[97]) ^ _meta_1_R0_data[98]) ^ _meta_1_R0_data[99])
    _alloc_way_63 = ((((_alloc_way_62 ^ _meta_1_R0_data[100]) ^ _meta_1_R0_data[101]) ^ _meta_1_R0_data[102]) ^ _meta_1_R0_data[103])
    _alloc_way_64 = ((((_alloc_way_63 ^ _meta_1_R0_data[104]) ^ _meta_1_R0_data[105]) ^ _meta_1_R0_data[106]) ^ _meta_1_R0_data[107])
    _alloc_way_65 = ((((_alloc_way_64 ^ _meta_1_R0_data[108]) ^ _meta_1_R0_data[109]) ^ _meta_1_R0_data[110]) ^ _meta_1_R0_data[111])
    _alloc_way_66 = ((((_alloc_way_65 ^ _meta_1_R0_data[112]) ^ _meta_1_R0_data[113]) ^ _meta_1_R0_data[114]) ^ _meta_1_R0_data[115])
    _alloc_way_67 = ((((_alloc_way_66 ^ _meta_1_R0_data[116]) ^ _meta_1_R0_data[117]) ^ _meta_1_R0_data[118]) ^ _meta_1_R0_data[119])
    alloc_way <= (((_alloc_way_67 ^ _meta_1_R0_data[120]) ^ _meta_1_R0_data[121]) ^ _meta_1_R0_data[122])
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
    io_resp_f2_0_taken <= ((self.REG & self.REG_1) | io_resp_in_0_f2_0_taken)
    io_resp_f2_0_is_br <= io_resp_f2_0_is_br_0
    io_resp_f2_0_is_jal <= io_resp_f2_0_is_jal_0
    io_resp_f2_0_predicted_pc_valid <= io_resp_f2_0_predicted_pc_valid_0
    io_resp_f2_0_predicted_pc_bits <= io_resp_f2_0_predicted_pc_bits_0
    io_resp_f2_1_taken <= ((self.REG_6 & self.REG_7) | io_resp_in_0_f2_1_taken)
    io_resp_f2_1_is_br <= io_resp_f2_1_is_br_0
    io_resp_f2_1_is_jal <= io_resp_f2_1_is_jal_0
    io_resp_f2_1_predicted_pc_valid <= io_resp_f2_1_predicted_pc_valid_0
    io_resp_f2_1_predicted_pc_bits <= io_resp_f2_1_predicted_pc_bits_0
    io_resp_f2_2_taken <= ((self.REG_12 & self.REG_13) | io_resp_in_0_f2_2_taken)
    io_resp_f2_2_is_br <= io_resp_f2_2_is_br_0
    io_resp_f2_2_is_jal <= io_resp_f2_2_is_jal_0
    io_resp_f2_2_predicted_pc_valid <= io_resp_f2_2_predicted_pc_valid_0
    io_resp_f2_2_predicted_pc_bits <= io_resp_f2_2_predicted_pc_bits_0
    io_resp_f2_3_taken <= ((self.REG_18 & self.REG_19) | io_resp_in_0_f2_3_taken)
    io_resp_f2_3_is_br <= io_resp_f2_3_is_br_0
    io_resp_f2_3_is_jal <= io_resp_f2_3_is_jal_0
    io_resp_f2_3_predicted_pc_valid <= io_resp_f2_3_predicted_pc_valid_0
    io_resp_f2_3_predicted_pc_bits <= io_resp_f2_3_predicted_pc_bits_0
    io_resp_f3_0_taken <= ((self.REG_3 & self.REG_5) | io_resp_in_0_f3_0_taken)
    io_resp_f3_0_is_br <= mux(self.REG_3, io_resp_f3_0_is_br_REG, io_resp_in_0_f3_0_is_br)
    io_resp_f3_0_is_jal <= mux(self.REG_3, io_resp_f3_0_is_jal_REG, io_resp_in_0_f3_0_is_jal)
    io_resp_f3_0_predicted_pc_valid <= mux(self.REG_3, io_resp_f3_0_predicted_pc_REG_valid, io_resp_in_0_f3_0_predicted_pc_valid)
    io_resp_f3_0_predicted_pc_bits <= mux(self.REG_3, io_resp_f3_0_predicted_pc_REG_bits, io_resp_in_0_f3_0_predicted_pc_bits)
    io_resp_f3_1_taken <= ((self.REG_9 & self.REG_11) | io_resp_in_0_f3_1_taken)
    io_resp_f3_1_is_br <= mux(self.REG_9, io_resp_f3_1_is_br_REG, io_resp_in_0_f3_1_is_br)
    io_resp_f3_1_is_jal <= mux(self.REG_9, io_resp_f3_1_is_jal_REG, io_resp_in_0_f3_1_is_jal)
    io_resp_f3_1_predicted_pc_valid <= mux(self.REG_9, io_resp_f3_1_predicted_pc_REG_valid, io_resp_in_0_f3_1_predicted_pc_valid)
    io_resp_f3_1_predicted_pc_bits <= mux(self.REG_9, io_resp_f3_1_predicted_pc_REG_bits, io_resp_in_0_f3_1_predicted_pc_bits)
    io_resp_f3_2_taken <= ((self.REG_15 & self.REG_17) | io_resp_in_0_f3_2_taken)
    io_resp_f3_2_is_br <= mux(self.REG_15, io_resp_f3_2_is_br_REG, io_resp_in_0_f3_2_is_br)
    io_resp_f3_2_is_jal <= mux(self.REG_15, io_resp_f3_2_is_jal_REG, io_resp_in_0_f3_2_is_jal)
    io_resp_f3_2_predicted_pc_valid <= mux(self.REG_15, io_resp_f3_2_predicted_pc_REG_valid, io_resp_in_0_f3_2_predicted_pc_valid)
    io_resp_f3_2_predicted_pc_bits <= mux(self.REG_15, io_resp_f3_2_predicted_pc_REG_bits, io_resp_in_0_f3_2_predicted_pc_bits)
    io_resp_f3_3_taken <= ((self.REG_21 & self.REG_23) | io_resp_in_0_f3_3_taken)
    io_resp_f3_3_is_br <= mux(self.REG_21, io_resp_f3_3_is_br_REG, io_resp_in_0_f3_3_is_br)
    io_resp_f3_3_is_jal <= mux(self.REG_21, io_resp_f3_3_is_jal_REG, io_resp_in_0_f3_3_is_jal)
    io_resp_f3_3_predicted_pc_valid <= mux(self.REG_21, io_resp_f3_3_predicted_pc_REG_valid, io_resp_in_0_f3_3_predicted_pc_valid)
    io_resp_f3_3_predicted_pc_bits <= mux(self.REG_21, io_resp_f3_3_predicted_pc_REG_bits, io_resp_in_0_f3_3_predicted_pc_bits)
    io_f3_meta <= cat(lit(0, width: 119), f3_meta_write_way)
    meta_0_R0_addr <= io_f0_pc[9..3]
    meta_0_W0_data <= cat(meta_0_MPORT_1_data_3, meta_0_MPORT_1_data_2, meta_0_MPORT_1_data_1, meta_0_MPORT_1_data_0)
    meta_1_R0_addr <= io_f0_pc[9..3]
    meta_1_W0_data <= cat(meta_1_MPORT_3_data_3, meta_1_MPORT_3_data_2, meta_1_MPORT_3_data_1, meta_1_MPORT_3_data_0)
    btb_0_R0_addr <= io_f0_pc[9..3]
    btb_0_W0_data <= cat(btb_0_MPORT_data_3, btb_0_MPORT_data_2, btb_0_MPORT_data_1, btb_0_MPORT_data_0)
    btb_1_R0_addr <= io_f0_pc[9..3]
    btb_1_W0_data <= cat(btb_1_MPORT_2_data_3, btb_1_MPORT_2_data_2, btb_1_MPORT_2_data_1, btb_1_MPORT_2_data_0)
    ebtb_R0_addr <= io_f0_pc[9..3]
    ebtb_W0_addr <= s1_update_idx[6..0]
    ebtb_W0_en <= (reduce_or(s1_update_wbtb_mask) & offset_is_extended)
  end
end

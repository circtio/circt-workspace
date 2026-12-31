# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BranchMaskGenerationLogic.sv:46 (fixed configuration)
class BranchMaskGenerationLogic < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BranchMaskGenerationLogic"
  end

  input :clock
  input :reset
  input :io_is_branch_0
  input :io_will_fire_0
  output :io_br_tag_0, width: 3
  output :io_br_mask_0, width: 8
  output :io_is_full_0
  input :io_brupdate_b1_resolve_mask, width: 8
  input :io_brupdate_b2_uop_br_mask, width: 8
  input :io_brupdate_b2_mispredict
  input :io_flush_pipeline

  wire :branch_mask, width: 8

  sequential clock: :clock do
    _branch_mask_1 = mux(branch_mask[5], mux(branch_mask[6], cat((~branch_mask[7]), lit(0, width: 7)), lit(64, width: 8)), lit(32, width: 8))
    _branch_mask_2 = mux(branch_mask[2], mux(branch_mask[3], mux(branch_mask[4], _branch_mask_1, lit(16, width: 8)), lit(8, width: 8)), lit(4, width: 8))
    _branch_mask_3 = (io_will_fire_0.replicate(8) & mux(branch_mask[0], mux(branch_mask[1], _branch_mask_2, lit(2, width: 8)), lit(1, width: 8)))
    _branch_mask_4 = (((_branch_mask_3 | branch_mask) & (~io_brupdate_b1_resolve_mask)) & mux(io_brupdate_b2_mispredict, io_brupdate_b2_uop_br_mask, lit(255, width: 8)))
    branch_mask <= mux(reset, lit(0, width: 8), mux(io_flush_pipeline, lit(0, width: 8), _branch_mask_4))
  end

  behavior do
    _io_br_tag_0_5 = mux(branch_mask[5], mux(branch_mask[6], (~branch_mask[7]).replicate(3), lit(6, width: 3)), lit(5, width: 3))
    _io_br_tag_0_6 = mux(branch_mask[2], mux(branch_mask[3], mux(branch_mask[4], _io_br_tag_0_5, lit(4, width: 3)), lit(3, width: 3)), lit(2, width: 3))
    io_br_tag_0 <= mux(branch_mask[0], mux(branch_mask[1], _io_br_tag_0_6, lit(1, width: 3)), lit(0, width: 3))
    io_br_mask_0 <= (branch_mask & (~io_brupdate_b1_resolve_mask))
    io_is_full_0 <= (reduce_and(branch_mask) & io_is_branch_0)
  end
end

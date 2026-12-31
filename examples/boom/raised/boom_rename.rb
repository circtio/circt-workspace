# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# BoomRename.v:368 (fixed configuration)
class BoomRename < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "BoomRename"
  end

  input :clock
  input :reset
  input :branch
  input :flush
  input :resolved, width: 8
  input :keep, width: 8
  input :recover
  input :bad_tag, width: 3
  input :request
  input :release_valid
  input :released, width: 6
  input :src1, width: 6
  input :src2, width: 6
  input :wb0, width: 6
  input :wb1, width: 6
  input :wb2, width: 6
  input :writeback, width: 3
  output :tag, width: 3
  output :mask, width: 8
  output :full
  output :available
  output :dest, width: 6
  output :busy1
  output :busy2

  wire :take_branch
  wire :allocate
  wire :free_list_io_debug_pipeline_empty
  wire :busy_io_wb_valids_0
  wire :busy_io_wb_valids_1
  wire :busy_io_wb_valids_2

  instance :branches, BranchMaskGenerationLogic
  port :clock => [:branches, :clock]
  port :reset => [:branches, :reset]
  port :branch => [:branches, :io_is_branch_0]
  port :take_branch => [:branches, :io_will_fire_0]
  port [:branches, :io_br_tag_0] => :tag
  port [:branches, :io_br_mask_0] => :mask
  port [:branches, :io_is_full_0] => :full
  port :resolved => [:branches, :io_brupdate_b1_resolve_mask]
  port :keep => [:branches, :io_brupdate_b2_uop_br_mask]
  port :recover => [:branches, :io_brupdate_b2_mispredict]
  port :flush => [:branches, :io_flush_pipeline]

  instance :free_list, RenameFreeList
  port :clock => [:free_list, :clock]
  port :reset => [:free_list, :reset]
  port :allocate => [:free_list, :io_reqs_0]
  port [:free_list, :io_alloc_pregs_0_valid] => :available
  port [:free_list, :io_alloc_pregs_0_bits] => :dest
  port :release_valid => [:free_list, :io_dealloc_pregs_0_valid]
  port :released => [:free_list, :io_dealloc_pregs_0_bits]
  port :take_branch => [:free_list, :io_ren_br_tags_0_valid]
  port :tag => [:free_list, :io_ren_br_tags_0_bits]
  port :bad_tag => [:free_list, :io_brupdate_b2_uop_br_tag]
  port :recover => [:free_list, :io_brupdate_b2_mispredict]
  port :free_list_io_debug_pipeline_empty => [:free_list, :io_debug_pipeline_empty]

  instance :busy, RenameBusyTable
  port :clock => [:busy, :clock]
  port :reset => [:busy, :reset]
  port :dest => [:busy, :io_ren_uops_0_pdst]
  port :src1 => [:busy, :io_ren_uops_0_prs1]
  port :src2 => [:busy, :io_ren_uops_0_prs2]
  port [:busy, :io_busy_resps_0_prs1_busy] => :busy1
  port [:busy, :io_busy_resps_0_prs2_busy] => :busy2
  port :allocate => [:busy, :io_rebusy_reqs_0]
  port :wb0 => [:busy, :io_wb_pdsts_0]
  port :wb1 => [:busy, :io_wb_pdsts_1]
  port :wb2 => [:busy, :io_wb_pdsts_2]
  port :busy_io_wb_valids_0 => [:busy, :io_wb_valids_0]
  port :busy_io_wb_valids_1 => [:busy, :io_wb_valids_1]
  port :busy_io_wb_valids_2 => [:busy, :io_wb_valids_2]

  behavior do
    take_branch <= (branch & (~full))
    allocate <= (request & available)
    free_list_io_debug_pipeline_empty <= lit(0, width: 1)
    busy_io_wb_valids_0 <= writeback[0]
    busy_io_wb_valids_1 <= writeback[1]
    busy_io_wb_valids_2 <= writeback[2]
  end
end

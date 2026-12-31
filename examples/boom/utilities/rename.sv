// Small exercise circuit. Give each branch its current decode tag and
// checkpoint the free list on the same edge. In BoomTile these three units
// are connected by the original pipelined decode and rename stages.
module BoomRename(
  input clock, reset, branch, flush,
  input [7:0] resolved, keep,
  input recover, input [2:0] bad_tag,
  input request, release_valid, input [5:0] released,
  input [5:0] src1, src2, wb0, wb1, wb2,
  input [2:0] writeback,
  output [2:0] tag, output [7:0] mask, output full,
  output available, output [5:0] dest, output busy1, busy2
);
  wire take_branch = branch && !full;
  wire allocate = request && available;

  BranchMaskGenerationLogic branches(
    .clock(clock), .reset(reset), .io_is_branch_0(branch),
    .io_will_fire_0(take_branch), .io_br_tag_0(tag), .io_br_mask_0(mask), .io_is_full_0(full),
    .io_brupdate_b1_resolve_mask(resolved), .io_brupdate_b2_uop_br_mask(keep),
    .io_brupdate_b2_mispredict(recover), .io_flush_pipeline(flush)
  );

  RenameFreeList free_list(
    .clock(clock), .reset(reset), .io_reqs_0(allocate),
    .io_alloc_pregs_0_valid(available), .io_alloc_pregs_0_bits(dest),
    .io_dealloc_pregs_0_valid(release_valid), .io_dealloc_pregs_0_bits(released),
    .io_ren_br_tags_0_valid(take_branch), .io_ren_br_tags_0_bits(tag),
    .io_brupdate_b2_uop_br_tag(bad_tag), .io_brupdate_b2_mispredict(recover),
    .io_debug_pipeline_empty(1'b0)
  );

  RenameBusyTable busy(
    .clock(clock), .reset(reset), .io_ren_uops_0_pdst(dest),
    .io_ren_uops_0_prs1(src1), .io_ren_uops_0_prs2(src2),
    .io_busy_resps_0_prs1_busy(busy1), .io_busy_resps_0_prs2_busy(busy2),
    .io_rebusy_reqs_0(allocate),
    .io_wb_pdsts_0(wb0), .io_wb_pdsts_1(wb1), .io_wb_pdsts_2(wb2),
    .io_wb_valids_0(writeback[0]), .io_wb_valids_1(writeback[1]), .io_wb_valids_2(writeback[2])
  );
endmodule

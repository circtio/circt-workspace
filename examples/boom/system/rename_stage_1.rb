# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RenameStage_1.sv:64 (fixed configuration)
class RenameStage1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "RenameStage_1"
  end

  input :clock
  input :reset
  output :io_ren_stalls_0
  input :io_kill
  input :io_dec_uops_0_is_br
  input :io_dec_uops_0_is_jalr
  input :io_dec_uops_0_is_sfb
  input :io_dec_uops_0_br_tag, width: 3
  input :io_dec_uops_0_ldst, width: 6
  input :io_dec_uops_0_lrs1, width: 6
  input :io_dec_uops_0_lrs2, width: 6
  input :io_dec_uops_0_lrs3, width: 6
  input :io_dec_uops_0_ldst_val
  input :io_dec_uops_0_dst_rtype, width: 2
  input :io_dec_uops_0_lrs1_rtype, width: 2
  input :io_dec_uops_0_lrs2_rtype, width: 2
  input :io_dec_uops_0_frs3_en
  output :io_ren2_uops_0_pdst, width: 6
  output :io_ren2_uops_0_prs1, width: 6
  output :io_ren2_uops_0_prs2, width: 6
  output :io_ren2_uops_0_prs3, width: 6
  output :io_ren2_uops_0_prs1_busy
  output :io_ren2_uops_0_prs2_busy
  output :io_ren2_uops_0_prs3_busy
  output :io_ren2_uops_0_stale_pdst, width: 6
  input :io_brupdate_b2_uop_br_tag, width: 3
  input :io_brupdate_b2_mispredict
  input :io_dis_fire_0
  input :io_dis_ready
  input :io_wakeups_0_valid
  input :io_wakeups_0_bits_uop_pdst, width: 6
  input :io_wakeups_0_bits_uop_dst_rtype, width: 2
  input :io_wakeups_1_valid
  input :io_wakeups_1_bits_uop_pdst, width: 6
  input :io_wakeups_1_bits_uop_dst_rtype, width: 2
  input :io_com_valids_0
  input :io_com_uops_0_pdst, width: 6
  input :io_com_uops_0_stale_pdst, width: 6
  input :io_com_uops_0_ldst, width: 6
  input :io_com_uops_0_ldst_val
  input :io_com_uops_0_dst_rtype, width: 2
  input :io_rbk_valids_0
  input :io_rollback
  input :io_debug_rob_empty

  wire :_busytable_io_busy_resps_0_prs1_busy
  wire :_busytable_io_busy_resps_0_prs2_busy
  wire :_busytable_io_busy_resps_0_prs3_busy
  wire :_freelist_io_alloc_pregs_0_valid
  wire :_freelist_io_alloc_pregs_0_bits, width: 6
  wire :_maptable_io_map_resps_0_prs1, width: 6
  wire :_maptable_io_map_resps_0_prs2, width: 6
  wire :_maptable_io_map_resps_0_prs3, width: 6
  wire :_maptable_io_map_resps_0_stale_pdst, width: 6
  wire :r_uop_is_br
  wire :r_uop_is_jalr
  wire :r_uop_is_sfb
  wire :r_uop_br_tag, width: 3
  wire :r_uop_prs1, width: 6
  wire :r_uop_prs2, width: 6
  wire :r_uop_prs3, width: 6
  wire :r_uop_stale_pdst, width: 6
  wire :r_uop_ldst, width: 6
  wire :r_uop_lrs1, width: 6
  wire :r_uop_lrs2, width: 6
  wire :r_uop_lrs3, width: 6
  wire :r_uop_ldst_val
  wire :r_uop_dst_rtype, width: 2
  wire :r_uop_lrs1_rtype, width: 2
  wire :r_uop_lrs2_rtype, width: 2
  wire :r_uop_frs3_en
  wire :_io_ren_stalls_0_T
  wire :freelist_io_reqs_0
  wire :ren2_br_tags_0_valid
  wire :_rbk_valids_0_T
  wire :rbk_valids_0
  wire :_GEN
  wire :maptable_io_remap_reqs_0_ldst, width: 6
  wire :maptable_io_remap_reqs_0_pdst, width: 6
  wire :maptable_io_remap_reqs_0_valid
  wire :freelist_io_dealloc_pregs_0_valid
  wire :freelist_io_dealloc_pregs_0_bits, width: 6

  instance :maptable, RenameMapTable1
  port :clock => [:maptable, :clock]
  port :reset => [:maptable, :reset]
  port :io_dec_uops_0_lrs1 => [:maptable, :io_map_reqs_0_lrs1]
  port :io_dec_uops_0_lrs2 => [:maptable, :io_map_reqs_0_lrs2]
  port :io_dec_uops_0_lrs3 => [:maptable, :io_map_reqs_0_lrs3]
  port :io_dec_uops_0_ldst => [:maptable, :io_map_reqs_0_ldst]
  port [:maptable, :io_map_resps_0_prs1] => :_maptable_io_map_resps_0_prs1
  port [:maptable, :io_map_resps_0_prs2] => :_maptable_io_map_resps_0_prs2
  port [:maptable, :io_map_resps_0_prs3] => :_maptable_io_map_resps_0_prs3
  port [:maptable, :io_map_resps_0_stale_pdst] => :_maptable_io_map_resps_0_stale_pdst
  port :maptable_io_remap_reqs_0_ldst => [:maptable, :io_remap_reqs_0_ldst]
  port :maptable_io_remap_reqs_0_pdst => [:maptable, :io_remap_reqs_0_pdst]
  port :maptable_io_remap_reqs_0_valid => [:maptable, :io_remap_reqs_0_valid]
  port :ren2_br_tags_0_valid => [:maptable, :io_ren_br_tags_0_valid]
  port :r_uop_br_tag => [:maptable, :io_ren_br_tags_0_bits]
  port :io_brupdate_b2_uop_br_tag => [:maptable, :io_brupdate_b2_uop_br_tag]
  port :io_brupdate_b2_mispredict => [:maptable, :io_brupdate_b2_mispredict]
  port :io_rollback => [:maptable, :io_rollback]

  instance :freelist, RenameFreeList1
  port :clock => [:freelist, :clock]
  port :reset => [:freelist, :reset]
  port :freelist_io_reqs_0 => [:freelist, :io_reqs_0]
  port [:freelist, :io_alloc_pregs_0_valid] => :_freelist_io_alloc_pregs_0_valid
  port [:freelist, :io_alloc_pregs_0_bits] => :_freelist_io_alloc_pregs_0_bits
  port :freelist_io_dealloc_pregs_0_valid => [:freelist, :io_dealloc_pregs_0_valid]
  port :freelist_io_dealloc_pregs_0_bits => [:freelist, :io_dealloc_pregs_0_bits]
  port :ren2_br_tags_0_valid => [:freelist, :io_ren_br_tags_0_valid]
  port :r_uop_br_tag => [:freelist, :io_ren_br_tags_0_bits]
  port :io_brupdate_b2_uop_br_tag => [:freelist, :io_brupdate_b2_uop_br_tag]
  port :io_brupdate_b2_mispredict => [:freelist, :io_brupdate_b2_mispredict]
  port :io_debug_rob_empty => [:freelist, :io_debug_pipeline_empty]

  instance :busytable, RenameBusyTable1
  port :clock => [:busytable, :clock]
  port :reset => [:busytable, :reset]
  port :_freelist_io_alloc_pregs_0_bits => [:busytable, :io_ren_uops_0_pdst]
  port :r_uop_prs1 => [:busytable, :io_ren_uops_0_prs1]
  port :r_uop_prs2 => [:busytable, :io_ren_uops_0_prs2]
  port :r_uop_prs3 => [:busytable, :io_ren_uops_0_prs3]
  port [:busytable, :io_busy_resps_0_prs1_busy] => :_busytable_io_busy_resps_0_prs1_busy
  port [:busytable, :io_busy_resps_0_prs2_busy] => :_busytable_io_busy_resps_0_prs2_busy
  port [:busytable, :io_busy_resps_0_prs3_busy] => :_busytable_io_busy_resps_0_prs3_busy
  port :freelist_io_reqs_0 => [:busytable, :io_rebusy_reqs_0]
  port :io_wakeups_0_bits_uop_pdst => [:busytable, :io_wb_pdsts_0]
  port :io_wakeups_1_bits_uop_pdst => [:busytable, :io_wb_pdsts_1]
  port :io_wakeups_0_valid => [:busytable, :io_wb_valids_0]
  port :io_wakeups_1_valid => [:busytable, :io_wb_valids_1]

  sequential clock: :clock do
    r_uop_is_br <= mux(_GEN, r_uop_is_br, io_dec_uops_0_is_br)
    r_uop_is_jalr <= mux(_GEN, r_uop_is_jalr, io_dec_uops_0_is_jalr)
    r_uop_is_sfb <= mux(_GEN, r_uop_is_sfb, io_dec_uops_0_is_sfb)
    r_uop_br_tag <= mux(_GEN, r_uop_br_tag, io_dec_uops_0_br_tag)
    r_uop_prs1 <= mux((freelist_io_reqs_0 & (r_uop_ldst == mux(_GEN, r_uop_lrs1, io_dec_uops_0_lrs1))), _freelist_io_alloc_pregs_0_bits, mux(_GEN, r_uop_prs1, _maptable_io_map_resps_0_prs1))
    r_uop_prs2 <= mux((freelist_io_reqs_0 & (r_uop_ldst == mux(_GEN, r_uop_lrs2, io_dec_uops_0_lrs2))), _freelist_io_alloc_pregs_0_bits, mux(_GEN, r_uop_prs2, _maptable_io_map_resps_0_prs2))
    r_uop_prs3 <= mux((freelist_io_reqs_0 & (r_uop_ldst == mux(_GEN, r_uop_lrs3, io_dec_uops_0_lrs3))), _freelist_io_alloc_pregs_0_bits, mux(_GEN, r_uop_prs3, _maptable_io_map_resps_0_prs3))
    r_uop_stale_pdst <= mux((freelist_io_reqs_0 & (r_uop_ldst == mux(_GEN, r_uop_ldst, io_dec_uops_0_ldst))), _freelist_io_alloc_pregs_0_bits, mux(_GEN, r_uop_stale_pdst, _maptable_io_map_resps_0_stale_pdst))
    r_uop_ldst <= mux(_GEN, r_uop_ldst, io_dec_uops_0_ldst)
    r_uop_lrs1 <= mux(_GEN, r_uop_lrs1, io_dec_uops_0_lrs1)
    r_uop_lrs2 <= mux(_GEN, r_uop_lrs2, io_dec_uops_0_lrs2)
    r_uop_lrs3 <= mux(_GEN, r_uop_lrs3, io_dec_uops_0_lrs3)
    r_uop_ldst_val <= mux(_GEN, r_uop_ldst_val, io_dec_uops_0_ldst_val)
    r_uop_dst_rtype <= mux(_GEN, r_uop_dst_rtype, io_dec_uops_0_dst_rtype)
    r_uop_lrs1_rtype <= mux(_GEN, r_uop_lrs1_rtype, io_dec_uops_0_lrs1_rtype)
    r_uop_lrs2_rtype <= mux(_GEN, r_uop_lrs2_rtype, io_dec_uops_0_lrs2_rtype)
    r_uop_frs3_en <= mux(_GEN, r_uop_frs3_en, io_dec_uops_0_frs3_en)
  end

  behavior do
    _io_ren_stalls_0_T <= (r_uop_dst_rtype == lit(1, width: 2))
    freelist_io_reqs_0 <= ((r_uop_ldst_val & _io_ren_stalls_0_T) & io_dis_fire_0)
    ren2_br_tags_0_valid <= (io_dis_fire_0 & ((r_uop_is_br & (~r_uop_is_sfb)) | r_uop_is_jalr))
    _rbk_valids_0_T <= (io_com_uops_0_dst_rtype == lit(1, width: 2))
    rbk_valids_0 <= ((io_com_uops_0_ldst_val & _rbk_valids_0_T) & io_rbk_valids_0)
    _GEN <= (io_kill | (~io_dis_ready))
    io_ren_stalls_0 <= (_io_ren_stalls_0_T & (~_freelist_io_alloc_pregs_0_valid))
    io_ren2_uops_0_pdst <= _freelist_io_alloc_pregs_0_bits
    io_ren2_uops_0_prs1 <= r_uop_prs1
    io_ren2_uops_0_prs2 <= r_uop_prs2
    io_ren2_uops_0_prs3 <= r_uop_prs3
    io_ren2_uops_0_prs1_busy <= ((r_uop_lrs1_rtype == lit(1, width: 2)) & _busytable_io_busy_resps_0_prs1_busy)
    io_ren2_uops_0_prs2_busy <= ((r_uop_lrs2_rtype == lit(1, width: 2)) & _busytable_io_busy_resps_0_prs2_busy)
    io_ren2_uops_0_prs3_busy <= (r_uop_frs3_en & _busytable_io_busy_resps_0_prs3_busy)
    io_ren2_uops_0_stale_pdst <= r_uop_stale_pdst
    maptable_io_remap_reqs_0_ldst <= mux(io_rollback, io_com_uops_0_ldst, r_uop_ldst)
    maptable_io_remap_reqs_0_pdst <= mux(io_rollback, io_com_uops_0_stale_pdst, _freelist_io_alloc_pregs_0_bits)
    maptable_io_remap_reqs_0_valid <= (freelist_io_reqs_0 | rbk_valids_0)
    freelist_io_dealloc_pregs_0_valid <= (((io_com_uops_0_ldst_val & _rbk_valids_0_T) & io_com_valids_0) | rbk_valids_0)
    freelist_io_dealloc_pregs_0_bits <= mux(io_rollback, io_com_uops_0_pdst, io_com_uops_0_stale_pdst)
  end
end

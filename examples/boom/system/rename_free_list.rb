# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RenameFreeList.sv:64 (fixed configuration)
class RenameFreeList < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "RenameFreeList"
  end

  input :clock
  input :reset
  input :io_reqs_0
  output :io_alloc_pregs_0_valid
  output :io_alloc_pregs_0_bits, width: 6
  input :io_dealloc_pregs_0_valid
  input :io_dealloc_pregs_0_bits, width: 6
  input :io_ren_br_tags_0_valid
  input :io_ren_br_tags_0_bits, width: 3
  input :io_brupdate_b2_uop_br_tag, width: 3
  input :io_brupdate_b2_mispredict
  input :io_debug_pipeline_empty

  wire :r_sel, width: 6
  wire :free_list, width: 52
  wire :br_alloc_lists_0, width: 52
  wire :br_alloc_lists_1, width: 52
  wire :br_alloc_lists_2, width: 52
  wire :br_alloc_lists_3, width: 52
  wire :br_alloc_lists_4, width: 52
  wire :br_alloc_lists_5, width: 52
  wire :br_alloc_lists_6, width: 52
  wire :br_alloc_lists_7, width: 52
  wire :sels_0, width: 52
  wire :allocs_0, width: 64
  wire :_GEN, width: 416
  wire :br_deallocs, width: 52
  wire :_dealloc_mask_T, width: 64
  wire :dealloc_mask, width: 52
  wire :r_valid
  wire :sel_fire_0
  wire :_r_sel_T_1, width: 31
  wire :_r_sel_T_3, width: 15
  wire :_r_sel_T_5, width: 7
  wire :_r_sel_T_7, width: 3
  wire :_GEN_0, width: 52

  sequential clock: :clock do
    _free_list_1 = (((free_list & (~(sels_0 & sel_fire_0.replicate(52)))) | dealloc_mask) & lit(0xffffffffffffe, width: 52))
    free_list <= mux(reset, lit(0xffffffffffffe, width: 52), _free_list_1)
    r_valid <= mux(reset, lit(0, width: 1), reduce_or(cat((r_valid & (~io_reqs_0)), sels_0)))
    br_alloc_lists_0 <= mux(((io_ren_br_tags_0_bits == lit(0, width: 3)) & io_ren_br_tags_0_valid), lit(0, width: 52), ((br_alloc_lists_0 & (~br_deallocs)) | _GEN_0))
    br_alloc_lists_1 <= mux(((io_ren_br_tags_0_bits == lit(1, width: 3)) & io_ren_br_tags_0_valid), lit(0, width: 52), ((br_alloc_lists_1 & (~br_deallocs)) | _GEN_0))
    br_alloc_lists_2 <= mux(((io_ren_br_tags_0_bits == lit(2, width: 3)) & io_ren_br_tags_0_valid), lit(0, width: 52), ((br_alloc_lists_2 & (~br_deallocs)) | _GEN_0))
    br_alloc_lists_3 <= mux(((io_ren_br_tags_0_bits == lit(3, width: 3)) & io_ren_br_tags_0_valid), lit(0, width: 52), ((br_alloc_lists_3 & (~br_deallocs)) | _GEN_0))
    br_alloc_lists_4 <= mux(((io_ren_br_tags_0_bits == lit(4, width: 3)) & io_ren_br_tags_0_valid), lit(0, width: 52), ((br_alloc_lists_4 & (~br_deallocs)) | _GEN_0))
    br_alloc_lists_5 <= mux(((io_ren_br_tags_0_bits == lit(5, width: 3)) & io_ren_br_tags_0_valid), lit(0, width: 52), ((br_alloc_lists_5 & (~br_deallocs)) | _GEN_0))
    br_alloc_lists_6 <= mux(((io_ren_br_tags_0_bits == lit(6, width: 3)) & io_ren_br_tags_0_valid), lit(0, width: 52), ((br_alloc_lists_6 & (~br_deallocs)) | _GEN_0))
    br_alloc_lists_7 <= mux((reduce_and(io_ren_br_tags_0_bits) & io_ren_br_tags_0_valid), lit(0, width: 52), ((br_alloc_lists_7 & (~br_deallocs)) | _GEN_0))
    _r_sel_2 = cat(
      reduce_or(sels_0[51..32]), reduce_or(_r_sel_T_1[30..15]), reduce_or(_r_sel_T_3[14..7]),
      reduce_or(_r_sel_T_5[6..3]), reduce_or(_r_sel_T_7[2..1]), (_r_sel_T_7[2] | _r_sel_T_7[0])
    )
    r_sel <= mux(sel_fire_0, _r_sel_2, r_sel)
  end

  behavior do
    _sels_0_3 = mux(free_list[49], lit(0x2000000000000, width: 52), mux(free_list[50], lit(0x4000000000000, width: 52), cat(free_list[51], lit(0, width: 51))))
    _sels_0_4 = mux(free_list[47], lit(0x800000000000, width: 52), mux(free_list[48], lit(0x1000000000000, width: 52), _sels_0_3))
    _sels_0_5 = mux(free_list[45], lit(0x200000000000, width: 52), mux(free_list[46], lit(0x400000000000, width: 52), _sels_0_4))
    _sels_0_6 = mux(free_list[43], lit(0x80000000000, width: 52), mux(free_list[44], lit(0x100000000000, width: 52), _sels_0_5))
    _sels_0_7 = mux(free_list[41], lit(0x20000000000, width: 52), mux(free_list[42], lit(0x40000000000, width: 52), _sels_0_6))
    _sels_0_8 = mux(free_list[39], lit(0x8000000000, width: 52), mux(free_list[40], lit(0x10000000000, width: 52), _sels_0_7))
    _sels_0_9 = mux(free_list[37], lit(0x2000000000, width: 52), mux(free_list[38], lit(0x4000000000, width: 52), _sels_0_8))
    _sels_0_10 = mux(free_list[35], lit(0x800000000, width: 52), mux(free_list[36], lit(0x1000000000, width: 52), _sels_0_9))
    _sels_0_11 = mux(free_list[33], lit(0x200000000, width: 52), mux(free_list[34], lit(0x400000000, width: 52), _sels_0_10))
    _sels_0_12 = mux(free_list[31], lit(0x80000000, width: 52), mux(free_list[32], lit(0x100000000, width: 52), _sels_0_11))
    _sels_0_13 = mux(free_list[29], lit(0x20000000, width: 52), mux(free_list[30], lit(0x40000000, width: 52), _sels_0_12))
    _sels_0_14 = mux(free_list[27], lit(0x8000000, width: 52), mux(free_list[28], lit(0x10000000, width: 52), _sels_0_13))
    _sels_0_15 = mux(free_list[25], lit(0x2000000, width: 52), mux(free_list[26], lit(0x4000000, width: 52), _sels_0_14))
    _sels_0_16 = mux(free_list[23], lit(0x800000, width: 52), mux(free_list[24], lit(0x1000000, width: 52), _sels_0_15))
    _sels_0_17 = mux(free_list[21], lit(0x200000, width: 52), mux(free_list[22], lit(0x400000, width: 52), _sels_0_16))
    _sels_0_18 = mux(free_list[19], lit(0x80000, width: 52), mux(free_list[20], lit(0x100000, width: 52), _sels_0_17))
    _sels_0_19 = mux(free_list[17], lit(0x20000, width: 52), mux(free_list[18], lit(0x40000, width: 52), _sels_0_18))
    _sels_0_20 = mux(free_list[15], lit(0x8000, width: 52), mux(free_list[16], lit(0x10000, width: 52), _sels_0_19))
    _sels_0_21 = mux(free_list[13], lit(0x2000, width: 52), mux(free_list[14], lit(0x4000, width: 52), _sels_0_20))
    _sels_0_22 = mux(free_list[11], lit(0x800, width: 52), mux(free_list[12], lit(0x1000, width: 52), _sels_0_21))
    _sels_0_23 = mux(free_list[8], lit(0x100, width: 52), mux(free_list[9], lit(0x200, width: 52), mux(free_list[10], lit(0x400, width: 52), _sels_0_22)))
    _sels_0_24 = mux(free_list[5], lit(32, width: 52), mux(free_list[6], lit(64, width: 52), mux(free_list[7], lit(128, width: 52), _sels_0_23)))
    _sels_0_25 = mux(free_list[2], lit(4, width: 52), mux(free_list[3], lit(8, width: 52), mux(free_list[4], lit(16, width: 52), _sels_0_24)))
    sels_0 <= mux(free_list[0], lit(1, width: 52), mux(free_list[1], lit(2, width: 52), _sels_0_25))
    allocs_0 <= (lit(1, width: 64) << r_sel)
    _GEN <= cat(
      br_alloc_lists_7, br_alloc_lists_6, br_alloc_lists_5, br_alloc_lists_4, br_alloc_lists_3,
      br_alloc_lists_2, br_alloc_lists_1, br_alloc_lists_0
    )
    br_deallocs <= ((_GEN >> (io_brupdate_b2_uop_br_tag.resize(10) * lit(52, width: 10)).resize(10))[51..0] & io_brupdate_b2_mispredict.replicate(52))
    _dealloc_mask_T <= (lit(1, width: 64) << io_dealloc_pregs_0_bits)
    dealloc_mask <= ((_dealloc_mask_T[51..0] & io_dealloc_pregs_0_valid.replicate(52)) | br_deallocs)
    sel_fire_0 <= (((~r_valid) | io_reqs_0) & reduce_or(sels_0))
    _r_sel_T_1 <= (cat(lit(0, width: 12), sels_0[51..33]) | sels_0[31..1])
    _r_sel_T_3 <= (_r_sel_T_1[30..16] | _r_sel_T_1[14..0])
    _r_sel_T_5 <= (_r_sel_T_3[14..8] | _r_sel_T_3[6..0])
    _r_sel_T_7 <= (_r_sel_T_5[6..4] | _r_sel_T_5[2..0])
    _GEN_0 <= (allocs_0[51..0] & io_reqs_0.replicate(52))
    io_alloc_pregs_0_valid <= r_valid
    io_alloc_pregs_0_bits <= r_sel
  end
end

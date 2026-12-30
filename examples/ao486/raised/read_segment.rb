# frozen_string_literal: true

# /*
#  * Copyright (c) 2014, Aleksander Osman
#  * All rights reserved.
#  *
#  * Redistribution and use in source and binary forms, with or without
#  * modification, are permitted provided that the following conditions are met:
#  *
#  * * Redistributions of source code must retain the above copyright notice, this
#  *   list of conditions and the following disclaimer.
#  *
#  * * Redistributions in binary form must reproduce the above copyright notice,
#  *   this list of conditions and the following disclaimer in the documentation
#  *   and/or other materials provided with the distribution.
#  *
#  * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
#  * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
#  * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
#  * DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
#  * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
#  * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
#  * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
#  * CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
#  * OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
#  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#  */

# ao486/pipeline/read_segment.v:29 (fixed configuration)
class ReadSegment < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "read_segment"
  end

  input :es_cache, width: 64
  input :cs_cache, width: 64
  input :ss_cache, width: 64
  input :ds_cache, width: 64
  input :fs_cache, width: 64
  input :gs_cache, width: 64
  input :tr_cache, width: 64
  input :ldtr_cache, width: 64
  input :es_cache_valid
  input :cs_cache_valid
  input :ss_cache_valid
  input :ds_cache_valid
  input :fs_cache_valid
  input :gs_cache_valid
  input :address_stack_pop
  input :address_stack_pop_next
  input :address_enter_last
  input :address_enter
  input :address_leave
  input :address_edi
  input :read_virtual
  input :read_rmw_virtual
  input :write_virtual_check
  input :rd_address_effective, width: 32
  input :rd_address_effective_ready
  input :read_length, width: 4
  input :rd_prefix_group_2_seg, width: 3
  output :tr_base, width: 32
  output :ldtr_base, width: 32
  output :tr_limit, width: 32
  output :ldtr_limit, width: 32
  output :rd_seg_gp_fault_init
  output :rd_seg_ss_fault_init
  output :rd_seg_linear, width: 32

  wire :es_limit, width: 32
  wire :cs_limit, width: 32
  wire :ss_limit, width: 32
  wire :ds_limit, width: 32
  wire :fs_limit, width: 32
  wire :gs_limit, width: 32
  wire :es_base, width: 32
  wire :cs_base, width: 32
  wire :ss_base, width: 32
  wire :ds_base, width: 32
  wire :fs_base, width: 32
  wire :gs_base, width: 32
  wire :es_left, width: 32
  wire :cs_left, width: 32
  wire :ss_left, width: 32
  wire :ds_left, width: 32
  wire :fs_left, width: 32
  wire :gs_left, width: 32
  wire :seg_select, width: 3
  wire :seg_read
  wire :seg_write
  wire :seg_limit_overflow
  wire :seg_left, width: 5
  wire :seg_invalid_read_access
  wire :seg_invalid_write_access
  wire :seg_valid
  wire :seg_fault
  wire :_unused_ok

  behavior do
    es_limit <= mux(es_cache[55], cat(es_cache[51..48], es_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), es_cache[51..48], es_cache[15..0]))
    cs_limit <= mux(cs_cache[55], cat(cs_cache[51..48], cs_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), cs_cache[51..48], cs_cache[15..0]))
    ss_limit <= mux(ss_cache[55], cat(ss_cache[51..48], ss_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), ss_cache[51..48], ss_cache[15..0]))
    ds_limit <= mux(ds_cache[55], cat(ds_cache[51..48], ds_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), ds_cache[51..48], ds_cache[15..0]))
    fs_limit <= mux(fs_cache[55], cat(fs_cache[51..48], fs_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), fs_cache[51..48], fs_cache[15..0]))
    gs_limit <= mux(gs_cache[55], cat(gs_cache[51..48], gs_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), gs_cache[51..48], gs_cache[15..0]))
    tr_limit <= mux(tr_cache[55], cat(tr_cache[51..48], tr_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), tr_cache[51..48], tr_cache[15..0]))
    ldtr_limit <= mux(ldtr_cache[55], cat(ldtr_cache[51..48], ldtr_cache[15..0], lit(0xfff, width: 12)), cat(lit(0, width: 12), ldtr_cache[51..48], ldtr_cache[15..0]))
    es_base <= cat(es_cache[63..56], es_cache[39..16])
    cs_base <= cat(cs_cache[63..56], cs_cache[39..16])
    ss_base <= cat(ss_cache[63..56], ss_cache[39..16])
    ds_base <= cat(ds_cache[63..56], ds_cache[39..16])
    fs_base <= cat(fs_cache[63..56], fs_cache[39..16])
    gs_base <= cat(gs_cache[63..56], gs_cache[39..16])
    tr_base <= cat(tr_cache[63..56], tr_cache[39..16])
    ldtr_base <= cat(ldtr_cache[63..56], ldtr_cache[39..16])
    es_left <= mux((es_cache[43] | (~es_cache[42])), (es_limit - rd_address_effective), (cat(es_cache[54].replicate(16), lit(0xffff, width: 16)) - rd_address_effective))
    cs_left <= mux((cs_cache[43] | (~cs_cache[42])), (cs_limit - rd_address_effective), (cat(cs_cache[54].replicate(16), lit(0xffff, width: 16)) - rd_address_effective))
    ss_left <= mux((ss_cache[43] | (~ss_cache[42])), (ss_limit - rd_address_effective), (cat(ss_cache[54].replicate(16), lit(0xffff, width: 16)) - rd_address_effective))
    ds_left <= mux((ds_cache[43] | (~ds_cache[42])), (ds_limit - rd_address_effective), (cat(ds_cache[54].replicate(16), lit(0xffff, width: 16)) - rd_address_effective))
    fs_left <= mux((fs_cache[43] | (~fs_cache[42])), (fs_limit - rd_address_effective), (cat(fs_cache[54].replicate(16), lit(0xffff, width: 16)) - rd_address_effective))
    gs_left <= mux((gs_cache[43] | (~gs_cache[42])), (gs_limit - rd_address_effective), (cat(gs_cache[54].replicate(16), lit(0xffff, width: 16)) - rd_address_effective))
    _seg_select_1 = ((((address_stack_pop | address_stack_pop_next) | address_enter_last) | address_enter) | address_leave)
    seg_select <= mux(_seg_select_1, lit(2, width: 3), mux(address_edi, lit(0, width: 3), rd_prefix_group_2_seg))
    seg_read <= (read_virtual | read_rmw_virtual)
    seg_write <= (read_rmw_virtual | write_virtual_check)
    _seg_limit_overflow_2 = (rd_address_effective.ule(es_limit) | (rd_address_effective > cat(es_cache[54].replicate(16), lit(0xffff, width: 16))))
    _seg_limit_overflow_3 = (((es_cache[43] | (~es_cache[42])) & (rd_address_effective > es_limit)) | (((~es_cache[43]) & es_cache[42]) & _seg_limit_overflow_2))
    _seg_limit_overflow_4 = (rd_address_effective.ule(cs_limit) | (rd_address_effective > cat(cs_cache[54].replicate(16), lit(0xffff, width: 16))))
    _seg_limit_overflow_5 = (((cs_cache[43] | (~cs_cache[42])) & (rd_address_effective > cs_limit)) | (((~cs_cache[43]) & cs_cache[42]) & _seg_limit_overflow_4))
    _seg_limit_overflow_6 = (((seg_select == lit(0, width: 3)) & _seg_limit_overflow_3) | ((seg_select == lit(1, width: 3)) & _seg_limit_overflow_5))
    _seg_limit_overflow_7 = (rd_address_effective.ule(ss_limit) | (rd_address_effective > cat(ss_cache[54].replicate(16), lit(0xffff, width: 16))))
    _seg_limit_overflow_8 = (((ss_cache[43] | (~ss_cache[42])) & (rd_address_effective > ss_limit)) | (((~ss_cache[43]) & ss_cache[42]) & _seg_limit_overflow_7))
    _seg_limit_overflow_9 = (rd_address_effective.ule(ds_limit) | (rd_address_effective > cat(ds_cache[54].replicate(16), lit(0xffff, width: 16))))
    _seg_limit_overflow_10 = (((ds_cache[43] | (~ds_cache[42])) & (rd_address_effective > ds_limit)) | (((~ds_cache[43]) & ds_cache[42]) & _seg_limit_overflow_9))
    _seg_limit_overflow_11 = ((_seg_limit_overflow_6 | ((seg_select == lit(2, width: 3)) & _seg_limit_overflow_8)) | ((seg_select == lit(3, width: 3)) & _seg_limit_overflow_10))
    _seg_limit_overflow_12 = (rd_address_effective.ule(fs_limit) | (rd_address_effective > cat(fs_cache[54].replicate(16), lit(0xffff, width: 16))))
    _seg_limit_overflow_13 = (((fs_cache[43] | (~fs_cache[42])) & (rd_address_effective > fs_limit)) | (((~fs_cache[43]) & fs_cache[42]) & _seg_limit_overflow_12))
    _seg_limit_overflow_14 = (rd_address_effective.ule(gs_limit) | (rd_address_effective > cat(gs_cache[54].replicate(16), lit(0xffff, width: 16))))
    _seg_limit_overflow_15 = (((gs_cache[43] | (~gs_cache[42])) & (rd_address_effective > gs_limit)) | (((~gs_cache[43]) & gs_cache[42]) & _seg_limit_overflow_14))
    seg_limit_overflow <= ((_seg_limit_overflow_11 | ((seg_select == lit(4, width: 3)) & _seg_limit_overflow_13)) | ((seg_select == lit(5, width: 3)) & _seg_limit_overflow_15))
    _seg_left_16 = mux(es_left.uge(lit(15, width: 32)), lit(16, width: 5), (es_left[3..0].resize(5) + lit(1, width: 5)).resize(5))
    _seg_left_17 = mux(cs_left.uge(lit(15, width: 32)), lit(16, width: 5), (cs_left[3..0].resize(5) + lit(1, width: 5)).resize(5))
    _seg_left_18 = mux(ss_left.uge(lit(15, width: 32)), lit(16, width: 5), (ss_left[3..0].resize(5) + lit(1, width: 5)).resize(5))
    _seg_left_19 = mux(ds_left.uge(lit(15, width: 32)), lit(16, width: 5), (ds_left[3..0].resize(5) + lit(1, width: 5)).resize(5))
    _seg_left_20 = mux(fs_left.uge(lit(15, width: 32)), lit(16, width: 5), (fs_left[3..0].resize(5) + lit(1, width: 5)).resize(5))
    _seg_left_21 = mux(gs_left.uge(lit(15, width: 32)), lit(16, width: 5), (gs_left[3..0].resize(5) + lit(1, width: 5)).resize(5))
    seg_left <= case_expr(seg_select, {
      0 => _seg_left_16,
      1 => _seg_left_17,
      2 => _seg_left_18,
      3 => _seg_left_19,
      4 => _seg_left_20
    }, default: _seg_left_21, width: 5)
    seg_invalid_read_access <= case_expr(seg_select, {
      0 => (es_cache[43] & (~es_cache[41])),
      1 => (cs_cache[43] & (~cs_cache[41])),
      2 => (ss_cache[43] & (~ss_cache[41])),
      3 => (ds_cache[43] & (~ds_cache[41])),
      4 => (fs_cache[43] & (~fs_cache[41]))
    }, default: (gs_cache[43] & (~gs_cache[41])), width: 1)
    seg_invalid_write_access <= case_expr(seg_select, {
      0 => (es_cache[43] | (~es_cache[41])),
      1 => (cs_cache[43] | (~cs_cache[41])),
      2 => (ss_cache[43] | (~ss_cache[41])),
      3 => (ds_cache[43] | (~ds_cache[41])),
      4 => (fs_cache[43] | (~fs_cache[41]))
    }, default: (gs_cache[43] | (~gs_cache[41])), width: 1)
    seg_valid <= case_expr(seg_select, {
      0 => (es_cache[47] & es_cache_valid),
      1 => (cs_cache[47] & cs_cache_valid),
      2 => (ss_cache[47] & ss_cache_valid),
      3 => (ds_cache[47] & ds_cache_valid),
      4 => (fs_cache[47] & fs_cache_valid)
    }, default: (gs_cache[47] & gs_cache_valid), width: 1)
    _seg_fault_22 = (((seg_invalid_read_access & seg_read) | (seg_invalid_write_access & seg_write)) | seg_limit_overflow)
    seg_fault <= ((rd_address_effective_ready & (seg_read | seg_write)) & ((_seg_fault_22 | (seg_left < cat(lit(0, width: 1), read_length))) | (~seg_valid)))
    rd_seg_gp_fault_init <= ((seg_select != lit(2, width: 3)) & seg_fault)
    rd_seg_ss_fault_init <= ((seg_select == lit(2, width: 3)) & seg_fault)
    rd_seg_linear <= case_expr(seg_select, {
      0 => (es_base + rd_address_effective).resize(32),
      1 => (cs_base + rd_address_effective).resize(32),
      2 => (ss_base + rd_address_effective).resize(32),
      3 => (ds_base + rd_address_effective).resize(32),
      4 => (fs_base + rd_address_effective).resize(32)
    }, default: (gs_base + rd_address_effective).resize(32), width: 32)
    __unused_ok_23 = cat(
      lit(0, width: 1), es_cache[53..52], es_cache[46..44], es_cache[40], cs_cache[53..52],
      cs_cache[46..44], cs_cache[40], ss_cache[53..52], ss_cache[46..44], ss_cache[40],
      ds_cache[53..52], ds_cache[46..44], ds_cache[40], fs_cache[53..52], fs_cache[46..44],
      fs_cache[40], gs_cache[53..52], gs_cache[46..44], gs_cache[40], tr_cache[54..52],
      tr_cache[47..40], ldtr_cache[54..52], ldtr_cache[47..40], lit(0, width: 1)
    )
    _unused_ok <= reduce_and(__unused_ok_23)
  end
end

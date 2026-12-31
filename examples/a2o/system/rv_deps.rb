# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# // *********************************************************************
# //
# // This is the ENTITY for rv_deps
# //
# // *********************************************************************

# dev/verilog/work/rv_deps.v:37 (fixed configuration)
class RvDeps < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_deps"
  end

  input :iu_rv_iu6_t0_i0_vld
  input :iu_rv_iu6_t0_i0_rte_lq
  input :iu_rv_iu6_t0_i0_rte_sq
  input :iu_rv_iu6_t0_i0_rte_fx0
  input :iu_rv_iu6_t0_i0_rte_fx1
  input :iu_rv_iu6_t0_i0_rte_axu0
  input :iu_rv_iu6_t0_i0_rte_axu1
  input :iu_rv_iu6_t0_i0_act
  input :iu_rv_iu6_t0_i0_instr, width: 32
  input :iu_rv_iu6_t0_i0_ifar, width: 20
  input :iu_rv_iu6_t0_i0_ucode, width: 3
  input :iu_rv_iu6_t0_i0_2ucode
  input :iu_rv_iu6_t0_i0_ucode_cnt, width: 3
  input :iu_rv_iu6_t0_i0_itag, width: 7
  input :iu_rv_iu6_t0_i0_ord
  input :iu_rv_iu6_t0_i0_cord
  input :iu_rv_iu6_t0_i0_spec
  input :iu_rv_iu6_t0_i0_t1_v
  input :iu_rv_iu6_t0_i0_t1_t, width: 3
  input :iu_rv_iu6_t0_i0_t1_p, width: 6
  input :iu_rv_iu6_t0_i0_t2_v
  input :iu_rv_iu6_t0_i0_t2_p, width: 6
  input :iu_rv_iu6_t0_i0_t2_t, width: 3
  input :iu_rv_iu6_t0_i0_t3_v
  input :iu_rv_iu6_t0_i0_t3_p, width: 6
  input :iu_rv_iu6_t0_i0_t3_t, width: 3
  input :iu_rv_iu6_t0_i0_s1_v
  input :iu_rv_iu6_t0_i0_s1_p, width: 6
  input :iu_rv_iu6_t0_i0_s1_t, width: 3
  input :iu_rv_iu6_t0_i0_s2_v
  input :iu_rv_iu6_t0_i0_s2_p, width: 6
  input :iu_rv_iu6_t0_i0_s2_t, width: 3
  input :iu_rv_iu6_t0_i0_s3_v
  input :iu_rv_iu6_t0_i0_s3_p, width: 6
  input :iu_rv_iu6_t0_i0_s3_t, width: 3
  input :iu_rv_iu6_t0_i0_ilat, width: 4
  input :iu_rv_iu6_t0_i0_branch, width: 64
  input :iu_rv_iu6_t0_i0_isLoad
  input :iu_rv_iu6_t0_i0_isStore
  input :iu_rv_iu6_t0_i0_s1_itag, width: 7
  input :iu_rv_iu6_t0_i0_s2_itag, width: 7
  input :iu_rv_iu6_t0_i0_s3_itag, width: 7
  input :iu_rv_iu6_t0_i1_vld
  input :iu_rv_iu6_t0_i1_rte_lq
  input :iu_rv_iu6_t0_i1_rte_sq
  input :iu_rv_iu6_t0_i1_rte_fx0
  input :iu_rv_iu6_t0_i1_rte_fx1
  input :iu_rv_iu6_t0_i1_rte_axu0
  input :iu_rv_iu6_t0_i1_rte_axu1
  input :iu_rv_iu6_t0_i1_act
  input :iu_rv_iu6_t0_i1_instr, width: 32
  input :iu_rv_iu6_t0_i1_ifar, width: 20
  input :iu_rv_iu6_t0_i1_ucode, width: 3
  input :iu_rv_iu6_t0_i1_ucode_cnt, width: 3
  input :iu_rv_iu6_t0_i1_itag, width: 7
  input :iu_rv_iu6_t0_i1_ord
  input :iu_rv_iu6_t0_i1_cord
  input :iu_rv_iu6_t0_i1_spec
  input :iu_rv_iu6_t0_i1_t1_v
  input :iu_rv_iu6_t0_i1_t1_t, width: 3
  input :iu_rv_iu6_t0_i1_t1_p, width: 6
  input :iu_rv_iu6_t0_i1_t2_v
  input :iu_rv_iu6_t0_i1_t2_p, width: 6
  input :iu_rv_iu6_t0_i1_t2_t, width: 3
  input :iu_rv_iu6_t0_i1_t3_v
  input :iu_rv_iu6_t0_i1_t3_p, width: 6
  input :iu_rv_iu6_t0_i1_t3_t, width: 3
  input :iu_rv_iu6_t0_i1_s1_v
  input :iu_rv_iu6_t0_i1_s1_p, width: 6
  input :iu_rv_iu6_t0_i1_s1_t, width: 3
  input :iu_rv_iu6_t0_i1_s2_v
  input :iu_rv_iu6_t0_i1_s2_p, width: 6
  input :iu_rv_iu6_t0_i1_s2_t, width: 3
  input :iu_rv_iu6_t0_i1_s3_v
  input :iu_rv_iu6_t0_i1_s3_p, width: 6
  input :iu_rv_iu6_t0_i1_s3_t, width: 3
  input :iu_rv_iu6_t0_i1_ilat, width: 4
  input :iu_rv_iu6_t0_i1_branch, width: 64
  input :iu_rv_iu6_t0_i1_isLoad
  input :iu_rv_iu6_t0_i1_isStore
  input :iu_rv_iu6_t0_i1_s1_itag, width: 7
  input :iu_rv_iu6_t0_i1_s2_itag, width: 7
  input :iu_rv_iu6_t0_i1_s3_itag, width: 7
  input :iu_rv_iu6_t0_i1_s1_dep_hit
  input :iu_rv_iu6_t0_i1_s2_dep_hit
  input :iu_rv_iu6_t0_i1_s3_dep_hit
  input :cp_flush
  input :fx0_rv_itag_vld
  input :fx0_rv_itag, width: 7
  input :fx1_rv_itag_vld
  input :fx1_rv_itag, width: 7
  input :lq_rv_itag0_vld
  input :lq_rv_itag0, width: 7
  input :lq_rv_itag1_vld
  input :lq_rv_itag1, width: 7
  input :lq_rv_itag2_vld
  input :lq_rv_itag2, width: 7
  input :axu0_rv_itag_vld
  input :axu0_rv_itag, width: 7
  input :axu1_rv_itag_vld
  input :axu1_rv_itag, width: 7
  input :fx0_rv_itag_abort
  input :fx1_rv_itag_abort
  input :lq_rv_itag0_abort
  input :lq_rv_itag1_abort
  input :axu0_rv_itag_abort
  input :axu1_rv_itag_abort
  output :rv0_fx0_instr_i0_vld
  output :rv0_fx0_instr_i0_rte_fx0
  output :rv0_fx0_instr_i0_instr, width: 32
  output :rv0_fx0_instr_i0_ifar, width: 20
  output :rv0_fx0_instr_i0_ucode, width: 3
  output :rv0_fx0_instr_i0_ucode_cnt, width: 3
  output :rv0_fx0_instr_i0_itag, width: 7
  output :rv0_fx0_instr_i0_ord
  output :rv0_fx0_instr_i0_cord
  output :rv0_fx0_instr_i0_t1_v
  output :rv0_fx0_instr_i0_t1_p, width: 6
  output :rv0_fx0_instr_i0_t1_t, width: 3
  output :rv0_fx0_instr_i0_t2_v
  output :rv0_fx0_instr_i0_t2_p, width: 6
  output :rv0_fx0_instr_i0_t2_t, width: 3
  output :rv0_fx0_instr_i0_t3_v
  output :rv0_fx0_instr_i0_t3_p, width: 6
  output :rv0_fx0_instr_i0_t3_t, width: 3
  output :rv0_fx0_instr_i0_s1_v
  output :rv0_fx0_instr_i0_s1_p, width: 6
  output :rv0_fx0_instr_i0_s1_t, width: 3
  output :rv0_fx0_instr_i0_s2_v
  output :rv0_fx0_instr_i0_s2_p, width: 6
  output :rv0_fx0_instr_i0_s2_t, width: 3
  output :rv0_fx0_instr_i0_s3_v
  output :rv0_fx0_instr_i0_s3_p, width: 6
  output :rv0_fx0_instr_i0_s3_t, width: 3
  output :rv0_fx0_instr_i0_ilat, width: 4
  output :rv0_fx0_instr_i0_branch, width: 64
  output :rv0_fx0_instr_i0_spare, width: 4
  output :rv0_fx0_instr_i0_is_brick
  output :rv0_fx0_instr_i0_brick, width: 3
  output :rv0_fx0_instr_i1_vld
  output :rv0_fx0_instr_i1_rte_fx0
  output :rv0_fx0_instr_i1_instr, width: 32
  output :rv0_fx0_instr_i1_ifar, width: 20
  output :rv0_fx0_instr_i1_ucode, width: 3
  output :rv0_fx0_instr_i1_ucode_cnt, width: 3
  output :rv0_fx0_instr_i1_itag, width: 7
  output :rv0_fx0_instr_i1_ord
  output :rv0_fx0_instr_i1_cord
  output :rv0_fx0_instr_i1_t1_v
  output :rv0_fx0_instr_i1_t1_p, width: 6
  output :rv0_fx0_instr_i1_t1_t, width: 3
  output :rv0_fx0_instr_i1_t2_v
  output :rv0_fx0_instr_i1_t2_p, width: 6
  output :rv0_fx0_instr_i1_t2_t, width: 3
  output :rv0_fx0_instr_i1_t3_v
  output :rv0_fx0_instr_i1_t3_p, width: 6
  output :rv0_fx0_instr_i1_t3_t, width: 3
  output :rv0_fx0_instr_i1_s1_v
  output :rv0_fx0_instr_i1_s1_p, width: 6
  output :rv0_fx0_instr_i1_s1_t, width: 3
  output :rv0_fx0_instr_i1_s2_v
  output :rv0_fx0_instr_i1_s2_p, width: 6
  output :rv0_fx0_instr_i1_s2_t, width: 3
  output :rv0_fx0_instr_i1_s3_v
  output :rv0_fx0_instr_i1_s3_p, width: 6
  output :rv0_fx0_instr_i1_s3_t, width: 3
  output :rv0_fx0_instr_i1_ilat, width: 4
  output :rv0_fx0_instr_i1_branch, width: 64
  output :rv0_fx0_instr_i1_spare, width: 4
  output :rv0_fx0_instr_i1_is_brick
  output :rv0_fx0_instr_i1_brick, width: 3
  output :rv0_fx0_instr_i0_s1_dep_hit
  output :rv0_fx0_instr_i0_s1_itag, width: 7
  output :rv0_fx0_instr_i0_s2_dep_hit
  output :rv0_fx0_instr_i0_s2_itag, width: 7
  output :rv0_fx0_instr_i0_s3_dep_hit
  output :rv0_fx0_instr_i0_s3_itag, width: 7
  output :rv0_fx0_instr_i1_s1_dep_hit
  output :rv0_fx0_instr_i1_s1_itag, width: 7
  output :rv0_fx0_instr_i1_s2_dep_hit
  output :rv0_fx0_instr_i1_s2_itag, width: 7
  output :rv0_fx0_instr_i1_s3_dep_hit
  output :rv0_fx0_instr_i1_s3_itag, width: 7
  output :rv0_fx1_instr_i0_vld
  output :rv0_fx1_instr_i0_rte_fx1
  output :rv0_fx1_instr_i0_instr, width: 32
  output :rv0_fx1_instr_i0_ucode, width: 3
  output :rv0_fx1_instr_i0_itag, width: 7
  output :rv0_fx1_instr_i0_t1_v
  output :rv0_fx1_instr_i0_t1_p, width: 6
  output :rv0_fx1_instr_i0_t2_v
  output :rv0_fx1_instr_i0_t2_p, width: 6
  output :rv0_fx1_instr_i0_t3_v
  output :rv0_fx1_instr_i0_t3_p, width: 6
  output :rv0_fx1_instr_i0_s1_v
  output :rv0_fx1_instr_i0_s1_p, width: 6
  output :rv0_fx1_instr_i0_s1_t, width: 3
  output :rv0_fx1_instr_i0_s2_v
  output :rv0_fx1_instr_i0_s2_p, width: 6
  output :rv0_fx1_instr_i0_s2_t, width: 3
  output :rv0_fx1_instr_i0_s3_v
  output :rv0_fx1_instr_i0_s3_p, width: 6
  output :rv0_fx1_instr_i0_s3_t, width: 3
  output :rv0_fx1_instr_i0_ilat, width: 4
  output :rv0_fx1_instr_i0_isStore
  output :rv0_fx1_instr_i0_spare, width: 4
  output :rv0_fx1_instr_i0_is_brick
  output :rv0_fx1_instr_i0_brick, width: 3
  output :rv0_fx1_instr_i1_vld
  output :rv0_fx1_instr_i1_rte_fx1
  output :rv0_fx1_instr_i1_instr, width: 32
  output :rv0_fx1_instr_i1_ucode, width: 3
  output :rv0_fx1_instr_i1_itag, width: 7
  output :rv0_fx1_instr_i1_t1_v
  output :rv0_fx1_instr_i1_t1_p, width: 6
  output :rv0_fx1_instr_i1_t2_v
  output :rv0_fx1_instr_i1_t2_p, width: 6
  output :rv0_fx1_instr_i1_t3_v
  output :rv0_fx1_instr_i1_t3_p, width: 6
  output :rv0_fx1_instr_i1_s1_v
  output :rv0_fx1_instr_i1_s1_p, width: 6
  output :rv0_fx1_instr_i1_s1_t, width: 3
  output :rv0_fx1_instr_i1_s2_v
  output :rv0_fx1_instr_i1_s2_p, width: 6
  output :rv0_fx1_instr_i1_s2_t, width: 3
  output :rv0_fx1_instr_i1_s3_v
  output :rv0_fx1_instr_i1_s3_p, width: 6
  output :rv0_fx1_instr_i1_s3_t, width: 3
  output :rv0_fx1_instr_i1_ilat, width: 4
  output :rv0_fx1_instr_i1_isStore
  output :rv0_fx1_instr_i1_spare, width: 4
  output :rv0_fx1_instr_i1_is_brick
  output :rv0_fx1_instr_i1_brick, width: 3
  output :rv0_fx1_instr_i0_s1_dep_hit
  output :rv0_fx1_instr_i0_s1_itag, width: 7
  output :rv0_fx1_instr_i0_s2_dep_hit
  output :rv0_fx1_instr_i0_s2_itag, width: 7
  output :rv0_fx1_instr_i0_s3_dep_hit
  output :rv0_fx1_instr_i0_s3_itag, width: 7
  output :rv0_fx1_instr_i1_s1_dep_hit
  output :rv0_fx1_instr_i1_s1_itag, width: 7
  output :rv0_fx1_instr_i1_s2_dep_hit
  output :rv0_fx1_instr_i1_s2_itag, width: 7
  output :rv0_fx1_instr_i1_s3_dep_hit
  output :rv0_fx1_instr_i1_s3_itag, width: 7
  output :rv0_lq_instr_i0_vld
  output :rv0_lq_instr_i0_rte_lq
  output :rv0_lq_instr_i0_instr, width: 32
  output :rv0_lq_instr_i0_ucode, width: 3
  output :rv0_lq_instr_i0_ucode_cnt, width: 3
  output :rv0_lq_instr_i0_itag, width: 7
  output :rv0_lq_instr_i0_ord
  output :rv0_lq_instr_i0_cord
  output :rv0_lq_instr_i0_spec
  output :rv0_lq_instr_i0_t1_v
  output :rv0_lq_instr_i0_t1_p, width: 6
  output :rv0_lq_instr_i0_t2_v
  output :rv0_lq_instr_i0_t2_p, width: 6
  output :rv0_lq_instr_i0_t2_t, width: 3
  output :rv0_lq_instr_i0_t3_v
  output :rv0_lq_instr_i0_t3_p, width: 6
  output :rv0_lq_instr_i0_t3_t, width: 3
  output :rv0_lq_instr_i0_s1_v
  output :rv0_lq_instr_i0_s1_p, width: 6
  output :rv0_lq_instr_i0_s1_t, width: 3
  output :rv0_lq_instr_i0_s2_v
  output :rv0_lq_instr_i0_s2_p, width: 6
  output :rv0_lq_instr_i0_s2_t, width: 3
  output :rv0_lq_instr_i0_isLoad
  output :rv0_lq_instr_i0_spare, width: 4
  output :rv0_lq_instr_i0_is_brick
  output :rv0_lq_instr_i0_brick, width: 3
  output :rv0_lq_instr_i1_vld
  output :rv0_lq_instr_i1_rte_lq
  output :rv0_lq_instr_i1_instr, width: 32
  output :rv0_lq_instr_i1_ucode, width: 3
  output :rv0_lq_instr_i1_ucode_cnt, width: 3
  output :rv0_lq_instr_i1_itag, width: 7
  output :rv0_lq_instr_i1_ord
  output :rv0_lq_instr_i1_cord
  output :rv0_lq_instr_i1_spec
  output :rv0_lq_instr_i1_t1_v
  output :rv0_lq_instr_i1_t1_p, width: 6
  output :rv0_lq_instr_i1_t2_v
  output :rv0_lq_instr_i1_t2_p, width: 6
  output :rv0_lq_instr_i1_t2_t, width: 3
  output :rv0_lq_instr_i1_t3_v
  output :rv0_lq_instr_i1_t3_p, width: 6
  output :rv0_lq_instr_i1_t3_t, width: 3
  output :rv0_lq_instr_i1_s1_v
  output :rv0_lq_instr_i1_s1_p, width: 6
  output :rv0_lq_instr_i1_s1_t, width: 3
  output :rv0_lq_instr_i1_s2_v
  output :rv0_lq_instr_i1_s2_p, width: 6
  output :rv0_lq_instr_i1_s2_t, width: 3
  output :rv0_lq_instr_i1_isLoad
  output :rv0_lq_instr_i1_spare, width: 4
  output :rv0_lq_instr_i1_is_brick
  output :rv0_lq_instr_i1_brick, width: 3
  output :rv_lq_rv1_i0_vld
  output :rv_lq_rv1_i0_ucode_preissue
  output :rv_lq_rv1_i0_2ucode
  output :rv_lq_rv1_i0_ucode_cnt, width: 3
  output :rv_lq_rv1_i0_s3_t, width: 3
  output :rv_lq_rv1_i0_isLoad
  output :rv_lq_rv1_i0_isStore
  output :rv_lq_rv1_i0_itag, width: 7
  output :rv_lq_rv1_i0_rte_lq
  output :rv_lq_rv1_i0_rte_sq
  output :rv_lq_rv1_i0_ifar, width: 12
  output :rv_lq_rv1_i1_vld
  output :rv_lq_rv1_i1_ucode_preissue
  output :rv_lq_rv1_i1_2ucode
  output :rv_lq_rv1_i1_ucode_cnt, width: 3
  output :rv_lq_rv1_i1_s3_t, width: 3
  output :rv_lq_rv1_i1_isLoad
  output :rv_lq_rv1_i1_isStore
  output :rv_lq_rv1_i1_itag, width: 7
  output :rv_lq_rv1_i1_rte_lq
  output :rv_lq_rv1_i1_rte_sq
  output :rv_lq_rv1_i1_ifar, width: 12
  output :rv0_lq_instr_i0_s1_dep_hit
  output :rv0_lq_instr_i0_s1_itag, width: 7
  output :rv0_lq_instr_i0_s2_dep_hit
  output :rv0_lq_instr_i0_s2_itag, width: 7
  output :rv0_lq_instr_i1_s1_dep_hit
  output :rv0_lq_instr_i1_s1_itag, width: 7
  output :rv0_lq_instr_i1_s2_dep_hit
  output :rv0_lq_instr_i1_s2_itag, width: 7
  output :rv0_axu0_instr_i0_vld
  output :rv0_axu0_instr_i0_rte_axu0
  output :rv0_axu0_instr_i0_instr, width: 32
  output :rv0_axu0_instr_i0_ucode, width: 3
  output :rv0_axu0_instr_i0_itag, width: 7
  output :rv0_axu0_instr_i0_ord
  output :rv0_axu0_instr_i0_cord
  output :rv0_axu0_instr_i0_t1_v
  output :rv0_axu0_instr_i0_t1_p, width: 6
  output :rv0_axu0_instr_i0_t2_p, width: 6
  output :rv0_axu0_instr_i0_t3_p, width: 6
  output :rv0_axu0_instr_i0_s1_v
  output :rv0_axu0_instr_i0_s1_p, width: 6
  output :rv0_axu0_instr_i0_s2_v
  output :rv0_axu0_instr_i0_s2_p, width: 6
  output :rv0_axu0_instr_i0_s3_v
  output :rv0_axu0_instr_i0_s3_p, width: 6
  output :rv0_axu0_instr_i0_isStore
  output :rv0_axu0_instr_i0_spare, width: 4
  output :rv0_axu0_instr_i1_vld
  output :rv0_axu0_instr_i1_rte_axu0
  output :rv0_axu0_instr_i1_instr, width: 32
  output :rv0_axu0_instr_i1_ucode, width: 3
  output :rv0_axu0_instr_i1_itag, width: 7
  output :rv0_axu0_instr_i1_ord
  output :rv0_axu0_instr_i1_cord
  output :rv0_axu0_instr_i1_t1_v
  output :rv0_axu0_instr_i1_t1_p, width: 6
  output :rv0_axu0_instr_i1_t2_p, width: 6
  output :rv0_axu0_instr_i1_t3_p, width: 6
  output :rv0_axu0_instr_i1_s1_v
  output :rv0_axu0_instr_i1_s1_p, width: 6
  output :rv0_axu0_instr_i1_s2_v
  output :rv0_axu0_instr_i1_s2_p, width: 6
  output :rv0_axu0_instr_i1_s3_v
  output :rv0_axu0_instr_i1_s3_p, width: 6
  output :rv0_axu0_instr_i1_isStore
  output :rv0_axu0_instr_i1_spare, width: 4
  output :rv0_axu0_instr_i0_s1_dep_hit
  output :rv0_axu0_instr_i0_s1_itag, width: 7
  output :rv0_axu0_instr_i0_s2_dep_hit
  output :rv0_axu0_instr_i0_s2_itag, width: 7
  output :rv0_axu0_instr_i0_s3_dep_hit
  output :rv0_axu0_instr_i0_s3_itag, width: 7
  output :rv0_axu0_instr_i1_s1_dep_hit
  output :rv0_axu0_instr_i1_s1_itag, width: 7
  output :rv0_axu0_instr_i1_s2_dep_hit
  output :rv0_axu0_instr_i1_s2_itag, width: 7
  output :rv0_axu0_instr_i1_s3_dep_hit
  output :rv0_axu0_instr_i1_s3_itag, width: 7
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :func_sl_thold_1
  input :sg_1
  input :clkoff_b
  input :act_dis
  input :ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out

  wire :tiup
  wire :iu_xx_zap
  wire :iu6_t0_i0_act
  wire :iu6_t0_i1_act
  wire :rv0_t0_i0_act
  wire :rv0_t0_i1_act
  wire :rv0_t0_i0_vld_d
  wire :rv0_t0_i0_rte_lq_d
  wire :rv0_t0_i0_rte_sq_d
  wire :rv0_t0_i0_rte_fx0_d
  wire :rv0_t0_i0_rte_fx1_d
  wire :rv0_t0_i0_rte_axu0_d
  wire :rv0_t0_i0_rte_axu1_d
  wire :rv0_t0_i0_instr_d, width: 32
  wire :rv0_t0_i0_ifar_d, width: 20
  wire :rv0_t0_i0_ucode_d, width: 3
  wire :rv0_t0_i0_2ucode_d
  wire :rv0_t0_i0_ucode_cnt_d, width: 3
  wire :rv0_t0_i0_itag_d, width: 7
  wire :rv0_t0_i0_ord_d
  wire :rv0_t0_i0_cord_d
  wire :rv0_t0_i0_spec_d
  wire :rv0_t0_i0_t1_v_d
  wire :rv0_t0_i0_t1_p_d, width: 6
  wire :rv0_t0_i0_t1_t_d, width: 3
  wire :rv0_t0_i0_t2_v_d
  wire :rv0_t0_i0_t2_p_d, width: 6
  wire :rv0_t0_i0_t2_t_d, width: 3
  wire :rv0_t0_i0_t3_v_d
  wire :rv0_t0_i0_t3_p_d, width: 6
  wire :rv0_t0_i0_t3_t_d, width: 3
  wire :rv0_t0_i0_s1_v_d
  wire :rv0_t0_i0_s1_p_d, width: 6
  wire :rv0_t0_i0_s1_t_d, width: 3
  wire :rv0_t0_i0_s2_v_d
  wire :rv0_t0_i0_s2_p_d, width: 6
  wire :rv0_t0_i0_s2_t_d, width: 3
  wire :rv0_t0_i0_s3_v_d
  wire :rv0_t0_i0_s3_p_d, width: 6
  wire :rv0_t0_i0_s3_t_d, width: 3
  wire :rv0_t0_i0_ilat_d, width: 4
  wire :rv0_t0_i0_branch_d, width: 64
  wire :rv0_t0_i0_isLoad_d
  wire :rv0_t0_i0_isStore_d
  wire :rv0_t0_i0_s1_itag_d, width: 7
  wire :rv0_t0_i0_s2_itag_d, width: 7
  wire :rv0_t0_i0_s3_itag_d, width: 7
  wire :rv0_t0_i0_spare_d, width: 4
  wire :rv0_t0_i1_vld_d
  wire :rv0_t0_i1_rte_lq_d
  wire :rv0_t0_i1_rte_sq_d
  wire :rv0_t0_i1_rte_fx0_d
  wire :rv0_t0_i1_rte_fx1_d
  wire :rv0_t0_i1_rte_axu0_d
  wire :rv0_t0_i1_rte_axu1_d
  wire :rv0_t0_i1_instr_d, width: 32
  wire :rv0_t0_i1_ifar_d, width: 20
  wire :rv0_t0_i1_ucode_d, width: 3
  wire :rv0_t0_i1_ucode_cnt_d, width: 3
  wire :rv0_t0_i1_itag_d, width: 7
  wire :rv0_t0_i1_ord_d
  wire :rv0_t0_i1_cord_d
  wire :rv0_t0_i1_spec_d
  wire :rv0_t0_i1_t1_v_d
  wire :rv0_t0_i1_t1_p_d, width: 6
  wire :rv0_t0_i1_t1_t_d, width: 3
  wire :rv0_t0_i1_t2_v_d
  wire :rv0_t0_i1_t2_p_d, width: 6
  wire :rv0_t0_i1_t2_t_d, width: 3
  wire :rv0_t0_i1_t3_v_d
  wire :rv0_t0_i1_t3_p_d, width: 6
  wire :rv0_t0_i1_t3_t_d, width: 3
  wire :rv0_t0_i1_s1_v_d
  wire :rv0_t0_i1_s1_p_d, width: 6
  wire :rv0_t0_i1_s1_t_d, width: 3
  wire :rv0_t0_i1_s2_v_d
  wire :rv0_t0_i1_s2_p_d, width: 6
  wire :rv0_t0_i1_s2_t_d, width: 3
  wire :rv0_t0_i1_s3_v_d
  wire :rv0_t0_i1_s3_p_d, width: 6
  wire :rv0_t0_i1_s3_t_d, width: 3
  wire :rv0_t0_i1_ilat_d, width: 4
  wire :rv0_t0_i1_branch_d, width: 64
  wire :rv0_t0_i1_isLoad_d
  wire :rv0_t0_i1_isStore_d
  wire :rv0_t0_i1_s1_itag_d, width: 7
  wire :rv0_t0_i1_s2_itag_d, width: 7
  wire :rv0_t0_i1_s3_itag_d, width: 7
  wire :rv0_t0_i1_s1_dep_hit_d
  wire :rv0_t0_i1_s2_dep_hit_d
  wire :rv0_t0_i1_s3_dep_hit_d
  wire :rv0_t0_i1_spare_d, width: 4
  wire :rv0_t0_i0_vld_q
  wire :rv0_t0_i0_rte_lq_q
  wire :rv0_t0_i0_rte_sq_q
  wire :rv0_t0_i0_rte_fx0_q
  wire :rv0_t0_i0_rte_fx1_q
  wire :rv0_t0_i0_rte_axu0_q
  wire :rv0_t0_i0_rte_axu1_q
  wire :rv0_t0_i0_instr_q, width: 32
  wire :rv0_t0_i0_ifar_q, width: 20
  wire :rv0_t0_i0_ucode_q, width: 3
  wire :rv0_t0_i0_2ucode_q
  wire :rv0_t0_i0_ucode_cnt_q, width: 3
  wire :rv0_t0_i0_itag_q, width: 7
  wire :rv0_t0_i0_ord_q
  wire :rv0_t0_i0_cord_q
  wire :rv0_t0_i0_spec_q
  wire :rv0_t0_i0_t1_v_q
  wire :rv0_t0_i0_t1_p_q, width: 6
  wire :rv0_t0_i0_t1_t_q, width: 3
  wire :rv0_t0_i0_t2_v_q
  wire :rv0_t0_i0_t2_p_q, width: 6
  wire :rv0_t0_i0_t2_t_q, width: 3
  wire :rv0_t0_i0_t3_v_q
  wire :rv0_t0_i0_t3_p_q, width: 6
  wire :rv0_t0_i0_t3_t_q, width: 3
  wire :rv0_t0_i0_s1_v_q
  wire :rv0_t0_i0_s1_p_q, width: 6
  wire :rv0_t0_i0_s1_t_q, width: 3
  wire :rv0_t0_i0_s2_v_q
  wire :rv0_t0_i0_s2_p_q, width: 6
  wire :rv0_t0_i0_s2_t_q, width: 3
  wire :rv0_t0_i0_s3_v_q
  wire :rv0_t0_i0_s3_p_q, width: 6
  wire :rv0_t0_i0_s3_t_q, width: 3
  wire :rv0_t0_i0_ilat_q, width: 4
  wire :rv0_t0_i0_branch_q, width: 64
  wire :rv0_t0_i0_isLoad_q
  wire :rv0_t0_i0_isStore_q
  wire :rv0_t0_i0_s1_itag_q, width: 7
  wire :rv0_t0_i0_s2_itag_q, width: 7
  wire :rv0_t0_i0_s3_itag_q, width: 7
  wire :rv0_t0_i0_spare_q, width: 4
  wire :rv0_t0_i1_vld_q
  wire :rv0_t0_i1_rte_lq_q
  wire :rv0_t0_i1_rte_sq_q
  wire :rv0_t0_i1_rte_fx0_q
  wire :rv0_t0_i1_rte_fx1_q
  wire :rv0_t0_i1_rte_axu0_q
  wire :rv0_t0_i1_rte_axu1_q
  wire :rv0_t0_i1_instr_q, width: 32
  wire :rv0_t0_i1_ifar_q, width: 20
  wire :rv0_t0_i1_ucode_q, width: 3
  wire :rv0_t0_i1_ucode_cnt_q, width: 3
  wire :rv0_t0_i1_itag_q, width: 7
  wire :rv0_t0_i1_ord_q
  wire :rv0_t0_i1_cord_q
  wire :rv0_t0_i1_spec_q
  wire :rv0_t0_i1_t1_v_q
  wire :rv0_t0_i1_t1_p_q, width: 6
  wire :rv0_t0_i1_t1_t_q, width: 3
  wire :rv0_t0_i1_t2_v_q
  wire :rv0_t0_i1_t2_p_q, width: 6
  wire :rv0_t0_i1_t2_t_q, width: 3
  wire :rv0_t0_i1_t3_v_q
  wire :rv0_t0_i1_t3_p_q, width: 6
  wire :rv0_t0_i1_t3_t_q, width: 3
  wire :rv0_t0_i1_s1_v_q
  wire :rv0_t0_i1_s1_p_q, width: 6
  wire :rv0_t0_i1_s1_t_q, width: 3
  wire :rv0_t0_i1_s2_v_q
  wire :rv0_t0_i1_s2_p_q, width: 6
  wire :rv0_t0_i1_s2_t_q, width: 3
  wire :rv0_t0_i1_s3_v_q
  wire :rv0_t0_i1_s3_p_q, width: 6
  wire :rv0_t0_i1_s3_t_q, width: 3
  wire :rv0_t0_i1_ilat_q, width: 4
  wire :rv0_t0_i1_branch_q, width: 64
  wire :rv0_t0_i1_isLoad_q
  wire :rv0_t0_i1_isStore_q
  wire :rv0_t0_i1_s1_itag_q, width: 7
  wire :rv0_t0_i1_s2_itag_q, width: 7
  wire :rv0_t0_i1_s3_itag_q, width: 7
  wire :rv0_t0_i1_s1_dep_hit_q
  wire :rv0_t0_i1_s2_dep_hit_q
  wire :rv0_t0_i1_s3_dep_hit_q
  wire :rv0_t0_i1_spare_q, width: 4
  wire :rv0_t0_i0_is_brick
  wire :rv0_t0_i0_brick, width: 3
  wire :rv0_t0_i1_is_brick
  wire :rv0_t0_i1_brick, width: 3
  wire :rv0_t0_i0_ilat, width: 4
  wire :rv0_t0_i1_ilat, width: 4
  wire :rv0_lq_instr_i0_s3_v
  wire :rv0_lq_instr_i0_s3_p, width: 6
  wire :force_t
  wire :rv0_instr_i0_flushed_d
  wire :rv0_instr_i1_flushed_d
  wire :rv0_instr_i0_flushed_q
  wire :rv0_instr_i1_flushed_q
  wire :rv0_instr_i0_dep_val
  wire :rv0_instr_i1_dep_val
  wire :rv0_instr_i0_s1_dep_hit
  wire :rv0_instr_i0_s2_dep_hit
  wire :rv0_instr_i0_s3_dep_hit
  wire :rv0_instr_i1_s1_dep_hit
  wire :rv0_instr_i1_s2_dep_hit
  wire :rv0_instr_i1_s3_dep_hit
  wire :rv0_instr_i1_local_s1_dep_hit
  wire :rv0_instr_i1_local_s2_dep_hit
  wire :rv0_instr_i1_local_s3_dep_hit
  wire :rv0_instr_i1_s1_dep_hit_loc
  wire :rv0_instr_i1_s2_dep_hit_loc
  wire :rv0_instr_i1_s3_dep_hit_loc
  wire :rv0_instr_i1_s1_itag_loc, width: 7
  wire :rv0_instr_i1_s2_itag_loc, width: 7
  wire :rv0_instr_i1_s3_itag_loc, width: 7
  wire :rv1_lq_instr_i0_vld_d
  wire :rv1_lq_instr_i1_vld_d
  wire :rv1_lq_instr_i0_vld_q
  wire :rv1_lq_instr_i1_vld_q
  wire :rv1_lq_instr_i0_rte_lq_d
  wire :rv1_lq_instr_i0_rte_sq_d
  wire :rv1_lq_instr_i0_rte_lq_q
  wire :rv1_lq_instr_i0_rte_sq_q
  wire :rv1_lq_instr_i1_rte_lq_d
  wire :rv1_lq_instr_i1_rte_sq_d
  wire :rv1_lq_instr_i1_rte_lq_q
  wire :rv1_lq_instr_i1_rte_sq_q
  wire :rv0_lq_instr_i0_ifar, width: 12
  wire :rv0_lq_instr_i1_ifar, width: 12
  wire :rv1_lq_instr_i0_ifar_d, width: 12
  wire :rv1_lq_instr_i1_ifar_d, width: 12
  wire :rv1_lq_instr_i0_ifar_q, width: 12
  wire :rv1_lq_instr_i1_ifar_q, width: 12
  wire :rv1_lq_instr_i0_itag_d, width: 7
  wire :rv1_lq_instr_i0_ucode_d, width: 3
  wire :rv1_lq_instr_i0_ucode_preissue_d
  wire :rv1_lq_instr_i0_ucode_cnt_d, width: 3
  wire :rv1_lq_instr_i0_2ucode_d
  wire :rv1_lq_instr_i0_s3_t_d, width: 3
  wire :rv1_lq_instr_i0_isLoad_d
  wire :rv1_lq_instr_i0_isStore_d
  wire :rv1_lq_instr_i1_itag_d, width: 7
  wire :rv1_lq_instr_i1_ucode_d, width: 3
  wire :rv1_lq_instr_i1_ucode_preissue_d
  wire :rv1_lq_instr_i1_ucode_cnt_d, width: 3
  wire :rv1_lq_instr_i1_2ucode_d
  wire :rv1_lq_instr_i1_s3_t_d, width: 3
  wire :rv1_lq_instr_i1_isLoad_d
  wire :rv1_lq_instr_i1_isStore_d
  wire :rv1_lq_instr_i0_itag_q, width: 7
  wire :rv1_lq_instr_i0_ucode_preissue_q
  wire :rv1_lq_instr_i0_ucode_cnt_q, width: 3
  wire :rv1_lq_instr_i0_2ucode_q
  wire :rv1_lq_instr_i0_s3_t_q, width: 3
  wire :rv1_lq_instr_i0_isLoad_q
  wire :rv1_lq_instr_i0_isStore_q
  wire :rv1_lq_instr_i1_itag_q, width: 7
  wire :rv1_lq_instr_i1_ucode_preissue_q
  wire :rv1_lq_instr_i1_ucode_cnt_q, width: 3
  wire :rv1_lq_instr_i1_2ucode_q
  wire :rv1_lq_instr_i1_s3_t_q, width: 3
  wire :rv1_lq_instr_i1_isLoad_q
  wire :rv1_lq_instr_i1_isStore_q
  wire :func_sl_thold_0
  wire :func_sl_thold_0_b
  wire :sg_0
  wire :siv, width: 532
  wire :sov, width: 532
  wire :rv_dep0_rv0_instr_i0_s1_dep_hit
  wire :rv_dep0_rv0_instr_i0_s2_dep_hit
  wire :rv_dep0_rv0_instr_i0_s3_dep_hit
  wire :rv_dep0_rv0_instr_i1_s1_dep_hit
  wire :rv_dep0_rv0_instr_i1_s2_dep_hit
  wire :rv_dep0_rv0_instr_i1_s3_dep_hit
  wire :rv_dep0_scan_in
  wire :rv_dep0_scan_out
  wire :cp_flush_reg_scin
  wire :cp_flush_reg_scout
  wire :rv0_t0_i0_vld_reg_scin
  wire :rv0_t0_i0_vld_reg_scout
  wire :rv0_t0_i0_rte_lq_q_reg_scin
  wire :rv0_t0_i0_rte_lq_q_reg_scout
  wire :rv0_t0_i0_rte_sq_q_reg_scin
  wire :rv0_t0_i0_rte_sq_q_reg_scout
  wire :rv0_t0_i0_rte_fx0_q_reg_scin
  wire :rv0_t0_i0_rte_fx0_q_reg_scout
  wire :rv0_t0_i0_rte_fx1_q_reg_scin
  wire :rv0_t0_i0_rte_fx1_q_reg_scout
  wire :rv0_t0_i0_rte_axu0_q_reg_scin
  wire :rv0_t0_i0_rte_axu0_q_reg_scout
  wire :rv0_t0_i0_rte_axu1_q_reg_scin
  wire :rv0_t0_i0_rte_axu1_q_reg_scout
  wire :rv0_t0_i0_instr_q_reg_scin, width: 32
  wire :rv0_t0_i0_instr_q_reg_scout, width: 32
  wire :rv0_t0_i0_ifar_q_reg_scin, width: 20
  wire :rv0_t0_i0_ifar_q_reg_scout, width: 20
  wire :rv0_t0_i0_ucode_q_reg_scin, width: 3
  wire :rv0_t0_i0_ucode_q_reg_scout, width: 3
  wire :rv0_t0_i0_2ucode_q_reg_scin
  wire :rv0_t0_i0_2ucode_q_reg_scout
  wire :rv0_t0_i0_ucode_cnt_q_reg_scin, width: 3
  wire :rv0_t0_i0_ucode_cnt_q_reg_scout, width: 3
  wire :rv0_t0_i0_itag_q_reg_scin, width: 7
  wire :rv0_t0_i0_itag_q_reg_scout, width: 7
  wire :rv0_t0_i0_ord_q_reg_scin
  wire :rv0_t0_i0_ord_q_reg_scout
  wire :rv0_t0_i0_cord_q_reg_scin
  wire :rv0_t0_i0_cord_q_reg_scout
  wire :rv0_t0_i0_spec_q_reg_scin
  wire :rv0_t0_i0_spec_q_reg_scout
  wire :rv0_t0_i0_t1_v_q_reg_scin
  wire :rv0_t0_i0_t1_v_q_reg_scout
  wire :rv0_t0_i0_t1_p_q_reg_scin, width: 6
  wire :rv0_t0_i0_t1_p_q_reg_scout, width: 6
  wire :rv0_t0_i0_t1_t_q_reg_scin, width: 3
  wire :rv0_t0_i0_t1_t_q_reg_scout, width: 3
  wire :rv0_t0_i0_t2_v_q_reg_scin
  wire :rv0_t0_i0_t2_v_q_reg_scout
  wire :rv0_t0_i0_t2_p_q_reg_scin, width: 6
  wire :rv0_t0_i0_t2_p_q_reg_scout, width: 6
  wire :rv0_t0_i0_t2_t_q_reg_scin, width: 3
  wire :rv0_t0_i0_t2_t_q_reg_scout, width: 3
  wire :rv0_t0_i0_t3_v_q_reg_scin
  wire :rv0_t0_i0_t3_v_q_reg_scout
  wire :rv0_t0_i0_t3_p_q_reg_scin, width: 6
  wire :rv0_t0_i0_t3_p_q_reg_scout, width: 6
  wire :rv0_t0_i0_t3_t_q_reg_scin, width: 3
  wire :rv0_t0_i0_t3_t_q_reg_scout, width: 3
  wire :rv0_t0_i0_s1_v_q_reg_scin
  wire :rv0_t0_i0_s1_v_q_reg_scout
  wire :rv0_t0_i0_s1_p_q_reg_scin, width: 6
  wire :rv0_t0_i0_s1_p_q_reg_scout, width: 6
  wire :rv0_t0_i0_s1_t_q_reg_scin, width: 3
  wire :rv0_t0_i0_s1_t_q_reg_scout, width: 3
  wire :rv0_t0_i0_s2_v_q_reg_scin
  wire :rv0_t0_i0_s2_v_q_reg_scout
  wire :rv0_t0_i0_s2_p_q_reg_scin, width: 6
  wire :rv0_t0_i0_s2_p_q_reg_scout, width: 6
  wire :rv0_t0_i0_s2_t_q_reg_scin, width: 3
  wire :rv0_t0_i0_s2_t_q_reg_scout, width: 3
  wire :rv0_t0_i0_s3_v_q_reg_scin
  wire :rv0_t0_i0_s3_v_q_reg_scout
  wire :rv0_t0_i0_s3_p_q_reg_scin, width: 6
  wire :rv0_t0_i0_s3_p_q_reg_scout, width: 6
  wire :rv0_t0_i0_s3_t_q_reg_scin, width: 3
  wire :rv0_t0_i0_s3_t_q_reg_scout, width: 3
  wire :rv0_t0_i0_s1_itag_q_reg_scin, width: 7
  wire :rv0_t0_i0_s1_itag_q_reg_scout, width: 7
  wire :rv0_t0_i0_s2_itag_q_reg_scin, width: 7
  wire :rv0_t0_i0_s2_itag_q_reg_scout, width: 7
  wire :rv0_t0_i0_s3_itag_q_reg_scin, width: 7
  wire :rv0_t0_i0_s3_itag_q_reg_scout, width: 7
  wire :rv0_t0_i0_ilat_q_reg_scin, width: 4
  wire :rv0_t0_i0_ilat_q_reg_scout, width: 4
  wire :rv0_t0_i0_branch_q_reg_scin, width: 64
  wire :rv0_t0_i0_branch_q_reg_scout, width: 64
  wire :rv0_t0_i0_isLoad_q_reg_scin
  wire :rv0_t0_i0_isLoad_q_reg_scout
  wire :rv0_t0_i0_isStore_q_reg_scin
  wire :rv0_t0_i0_isStore_q_reg_scout
  wire :rv0_t0_i0_spare_q_reg_scin, width: 4
  wire :rv0_t0_i0_spare_q_reg_scout, width: 4
  wire :rv0_t0_i1_vld_reg_scin
  wire :rv0_t0_i1_vld_reg_scout
  wire :rv0_t0_i1_rte_lq_q_reg_scin
  wire :rv0_t0_i1_rte_lq_q_reg_scout
  wire :rv0_t0_i1_rte_sq_q_reg_scin
  wire :rv0_t0_i1_rte_sq_q_reg_scout
  wire :rv0_t0_i1_rte_fx0_q_reg_scin
  wire :rv0_t0_i1_rte_fx0_q_reg_scout
  wire :rv0_t0_i1_rte_fx1_q_reg_scin
  wire :rv0_t0_i1_rte_fx1_q_reg_scout
  wire :rv0_t0_i1_rte_axu0_q_reg_scin
  wire :rv0_t0_i1_rte_axu0_q_reg_scout
  wire :rv0_t0_i1_rte_axu1_q_reg_scin
  wire :rv0_t0_i1_rte_axu1_q_reg_scout
  wire :rv0_t0_i1_instr_q_reg_scin, width: 32
  wire :rv0_t0_i1_instr_q_reg_scout, width: 32
  wire :rv0_t0_i1_ifar_q_reg_scin, width: 20
  wire :rv0_t0_i1_ifar_q_reg_scout, width: 20
  wire :rv0_t0_i1_ucode_q_reg_scin, width: 3
  wire :rv0_t0_i1_ucode_q_reg_scout, width: 3
  wire :rv0_t0_i1_ucode_cnt_q_reg_scin, width: 3
  wire :rv0_t0_i1_ucode_cnt_q_reg_scout, width: 3
  wire :rv0_t0_i1_itag_q_reg_scin, width: 7
  wire :rv0_t0_i1_itag_q_reg_scout, width: 7
  wire :rv0_t0_i1_ord_q_reg_scin
  wire :rv0_t0_i1_ord_q_reg_scout
  wire :rv0_t0_i1_cord_q_reg_scin
  wire :rv0_t0_i1_cord_q_reg_scout
  wire :rv0_t0_i1_spec_q_reg_scin
  wire :rv0_t0_i1_spec_q_reg_scout
  wire :rv0_t0_i1_t1_v_q_reg_scin
  wire :rv0_t0_i1_t1_v_q_reg_scout
  wire :rv0_t0_i1_t1_p_q_reg_scin, width: 6
  wire :rv0_t0_i1_t1_p_q_reg_scout, width: 6
  wire :rv0_t0_i1_t1_t_q_reg_scin, width: 3
  wire :rv0_t0_i1_t1_t_q_reg_scout, width: 3
  wire :rv0_t0_i1_t2_v_q_reg_scin
  wire :rv0_t0_i1_t2_v_q_reg_scout
  wire :rv0_t0_i1_t2_p_q_reg_scin, width: 6
  wire :rv0_t0_i1_t2_p_q_reg_scout, width: 6
  wire :rv0_t0_i1_t2_t_q_reg_scin, width: 3
  wire :rv0_t0_i1_t2_t_q_reg_scout, width: 3
  wire :rv0_t0_i1_t3_v_q_reg_scin
  wire :rv0_t0_i1_t3_v_q_reg_scout
  wire :rv0_t0_i1_t3_p_q_reg_scin, width: 6
  wire :rv0_t0_i1_t3_p_q_reg_scout, width: 6
  wire :rv0_t0_i1_t3_t_q_reg_scin, width: 3
  wire :rv0_t0_i1_t3_t_q_reg_scout, width: 3
  wire :rv0_t0_i1_s1_v_q_reg_scin
  wire :rv0_t0_i1_s1_v_q_reg_scout
  wire :rv0_t0_i1_s1_p_q_reg_scin, width: 6
  wire :rv0_t0_i1_s1_p_q_reg_scout, width: 6
  wire :rv0_t0_i1_s1_t_q_reg_scin, width: 3
  wire :rv0_t0_i1_s1_t_q_reg_scout, width: 3
  wire :rv0_t0_i1_s2_v_q_reg_scin
  wire :rv0_t0_i1_s2_v_q_reg_scout
  wire :rv0_t0_i1_s2_p_q_reg_scin, width: 6
  wire :rv0_t0_i1_s2_p_q_reg_scout, width: 6
  wire :rv0_t0_i1_s2_t_q_reg_scin, width: 3
  wire :rv0_t0_i1_s2_t_q_reg_scout, width: 3
  wire :rv0_t0_i1_s3_v_q_reg_scin
  wire :rv0_t0_i1_s3_v_q_reg_scout
  wire :rv0_t0_i1_s3_p_q_reg_scin, width: 6
  wire :rv0_t0_i1_s3_p_q_reg_scout, width: 6
  wire :rv0_t0_i1_s3_t_q_reg_scin, width: 3
  wire :rv0_t0_i1_s3_t_q_reg_scout, width: 3
  wire :rv0_t0_i1_s1_itag_q_reg_scin, width: 7
  wire :rv0_t0_i1_s1_itag_q_reg_scout, width: 7
  wire :rv0_t0_i1_s2_itag_q_reg_scin, width: 7
  wire :rv0_t0_i1_s2_itag_q_reg_scout, width: 7
  wire :rv0_t0_i1_s3_itag_q_reg_scin, width: 7
  wire :rv0_t0_i1_s3_itag_q_reg_scout, width: 7
  wire :rv0_t0_i1_s1_dep_hit_q_reg_scin
  wire :rv0_t0_i1_s1_dep_hit_q_reg_scout
  wire :rv0_t0_i1_s2_dep_hit_q_reg_scin
  wire :rv0_t0_i1_s2_dep_hit_q_reg_scout
  wire :rv0_t0_i1_s3_dep_hit_q_reg_scin
  wire :rv0_t0_i1_s3_dep_hit_q_reg_scout
  wire :rv0_t0_i1_ilat_q_reg_scin, width: 4
  wire :rv0_t0_i1_ilat_q_reg_scout, width: 4
  wire :rv0_t0_i1_branch_q_reg_scin, width: 64
  wire :rv0_t0_i1_branch_q_reg_scout, width: 64
  wire :rv0_t0_i1_isLoad_q_reg_scin
  wire :rv0_t0_i1_isLoad_q_reg_scout
  wire :rv0_t0_i1_isStore_q_reg_scin
  wire :rv0_t0_i1_isStore_q_reg_scout
  wire :rv0_t0_i1_spare_q_reg_scin, width: 4
  wire :rv0_t0_i1_spare_q_reg_scout, width: 4
  wire :rv0_instr_i0_flushed_reg_scin
  wire :rv0_instr_i0_flushed_reg_scout
  wire :rv0_instr_i1_flushed_reg_scin
  wire :rv0_instr_i1_flushed_reg_scout
  wire :rv1_lq_instr_i0_vld_reg_scin
  wire :rv1_lq_instr_i0_vld_reg_scout
  wire :rv1_lq_instr_i0_rte_lq_reg_scin
  wire :rv1_lq_instr_i0_rte_lq_reg_scout
  wire :rv1_lq_instr_i0_rte_sq_reg_scin
  wire :rv1_lq_instr_i0_rte_sq_reg_scout
  wire :rv1_lq_instr_i0_ucode_preissue_reg_scin
  wire :rv1_lq_instr_i0_ucode_preissue_reg_scout
  wire :rv1_lq_instr_i0_2ucode_reg_scin
  wire :rv1_lq_instr_i0_2ucode_reg_scout
  wire :rv1_lq_instr_i0_ucode_cnt_reg_scin, width: 3
  wire :rv1_lq_instr_i0_ucode_cnt_reg_scout, width: 3
  wire :rv1_lq_instr_i0_s3_t_reg_scin, width: 3
  wire :rv1_lq_instr_i0_s3_t_reg_scout, width: 3
  wire :rv1_lq_instr_i0_isLoad_reg_scin
  wire :rv1_lq_instr_i0_isLoad_reg_scout
  wire :rv1_lq_instr_i0_isStore_reg_scin
  wire :rv1_lq_instr_i0_isStore_reg_scout
  wire :rv1_lq_instr_i0_itag_reg_scin, width: 7
  wire :rv1_lq_instr_i0_itag_reg_scout, width: 7
  wire :rv1_lq_instr_i0_ifar_reg_scin, width: 12
  wire :rv1_lq_instr_i0_ifar_reg_scout, width: 12
  wire :rv1_lq_instr_i1_vld_reg_scin
  wire :rv1_lq_instr_i1_vld_reg_scout
  wire :rv1_lq_instr_i1_rte_lq_reg_scin
  wire :rv1_lq_instr_i1_rte_lq_reg_scout
  wire :rv1_lq_instr_i1_rte_sq_reg_scin
  wire :rv1_lq_instr_i1_rte_sq_reg_scout
  wire :rv1_lq_instr_i1_ucode_preissue_reg_scin
  wire :rv1_lq_instr_i1_ucode_preissue_reg_scout
  wire :rv1_lq_instr_i1_2ucode_reg_scin
  wire :rv1_lq_instr_i1_2ucode_reg_scout
  wire :rv1_lq_instr_i1_ucode_cnt_reg_scin, width: 3
  wire :rv1_lq_instr_i1_ucode_cnt_reg_scout, width: 3
  wire :rv1_lq_instr_i1_s3_t_reg_scin, width: 3
  wire :rv1_lq_instr_i1_s3_t_reg_scout, width: 3
  wire :rv1_lq_instr_i1_isLoad_reg_scin
  wire :rv1_lq_instr_i1_isLoad_reg_scout
  wire :rv1_lq_instr_i1_isStore_reg_scin
  wire :rv1_lq_instr_i1_isStore_reg_scout
  wire :rv1_lq_instr_i1_itag_reg_scin, width: 7
  wire :rv1_lq_instr_i1_itag_reg_scout, width: 7
  wire :rv1_lq_instr_i1_ifar_reg_scin, width: 12
  wire :rv1_lq_instr_i1_ifar_reg_scout, width: 12
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2

  instance :rv_dep0, RvDep
  port :iu_xx_zap => [:rv_dep0, :iu_xx_zap]
  port :rv0_t0_i0_act => [:rv_dep0, :rv0_i0_act]
  port :rv0_t0_i1_act => [:rv_dep0, :rv0_i1_act]
  port :rv0_instr_i0_dep_val => [:rv_dep0, :rv0_instr_i0_vld]
  port :rv0_t0_i0_t1_v_q => [:rv_dep0, :rv0_instr_i0_t1_v]
  port :rv0_t0_i0_t2_v_q => [:rv_dep0, :rv0_instr_i0_t2_v]
  port :rv0_t0_i0_t3_v_q => [:rv_dep0, :rv0_instr_i0_t3_v]
  port :rv0_t0_i0_itag_q => [:rv_dep0, :rv0_instr_i0_itag]
  port :rv0_t0_i0_s1_v_q => [:rv_dep0, :rv0_instr_i0_s1_v]
  port :rv0_t0_i0_s1_itag_q => [:rv_dep0, :rv0_instr_i0_s1_itag]
  port :rv0_t0_i0_s2_v_q => [:rv_dep0, :rv0_instr_i0_s2_v]
  port :rv0_t0_i0_s2_itag_q => [:rv_dep0, :rv0_instr_i0_s2_itag]
  port :rv0_t0_i0_s3_v_q => [:rv_dep0, :rv0_instr_i0_s3_v]
  port :rv0_t0_i0_s3_itag_q => [:rv_dep0, :rv0_instr_i0_s3_itag]
  port :rv0_instr_i1_dep_val => [:rv_dep0, :rv0_instr_i1_vld]
  port :rv0_t0_i1_t1_v_q => [:rv_dep0, :rv0_instr_i1_t1_v]
  port :rv0_t0_i1_t2_v_q => [:rv_dep0, :rv0_instr_i1_t2_v]
  port :rv0_t0_i1_t3_v_q => [:rv_dep0, :rv0_instr_i1_t3_v]
  port :rv0_t0_i1_itag_q => [:rv_dep0, :rv0_instr_i1_itag]
  port :rv0_t0_i1_s1_v_q => [:rv_dep0, :rv0_instr_i1_s1_v]
  port :rv0_t0_i1_s1_itag_q => [:rv_dep0, :rv0_instr_i1_s1_itag]
  port :rv0_t0_i1_s2_v_q => [:rv_dep0, :rv0_instr_i1_s2_v]
  port :rv0_t0_i1_s2_itag_q => [:rv_dep0, :rv0_instr_i1_s2_itag]
  port :rv0_t0_i1_s3_v_q => [:rv_dep0, :rv0_instr_i1_s3_v]
  port :rv0_t0_i1_s3_itag_q => [:rv_dep0, :rv0_instr_i1_s3_itag]
  port :fx0_rv_itag_vld => [:rv_dep0, :fx0_rv_itag_vld]
  port :fx0_rv_itag => [:rv_dep0, :fx0_rv_itag]
  port :fx1_rv_itag_vld => [:rv_dep0, :fx1_rv_itag_vld]
  port :fx1_rv_itag => [:rv_dep0, :fx1_rv_itag]
  port :lq_rv_itag0_vld => [:rv_dep0, :lq_rv_itag0_vld]
  port :lq_rv_itag0 => [:rv_dep0, :lq_rv_itag0]
  port :lq_rv_itag1_vld => [:rv_dep0, :lq_rv_itag1_vld]
  port :lq_rv_itag1 => [:rv_dep0, :lq_rv_itag1]
  port :lq_rv_itag2_vld => [:rv_dep0, :lq_rv_itag2_vld]
  port :lq_rv_itag2 => [:rv_dep0, :lq_rv_itag2]
  port :axu0_rv_itag_vld => [:rv_dep0, :axu0_rv_itag_vld]
  port :axu0_rv_itag => [:rv_dep0, :axu0_rv_itag]
  port :axu1_rv_itag_vld => [:rv_dep0, :axu1_rv_itag_vld]
  port :axu1_rv_itag => [:rv_dep0, :axu1_rv_itag]
  port :fx0_rv_itag_abort => [:rv_dep0, :fx0_rv_itag_abort]
  port :fx1_rv_itag_abort => [:rv_dep0, :fx1_rv_itag_abort]
  port :lq_rv_itag0_abort => [:rv_dep0, :lq_rv_itag0_abort]
  port :lq_rv_itag1_abort => [:rv_dep0, :lq_rv_itag1_abort]
  port :axu0_rv_itag_abort => [:rv_dep0, :axu0_rv_itag_abort]
  port :axu1_rv_itag_abort => [:rv_dep0, :axu1_rv_itag_abort]
  port [:rv_dep0, :rv0_instr_i0_s1_dep_hit] => :rv_dep0_rv0_instr_i0_s1_dep_hit
  port [:rv_dep0, :rv0_instr_i0_s2_dep_hit] => :rv_dep0_rv0_instr_i0_s2_dep_hit
  port [:rv_dep0, :rv0_instr_i0_s3_dep_hit] => :rv_dep0_rv0_instr_i0_s3_dep_hit
  port [:rv_dep0, :rv0_instr_i1_s1_dep_hit] => :rv_dep0_rv0_instr_i1_s1_dep_hit
  port [:rv_dep0, :rv0_instr_i1_s2_dep_hit] => :rv_dep0_rv0_instr_i1_s2_dep_hit
  port [:rv_dep0, :rv0_instr_i1_s3_dep_hit] => :rv_dep0_rv0_instr_i1_s3_dep_hit
  port :vdd => [:rv_dep0, :vdd]
  port :gnd => [:rv_dep0, :gnd]
  port :clk => [:rv_dep0, :clk]
  port :rst => [:rv_dep0, :rst]
  port :func_sl_thold_1 => [:rv_dep0, :func_sl_thold_1]
  port :sg_1 => [:rv_dep0, :sg_1]
  port :clkoff_b => [:rv_dep0, :clkoff_b]
  port :act_dis => [:rv_dep0, :act_dis]
  port :ccflush_dc => [:rv_dep0, :ccflush_dc]
  port :d_mode => [:rv_dep0, :d_mode]
  port :delay_lclkr => [:rv_dep0, :delay_lclkr]
  port :mpw1_b => [:rv_dep0, :mpw1_b]
  port :mpw2_b => [:rv_dep0, :mpw2_b]
  port :rv_dep0_scan_in => [:rv_dep0, :scan_in]
  port [:rv_dep0, :scan_out] => :rv_dep0_scan_out

  instance :dec_t0i0, RvDecode
  port :rv0_t0_i0_instr_q => [:dec_t0i0, :instr]
  port [:dec_t0i0, :is_brick] => :rv0_t0_i0_is_brick
  port [:dec_t0i0, :brick_cycles] => :rv0_t0_i0_brick

  instance :dec_t0i1, RvDecode
  port :rv0_t0_i1_instr_q => [:dec_t0i1, :instr]
  port [:dec_t0i1, :is_brick] => :rv0_t0_i1_is_brick
  port [:dec_t0i1, :brick_cycles] => :rv0_t0_i1_brick

  instance :cp_flush_reg, TriRlmregP29
  port :vdd => [:cp_flush_reg, :vd]
  port :gnd => [:cp_flush_reg, :gd]
  port :clk => [:cp_flush_reg, :clk]
  port :rst => [:cp_flush_reg, :rst]
  port :tiup => [:cp_flush_reg, :act]
  port :force_t => [:cp_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:cp_flush_reg, :thold_b]
  port :d_mode => [:cp_flush_reg, :d_mode]
  port :sg_0 => [:cp_flush_reg, :sg]
  port :delay_lclkr => [:cp_flush_reg, :delay_lclkr]
  port :mpw1_b => [:cp_flush_reg, :mpw1_b]
  port :mpw2_b => [:cp_flush_reg, :mpw2_b]
  port :cp_flush_reg_scin => [:cp_flush_reg, :scin]
  port :cp_flush => [:cp_flush_reg, :din]
  port [:cp_flush_reg, :scout] => :cp_flush_reg_scout
  port [:cp_flush_reg, :dout] => :iu_xx_zap

  instance :rv0_t0_i0_vld_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_vld_reg, :vd]
  port :gnd => [:rv0_t0_i0_vld_reg, :gd]
  port :clk => [:rv0_t0_i0_vld_reg, :clk]
  port :rst => [:rv0_t0_i0_vld_reg, :rst]
  port :tiup => [:rv0_t0_i0_vld_reg, :act]
  port :force_t => [:rv0_t0_i0_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_vld_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_vld_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_vld_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_vld_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_vld_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_vld_reg, :mpw2_b]
  port :rv0_t0_i0_vld_reg_scin => [:rv0_t0_i0_vld_reg, :scin]
  port :rv0_t0_i0_vld_d => [:rv0_t0_i0_vld_reg, :din]
  port [:rv0_t0_i0_vld_reg, :scout] => :rv0_t0_i0_vld_reg_scout
  port [:rv0_t0_i0_vld_reg, :dout] => :rv0_t0_i0_vld_q

  instance :rv0_t0_i0_rte_lq_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_rte_lq_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_rte_lq_q_reg, :gd]
  port :clk => [:rv0_t0_i0_rte_lq_q_reg, :clk]
  port :rst => [:rv0_t0_i0_rte_lq_q_reg, :rst]
  port :tiup => [:rv0_t0_i0_rte_lq_q_reg, :act]
  port :force_t => [:rv0_t0_i0_rte_lq_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_rte_lq_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_rte_lq_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_rte_lq_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_rte_lq_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_rte_lq_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_rte_lq_q_reg, :mpw2_b]
  port :rv0_t0_i0_rte_lq_q_reg_scin => [:rv0_t0_i0_rte_lq_q_reg, :scin]
  port :rv0_t0_i0_rte_lq_d => [:rv0_t0_i0_rte_lq_q_reg, :din]
  port [:rv0_t0_i0_rte_lq_q_reg, :scout] => :rv0_t0_i0_rte_lq_q_reg_scout
  port [:rv0_t0_i0_rte_lq_q_reg, :dout] => :rv0_t0_i0_rte_lq_q

  instance :rv0_t0_i0_rte_sq_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_rte_sq_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_rte_sq_q_reg, :gd]
  port :clk => [:rv0_t0_i0_rte_sq_q_reg, :clk]
  port :rst => [:rv0_t0_i0_rte_sq_q_reg, :rst]
  port :tiup => [:rv0_t0_i0_rte_sq_q_reg, :act]
  port :force_t => [:rv0_t0_i0_rte_sq_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_rte_sq_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_rte_sq_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_rte_sq_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_rte_sq_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_rte_sq_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_rte_sq_q_reg, :mpw2_b]
  port :rv0_t0_i0_rte_sq_q_reg_scin => [:rv0_t0_i0_rte_sq_q_reg, :scin]
  port :rv0_t0_i0_rte_sq_d => [:rv0_t0_i0_rte_sq_q_reg, :din]
  port [:rv0_t0_i0_rte_sq_q_reg, :scout] => :rv0_t0_i0_rte_sq_q_reg_scout
  port [:rv0_t0_i0_rte_sq_q_reg, :dout] => :rv0_t0_i0_rte_sq_q

  instance :rv0_t0_i0_rte_fx0_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_rte_fx0_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_rte_fx0_q_reg, :gd]
  port :clk => [:rv0_t0_i0_rte_fx0_q_reg, :clk]
  port :rst => [:rv0_t0_i0_rte_fx0_q_reg, :rst]
  port :tiup => [:rv0_t0_i0_rte_fx0_q_reg, :act]
  port :force_t => [:rv0_t0_i0_rte_fx0_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_rte_fx0_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_rte_fx0_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_rte_fx0_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_rte_fx0_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_rte_fx0_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_rte_fx0_q_reg, :mpw2_b]
  port :rv0_t0_i0_rte_fx0_q_reg_scin => [:rv0_t0_i0_rte_fx0_q_reg, :scin]
  port :rv0_t0_i0_rte_fx0_d => [:rv0_t0_i0_rte_fx0_q_reg, :din]
  port [:rv0_t0_i0_rte_fx0_q_reg, :scout] => :rv0_t0_i0_rte_fx0_q_reg_scout
  port [:rv0_t0_i0_rte_fx0_q_reg, :dout] => :rv0_t0_i0_rte_fx0_q

  instance :rv0_t0_i0_rte_fx1_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_rte_fx1_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_rte_fx1_q_reg, :gd]
  port :clk => [:rv0_t0_i0_rte_fx1_q_reg, :clk]
  port :rst => [:rv0_t0_i0_rte_fx1_q_reg, :rst]
  port :tiup => [:rv0_t0_i0_rte_fx1_q_reg, :act]
  port :force_t => [:rv0_t0_i0_rte_fx1_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_rte_fx1_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_rte_fx1_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_rte_fx1_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_rte_fx1_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_rte_fx1_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_rte_fx1_q_reg, :mpw2_b]
  port :rv0_t0_i0_rte_fx1_q_reg_scin => [:rv0_t0_i0_rte_fx1_q_reg, :scin]
  port :rv0_t0_i0_rte_fx1_d => [:rv0_t0_i0_rte_fx1_q_reg, :din]
  port [:rv0_t0_i0_rte_fx1_q_reg, :scout] => :rv0_t0_i0_rte_fx1_q_reg_scout
  port [:rv0_t0_i0_rte_fx1_q_reg, :dout] => :rv0_t0_i0_rte_fx1_q

  instance :rv0_t0_i0_rte_axu0_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_rte_axu0_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_rte_axu0_q_reg, :gd]
  port :clk => [:rv0_t0_i0_rte_axu0_q_reg, :clk]
  port :rst => [:rv0_t0_i0_rte_axu0_q_reg, :rst]
  port :tiup => [:rv0_t0_i0_rte_axu0_q_reg, :act]
  port :force_t => [:rv0_t0_i0_rte_axu0_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_rte_axu0_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_rte_axu0_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_rte_axu0_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_rte_axu0_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_rte_axu0_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_rte_axu0_q_reg, :mpw2_b]
  port :rv0_t0_i0_rte_axu0_q_reg_scin => [:rv0_t0_i0_rte_axu0_q_reg, :scin]
  port :rv0_t0_i0_rte_axu0_d => [:rv0_t0_i0_rte_axu0_q_reg, :din]
  port [:rv0_t0_i0_rte_axu0_q_reg, :scout] => :rv0_t0_i0_rte_axu0_q_reg_scout
  port [:rv0_t0_i0_rte_axu0_q_reg, :dout] => :rv0_t0_i0_rte_axu0_q

  instance :rv0_t0_i0_rte_axu1_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_rte_axu1_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_rte_axu1_q_reg, :gd]
  port :clk => [:rv0_t0_i0_rte_axu1_q_reg, :clk]
  port :rst => [:rv0_t0_i0_rte_axu1_q_reg, :rst]
  port :tiup => [:rv0_t0_i0_rte_axu1_q_reg, :act]
  port :force_t => [:rv0_t0_i0_rte_axu1_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_rte_axu1_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_rte_axu1_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_rte_axu1_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_rte_axu1_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_rte_axu1_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_rte_axu1_q_reg, :mpw2_b]
  port :rv0_t0_i0_rte_axu1_q_reg_scin => [:rv0_t0_i0_rte_axu1_q_reg, :scin]
  port :rv0_t0_i0_rte_axu1_d => [:rv0_t0_i0_rte_axu1_q_reg, :din]
  port [:rv0_t0_i0_rte_axu1_q_reg, :scout] => :rv0_t0_i0_rte_axu1_q_reg_scout
  port [:rv0_t0_i0_rte_axu1_q_reg, :dout] => :rv0_t0_i0_rte_axu1_q

  instance :rv0_t0_i0_instr_q_reg, TriRlmregP26
  port :vdd => [:rv0_t0_i0_instr_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_instr_q_reg, :gd]
  port :clk => [:rv0_t0_i0_instr_q_reg, :clk]
  port :rst => [:rv0_t0_i0_instr_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_instr_q_reg, :act]
  port :force_t => [:rv0_t0_i0_instr_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_instr_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_instr_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_instr_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_instr_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_instr_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_instr_q_reg, :mpw2_b]
  port :rv0_t0_i0_instr_q_reg_scin => [:rv0_t0_i0_instr_q_reg, :scin]
  port :rv0_t0_i0_instr_d => [:rv0_t0_i0_instr_q_reg, :din]
  port [:rv0_t0_i0_instr_q_reg, :scout] => :rv0_t0_i0_instr_q_reg_scout
  port [:rv0_t0_i0_instr_q_reg, :dout] => :rv0_t0_i0_instr_q

  instance :rv0_t0_i0_ifar_q_reg, TriRlmregP30
  port :vdd => [:rv0_t0_i0_ifar_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_ifar_q_reg, :gd]
  port :clk => [:rv0_t0_i0_ifar_q_reg, :clk]
  port :rst => [:rv0_t0_i0_ifar_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_ifar_q_reg, :act]
  port :force_t => [:rv0_t0_i0_ifar_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_ifar_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_ifar_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_ifar_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_ifar_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_ifar_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_ifar_q_reg, :mpw2_b]
  port :rv0_t0_i0_ifar_q_reg_scin => [:rv0_t0_i0_ifar_q_reg, :scin]
  port :rv0_t0_i0_ifar_d => [:rv0_t0_i0_ifar_q_reg, :din]
  port [:rv0_t0_i0_ifar_q_reg, :scout] => :rv0_t0_i0_ifar_q_reg_scout
  port [:rv0_t0_i0_ifar_q_reg, :dout] => :rv0_t0_i0_ifar_q

  instance :rv0_t0_i0_ucode_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i0_ucode_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_ucode_q_reg, :gd]
  port :clk => [:rv0_t0_i0_ucode_q_reg, :clk]
  port :rst => [:rv0_t0_i0_ucode_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_ucode_q_reg, :act]
  port :force_t => [:rv0_t0_i0_ucode_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_ucode_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_ucode_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_ucode_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_ucode_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_ucode_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_ucode_q_reg, :mpw2_b]
  port :rv0_t0_i0_ucode_q_reg_scin => [:rv0_t0_i0_ucode_q_reg, :scin]
  port :rv0_t0_i0_ucode_d => [:rv0_t0_i0_ucode_q_reg, :din]
  port [:rv0_t0_i0_ucode_q_reg, :scout] => :rv0_t0_i0_ucode_q_reg_scout
  port [:rv0_t0_i0_ucode_q_reg, :dout] => :rv0_t0_i0_ucode_q

  instance :rv0_t0_i0_2ucode_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_2ucode_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_2ucode_q_reg, :gd]
  port :clk => [:rv0_t0_i0_2ucode_q_reg, :clk]
  port :rst => [:rv0_t0_i0_2ucode_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_2ucode_q_reg, :act]
  port :force_t => [:rv0_t0_i0_2ucode_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_2ucode_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_2ucode_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_2ucode_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_2ucode_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_2ucode_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_2ucode_q_reg, :mpw2_b]
  port :rv0_t0_i0_2ucode_q_reg_scin => [:rv0_t0_i0_2ucode_q_reg, :scin]
  port :rv0_t0_i0_2ucode_d => [:rv0_t0_i0_2ucode_q_reg, :din]
  port [:rv0_t0_i0_2ucode_q_reg, :scout] => :rv0_t0_i0_2ucode_q_reg_scout
  port [:rv0_t0_i0_2ucode_q_reg, :dout] => :rv0_t0_i0_2ucode_q

  instance :rv0_t0_i0_ucode_cnt_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i0_ucode_cnt_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_ucode_cnt_q_reg, :gd]
  port :clk => [:rv0_t0_i0_ucode_cnt_q_reg, :clk]
  port :rst => [:rv0_t0_i0_ucode_cnt_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_ucode_cnt_q_reg, :act]
  port :force_t => [:rv0_t0_i0_ucode_cnt_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_ucode_cnt_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_ucode_cnt_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_ucode_cnt_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_ucode_cnt_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_ucode_cnt_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_ucode_cnt_q_reg, :mpw2_b]
  port :rv0_t0_i0_ucode_cnt_q_reg_scin => [:rv0_t0_i0_ucode_cnt_q_reg, :scin]
  port :rv0_t0_i0_ucode_cnt_d => [:rv0_t0_i0_ucode_cnt_q_reg, :din]
  port [:rv0_t0_i0_ucode_cnt_q_reg, :scout] => :rv0_t0_i0_ucode_cnt_q_reg_scout
  port [:rv0_t0_i0_ucode_cnt_q_reg, :dout] => :rv0_t0_i0_ucode_cnt_q

  instance :rv0_t0_i0_itag_q_reg, TriRlmregP31
  port :vdd => [:rv0_t0_i0_itag_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_itag_q_reg, :gd]
  port :clk => [:rv0_t0_i0_itag_q_reg, :clk]
  port :rst => [:rv0_t0_i0_itag_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_itag_q_reg, :act]
  port :force_t => [:rv0_t0_i0_itag_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_itag_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_itag_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_itag_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_itag_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_itag_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_itag_q_reg, :mpw2_b]
  port :rv0_t0_i0_itag_q_reg_scin => [:rv0_t0_i0_itag_q_reg, :scin]
  port :rv0_t0_i0_itag_d => [:rv0_t0_i0_itag_q_reg, :din]
  port [:rv0_t0_i0_itag_q_reg, :scout] => :rv0_t0_i0_itag_q_reg_scout
  port [:rv0_t0_i0_itag_q_reg, :dout] => :rv0_t0_i0_itag_q

  instance :rv0_t0_i0_ord_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_ord_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_ord_q_reg, :gd]
  port :clk => [:rv0_t0_i0_ord_q_reg, :clk]
  port :rst => [:rv0_t0_i0_ord_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_ord_q_reg, :act]
  port :force_t => [:rv0_t0_i0_ord_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_ord_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_ord_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_ord_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_ord_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_ord_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_ord_q_reg, :mpw2_b]
  port :rv0_t0_i0_ord_q_reg_scin => [:rv0_t0_i0_ord_q_reg, :scin]
  port :rv0_t0_i0_ord_d => [:rv0_t0_i0_ord_q_reg, :din]
  port [:rv0_t0_i0_ord_q_reg, :scout] => :rv0_t0_i0_ord_q_reg_scout
  port [:rv0_t0_i0_ord_q_reg, :dout] => :rv0_t0_i0_ord_q

  instance :rv0_t0_i0_cord_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_cord_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_cord_q_reg, :gd]
  port :clk => [:rv0_t0_i0_cord_q_reg, :clk]
  port :rst => [:rv0_t0_i0_cord_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_cord_q_reg, :act]
  port :force_t => [:rv0_t0_i0_cord_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_cord_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_cord_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_cord_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_cord_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_cord_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_cord_q_reg, :mpw2_b]
  port :rv0_t0_i0_cord_q_reg_scin => [:rv0_t0_i0_cord_q_reg, :scin]
  port :rv0_t0_i0_cord_d => [:rv0_t0_i0_cord_q_reg, :din]
  port [:rv0_t0_i0_cord_q_reg, :scout] => :rv0_t0_i0_cord_q_reg_scout
  port [:rv0_t0_i0_cord_q_reg, :dout] => :rv0_t0_i0_cord_q

  instance :rv0_t0_i0_spec_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_spec_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_spec_q_reg, :gd]
  port :clk => [:rv0_t0_i0_spec_q_reg, :clk]
  port :rst => [:rv0_t0_i0_spec_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_spec_q_reg, :act]
  port :force_t => [:rv0_t0_i0_spec_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_spec_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_spec_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_spec_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_spec_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_spec_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_spec_q_reg, :mpw2_b]
  port :rv0_t0_i0_spec_q_reg_scin => [:rv0_t0_i0_spec_q_reg, :scin]
  port :rv0_t0_i0_spec_d => [:rv0_t0_i0_spec_q_reg, :din]
  port [:rv0_t0_i0_spec_q_reg, :scout] => :rv0_t0_i0_spec_q_reg_scout
  port [:rv0_t0_i0_spec_q_reg, :dout] => :rv0_t0_i0_spec_q

  instance :rv0_t0_i0_t1_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_t1_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_t1_v_q_reg, :gd]
  port :clk => [:rv0_t0_i0_t1_v_q_reg, :clk]
  port :rst => [:rv0_t0_i0_t1_v_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_t1_v_q_reg, :act]
  port :force_t => [:rv0_t0_i0_t1_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_t1_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_t1_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_t1_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_t1_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_t1_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_t1_v_q_reg, :mpw2_b]
  port :rv0_t0_i0_t1_v_q_reg_scin => [:rv0_t0_i0_t1_v_q_reg, :scin]
  port :rv0_t0_i0_t1_v_d => [:rv0_t0_i0_t1_v_q_reg, :din]
  port [:rv0_t0_i0_t1_v_q_reg, :scout] => :rv0_t0_i0_t1_v_q_reg_scout
  port [:rv0_t0_i0_t1_v_q_reg, :dout] => :rv0_t0_i0_t1_v_q

  instance :rv0_t0_i0_t1_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i0_t1_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_t1_p_q_reg, :gd]
  port :clk => [:rv0_t0_i0_t1_p_q_reg, :clk]
  port :rst => [:rv0_t0_i0_t1_p_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_t1_p_q_reg, :act]
  port :force_t => [:rv0_t0_i0_t1_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_t1_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_t1_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_t1_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_t1_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_t1_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_t1_p_q_reg, :mpw2_b]
  port :rv0_t0_i0_t1_p_q_reg_scin => [:rv0_t0_i0_t1_p_q_reg, :scin]
  port :rv0_t0_i0_t1_p_d => [:rv0_t0_i0_t1_p_q_reg, :din]
  port [:rv0_t0_i0_t1_p_q_reg, :scout] => :rv0_t0_i0_t1_p_q_reg_scout
  port [:rv0_t0_i0_t1_p_q_reg, :dout] => :rv0_t0_i0_t1_p_q

  instance :rv0_t0_i0_t1_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i0_t1_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_t1_t_q_reg, :gd]
  port :clk => [:rv0_t0_i0_t1_t_q_reg, :clk]
  port :rst => [:rv0_t0_i0_t1_t_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_t1_t_q_reg, :act]
  port :force_t => [:rv0_t0_i0_t1_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_t1_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_t1_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_t1_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_t1_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_t1_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_t1_t_q_reg, :mpw2_b]
  port :rv0_t0_i0_t1_t_q_reg_scin => [:rv0_t0_i0_t1_t_q_reg, :scin]
  port :rv0_t0_i0_t1_t_d => [:rv0_t0_i0_t1_t_q_reg, :din]
  port [:rv0_t0_i0_t1_t_q_reg, :scout] => :rv0_t0_i0_t1_t_q_reg_scout
  port [:rv0_t0_i0_t1_t_q_reg, :dout] => :rv0_t0_i0_t1_t_q

  instance :rv0_t0_i0_t2_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_t2_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_t2_v_q_reg, :gd]
  port :clk => [:rv0_t0_i0_t2_v_q_reg, :clk]
  port :rst => [:rv0_t0_i0_t2_v_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_t2_v_q_reg, :act]
  port :force_t => [:rv0_t0_i0_t2_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_t2_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_t2_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_t2_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_t2_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_t2_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_t2_v_q_reg, :mpw2_b]
  port :rv0_t0_i0_t2_v_q_reg_scin => [:rv0_t0_i0_t2_v_q_reg, :scin]
  port :rv0_t0_i0_t2_v_d => [:rv0_t0_i0_t2_v_q_reg, :din]
  port [:rv0_t0_i0_t2_v_q_reg, :scout] => :rv0_t0_i0_t2_v_q_reg_scout
  port [:rv0_t0_i0_t2_v_q_reg, :dout] => :rv0_t0_i0_t2_v_q

  instance :rv0_t0_i0_t2_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i0_t2_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_t2_p_q_reg, :gd]
  port :clk => [:rv0_t0_i0_t2_p_q_reg, :clk]
  port :rst => [:rv0_t0_i0_t2_p_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_t2_p_q_reg, :act]
  port :force_t => [:rv0_t0_i0_t2_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_t2_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_t2_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_t2_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_t2_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_t2_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_t2_p_q_reg, :mpw2_b]
  port :rv0_t0_i0_t2_p_q_reg_scin => [:rv0_t0_i0_t2_p_q_reg, :scin]
  port :rv0_t0_i0_t2_p_d => [:rv0_t0_i0_t2_p_q_reg, :din]
  port [:rv0_t0_i0_t2_p_q_reg, :scout] => :rv0_t0_i0_t2_p_q_reg_scout
  port [:rv0_t0_i0_t2_p_q_reg, :dout] => :rv0_t0_i0_t2_p_q

  instance :rv0_t0_i0_t2_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i0_t2_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_t2_t_q_reg, :gd]
  port :clk => [:rv0_t0_i0_t2_t_q_reg, :clk]
  port :rst => [:rv0_t0_i0_t2_t_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_t2_t_q_reg, :act]
  port :force_t => [:rv0_t0_i0_t2_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_t2_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_t2_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_t2_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_t2_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_t2_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_t2_t_q_reg, :mpw2_b]
  port :rv0_t0_i0_t2_t_q_reg_scin => [:rv0_t0_i0_t2_t_q_reg, :scin]
  port :rv0_t0_i0_t2_t_d => [:rv0_t0_i0_t2_t_q_reg, :din]
  port [:rv0_t0_i0_t2_t_q_reg, :scout] => :rv0_t0_i0_t2_t_q_reg_scout
  port [:rv0_t0_i0_t2_t_q_reg, :dout] => :rv0_t0_i0_t2_t_q

  instance :rv0_t0_i0_t3_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_t3_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_t3_v_q_reg, :gd]
  port :clk => [:rv0_t0_i0_t3_v_q_reg, :clk]
  port :rst => [:rv0_t0_i0_t3_v_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_t3_v_q_reg, :act]
  port :force_t => [:rv0_t0_i0_t3_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_t3_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_t3_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_t3_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_t3_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_t3_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_t3_v_q_reg, :mpw2_b]
  port :rv0_t0_i0_t3_v_q_reg_scin => [:rv0_t0_i0_t3_v_q_reg, :scin]
  port :rv0_t0_i0_t3_v_d => [:rv0_t0_i0_t3_v_q_reg, :din]
  port [:rv0_t0_i0_t3_v_q_reg, :scout] => :rv0_t0_i0_t3_v_q_reg_scout
  port [:rv0_t0_i0_t3_v_q_reg, :dout] => :rv0_t0_i0_t3_v_q

  instance :rv0_t0_i0_t3_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i0_t3_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_t3_p_q_reg, :gd]
  port :clk => [:rv0_t0_i0_t3_p_q_reg, :clk]
  port :rst => [:rv0_t0_i0_t3_p_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_t3_p_q_reg, :act]
  port :force_t => [:rv0_t0_i0_t3_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_t3_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_t3_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_t3_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_t3_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_t3_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_t3_p_q_reg, :mpw2_b]
  port :rv0_t0_i0_t3_p_q_reg_scin => [:rv0_t0_i0_t3_p_q_reg, :scin]
  port :rv0_t0_i0_t3_p_d => [:rv0_t0_i0_t3_p_q_reg, :din]
  port [:rv0_t0_i0_t3_p_q_reg, :scout] => :rv0_t0_i0_t3_p_q_reg_scout
  port [:rv0_t0_i0_t3_p_q_reg, :dout] => :rv0_t0_i0_t3_p_q

  instance :rv0_t0_i0_t3_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i0_t3_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_t3_t_q_reg, :gd]
  port :clk => [:rv0_t0_i0_t3_t_q_reg, :clk]
  port :rst => [:rv0_t0_i0_t3_t_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_t3_t_q_reg, :act]
  port :force_t => [:rv0_t0_i0_t3_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_t3_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_t3_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_t3_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_t3_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_t3_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_t3_t_q_reg, :mpw2_b]
  port :rv0_t0_i0_t3_t_q_reg_scin => [:rv0_t0_i0_t3_t_q_reg, :scin]
  port :rv0_t0_i0_t3_t_d => [:rv0_t0_i0_t3_t_q_reg, :din]
  port [:rv0_t0_i0_t3_t_q_reg, :scout] => :rv0_t0_i0_t3_t_q_reg_scout
  port [:rv0_t0_i0_t3_t_q_reg, :dout] => :rv0_t0_i0_t3_t_q

  instance :rv0_t0_i0_s1_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_s1_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s1_v_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s1_v_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s1_v_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s1_v_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s1_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s1_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s1_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s1_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s1_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s1_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s1_v_q_reg, :mpw2_b]
  port :rv0_t0_i0_s1_v_q_reg_scin => [:rv0_t0_i0_s1_v_q_reg, :scin]
  port :rv0_t0_i0_s1_v_d => [:rv0_t0_i0_s1_v_q_reg, :din]
  port [:rv0_t0_i0_s1_v_q_reg, :scout] => :rv0_t0_i0_s1_v_q_reg_scout
  port [:rv0_t0_i0_s1_v_q_reg, :dout] => :rv0_t0_i0_s1_v_q

  instance :rv0_t0_i0_s1_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i0_s1_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s1_p_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s1_p_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s1_p_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s1_p_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s1_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s1_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s1_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s1_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s1_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s1_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s1_p_q_reg, :mpw2_b]
  port :rv0_t0_i0_s1_p_q_reg_scin => [:rv0_t0_i0_s1_p_q_reg, :scin]
  port :rv0_t0_i0_s1_p_d => [:rv0_t0_i0_s1_p_q_reg, :din]
  port [:rv0_t0_i0_s1_p_q_reg, :scout] => :rv0_t0_i0_s1_p_q_reg_scout
  port [:rv0_t0_i0_s1_p_q_reg, :dout] => :rv0_t0_i0_s1_p_q

  instance :rv0_t0_i0_s1_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i0_s1_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s1_t_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s1_t_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s1_t_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s1_t_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s1_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s1_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s1_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s1_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s1_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s1_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s1_t_q_reg, :mpw2_b]
  port :rv0_t0_i0_s1_t_q_reg_scin => [:rv0_t0_i0_s1_t_q_reg, :scin]
  port :rv0_t0_i0_s1_t_d => [:rv0_t0_i0_s1_t_q_reg, :din]
  port [:rv0_t0_i0_s1_t_q_reg, :scout] => :rv0_t0_i0_s1_t_q_reg_scout
  port [:rv0_t0_i0_s1_t_q_reg, :dout] => :rv0_t0_i0_s1_t_q

  instance :rv0_t0_i0_s2_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_s2_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s2_v_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s2_v_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s2_v_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s2_v_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s2_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s2_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s2_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s2_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s2_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s2_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s2_v_q_reg, :mpw2_b]
  port :rv0_t0_i0_s2_v_q_reg_scin => [:rv0_t0_i0_s2_v_q_reg, :scin]
  port :rv0_t0_i0_s2_v_d => [:rv0_t0_i0_s2_v_q_reg, :din]
  port [:rv0_t0_i0_s2_v_q_reg, :scout] => :rv0_t0_i0_s2_v_q_reg_scout
  port [:rv0_t0_i0_s2_v_q_reg, :dout] => :rv0_t0_i0_s2_v_q

  instance :rv0_t0_i0_s2_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i0_s2_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s2_p_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s2_p_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s2_p_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s2_p_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s2_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s2_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s2_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s2_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s2_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s2_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s2_p_q_reg, :mpw2_b]
  port :rv0_t0_i0_s2_p_q_reg_scin => [:rv0_t0_i0_s2_p_q_reg, :scin]
  port :rv0_t0_i0_s2_p_d => [:rv0_t0_i0_s2_p_q_reg, :din]
  port [:rv0_t0_i0_s2_p_q_reg, :scout] => :rv0_t0_i0_s2_p_q_reg_scout
  port [:rv0_t0_i0_s2_p_q_reg, :dout] => :rv0_t0_i0_s2_p_q

  instance :rv0_t0_i0_s2_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i0_s2_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s2_t_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s2_t_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s2_t_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s2_t_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s2_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s2_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s2_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s2_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s2_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s2_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s2_t_q_reg, :mpw2_b]
  port :rv0_t0_i0_s2_t_q_reg_scin => [:rv0_t0_i0_s2_t_q_reg, :scin]
  port :rv0_t0_i0_s2_t_d => [:rv0_t0_i0_s2_t_q_reg, :din]
  port [:rv0_t0_i0_s2_t_q_reg, :scout] => :rv0_t0_i0_s2_t_q_reg_scout
  port [:rv0_t0_i0_s2_t_q_reg, :dout] => :rv0_t0_i0_s2_t_q

  instance :rv0_t0_i0_s3_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_s3_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s3_v_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s3_v_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s3_v_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s3_v_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s3_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s3_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s3_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s3_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s3_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s3_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s3_v_q_reg, :mpw2_b]
  port :rv0_t0_i0_s3_v_q_reg_scin => [:rv0_t0_i0_s3_v_q_reg, :scin]
  port :rv0_t0_i0_s3_v_d => [:rv0_t0_i0_s3_v_q_reg, :din]
  port [:rv0_t0_i0_s3_v_q_reg, :scout] => :rv0_t0_i0_s3_v_q_reg_scout
  port [:rv0_t0_i0_s3_v_q_reg, :dout] => :rv0_t0_i0_s3_v_q

  instance :rv0_t0_i0_s3_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i0_s3_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s3_p_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s3_p_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s3_p_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s3_p_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s3_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s3_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s3_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s3_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s3_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s3_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s3_p_q_reg, :mpw2_b]
  port :rv0_t0_i0_s3_p_q_reg_scin => [:rv0_t0_i0_s3_p_q_reg, :scin]
  port :rv0_t0_i0_s3_p_d => [:rv0_t0_i0_s3_p_q_reg, :din]
  port [:rv0_t0_i0_s3_p_q_reg, :scout] => :rv0_t0_i0_s3_p_q_reg_scout
  port [:rv0_t0_i0_s3_p_q_reg, :dout] => :rv0_t0_i0_s3_p_q

  instance :rv0_t0_i0_s3_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i0_s3_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s3_t_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s3_t_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s3_t_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s3_t_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s3_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s3_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s3_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s3_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s3_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s3_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s3_t_q_reg, :mpw2_b]
  port :rv0_t0_i0_s3_t_q_reg_scin => [:rv0_t0_i0_s3_t_q_reg, :scin]
  port :rv0_t0_i0_s3_t_d => [:rv0_t0_i0_s3_t_q_reg, :din]
  port [:rv0_t0_i0_s3_t_q_reg, :scout] => :rv0_t0_i0_s3_t_q_reg_scout
  port [:rv0_t0_i0_s3_t_q_reg, :dout] => :rv0_t0_i0_s3_t_q

  instance :rv0_t0_i0_s1_itag_q_reg, TriRlmregP31
  port :vdd => [:rv0_t0_i0_s1_itag_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s1_itag_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s1_itag_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s1_itag_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s1_itag_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s1_itag_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s1_itag_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s1_itag_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s1_itag_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s1_itag_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s1_itag_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s1_itag_q_reg, :mpw2_b]
  port :rv0_t0_i0_s1_itag_q_reg_scin => [:rv0_t0_i0_s1_itag_q_reg, :scin]
  port :rv0_t0_i0_s1_itag_d => [:rv0_t0_i0_s1_itag_q_reg, :din]
  port [:rv0_t0_i0_s1_itag_q_reg, :scout] => :rv0_t0_i0_s1_itag_q_reg_scout
  port [:rv0_t0_i0_s1_itag_q_reg, :dout] => :rv0_t0_i0_s1_itag_q

  instance :rv0_t0_i0_s2_itag_q_reg, TriRlmregP31
  port :vdd => [:rv0_t0_i0_s2_itag_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s2_itag_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s2_itag_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s2_itag_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s2_itag_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s2_itag_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s2_itag_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s2_itag_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s2_itag_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s2_itag_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s2_itag_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s2_itag_q_reg, :mpw2_b]
  port :rv0_t0_i0_s2_itag_q_reg_scin => [:rv0_t0_i0_s2_itag_q_reg, :scin]
  port :rv0_t0_i0_s2_itag_d => [:rv0_t0_i0_s2_itag_q_reg, :din]
  port [:rv0_t0_i0_s2_itag_q_reg, :scout] => :rv0_t0_i0_s2_itag_q_reg_scout
  port [:rv0_t0_i0_s2_itag_q_reg, :dout] => :rv0_t0_i0_s2_itag_q

  instance :rv0_t0_i0_s3_itag_q_reg, TriRlmregP31
  port :vdd => [:rv0_t0_i0_s3_itag_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_s3_itag_q_reg, :gd]
  port :clk => [:rv0_t0_i0_s3_itag_q_reg, :clk]
  port :rst => [:rv0_t0_i0_s3_itag_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_s3_itag_q_reg, :act]
  port :force_t => [:rv0_t0_i0_s3_itag_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_s3_itag_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_s3_itag_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_s3_itag_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_s3_itag_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_s3_itag_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_s3_itag_q_reg, :mpw2_b]
  port :rv0_t0_i0_s3_itag_q_reg_scin => [:rv0_t0_i0_s3_itag_q_reg, :scin]
  port :rv0_t0_i0_s3_itag_d => [:rv0_t0_i0_s3_itag_q_reg, :din]
  port [:rv0_t0_i0_s3_itag_q_reg, :scout] => :rv0_t0_i0_s3_itag_q_reg_scout
  port [:rv0_t0_i0_s3_itag_q_reg, :dout] => :rv0_t0_i0_s3_itag_q

  instance :rv0_t0_i0_ilat_q_reg, TriRlmregP14
  port :vdd => [:rv0_t0_i0_ilat_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_ilat_q_reg, :gd]
  port :clk => [:rv0_t0_i0_ilat_q_reg, :clk]
  port :rst => [:rv0_t0_i0_ilat_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_ilat_q_reg, :act]
  port :force_t => [:rv0_t0_i0_ilat_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_ilat_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_ilat_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_ilat_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_ilat_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_ilat_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_ilat_q_reg, :mpw2_b]
  port :rv0_t0_i0_ilat_q_reg_scin => [:rv0_t0_i0_ilat_q_reg, :scin]
  port :rv0_t0_i0_ilat_d => [:rv0_t0_i0_ilat_q_reg, :din]
  port [:rv0_t0_i0_ilat_q_reg, :scout] => :rv0_t0_i0_ilat_q_reg_scout
  port [:rv0_t0_i0_ilat_q_reg, :dout] => :rv0_t0_i0_ilat_q

  instance :rv0_t0_i0_branch_q_reg, TriRlmregP
  port :vdd => [:rv0_t0_i0_branch_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_branch_q_reg, :gd]
  port :clk => [:rv0_t0_i0_branch_q_reg, :clk]
  port :rst => [:rv0_t0_i0_branch_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_branch_q_reg, :act]
  port :force_t => [:rv0_t0_i0_branch_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_branch_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_branch_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_branch_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_branch_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_branch_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_branch_q_reg, :mpw2_b]
  port :rv0_t0_i0_branch_q_reg_scin => [:rv0_t0_i0_branch_q_reg, :scin]
  port :rv0_t0_i0_branch_d => [:rv0_t0_i0_branch_q_reg, :din]
  port [:rv0_t0_i0_branch_q_reg, :scout] => :rv0_t0_i0_branch_q_reg_scout
  port [:rv0_t0_i0_branch_q_reg, :dout] => :rv0_t0_i0_branch_q

  instance :rv0_t0_i0_isLoad_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_isLoad_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_isLoad_q_reg, :gd]
  port :clk => [:rv0_t0_i0_isLoad_q_reg, :clk]
  port :rst => [:rv0_t0_i0_isLoad_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_isLoad_q_reg, :act]
  port :force_t => [:rv0_t0_i0_isLoad_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_isLoad_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_isLoad_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_isLoad_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_isLoad_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_isLoad_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_isLoad_q_reg, :mpw2_b]
  port :rv0_t0_i0_isLoad_q_reg_scin => [:rv0_t0_i0_isLoad_q_reg, :scin]
  port :rv0_t0_i0_isLoad_d => [:rv0_t0_i0_isLoad_q_reg, :din]
  port [:rv0_t0_i0_isLoad_q_reg, :scout] => :rv0_t0_i0_isLoad_q_reg_scout
  port [:rv0_t0_i0_isLoad_q_reg, :dout] => :rv0_t0_i0_isLoad_q

  instance :rv0_t0_i0_isStore_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i0_isStore_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_isStore_q_reg, :gd]
  port :clk => [:rv0_t0_i0_isStore_q_reg, :clk]
  port :rst => [:rv0_t0_i0_isStore_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_isStore_q_reg, :act]
  port :force_t => [:rv0_t0_i0_isStore_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_isStore_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_isStore_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_isStore_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_isStore_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_isStore_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_isStore_q_reg, :mpw2_b]
  port :rv0_t0_i0_isStore_q_reg_scin => [:rv0_t0_i0_isStore_q_reg, :scin]
  port :rv0_t0_i0_isStore_d => [:rv0_t0_i0_isStore_q_reg, :din]
  port [:rv0_t0_i0_isStore_q_reg, :scout] => :rv0_t0_i0_isStore_q_reg_scout
  port [:rv0_t0_i0_isStore_q_reg, :dout] => :rv0_t0_i0_isStore_q

  instance :rv0_t0_i0_spare_q_reg, TriRlmregP14
  port :vdd => [:rv0_t0_i0_spare_q_reg, :vd]
  port :gnd => [:rv0_t0_i0_spare_q_reg, :gd]
  port :clk => [:rv0_t0_i0_spare_q_reg, :clk]
  port :rst => [:rv0_t0_i0_spare_q_reg, :rst]
  port :iu6_t0_i0_act => [:rv0_t0_i0_spare_q_reg, :act]
  port :force_t => [:rv0_t0_i0_spare_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i0_spare_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i0_spare_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i0_spare_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i0_spare_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i0_spare_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i0_spare_q_reg, :mpw2_b]
  port :rv0_t0_i0_spare_q_reg_scin => [:rv0_t0_i0_spare_q_reg, :scin]
  port :rv0_t0_i0_spare_d => [:rv0_t0_i0_spare_q_reg, :din]
  port [:rv0_t0_i0_spare_q_reg, :scout] => :rv0_t0_i0_spare_q_reg_scout
  port [:rv0_t0_i0_spare_q_reg, :dout] => :rv0_t0_i0_spare_q

  instance :rv0_t0_i1_vld_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_vld_reg, :vd]
  port :gnd => [:rv0_t0_i1_vld_reg, :gd]
  port :clk => [:rv0_t0_i1_vld_reg, :clk]
  port :rst => [:rv0_t0_i1_vld_reg, :rst]
  port :tiup => [:rv0_t0_i1_vld_reg, :act]
  port :force_t => [:rv0_t0_i1_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_vld_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_vld_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_vld_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_vld_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_vld_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_vld_reg, :mpw2_b]
  port :rv0_t0_i1_vld_reg_scin => [:rv0_t0_i1_vld_reg, :scin]
  port :rv0_t0_i1_vld_d => [:rv0_t0_i1_vld_reg, :din]
  port [:rv0_t0_i1_vld_reg, :scout] => :rv0_t0_i1_vld_reg_scout
  port [:rv0_t0_i1_vld_reg, :dout] => :rv0_t0_i1_vld_q

  instance :rv0_t0_i1_rte_lq_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_rte_lq_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_rte_lq_q_reg, :gd]
  port :clk => [:rv0_t0_i1_rte_lq_q_reg, :clk]
  port :rst => [:rv0_t0_i1_rte_lq_q_reg, :rst]
  port :tiup => [:rv0_t0_i1_rte_lq_q_reg, :act]
  port :force_t => [:rv0_t0_i1_rte_lq_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_rte_lq_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_rte_lq_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_rte_lq_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_rte_lq_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_rte_lq_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_rte_lq_q_reg, :mpw2_b]
  port :rv0_t0_i1_rte_lq_q_reg_scin => [:rv0_t0_i1_rte_lq_q_reg, :scin]
  port :rv0_t0_i1_rte_lq_d => [:rv0_t0_i1_rte_lq_q_reg, :din]
  port [:rv0_t0_i1_rte_lq_q_reg, :scout] => :rv0_t0_i1_rte_lq_q_reg_scout
  port [:rv0_t0_i1_rte_lq_q_reg, :dout] => :rv0_t0_i1_rte_lq_q

  instance :rv0_t0_i1_rte_sq_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_rte_sq_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_rte_sq_q_reg, :gd]
  port :clk => [:rv0_t0_i1_rte_sq_q_reg, :clk]
  port :rst => [:rv0_t0_i1_rte_sq_q_reg, :rst]
  port :tiup => [:rv0_t0_i1_rte_sq_q_reg, :act]
  port :force_t => [:rv0_t0_i1_rte_sq_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_rte_sq_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_rte_sq_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_rte_sq_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_rte_sq_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_rte_sq_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_rte_sq_q_reg, :mpw2_b]
  port :rv0_t0_i1_rte_sq_q_reg_scin => [:rv0_t0_i1_rte_sq_q_reg, :scin]
  port :rv0_t0_i1_rte_sq_d => [:rv0_t0_i1_rte_sq_q_reg, :din]
  port [:rv0_t0_i1_rte_sq_q_reg, :scout] => :rv0_t0_i1_rte_sq_q_reg_scout
  port [:rv0_t0_i1_rte_sq_q_reg, :dout] => :rv0_t0_i1_rte_sq_q

  instance :rv0_t0_i1_rte_fx0_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_rte_fx0_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_rte_fx0_q_reg, :gd]
  port :clk => [:rv0_t0_i1_rte_fx0_q_reg, :clk]
  port :rst => [:rv0_t0_i1_rte_fx0_q_reg, :rst]
  port :tiup => [:rv0_t0_i1_rte_fx0_q_reg, :act]
  port :force_t => [:rv0_t0_i1_rte_fx0_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_rte_fx0_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_rte_fx0_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_rte_fx0_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_rte_fx0_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_rte_fx0_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_rte_fx0_q_reg, :mpw2_b]
  port :rv0_t0_i1_rte_fx0_q_reg_scin => [:rv0_t0_i1_rte_fx0_q_reg, :scin]
  port :rv0_t0_i1_rte_fx0_d => [:rv0_t0_i1_rte_fx0_q_reg, :din]
  port [:rv0_t0_i1_rte_fx0_q_reg, :scout] => :rv0_t0_i1_rte_fx0_q_reg_scout
  port [:rv0_t0_i1_rte_fx0_q_reg, :dout] => :rv0_t0_i1_rte_fx0_q

  instance :rv0_t0_i1_rte_fx1_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_rte_fx1_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_rte_fx1_q_reg, :gd]
  port :clk => [:rv0_t0_i1_rte_fx1_q_reg, :clk]
  port :rst => [:rv0_t0_i1_rte_fx1_q_reg, :rst]
  port :tiup => [:rv0_t0_i1_rte_fx1_q_reg, :act]
  port :force_t => [:rv0_t0_i1_rte_fx1_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_rte_fx1_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_rte_fx1_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_rte_fx1_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_rte_fx1_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_rte_fx1_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_rte_fx1_q_reg, :mpw2_b]
  port :rv0_t0_i1_rte_fx1_q_reg_scin => [:rv0_t0_i1_rte_fx1_q_reg, :scin]
  port :rv0_t0_i1_rte_fx1_d => [:rv0_t0_i1_rte_fx1_q_reg, :din]
  port [:rv0_t0_i1_rte_fx1_q_reg, :scout] => :rv0_t0_i1_rte_fx1_q_reg_scout
  port [:rv0_t0_i1_rte_fx1_q_reg, :dout] => :rv0_t0_i1_rte_fx1_q

  instance :rv0_t0_i1_rte_axu0_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_rte_axu0_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_rte_axu0_q_reg, :gd]
  port :clk => [:rv0_t0_i1_rte_axu0_q_reg, :clk]
  port :rst => [:rv0_t0_i1_rte_axu0_q_reg, :rst]
  port :tiup => [:rv0_t0_i1_rte_axu0_q_reg, :act]
  port :force_t => [:rv0_t0_i1_rte_axu0_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_rte_axu0_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_rte_axu0_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_rte_axu0_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_rte_axu0_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_rte_axu0_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_rte_axu0_q_reg, :mpw2_b]
  port :rv0_t0_i1_rte_axu0_q_reg_scin => [:rv0_t0_i1_rte_axu0_q_reg, :scin]
  port :rv0_t0_i1_rte_axu0_d => [:rv0_t0_i1_rte_axu0_q_reg, :din]
  port [:rv0_t0_i1_rte_axu0_q_reg, :scout] => :rv0_t0_i1_rte_axu0_q_reg_scout
  port [:rv0_t0_i1_rte_axu0_q_reg, :dout] => :rv0_t0_i1_rte_axu0_q

  instance :rv0_t0_i1_rte_axu1_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_rte_axu1_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_rte_axu1_q_reg, :gd]
  port :clk => [:rv0_t0_i1_rte_axu1_q_reg, :clk]
  port :rst => [:rv0_t0_i1_rte_axu1_q_reg, :rst]
  port :tiup => [:rv0_t0_i1_rte_axu1_q_reg, :act]
  port :force_t => [:rv0_t0_i1_rte_axu1_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_rte_axu1_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_rte_axu1_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_rte_axu1_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_rte_axu1_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_rte_axu1_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_rte_axu1_q_reg, :mpw2_b]
  port :rv0_t0_i1_rte_axu1_q_reg_scin => [:rv0_t0_i1_rte_axu1_q_reg, :scin]
  port :rv0_t0_i1_rte_axu1_d => [:rv0_t0_i1_rte_axu1_q_reg, :din]
  port [:rv0_t0_i1_rte_axu1_q_reg, :scout] => :rv0_t0_i1_rte_axu1_q_reg_scout
  port [:rv0_t0_i1_rte_axu1_q_reg, :dout] => :rv0_t0_i1_rte_axu1_q

  instance :rv0_t0_i1_instr_q_reg, TriRlmregP26
  port :vdd => [:rv0_t0_i1_instr_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_instr_q_reg, :gd]
  port :clk => [:rv0_t0_i1_instr_q_reg, :clk]
  port :rst => [:rv0_t0_i1_instr_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_instr_q_reg, :act]
  port :force_t => [:rv0_t0_i1_instr_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_instr_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_instr_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_instr_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_instr_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_instr_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_instr_q_reg, :mpw2_b]
  port :rv0_t0_i1_instr_q_reg_scin => [:rv0_t0_i1_instr_q_reg, :scin]
  port :rv0_t0_i1_instr_d => [:rv0_t0_i1_instr_q_reg, :din]
  port [:rv0_t0_i1_instr_q_reg, :scout] => :rv0_t0_i1_instr_q_reg_scout
  port [:rv0_t0_i1_instr_q_reg, :dout] => :rv0_t0_i1_instr_q

  instance :rv0_t0_i1_ifar_q_reg, TriRlmregP30
  port :vdd => [:rv0_t0_i1_ifar_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_ifar_q_reg, :gd]
  port :clk => [:rv0_t0_i1_ifar_q_reg, :clk]
  port :rst => [:rv0_t0_i1_ifar_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_ifar_q_reg, :act]
  port :force_t => [:rv0_t0_i1_ifar_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_ifar_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_ifar_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_ifar_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_ifar_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_ifar_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_ifar_q_reg, :mpw2_b]
  port :rv0_t0_i1_ifar_q_reg_scin => [:rv0_t0_i1_ifar_q_reg, :scin]
  port :rv0_t0_i1_ifar_d => [:rv0_t0_i1_ifar_q_reg, :din]
  port [:rv0_t0_i1_ifar_q_reg, :scout] => :rv0_t0_i1_ifar_q_reg_scout
  port [:rv0_t0_i1_ifar_q_reg, :dout] => :rv0_t0_i1_ifar_q

  instance :rv0_t0_i1_ucode_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i1_ucode_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_ucode_q_reg, :gd]
  port :clk => [:rv0_t0_i1_ucode_q_reg, :clk]
  port :rst => [:rv0_t0_i1_ucode_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_ucode_q_reg, :act]
  port :force_t => [:rv0_t0_i1_ucode_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_ucode_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_ucode_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_ucode_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_ucode_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_ucode_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_ucode_q_reg, :mpw2_b]
  port :rv0_t0_i1_ucode_q_reg_scin => [:rv0_t0_i1_ucode_q_reg, :scin]
  port :rv0_t0_i1_ucode_d => [:rv0_t0_i1_ucode_q_reg, :din]
  port [:rv0_t0_i1_ucode_q_reg, :scout] => :rv0_t0_i1_ucode_q_reg_scout
  port [:rv0_t0_i1_ucode_q_reg, :dout] => :rv0_t0_i1_ucode_q

  instance :rv0_t0_i1_ucode_cnt_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i1_ucode_cnt_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_ucode_cnt_q_reg, :gd]
  port :clk => [:rv0_t0_i1_ucode_cnt_q_reg, :clk]
  port :rst => [:rv0_t0_i1_ucode_cnt_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_ucode_cnt_q_reg, :act]
  port :force_t => [:rv0_t0_i1_ucode_cnt_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_ucode_cnt_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_ucode_cnt_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_ucode_cnt_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_ucode_cnt_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_ucode_cnt_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_ucode_cnt_q_reg, :mpw2_b]
  port :rv0_t0_i1_ucode_cnt_q_reg_scin => [:rv0_t0_i1_ucode_cnt_q_reg, :scin]
  port :rv0_t0_i1_ucode_cnt_d => [:rv0_t0_i1_ucode_cnt_q_reg, :din]
  port [:rv0_t0_i1_ucode_cnt_q_reg, :scout] => :rv0_t0_i1_ucode_cnt_q_reg_scout
  port [:rv0_t0_i1_ucode_cnt_q_reg, :dout] => :rv0_t0_i1_ucode_cnt_q

  instance :rv0_t0_i1_itag_q_reg, TriRlmregP31
  port :vdd => [:rv0_t0_i1_itag_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_itag_q_reg, :gd]
  port :clk => [:rv0_t0_i1_itag_q_reg, :clk]
  port :rst => [:rv0_t0_i1_itag_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_itag_q_reg, :act]
  port :force_t => [:rv0_t0_i1_itag_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_itag_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_itag_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_itag_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_itag_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_itag_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_itag_q_reg, :mpw2_b]
  port :rv0_t0_i1_itag_q_reg_scin => [:rv0_t0_i1_itag_q_reg, :scin]
  port :rv0_t0_i1_itag_d => [:rv0_t0_i1_itag_q_reg, :din]
  port [:rv0_t0_i1_itag_q_reg, :scout] => :rv0_t0_i1_itag_q_reg_scout
  port [:rv0_t0_i1_itag_q_reg, :dout] => :rv0_t0_i1_itag_q

  instance :rv0_t0_i1_ord_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_ord_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_ord_q_reg, :gd]
  port :clk => [:rv0_t0_i1_ord_q_reg, :clk]
  port :rst => [:rv0_t0_i1_ord_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_ord_q_reg, :act]
  port :force_t => [:rv0_t0_i1_ord_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_ord_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_ord_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_ord_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_ord_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_ord_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_ord_q_reg, :mpw2_b]
  port :rv0_t0_i1_ord_q_reg_scin => [:rv0_t0_i1_ord_q_reg, :scin]
  port :rv0_t0_i1_ord_d => [:rv0_t0_i1_ord_q_reg, :din]
  port [:rv0_t0_i1_ord_q_reg, :scout] => :rv0_t0_i1_ord_q_reg_scout
  port [:rv0_t0_i1_ord_q_reg, :dout] => :rv0_t0_i1_ord_q

  instance :rv0_t0_i1_cord_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_cord_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_cord_q_reg, :gd]
  port :clk => [:rv0_t0_i1_cord_q_reg, :clk]
  port :rst => [:rv0_t0_i1_cord_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_cord_q_reg, :act]
  port :force_t => [:rv0_t0_i1_cord_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_cord_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_cord_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_cord_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_cord_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_cord_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_cord_q_reg, :mpw2_b]
  port :rv0_t0_i1_cord_q_reg_scin => [:rv0_t0_i1_cord_q_reg, :scin]
  port :rv0_t0_i1_cord_d => [:rv0_t0_i1_cord_q_reg, :din]
  port [:rv0_t0_i1_cord_q_reg, :scout] => :rv0_t0_i1_cord_q_reg_scout
  port [:rv0_t0_i1_cord_q_reg, :dout] => :rv0_t0_i1_cord_q

  instance :rv0_t0_i1_spec_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_spec_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_spec_q_reg, :gd]
  port :clk => [:rv0_t0_i1_spec_q_reg, :clk]
  port :rst => [:rv0_t0_i1_spec_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_spec_q_reg, :act]
  port :force_t => [:rv0_t0_i1_spec_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_spec_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_spec_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_spec_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_spec_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_spec_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_spec_q_reg, :mpw2_b]
  port :rv0_t0_i1_spec_q_reg_scin => [:rv0_t0_i1_spec_q_reg, :scin]
  port :rv0_t0_i1_spec_d => [:rv0_t0_i1_spec_q_reg, :din]
  port [:rv0_t0_i1_spec_q_reg, :scout] => :rv0_t0_i1_spec_q_reg_scout
  port [:rv0_t0_i1_spec_q_reg, :dout] => :rv0_t0_i1_spec_q

  instance :rv0_t0_i1_t1_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_t1_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_t1_v_q_reg, :gd]
  port :clk => [:rv0_t0_i1_t1_v_q_reg, :clk]
  port :rst => [:rv0_t0_i1_t1_v_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_t1_v_q_reg, :act]
  port :force_t => [:rv0_t0_i1_t1_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_t1_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_t1_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_t1_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_t1_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_t1_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_t1_v_q_reg, :mpw2_b]
  port :rv0_t0_i1_t1_v_q_reg_scin => [:rv0_t0_i1_t1_v_q_reg, :scin]
  port :rv0_t0_i1_t1_v_d => [:rv0_t0_i1_t1_v_q_reg, :din]
  port [:rv0_t0_i1_t1_v_q_reg, :scout] => :rv0_t0_i1_t1_v_q_reg_scout
  port [:rv0_t0_i1_t1_v_q_reg, :dout] => :rv0_t0_i1_t1_v_q

  instance :rv0_t0_i1_t1_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i1_t1_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_t1_p_q_reg, :gd]
  port :clk => [:rv0_t0_i1_t1_p_q_reg, :clk]
  port :rst => [:rv0_t0_i1_t1_p_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_t1_p_q_reg, :act]
  port :force_t => [:rv0_t0_i1_t1_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_t1_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_t1_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_t1_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_t1_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_t1_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_t1_p_q_reg, :mpw2_b]
  port :rv0_t0_i1_t1_p_q_reg_scin => [:rv0_t0_i1_t1_p_q_reg, :scin]
  port :rv0_t0_i1_t1_p_d => [:rv0_t0_i1_t1_p_q_reg, :din]
  port [:rv0_t0_i1_t1_p_q_reg, :scout] => :rv0_t0_i1_t1_p_q_reg_scout
  port [:rv0_t0_i1_t1_p_q_reg, :dout] => :rv0_t0_i1_t1_p_q

  instance :rv0_t0_i1_t1_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i1_t1_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_t1_t_q_reg, :gd]
  port :clk => [:rv0_t0_i1_t1_t_q_reg, :clk]
  port :rst => [:rv0_t0_i1_t1_t_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_t1_t_q_reg, :act]
  port :force_t => [:rv0_t0_i1_t1_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_t1_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_t1_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_t1_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_t1_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_t1_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_t1_t_q_reg, :mpw2_b]
  port :rv0_t0_i1_t1_t_q_reg_scin => [:rv0_t0_i1_t1_t_q_reg, :scin]
  port :rv0_t0_i1_t1_t_d => [:rv0_t0_i1_t1_t_q_reg, :din]
  port [:rv0_t0_i1_t1_t_q_reg, :scout] => :rv0_t0_i1_t1_t_q_reg_scout
  port [:rv0_t0_i1_t1_t_q_reg, :dout] => :rv0_t0_i1_t1_t_q

  instance :rv0_t0_i1_t2_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_t2_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_t2_v_q_reg, :gd]
  port :clk => [:rv0_t0_i1_t2_v_q_reg, :clk]
  port :rst => [:rv0_t0_i1_t2_v_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_t2_v_q_reg, :act]
  port :force_t => [:rv0_t0_i1_t2_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_t2_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_t2_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_t2_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_t2_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_t2_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_t2_v_q_reg, :mpw2_b]
  port :rv0_t0_i1_t2_v_q_reg_scin => [:rv0_t0_i1_t2_v_q_reg, :scin]
  port :rv0_t0_i1_t2_v_d => [:rv0_t0_i1_t2_v_q_reg, :din]
  port [:rv0_t0_i1_t2_v_q_reg, :scout] => :rv0_t0_i1_t2_v_q_reg_scout
  port [:rv0_t0_i1_t2_v_q_reg, :dout] => :rv0_t0_i1_t2_v_q

  instance :rv0_t0_i1_t2_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i1_t2_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_t2_p_q_reg, :gd]
  port :clk => [:rv0_t0_i1_t2_p_q_reg, :clk]
  port :rst => [:rv0_t0_i1_t2_p_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_t2_p_q_reg, :act]
  port :force_t => [:rv0_t0_i1_t2_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_t2_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_t2_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_t2_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_t2_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_t2_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_t2_p_q_reg, :mpw2_b]
  port :rv0_t0_i1_t2_p_q_reg_scin => [:rv0_t0_i1_t2_p_q_reg, :scin]
  port :rv0_t0_i1_t2_p_d => [:rv0_t0_i1_t2_p_q_reg, :din]
  port [:rv0_t0_i1_t2_p_q_reg, :scout] => :rv0_t0_i1_t2_p_q_reg_scout
  port [:rv0_t0_i1_t2_p_q_reg, :dout] => :rv0_t0_i1_t2_p_q

  instance :rv0_t0_i1_t2_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i1_t2_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_t2_t_q_reg, :gd]
  port :clk => [:rv0_t0_i1_t2_t_q_reg, :clk]
  port :rst => [:rv0_t0_i1_t2_t_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_t2_t_q_reg, :act]
  port :force_t => [:rv0_t0_i1_t2_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_t2_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_t2_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_t2_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_t2_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_t2_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_t2_t_q_reg, :mpw2_b]
  port :rv0_t0_i1_t2_t_q_reg_scin => [:rv0_t0_i1_t2_t_q_reg, :scin]
  port :rv0_t0_i1_t2_t_d => [:rv0_t0_i1_t2_t_q_reg, :din]
  port [:rv0_t0_i1_t2_t_q_reg, :scout] => :rv0_t0_i1_t2_t_q_reg_scout
  port [:rv0_t0_i1_t2_t_q_reg, :dout] => :rv0_t0_i1_t2_t_q

  instance :rv0_t0_i1_t3_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_t3_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_t3_v_q_reg, :gd]
  port :clk => [:rv0_t0_i1_t3_v_q_reg, :clk]
  port :rst => [:rv0_t0_i1_t3_v_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_t3_v_q_reg, :act]
  port :force_t => [:rv0_t0_i1_t3_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_t3_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_t3_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_t3_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_t3_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_t3_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_t3_v_q_reg, :mpw2_b]
  port :rv0_t0_i1_t3_v_q_reg_scin => [:rv0_t0_i1_t3_v_q_reg, :scin]
  port :rv0_t0_i1_t3_v_d => [:rv0_t0_i1_t3_v_q_reg, :din]
  port [:rv0_t0_i1_t3_v_q_reg, :scout] => :rv0_t0_i1_t3_v_q_reg_scout
  port [:rv0_t0_i1_t3_v_q_reg, :dout] => :rv0_t0_i1_t3_v_q

  instance :rv0_t0_i1_t3_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i1_t3_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_t3_p_q_reg, :gd]
  port :clk => [:rv0_t0_i1_t3_p_q_reg, :clk]
  port :rst => [:rv0_t0_i1_t3_p_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_t3_p_q_reg, :act]
  port :force_t => [:rv0_t0_i1_t3_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_t3_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_t3_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_t3_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_t3_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_t3_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_t3_p_q_reg, :mpw2_b]
  port :rv0_t0_i1_t3_p_q_reg_scin => [:rv0_t0_i1_t3_p_q_reg, :scin]
  port :rv0_t0_i1_t3_p_d => [:rv0_t0_i1_t3_p_q_reg, :din]
  port [:rv0_t0_i1_t3_p_q_reg, :scout] => :rv0_t0_i1_t3_p_q_reg_scout
  port [:rv0_t0_i1_t3_p_q_reg, :dout] => :rv0_t0_i1_t3_p_q

  instance :rv0_t0_i1_t3_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i1_t3_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_t3_t_q_reg, :gd]
  port :clk => [:rv0_t0_i1_t3_t_q_reg, :clk]
  port :rst => [:rv0_t0_i1_t3_t_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_t3_t_q_reg, :act]
  port :force_t => [:rv0_t0_i1_t3_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_t3_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_t3_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_t3_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_t3_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_t3_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_t3_t_q_reg, :mpw2_b]
  port :rv0_t0_i1_t3_t_q_reg_scin => [:rv0_t0_i1_t3_t_q_reg, :scin]
  port :rv0_t0_i1_t3_t_d => [:rv0_t0_i1_t3_t_q_reg, :din]
  port [:rv0_t0_i1_t3_t_q_reg, :scout] => :rv0_t0_i1_t3_t_q_reg_scout
  port [:rv0_t0_i1_t3_t_q_reg, :dout] => :rv0_t0_i1_t3_t_q

  instance :rv0_t0_i1_s1_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_s1_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s1_v_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s1_v_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s1_v_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s1_v_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s1_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s1_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s1_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s1_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s1_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s1_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s1_v_q_reg, :mpw2_b]
  port :rv0_t0_i1_s1_v_q_reg_scin => [:rv0_t0_i1_s1_v_q_reg, :scin]
  port :rv0_t0_i1_s1_v_d => [:rv0_t0_i1_s1_v_q_reg, :din]
  port [:rv0_t0_i1_s1_v_q_reg, :scout] => :rv0_t0_i1_s1_v_q_reg_scout
  port [:rv0_t0_i1_s1_v_q_reg, :dout] => :rv0_t0_i1_s1_v_q

  instance :rv0_t0_i1_s1_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i1_s1_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s1_p_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s1_p_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s1_p_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s1_p_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s1_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s1_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s1_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s1_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s1_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s1_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s1_p_q_reg, :mpw2_b]
  port :rv0_t0_i1_s1_p_q_reg_scin => [:rv0_t0_i1_s1_p_q_reg, :scin]
  port :rv0_t0_i1_s1_p_d => [:rv0_t0_i1_s1_p_q_reg, :din]
  port [:rv0_t0_i1_s1_p_q_reg, :scout] => :rv0_t0_i1_s1_p_q_reg_scout
  port [:rv0_t0_i1_s1_p_q_reg, :dout] => :rv0_t0_i1_s1_p_q

  instance :rv0_t0_i1_s1_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i1_s1_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s1_t_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s1_t_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s1_t_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s1_t_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s1_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s1_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s1_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s1_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s1_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s1_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s1_t_q_reg, :mpw2_b]
  port :rv0_t0_i1_s1_t_q_reg_scin => [:rv0_t0_i1_s1_t_q_reg, :scin]
  port :rv0_t0_i1_s1_t_d => [:rv0_t0_i1_s1_t_q_reg, :din]
  port [:rv0_t0_i1_s1_t_q_reg, :scout] => :rv0_t0_i1_s1_t_q_reg_scout
  port [:rv0_t0_i1_s1_t_q_reg, :dout] => :rv0_t0_i1_s1_t_q

  instance :rv0_t0_i1_s2_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_s2_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s2_v_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s2_v_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s2_v_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s2_v_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s2_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s2_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s2_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s2_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s2_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s2_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s2_v_q_reg, :mpw2_b]
  port :rv0_t0_i1_s2_v_q_reg_scin => [:rv0_t0_i1_s2_v_q_reg, :scin]
  port :rv0_t0_i1_s2_v_d => [:rv0_t0_i1_s2_v_q_reg, :din]
  port [:rv0_t0_i1_s2_v_q_reg, :scout] => :rv0_t0_i1_s2_v_q_reg_scout
  port [:rv0_t0_i1_s2_v_q_reg, :dout] => :rv0_t0_i1_s2_v_q

  instance :rv0_t0_i1_s2_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i1_s2_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s2_p_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s2_p_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s2_p_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s2_p_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s2_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s2_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s2_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s2_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s2_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s2_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s2_p_q_reg, :mpw2_b]
  port :rv0_t0_i1_s2_p_q_reg_scin => [:rv0_t0_i1_s2_p_q_reg, :scin]
  port :rv0_t0_i1_s2_p_d => [:rv0_t0_i1_s2_p_q_reg, :din]
  port [:rv0_t0_i1_s2_p_q_reg, :scout] => :rv0_t0_i1_s2_p_q_reg_scout
  port [:rv0_t0_i1_s2_p_q_reg, :dout] => :rv0_t0_i1_s2_p_q

  instance :rv0_t0_i1_s2_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i1_s2_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s2_t_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s2_t_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s2_t_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s2_t_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s2_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s2_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s2_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s2_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s2_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s2_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s2_t_q_reg, :mpw2_b]
  port :rv0_t0_i1_s2_t_q_reg_scin => [:rv0_t0_i1_s2_t_q_reg, :scin]
  port :rv0_t0_i1_s2_t_d => [:rv0_t0_i1_s2_t_q_reg, :din]
  port [:rv0_t0_i1_s2_t_q_reg, :scout] => :rv0_t0_i1_s2_t_q_reg_scout
  port [:rv0_t0_i1_s2_t_q_reg, :dout] => :rv0_t0_i1_s2_t_q

  instance :rv0_t0_i1_s3_v_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_s3_v_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s3_v_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s3_v_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s3_v_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s3_v_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s3_v_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s3_v_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s3_v_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s3_v_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s3_v_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s3_v_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s3_v_q_reg, :mpw2_b]
  port :rv0_t0_i1_s3_v_q_reg_scin => [:rv0_t0_i1_s3_v_q_reg, :scin]
  port :rv0_t0_i1_s3_v_d => [:rv0_t0_i1_s3_v_q_reg, :din]
  port [:rv0_t0_i1_s3_v_q_reg, :scout] => :rv0_t0_i1_s3_v_q_reg_scout
  port [:rv0_t0_i1_s3_v_q_reg, :dout] => :rv0_t0_i1_s3_v_q

  instance :rv0_t0_i1_s3_p_q_reg, TriRlmregP3
  port :vdd => [:rv0_t0_i1_s3_p_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s3_p_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s3_p_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s3_p_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s3_p_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s3_p_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s3_p_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s3_p_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s3_p_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s3_p_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s3_p_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s3_p_q_reg, :mpw2_b]
  port :rv0_t0_i1_s3_p_q_reg_scin => [:rv0_t0_i1_s3_p_q_reg, :scin]
  port :rv0_t0_i1_s3_p_d => [:rv0_t0_i1_s3_p_q_reg, :din]
  port [:rv0_t0_i1_s3_p_q_reg, :scout] => :rv0_t0_i1_s3_p_q_reg_scout
  port [:rv0_t0_i1_s3_p_q_reg, :dout] => :rv0_t0_i1_s3_p_q

  instance :rv0_t0_i1_s3_t_q_reg, TriRlmregP22
  port :vdd => [:rv0_t0_i1_s3_t_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s3_t_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s3_t_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s3_t_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s3_t_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s3_t_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s3_t_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s3_t_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s3_t_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s3_t_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s3_t_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s3_t_q_reg, :mpw2_b]
  port :rv0_t0_i1_s3_t_q_reg_scin => [:rv0_t0_i1_s3_t_q_reg, :scin]
  port :rv0_t0_i1_s3_t_d => [:rv0_t0_i1_s3_t_q_reg, :din]
  port [:rv0_t0_i1_s3_t_q_reg, :scout] => :rv0_t0_i1_s3_t_q_reg_scout
  port [:rv0_t0_i1_s3_t_q_reg, :dout] => :rv0_t0_i1_s3_t_q

  instance :rv0_t0_i1_s1_itag_q_reg, TriRlmregP31
  port :vdd => [:rv0_t0_i1_s1_itag_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s1_itag_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s1_itag_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s1_itag_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s1_itag_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s1_itag_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s1_itag_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s1_itag_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s1_itag_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s1_itag_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s1_itag_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s1_itag_q_reg, :mpw2_b]
  port :rv0_t0_i1_s1_itag_q_reg_scin => [:rv0_t0_i1_s1_itag_q_reg, :scin]
  port :rv0_t0_i1_s1_itag_d => [:rv0_t0_i1_s1_itag_q_reg, :din]
  port [:rv0_t0_i1_s1_itag_q_reg, :scout] => :rv0_t0_i1_s1_itag_q_reg_scout
  port [:rv0_t0_i1_s1_itag_q_reg, :dout] => :rv0_t0_i1_s1_itag_q

  instance :rv0_t0_i1_s2_itag_q_reg, TriRlmregP31
  port :vdd => [:rv0_t0_i1_s2_itag_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s2_itag_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s2_itag_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s2_itag_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s2_itag_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s2_itag_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s2_itag_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s2_itag_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s2_itag_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s2_itag_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s2_itag_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s2_itag_q_reg, :mpw2_b]
  port :rv0_t0_i1_s2_itag_q_reg_scin => [:rv0_t0_i1_s2_itag_q_reg, :scin]
  port :rv0_t0_i1_s2_itag_d => [:rv0_t0_i1_s2_itag_q_reg, :din]
  port [:rv0_t0_i1_s2_itag_q_reg, :scout] => :rv0_t0_i1_s2_itag_q_reg_scout
  port [:rv0_t0_i1_s2_itag_q_reg, :dout] => :rv0_t0_i1_s2_itag_q

  instance :rv0_t0_i1_s3_itag_q_reg, TriRlmregP31
  port :vdd => [:rv0_t0_i1_s3_itag_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s3_itag_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s3_itag_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s3_itag_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s3_itag_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s3_itag_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s3_itag_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s3_itag_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s3_itag_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s3_itag_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s3_itag_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s3_itag_q_reg, :mpw2_b]
  port :rv0_t0_i1_s3_itag_q_reg_scin => [:rv0_t0_i1_s3_itag_q_reg, :scin]
  port :rv0_t0_i1_s3_itag_d => [:rv0_t0_i1_s3_itag_q_reg, :din]
  port [:rv0_t0_i1_s3_itag_q_reg, :scout] => :rv0_t0_i1_s3_itag_q_reg_scout
  port [:rv0_t0_i1_s3_itag_q_reg, :dout] => :rv0_t0_i1_s3_itag_q

  instance :rv0_t0_i1_s1_dep_hit_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_s1_dep_hit_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s1_dep_hit_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s1_dep_hit_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s1_dep_hit_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s1_dep_hit_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s1_dep_hit_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s1_dep_hit_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s1_dep_hit_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s1_dep_hit_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s1_dep_hit_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s1_dep_hit_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s1_dep_hit_q_reg, :mpw2_b]
  port :rv0_t0_i1_s1_dep_hit_q_reg_scin => [:rv0_t0_i1_s1_dep_hit_q_reg, :scin]
  port :rv0_t0_i1_s1_dep_hit_d => [:rv0_t0_i1_s1_dep_hit_q_reg, :din]
  port [:rv0_t0_i1_s1_dep_hit_q_reg, :scout] => :rv0_t0_i1_s1_dep_hit_q_reg_scout
  port [:rv0_t0_i1_s1_dep_hit_q_reg, :dout] => :rv0_t0_i1_s1_dep_hit_q

  instance :rv0_t0_i1_s2_dep_hit_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_s2_dep_hit_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s2_dep_hit_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s2_dep_hit_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s2_dep_hit_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s2_dep_hit_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s2_dep_hit_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s2_dep_hit_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s2_dep_hit_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s2_dep_hit_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s2_dep_hit_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s2_dep_hit_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s2_dep_hit_q_reg, :mpw2_b]
  port :rv0_t0_i1_s2_dep_hit_q_reg_scin => [:rv0_t0_i1_s2_dep_hit_q_reg, :scin]
  port :rv0_t0_i1_s2_dep_hit_d => [:rv0_t0_i1_s2_dep_hit_q_reg, :din]
  port [:rv0_t0_i1_s2_dep_hit_q_reg, :scout] => :rv0_t0_i1_s2_dep_hit_q_reg_scout
  port [:rv0_t0_i1_s2_dep_hit_q_reg, :dout] => :rv0_t0_i1_s2_dep_hit_q

  instance :rv0_t0_i1_s3_dep_hit_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_s3_dep_hit_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_s3_dep_hit_q_reg, :gd]
  port :clk => [:rv0_t0_i1_s3_dep_hit_q_reg, :clk]
  port :rst => [:rv0_t0_i1_s3_dep_hit_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_s3_dep_hit_q_reg, :act]
  port :force_t => [:rv0_t0_i1_s3_dep_hit_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_s3_dep_hit_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_s3_dep_hit_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_s3_dep_hit_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_s3_dep_hit_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_s3_dep_hit_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_s3_dep_hit_q_reg, :mpw2_b]
  port :rv0_t0_i1_s3_dep_hit_q_reg_scin => [:rv0_t0_i1_s3_dep_hit_q_reg, :scin]
  port :rv0_t0_i1_s3_dep_hit_d => [:rv0_t0_i1_s3_dep_hit_q_reg, :din]
  port [:rv0_t0_i1_s3_dep_hit_q_reg, :scout] => :rv0_t0_i1_s3_dep_hit_q_reg_scout
  port [:rv0_t0_i1_s3_dep_hit_q_reg, :dout] => :rv0_t0_i1_s3_dep_hit_q

  instance :rv0_t0_i1_ilat_q_reg, TriRlmregP14
  port :vdd => [:rv0_t0_i1_ilat_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_ilat_q_reg, :gd]
  port :clk => [:rv0_t0_i1_ilat_q_reg, :clk]
  port :rst => [:rv0_t0_i1_ilat_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_ilat_q_reg, :act]
  port :force_t => [:rv0_t0_i1_ilat_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_ilat_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_ilat_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_ilat_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_ilat_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_ilat_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_ilat_q_reg, :mpw2_b]
  port :rv0_t0_i1_ilat_q_reg_scin => [:rv0_t0_i1_ilat_q_reg, :scin]
  port :rv0_t0_i1_ilat_d => [:rv0_t0_i1_ilat_q_reg, :din]
  port [:rv0_t0_i1_ilat_q_reg, :scout] => :rv0_t0_i1_ilat_q_reg_scout
  port [:rv0_t0_i1_ilat_q_reg, :dout] => :rv0_t0_i1_ilat_q

  instance :rv0_t0_i1_branch_q_reg, TriRlmregP
  port :vdd => [:rv0_t0_i1_branch_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_branch_q_reg, :gd]
  port :clk => [:rv0_t0_i1_branch_q_reg, :clk]
  port :rst => [:rv0_t0_i1_branch_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_branch_q_reg, :act]
  port :force_t => [:rv0_t0_i1_branch_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_branch_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_branch_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_branch_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_branch_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_branch_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_branch_q_reg, :mpw2_b]
  port :rv0_t0_i1_branch_q_reg_scin => [:rv0_t0_i1_branch_q_reg, :scin]
  port :rv0_t0_i1_branch_d => [:rv0_t0_i1_branch_q_reg, :din]
  port [:rv0_t0_i1_branch_q_reg, :scout] => :rv0_t0_i1_branch_q_reg_scout
  port [:rv0_t0_i1_branch_q_reg, :dout] => :rv0_t0_i1_branch_q

  instance :rv0_t0_i1_isLoad_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_isLoad_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_isLoad_q_reg, :gd]
  port :clk => [:rv0_t0_i1_isLoad_q_reg, :clk]
  port :rst => [:rv0_t0_i1_isLoad_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_isLoad_q_reg, :act]
  port :force_t => [:rv0_t0_i1_isLoad_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_isLoad_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_isLoad_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_isLoad_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_isLoad_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_isLoad_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_isLoad_q_reg, :mpw2_b]
  port :rv0_t0_i1_isLoad_q_reg_scin => [:rv0_t0_i1_isLoad_q_reg, :scin]
  port :rv0_t0_i1_isLoad_d => [:rv0_t0_i1_isLoad_q_reg, :din]
  port [:rv0_t0_i1_isLoad_q_reg, :scout] => :rv0_t0_i1_isLoad_q_reg_scout
  port [:rv0_t0_i1_isLoad_q_reg, :dout] => :rv0_t0_i1_isLoad_q

  instance :rv0_t0_i1_isStore_q_reg, TriRlmlatchP
  port :vdd => [:rv0_t0_i1_isStore_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_isStore_q_reg, :gd]
  port :clk => [:rv0_t0_i1_isStore_q_reg, :clk]
  port :rst => [:rv0_t0_i1_isStore_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_isStore_q_reg, :act]
  port :force_t => [:rv0_t0_i1_isStore_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_isStore_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_isStore_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_isStore_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_isStore_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_isStore_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_isStore_q_reg, :mpw2_b]
  port :rv0_t0_i1_isStore_q_reg_scin => [:rv0_t0_i1_isStore_q_reg, :scin]
  port :rv0_t0_i1_isStore_d => [:rv0_t0_i1_isStore_q_reg, :din]
  port [:rv0_t0_i1_isStore_q_reg, :scout] => :rv0_t0_i1_isStore_q_reg_scout
  port [:rv0_t0_i1_isStore_q_reg, :dout] => :rv0_t0_i1_isStore_q

  instance :rv0_t0_i1_spare_q_reg, TriRlmregP14
  port :vdd => [:rv0_t0_i1_spare_q_reg, :vd]
  port :gnd => [:rv0_t0_i1_spare_q_reg, :gd]
  port :clk => [:rv0_t0_i1_spare_q_reg, :clk]
  port :rst => [:rv0_t0_i1_spare_q_reg, :rst]
  port :iu6_t0_i1_act => [:rv0_t0_i1_spare_q_reg, :act]
  port :force_t => [:rv0_t0_i1_spare_q_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_t0_i1_spare_q_reg, :thold_b]
  port :d_mode => [:rv0_t0_i1_spare_q_reg, :d_mode]
  port :sg_0 => [:rv0_t0_i1_spare_q_reg, :sg]
  port :delay_lclkr => [:rv0_t0_i1_spare_q_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_t0_i1_spare_q_reg, :mpw1_b]
  port :mpw2_b => [:rv0_t0_i1_spare_q_reg, :mpw2_b]
  port :rv0_t0_i1_spare_q_reg_scin => [:rv0_t0_i1_spare_q_reg, :scin]
  port :rv0_t0_i1_spare_d => [:rv0_t0_i1_spare_q_reg, :din]
  port [:rv0_t0_i1_spare_q_reg, :scout] => :rv0_t0_i1_spare_q_reg_scout
  port [:rv0_t0_i1_spare_q_reg, :dout] => :rv0_t0_i1_spare_q

  instance :rv0_instr_i0_flushed_reg, TriRlmregP29
  port :vdd => [:rv0_instr_i0_flushed_reg, :vd]
  port :gnd => [:rv0_instr_i0_flushed_reg, :gd]
  port :clk => [:rv0_instr_i0_flushed_reg, :clk]
  port :rst => [:rv0_instr_i0_flushed_reg, :rst]
  port :tiup => [:rv0_instr_i0_flushed_reg, :act]
  port :force_t => [:rv0_instr_i0_flushed_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_instr_i0_flushed_reg, :thold_b]
  port :d_mode => [:rv0_instr_i0_flushed_reg, :d_mode]
  port :sg_0 => [:rv0_instr_i0_flushed_reg, :sg]
  port :delay_lclkr => [:rv0_instr_i0_flushed_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_instr_i0_flushed_reg, :mpw1_b]
  port :mpw2_b => [:rv0_instr_i0_flushed_reg, :mpw2_b]
  port :rv0_instr_i0_flushed_reg_scin => [:rv0_instr_i0_flushed_reg, :scin]
  port :rv0_instr_i0_flushed_d => [:rv0_instr_i0_flushed_reg, :din]
  port [:rv0_instr_i0_flushed_reg, :scout] => :rv0_instr_i0_flushed_reg_scout
  port [:rv0_instr_i0_flushed_reg, :dout] => :rv0_instr_i0_flushed_q

  instance :rv0_instr_i1_flushed_reg, TriRlmregP29
  port :vdd => [:rv0_instr_i1_flushed_reg, :vd]
  port :gnd => [:rv0_instr_i1_flushed_reg, :gd]
  port :clk => [:rv0_instr_i1_flushed_reg, :clk]
  port :rst => [:rv0_instr_i1_flushed_reg, :rst]
  port :tiup => [:rv0_instr_i1_flushed_reg, :act]
  port :force_t => [:rv0_instr_i1_flushed_reg, :force_t]
  port :func_sl_thold_0_b => [:rv0_instr_i1_flushed_reg, :thold_b]
  port :d_mode => [:rv0_instr_i1_flushed_reg, :d_mode]
  port :sg_0 => [:rv0_instr_i1_flushed_reg, :sg]
  port :delay_lclkr => [:rv0_instr_i1_flushed_reg, :delay_lclkr]
  port :mpw1_b => [:rv0_instr_i1_flushed_reg, :mpw1_b]
  port :mpw2_b => [:rv0_instr_i1_flushed_reg, :mpw2_b]
  port :rv0_instr_i1_flushed_reg_scin => [:rv0_instr_i1_flushed_reg, :scin]
  port :rv0_instr_i1_flushed_d => [:rv0_instr_i1_flushed_reg, :din]
  port [:rv0_instr_i1_flushed_reg, :scout] => :rv0_instr_i1_flushed_reg_scout
  port [:rv0_instr_i1_flushed_reg, :dout] => :rv0_instr_i1_flushed_q

  instance :rv1_lq_instr_i0_vld_reg, TriRlmregP29
  port :vdd => [:rv1_lq_instr_i0_vld_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_vld_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_vld_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_vld_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_vld_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_vld_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_vld_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_vld_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_vld_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_vld_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_vld_reg, :mpw2_b]
  port :rv1_lq_instr_i0_vld_reg_scin => [:rv1_lq_instr_i0_vld_reg, :scin]
  port :rv1_lq_instr_i0_vld_d => [:rv1_lq_instr_i0_vld_reg, :din]
  port [:rv1_lq_instr_i0_vld_reg, :scout] => :rv1_lq_instr_i0_vld_reg_scout
  port [:rv1_lq_instr_i0_vld_reg, :dout] => :rv1_lq_instr_i0_vld_q

  instance :rv1_lq_instr_i0_rte_lq_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i0_rte_lq_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_rte_lq_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_rte_lq_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_rte_lq_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_rte_lq_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_rte_lq_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_rte_lq_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_rte_lq_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_rte_lq_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_rte_lq_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_rte_lq_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_rte_lq_reg, :mpw2_b]
  port :rv1_lq_instr_i0_rte_lq_reg_scin => [:rv1_lq_instr_i0_rte_lq_reg, :scin]
  port :rv1_lq_instr_i0_rte_lq_d => [:rv1_lq_instr_i0_rte_lq_reg, :din]
  port [:rv1_lq_instr_i0_rte_lq_reg, :scout] => :rv1_lq_instr_i0_rte_lq_reg_scout
  port [:rv1_lq_instr_i0_rte_lq_reg, :dout] => :rv1_lq_instr_i0_rte_lq_q

  instance :rv1_lq_instr_i0_rte_sq_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i0_rte_sq_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_rte_sq_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_rte_sq_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_rte_sq_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_rte_sq_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_rte_sq_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_rte_sq_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_rte_sq_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_rte_sq_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_rte_sq_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_rte_sq_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_rte_sq_reg, :mpw2_b]
  port :rv1_lq_instr_i0_rte_sq_reg_scin => [:rv1_lq_instr_i0_rte_sq_reg, :scin]
  port :rv1_lq_instr_i0_rte_sq_d => [:rv1_lq_instr_i0_rte_sq_reg, :din]
  port [:rv1_lq_instr_i0_rte_sq_reg, :scout] => :rv1_lq_instr_i0_rte_sq_reg_scout
  port [:rv1_lq_instr_i0_rte_sq_reg, :dout] => :rv1_lq_instr_i0_rte_sq_q

  instance :rv1_lq_instr_i0_ucode_preissue_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i0_ucode_preissue_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_ucode_preissue_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_ucode_preissue_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_ucode_preissue_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_ucode_preissue_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_ucode_preissue_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_ucode_preissue_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_ucode_preissue_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_ucode_preissue_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_ucode_preissue_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_ucode_preissue_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_ucode_preissue_reg, :mpw2_b]
  port :rv1_lq_instr_i0_ucode_preissue_reg_scin => [:rv1_lq_instr_i0_ucode_preissue_reg, :scin]
  port :rv1_lq_instr_i0_ucode_preissue_d => [:rv1_lq_instr_i0_ucode_preissue_reg, :din]
  port [:rv1_lq_instr_i0_ucode_preissue_reg, :scout] => :rv1_lq_instr_i0_ucode_preissue_reg_scout
  port [:rv1_lq_instr_i0_ucode_preissue_reg, :dout] => :rv1_lq_instr_i0_ucode_preissue_q

  instance :rv1_lq_instr_i0_2ucode_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i0_2ucode_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_2ucode_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_2ucode_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_2ucode_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_2ucode_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_2ucode_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_2ucode_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_2ucode_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_2ucode_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_2ucode_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_2ucode_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_2ucode_reg, :mpw2_b]
  port :rv1_lq_instr_i0_2ucode_reg_scin => [:rv1_lq_instr_i0_2ucode_reg, :scin]
  port :rv1_lq_instr_i0_2ucode_d => [:rv1_lq_instr_i0_2ucode_reg, :din]
  port [:rv1_lq_instr_i0_2ucode_reg, :scout] => :rv1_lq_instr_i0_2ucode_reg_scout
  port [:rv1_lq_instr_i0_2ucode_reg, :dout] => :rv1_lq_instr_i0_2ucode_q

  instance :rv1_lq_instr_i0_ucode_cnt_reg, TriRlmregP22
  port :vdd => [:rv1_lq_instr_i0_ucode_cnt_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_ucode_cnt_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_ucode_cnt_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_ucode_cnt_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_ucode_cnt_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_ucode_cnt_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_ucode_cnt_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_ucode_cnt_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_ucode_cnt_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_ucode_cnt_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_ucode_cnt_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_ucode_cnt_reg, :mpw2_b]
  port :rv1_lq_instr_i0_ucode_cnt_reg_scin => [:rv1_lq_instr_i0_ucode_cnt_reg, :scin]
  port :rv1_lq_instr_i0_ucode_cnt_d => [:rv1_lq_instr_i0_ucode_cnt_reg, :din]
  port [:rv1_lq_instr_i0_ucode_cnt_reg, :scout] => :rv1_lq_instr_i0_ucode_cnt_reg_scout
  port [:rv1_lq_instr_i0_ucode_cnt_reg, :dout] => :rv1_lq_instr_i0_ucode_cnt_q

  instance :rv1_lq_instr_i0_s3_t_reg, TriRlmregP22
  port :vdd => [:rv1_lq_instr_i0_s3_t_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_s3_t_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_s3_t_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_s3_t_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_s3_t_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_s3_t_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_s3_t_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_s3_t_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_s3_t_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_s3_t_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_s3_t_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_s3_t_reg, :mpw2_b]
  port :rv1_lq_instr_i0_s3_t_reg_scin => [:rv1_lq_instr_i0_s3_t_reg, :scin]
  port :rv1_lq_instr_i0_s3_t_d => [:rv1_lq_instr_i0_s3_t_reg, :din]
  port [:rv1_lq_instr_i0_s3_t_reg, :scout] => :rv1_lq_instr_i0_s3_t_reg_scout
  port [:rv1_lq_instr_i0_s3_t_reg, :dout] => :rv1_lq_instr_i0_s3_t_q

  instance :rv1_lq_instr_i0_isLoad_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i0_isLoad_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_isLoad_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_isLoad_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_isLoad_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_isLoad_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_isLoad_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_isLoad_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_isLoad_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_isLoad_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_isLoad_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_isLoad_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_isLoad_reg, :mpw2_b]
  port :rv1_lq_instr_i0_isLoad_reg_scin => [:rv1_lq_instr_i0_isLoad_reg, :scin]
  port :rv1_lq_instr_i0_isLoad_d => [:rv1_lq_instr_i0_isLoad_reg, :din]
  port [:rv1_lq_instr_i0_isLoad_reg, :scout] => :rv1_lq_instr_i0_isLoad_reg_scout
  port [:rv1_lq_instr_i0_isLoad_reg, :dout] => :rv1_lq_instr_i0_isLoad_q

  instance :rv1_lq_instr_i0_isStore_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i0_isStore_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_isStore_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_isStore_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_isStore_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_isStore_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_isStore_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_isStore_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_isStore_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_isStore_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_isStore_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_isStore_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_isStore_reg, :mpw2_b]
  port :rv1_lq_instr_i0_isStore_reg_scin => [:rv1_lq_instr_i0_isStore_reg, :scin]
  port :rv1_lq_instr_i0_isStore_d => [:rv1_lq_instr_i0_isStore_reg, :din]
  port [:rv1_lq_instr_i0_isStore_reg, :scout] => :rv1_lq_instr_i0_isStore_reg_scout
  port [:rv1_lq_instr_i0_isStore_reg, :dout] => :rv1_lq_instr_i0_isStore_q

  instance :rv1_lq_instr_i0_itag_reg, TriRlmregP31
  port :vdd => [:rv1_lq_instr_i0_itag_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_itag_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_itag_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_itag_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_itag_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_itag_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_itag_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_itag_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_itag_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_itag_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_itag_reg, :mpw2_b]
  port :rv1_lq_instr_i0_itag_reg_scin => [:rv1_lq_instr_i0_itag_reg, :scin]
  port :rv1_lq_instr_i0_itag_d => [:rv1_lq_instr_i0_itag_reg, :din]
  port [:rv1_lq_instr_i0_itag_reg, :scout] => :rv1_lq_instr_i0_itag_reg_scout
  port [:rv1_lq_instr_i0_itag_reg, :dout] => :rv1_lq_instr_i0_itag_q

  instance :rv1_lq_instr_i0_ifar_reg, TriRlmregP32
  port :vdd => [:rv1_lq_instr_i0_ifar_reg, :vd]
  port :gnd => [:rv1_lq_instr_i0_ifar_reg, :gd]
  port :clk => [:rv1_lq_instr_i0_ifar_reg, :clk]
  port :rst => [:rv1_lq_instr_i0_ifar_reg, :rst]
  port :tiup => [:rv1_lq_instr_i0_ifar_reg, :act]
  port :force_t => [:rv1_lq_instr_i0_ifar_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i0_ifar_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i0_ifar_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i0_ifar_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i0_ifar_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i0_ifar_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i0_ifar_reg, :mpw2_b]
  port :rv1_lq_instr_i0_ifar_reg_scin => [:rv1_lq_instr_i0_ifar_reg, :scin]
  port :rv1_lq_instr_i0_ifar_d => [:rv1_lq_instr_i0_ifar_reg, :din]
  port [:rv1_lq_instr_i0_ifar_reg, :scout] => :rv1_lq_instr_i0_ifar_reg_scout
  port [:rv1_lq_instr_i0_ifar_reg, :dout] => :rv1_lq_instr_i0_ifar_q

  instance :rv1_lq_instr_i1_vld_reg, TriRlmregP29
  port :vdd => [:rv1_lq_instr_i1_vld_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_vld_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_vld_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_vld_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_vld_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_vld_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_vld_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_vld_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_vld_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_vld_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_vld_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_vld_reg, :mpw2_b]
  port :rv1_lq_instr_i1_vld_reg_scin => [:rv1_lq_instr_i1_vld_reg, :scin]
  port :rv1_lq_instr_i1_vld_d => [:rv1_lq_instr_i1_vld_reg, :din]
  port [:rv1_lq_instr_i1_vld_reg, :scout] => :rv1_lq_instr_i1_vld_reg_scout
  port [:rv1_lq_instr_i1_vld_reg, :dout] => :rv1_lq_instr_i1_vld_q

  instance :rv1_lq_instr_i1_rte_lq_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i1_rte_lq_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_rte_lq_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_rte_lq_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_rte_lq_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_rte_lq_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_rte_lq_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_rte_lq_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_rte_lq_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_rte_lq_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_rte_lq_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_rte_lq_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_rte_lq_reg, :mpw2_b]
  port :rv1_lq_instr_i1_rte_lq_reg_scin => [:rv1_lq_instr_i1_rte_lq_reg, :scin]
  port :rv1_lq_instr_i1_rte_lq_d => [:rv1_lq_instr_i1_rte_lq_reg, :din]
  port [:rv1_lq_instr_i1_rte_lq_reg, :scout] => :rv1_lq_instr_i1_rte_lq_reg_scout
  port [:rv1_lq_instr_i1_rte_lq_reg, :dout] => :rv1_lq_instr_i1_rte_lq_q

  instance :rv1_lq_instr_i1_rte_sq_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i1_rte_sq_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_rte_sq_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_rte_sq_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_rte_sq_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_rte_sq_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_rte_sq_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_rte_sq_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_rte_sq_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_rte_sq_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_rte_sq_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_rte_sq_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_rte_sq_reg, :mpw2_b]
  port :rv1_lq_instr_i1_rte_sq_reg_scin => [:rv1_lq_instr_i1_rte_sq_reg, :scin]
  port :rv1_lq_instr_i1_rte_sq_d => [:rv1_lq_instr_i1_rte_sq_reg, :din]
  port [:rv1_lq_instr_i1_rte_sq_reg, :scout] => :rv1_lq_instr_i1_rte_sq_reg_scout
  port [:rv1_lq_instr_i1_rte_sq_reg, :dout] => :rv1_lq_instr_i1_rte_sq_q

  instance :rv1_lq_instr_i1_ucode_preissue_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i1_ucode_preissue_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_ucode_preissue_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_ucode_preissue_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_ucode_preissue_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_ucode_preissue_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_ucode_preissue_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_ucode_preissue_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_ucode_preissue_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_ucode_preissue_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_ucode_preissue_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_ucode_preissue_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_ucode_preissue_reg, :mpw2_b]
  port :rv1_lq_instr_i1_ucode_preissue_reg_scin => [:rv1_lq_instr_i1_ucode_preissue_reg, :scin]
  port :rv1_lq_instr_i1_ucode_preissue_d => [:rv1_lq_instr_i1_ucode_preissue_reg, :din]
  port [:rv1_lq_instr_i1_ucode_preissue_reg, :scout] => :rv1_lq_instr_i1_ucode_preissue_reg_scout
  port [:rv1_lq_instr_i1_ucode_preissue_reg, :dout] => :rv1_lq_instr_i1_ucode_preissue_q

  instance :rv1_lq_instr_i1_2ucode_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i1_2ucode_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_2ucode_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_2ucode_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_2ucode_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_2ucode_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_2ucode_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_2ucode_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_2ucode_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_2ucode_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_2ucode_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_2ucode_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_2ucode_reg, :mpw2_b]
  port :rv1_lq_instr_i1_2ucode_reg_scin => [:rv1_lq_instr_i1_2ucode_reg, :scin]
  port :rv1_lq_instr_i1_2ucode_d => [:rv1_lq_instr_i1_2ucode_reg, :din]
  port [:rv1_lq_instr_i1_2ucode_reg, :scout] => :rv1_lq_instr_i1_2ucode_reg_scout
  port [:rv1_lq_instr_i1_2ucode_reg, :dout] => :rv1_lq_instr_i1_2ucode_q

  instance :rv1_lq_instr_i1_ucode_cnt_reg, TriRlmregP22
  port :vdd => [:rv1_lq_instr_i1_ucode_cnt_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_ucode_cnt_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_ucode_cnt_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_ucode_cnt_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_ucode_cnt_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_ucode_cnt_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_ucode_cnt_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_ucode_cnt_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_ucode_cnt_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_ucode_cnt_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_ucode_cnt_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_ucode_cnt_reg, :mpw2_b]
  port :rv1_lq_instr_i1_ucode_cnt_reg_scin => [:rv1_lq_instr_i1_ucode_cnt_reg, :scin]
  port :rv1_lq_instr_i1_ucode_cnt_d => [:rv1_lq_instr_i1_ucode_cnt_reg, :din]
  port [:rv1_lq_instr_i1_ucode_cnt_reg, :scout] => :rv1_lq_instr_i1_ucode_cnt_reg_scout
  port [:rv1_lq_instr_i1_ucode_cnt_reg, :dout] => :rv1_lq_instr_i1_ucode_cnt_q

  instance :rv1_lq_instr_i1_s3_t_reg, TriRlmregP22
  port :vdd => [:rv1_lq_instr_i1_s3_t_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_s3_t_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_s3_t_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_s3_t_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_s3_t_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_s3_t_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_s3_t_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_s3_t_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_s3_t_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_s3_t_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_s3_t_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_s3_t_reg, :mpw2_b]
  port :rv1_lq_instr_i1_s3_t_reg_scin => [:rv1_lq_instr_i1_s3_t_reg, :scin]
  port :rv1_lq_instr_i1_s3_t_d => [:rv1_lq_instr_i1_s3_t_reg, :din]
  port [:rv1_lq_instr_i1_s3_t_reg, :scout] => :rv1_lq_instr_i1_s3_t_reg_scout
  port [:rv1_lq_instr_i1_s3_t_reg, :dout] => :rv1_lq_instr_i1_s3_t_q

  instance :rv1_lq_instr_i1_isLoad_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i1_isLoad_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_isLoad_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_isLoad_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_isLoad_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_isLoad_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_isLoad_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_isLoad_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_isLoad_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_isLoad_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_isLoad_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_isLoad_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_isLoad_reg, :mpw2_b]
  port :rv1_lq_instr_i1_isLoad_reg_scin => [:rv1_lq_instr_i1_isLoad_reg, :scin]
  port :rv1_lq_instr_i1_isLoad_d => [:rv1_lq_instr_i1_isLoad_reg, :din]
  port [:rv1_lq_instr_i1_isLoad_reg, :scout] => :rv1_lq_instr_i1_isLoad_reg_scout
  port [:rv1_lq_instr_i1_isLoad_reg, :dout] => :rv1_lq_instr_i1_isLoad_q

  instance :rv1_lq_instr_i1_isStore_reg, TriRlmlatchP
  port :vdd => [:rv1_lq_instr_i1_isStore_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_isStore_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_isStore_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_isStore_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_isStore_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_isStore_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_isStore_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_isStore_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_isStore_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_isStore_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_isStore_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_isStore_reg, :mpw2_b]
  port :rv1_lq_instr_i1_isStore_reg_scin => [:rv1_lq_instr_i1_isStore_reg, :scin]
  port :rv1_lq_instr_i1_isStore_d => [:rv1_lq_instr_i1_isStore_reg, :din]
  port [:rv1_lq_instr_i1_isStore_reg, :scout] => :rv1_lq_instr_i1_isStore_reg_scout
  port [:rv1_lq_instr_i1_isStore_reg, :dout] => :rv1_lq_instr_i1_isStore_q

  instance :rv1_lq_instr_i1_itag_reg, TriRlmregP31
  port :vdd => [:rv1_lq_instr_i1_itag_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_itag_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_itag_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_itag_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_itag_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_itag_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_itag_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_itag_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_itag_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_itag_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_itag_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_itag_reg, :mpw2_b]
  port :rv1_lq_instr_i1_itag_reg_scin => [:rv1_lq_instr_i1_itag_reg, :scin]
  port :rv1_lq_instr_i1_itag_d => [:rv1_lq_instr_i1_itag_reg, :din]
  port [:rv1_lq_instr_i1_itag_reg, :scout] => :rv1_lq_instr_i1_itag_reg_scout
  port [:rv1_lq_instr_i1_itag_reg, :dout] => :rv1_lq_instr_i1_itag_q

  instance :rv1_lq_instr_i1_ifar_reg, TriRlmregP32
  port :vdd => [:rv1_lq_instr_i1_ifar_reg, :vd]
  port :gnd => [:rv1_lq_instr_i1_ifar_reg, :gd]
  port :clk => [:rv1_lq_instr_i1_ifar_reg, :clk]
  port :rst => [:rv1_lq_instr_i1_ifar_reg, :rst]
  port :tiup => [:rv1_lq_instr_i1_ifar_reg, :act]
  port :force_t => [:rv1_lq_instr_i1_ifar_reg, :force_t]
  port :func_sl_thold_0_b => [:rv1_lq_instr_i1_ifar_reg, :thold_b]
  port :d_mode => [:rv1_lq_instr_i1_ifar_reg, :d_mode]
  port :sg_0 => [:rv1_lq_instr_i1_ifar_reg, :sg]
  port :delay_lclkr => [:rv1_lq_instr_i1_ifar_reg, :delay_lclkr]
  port :mpw1_b => [:rv1_lq_instr_i1_ifar_reg, :mpw1_b]
  port :mpw2_b => [:rv1_lq_instr_i1_ifar_reg, :mpw2_b]
  port :rv1_lq_instr_i1_ifar_reg_scin => [:rv1_lq_instr_i1_ifar_reg, :scin]
  port :rv1_lq_instr_i1_ifar_d => [:rv1_lq_instr_i1_ifar_reg, :din]
  port [:rv1_lq_instr_i1_ifar_reg, :scout] => :rv1_lq_instr_i1_ifar_reg_scout
  port [:rv1_lq_instr_i1_ifar_reg, :dout] => :rv1_lq_instr_i1_ifar_q

  instance :perv_1to0_reg, TriPlat33
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :clkoff_b => [:perv_lcbor, :clkoff_b]
  port :func_sl_thold_0 => [:perv_lcbor, :thold]
  port :sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :func_sl_thold_0_b

  behavior do
    tiup <= lit(1, width: 1)
    iu6_t0_i0_act <= iu_rv_iu6_t0_i0_act
    iu6_t0_i1_act <= iu_rv_iu6_t0_i1_act
    rv0_t0_i0_act <= rv0_t0_i0_vld_q
    rv0_t0_i1_act <= rv0_t0_i1_vld_q
    rv0_t0_i0_vld_d <= iu_rv_iu6_t0_i0_vld
    rv0_instr_i0_flushed_d <= (iu_rv_iu6_t0_i0_vld & iu_xx_zap)
    rv0_t0_i0_rte_lq_d <= (iu_rv_iu6_t0_i0_rte_lq & iu_rv_iu6_t0_i0_vld)
    rv0_t0_i0_rte_sq_d <= (iu_rv_iu6_t0_i0_rte_sq & iu_rv_iu6_t0_i0_vld)
    rv0_t0_i0_rte_fx0_d <= (iu_rv_iu6_t0_i0_rte_fx0 & iu_rv_iu6_t0_i0_vld)
    rv0_t0_i0_rte_fx1_d <= (iu_rv_iu6_t0_i0_rte_fx1 & iu_rv_iu6_t0_i0_vld)
    rv0_t0_i0_rte_axu0_d <= (iu_rv_iu6_t0_i0_rte_axu0 & iu_rv_iu6_t0_i0_vld)
    rv0_t0_i0_rte_axu1_d <= (iu_rv_iu6_t0_i0_rte_axu1 & iu_rv_iu6_t0_i0_vld)
    rv0_t0_i0_instr_d <= iu_rv_iu6_t0_i0_instr
    rv0_t0_i0_ifar_d <= iu_rv_iu6_t0_i0_ifar
    rv0_t0_i0_ucode_d <= iu_rv_iu6_t0_i0_ucode
    rv0_t0_i0_2ucode_d <= iu_rv_iu6_t0_i0_2ucode
    rv0_t0_i0_ucode_cnt_d <= iu_rv_iu6_t0_i0_ucode_cnt
    rv0_t0_i0_itag_d <= iu_rv_iu6_t0_i0_itag
    rv0_t0_i0_ord_d <= iu_rv_iu6_t0_i0_ord
    rv0_t0_i0_cord_d <= iu_rv_iu6_t0_i0_cord
    rv0_t0_i0_spec_d <= iu_rv_iu6_t0_i0_spec
    rv0_t0_i0_t1_v_d <= iu_rv_iu6_t0_i0_t1_v
    rv0_t0_i0_t1_p_d <= iu_rv_iu6_t0_i0_t1_p
    rv0_t0_i0_t1_t_d <= iu_rv_iu6_t0_i0_t1_t
    rv0_t0_i0_t2_v_d <= iu_rv_iu6_t0_i0_t2_v
    rv0_t0_i0_t2_p_d <= iu_rv_iu6_t0_i0_t2_p
    rv0_t0_i0_t2_t_d <= iu_rv_iu6_t0_i0_t2_t
    rv0_t0_i0_t3_v_d <= iu_rv_iu6_t0_i0_t3_v
    rv0_t0_i0_t3_p_d <= iu_rv_iu6_t0_i0_t3_p
    rv0_t0_i0_t3_t_d <= iu_rv_iu6_t0_i0_t3_t
    rv0_t0_i0_s1_v_d <= iu_rv_iu6_t0_i0_s1_v
    rv0_t0_i0_s1_p_d <= iu_rv_iu6_t0_i0_s1_p
    rv0_t0_i0_s1_t_d <= iu_rv_iu6_t0_i0_s1_t
    rv0_t0_i0_s2_v_d <= iu_rv_iu6_t0_i0_s2_v
    rv0_t0_i0_s2_p_d <= iu_rv_iu6_t0_i0_s2_p
    rv0_t0_i0_s2_t_d <= iu_rv_iu6_t0_i0_s2_t
    rv0_t0_i0_s3_v_d <= iu_rv_iu6_t0_i0_s3_v
    rv0_t0_i0_s3_p_d <= iu_rv_iu6_t0_i0_s3_p
    rv0_t0_i0_s3_t_d <= iu_rv_iu6_t0_i0_s3_t
    rv0_t0_i0_ilat_d <= iu_rv_iu6_t0_i0_ilat
    rv0_t0_i0_branch_d <= iu_rv_iu6_t0_i0_branch
    rv0_t0_i0_isLoad_d <= iu_rv_iu6_t0_i0_isLoad
    rv0_t0_i0_isStore_d <= iu_rv_iu6_t0_i0_isStore
    rv0_t0_i0_s1_itag_d <= iu_rv_iu6_t0_i0_s1_itag
    rv0_t0_i0_s2_itag_d <= iu_rv_iu6_t0_i0_s2_itag
    rv0_t0_i0_s3_itag_d <= iu_rv_iu6_t0_i0_s3_itag
    rv0_t0_i1_vld_d <= iu_rv_iu6_t0_i1_vld
    rv0_instr_i1_flushed_d <= (iu_rv_iu6_t0_i1_vld & iu_xx_zap)
    rv0_t0_i1_rte_lq_d <= (iu_rv_iu6_t0_i1_rte_lq & iu_rv_iu6_t0_i1_vld)
    rv0_t0_i1_rte_sq_d <= (iu_rv_iu6_t0_i1_rte_sq & iu_rv_iu6_t0_i1_vld)
    rv0_t0_i1_rte_fx0_d <= (iu_rv_iu6_t0_i1_rte_fx0 & iu_rv_iu6_t0_i1_vld)
    rv0_t0_i1_rte_fx1_d <= (iu_rv_iu6_t0_i1_rte_fx1 & iu_rv_iu6_t0_i1_vld)
    rv0_t0_i1_rte_axu0_d <= (iu_rv_iu6_t0_i1_rte_axu0 & iu_rv_iu6_t0_i1_vld)
    rv0_t0_i1_rte_axu1_d <= (iu_rv_iu6_t0_i1_rte_axu1 & iu_rv_iu6_t0_i1_vld)
    rv0_t0_i1_instr_d <= iu_rv_iu6_t0_i1_instr
    rv0_t0_i1_ifar_d <= iu_rv_iu6_t0_i1_ifar
    rv0_t0_i1_ucode_d <= iu_rv_iu6_t0_i1_ucode
    rv0_t0_i1_ucode_cnt_d <= iu_rv_iu6_t0_i1_ucode_cnt
    rv0_t0_i1_itag_d <= iu_rv_iu6_t0_i1_itag
    rv0_t0_i1_ord_d <= iu_rv_iu6_t0_i1_ord
    rv0_t0_i1_cord_d <= iu_rv_iu6_t0_i1_cord
    rv0_t0_i1_spec_d <= iu_rv_iu6_t0_i1_spec
    rv0_t0_i1_t1_v_d <= iu_rv_iu6_t0_i1_t1_v
    rv0_t0_i1_t1_p_d <= iu_rv_iu6_t0_i1_t1_p
    rv0_t0_i1_t1_t_d <= iu_rv_iu6_t0_i1_t1_t
    rv0_t0_i1_t2_v_d <= iu_rv_iu6_t0_i1_t2_v
    rv0_t0_i1_t2_p_d <= iu_rv_iu6_t0_i1_t2_p
    rv0_t0_i1_t2_t_d <= iu_rv_iu6_t0_i1_t2_t
    rv0_t0_i1_t3_v_d <= iu_rv_iu6_t0_i1_t3_v
    rv0_t0_i1_t3_p_d <= iu_rv_iu6_t0_i1_t3_p
    rv0_t0_i1_t3_t_d <= iu_rv_iu6_t0_i1_t3_t
    rv0_t0_i1_s1_v_d <= iu_rv_iu6_t0_i1_s1_v
    rv0_t0_i1_s1_p_d <= iu_rv_iu6_t0_i1_s1_p
    rv0_t0_i1_s1_t_d <= iu_rv_iu6_t0_i1_s1_t
    rv0_t0_i1_s2_v_d <= iu_rv_iu6_t0_i1_s2_v
    rv0_t0_i1_s2_p_d <= iu_rv_iu6_t0_i1_s2_p
    rv0_t0_i1_s2_t_d <= iu_rv_iu6_t0_i1_s2_t
    rv0_t0_i1_s3_v_d <= iu_rv_iu6_t0_i1_s3_v
    rv0_t0_i1_s3_p_d <= iu_rv_iu6_t0_i1_s3_p
    rv0_t0_i1_s3_t_d <= iu_rv_iu6_t0_i1_s3_t
    rv0_t0_i1_ilat_d <= iu_rv_iu6_t0_i1_ilat
    rv0_t0_i1_branch_d <= iu_rv_iu6_t0_i1_branch
    rv0_t0_i1_isLoad_d <= iu_rv_iu6_t0_i1_isLoad
    rv0_t0_i1_isStore_d <= iu_rv_iu6_t0_i1_isStore
    rv0_t0_i1_s1_itag_d <= iu_rv_iu6_t0_i1_s1_itag
    rv0_t0_i1_s2_itag_d <= iu_rv_iu6_t0_i1_s2_itag
    rv0_t0_i1_s3_itag_d <= iu_rv_iu6_t0_i1_s3_itag
    rv0_t0_i1_s1_dep_hit_d <= iu_rv_iu6_t0_i1_s1_dep_hit
    rv0_t0_i1_s2_dep_hit_d <= iu_rv_iu6_t0_i1_s2_dep_hit
    rv0_t0_i1_s3_dep_hit_d <= iu_rv_iu6_t0_i1_s3_dep_hit
    rv0_instr_i0_dep_val <= (rv0_t0_i0_vld_q & (~rv0_instr_i0_flushed_q))
    rv0_instr_i1_dep_val <= (rv0_t0_i1_vld_q & (~rv0_instr_i1_flushed_q))
    rv0_instr_i1_local_s1_dep_hit <= (rv0_t0_i1_s1_v_q & rv0_t0_i1_s1_dep_hit_q)
    rv0_instr_i1_local_s2_dep_hit <= (rv0_t0_i1_s2_v_q & rv0_t0_i1_s2_dep_hit_q)
    rv0_instr_i1_local_s3_dep_hit <= (rv0_t0_i1_s3_v_q & rv0_t0_i1_s3_dep_hit_q)
    rv0_t0_i0_ilat <= (rv0_t0_i0_ilat_q | (~((rv0_t0_i0_t1_v_q | rv0_t0_i0_t2_v_q) | rv0_t0_i0_t3_v_q)).replicate(4))
    rv0_t0_i1_ilat <= (rv0_t0_i1_ilat_q | (~((rv0_t0_i1_t1_v_q | rv0_t0_i1_t2_v_q) | rv0_t0_i1_t3_v_q)).replicate(4))
    rv0_instr_i1_s1_itag_loc <= rv0_t0_i1_s1_itag_q
    rv0_instr_i1_s2_itag_loc <= rv0_t0_i1_s2_itag_q
    rv0_instr_i1_s3_itag_loc <= rv0_t0_i1_s3_itag_q
    rv0_instr_i1_s1_dep_hit_loc <= (rv0_instr_i1_s1_dep_hit | rv0_instr_i1_local_s1_dep_hit)
    rv0_instr_i1_s2_dep_hit_loc <= (rv0_instr_i1_s2_dep_hit | rv0_instr_i1_local_s2_dep_hit)
    rv0_instr_i1_s3_dep_hit_loc <= (rv0_instr_i1_s3_dep_hit | rv0_instr_i1_local_s3_dep_hit)
    rv0_fx0_instr_i0_vld <= rv0_t0_i0_vld_q
    rv0_fx0_instr_i0_rte_fx0 <= rv0_t0_i0_rte_fx0_q
    rv0_fx0_instr_i1_vld <= rv0_t0_i1_vld_q
    rv0_fx0_instr_i1_rte_fx0 <= rv0_t0_i1_rte_fx0_q
    rv0_fx0_instr_i0_s1_dep_hit <= rv0_instr_i0_s1_dep_hit
    rv0_fx0_instr_i0_s2_dep_hit <= rv0_instr_i0_s2_dep_hit
    rv0_fx0_instr_i0_s3_dep_hit <= rv0_instr_i0_s3_dep_hit
    rv0_fx0_instr_i0_s1_itag <= rv0_t0_i0_s1_itag_q
    rv0_fx0_instr_i0_s2_itag <= rv0_t0_i0_s2_itag_q
    rv0_fx0_instr_i0_s3_itag <= rv0_t0_i0_s3_itag_q
    rv0_fx0_instr_i1_s1_dep_hit <= rv0_instr_i1_s1_dep_hit_loc
    rv0_fx0_instr_i1_s2_dep_hit <= rv0_instr_i1_s2_dep_hit_loc
    rv0_fx0_instr_i1_s3_dep_hit <= rv0_instr_i1_s3_dep_hit_loc
    rv0_fx0_instr_i1_s1_itag <= rv0_instr_i1_s1_itag_loc
    rv0_fx0_instr_i1_s2_itag <= rv0_instr_i1_s2_itag_loc
    rv0_fx0_instr_i1_s3_itag <= rv0_instr_i1_s3_itag_loc
    rv0_fx0_instr_i0_instr <= rv0_t0_i0_instr_q
    rv0_fx0_instr_i0_ifar <= rv0_t0_i0_ifar_q
    rv0_fx0_instr_i0_ucode <= rv0_t0_i0_ucode_q
    rv0_fx0_instr_i0_ucode_cnt <= rv0_t0_i0_ucode_cnt_q
    rv0_fx0_instr_i0_itag <= rv0_t0_i0_itag_q
    rv0_fx0_instr_i0_ord <= rv0_t0_i0_ord_q
    rv0_fx0_instr_i0_cord <= rv0_t0_i0_cord_q
    rv0_fx0_instr_i0_t1_v <= rv0_t0_i0_t1_v_q
    rv0_fx0_instr_i0_t1_p <= rv0_t0_i0_t1_p_q
    rv0_fx0_instr_i0_t1_t <= rv0_t0_i0_t1_t_q
    rv0_fx0_instr_i0_t2_v <= rv0_t0_i0_t2_v_q
    rv0_fx0_instr_i0_t2_p <= rv0_t0_i0_t2_p_q
    rv0_fx0_instr_i0_t2_t <= rv0_t0_i0_t2_t_q
    rv0_fx0_instr_i0_t3_v <= rv0_t0_i0_t3_v_q
    rv0_fx0_instr_i0_t3_p <= rv0_t0_i0_t3_p_q
    rv0_fx0_instr_i0_t3_t <= rv0_t0_i0_t3_t_q
    rv0_fx0_instr_i0_s1_v <= rv0_t0_i0_s1_v_q
    rv0_fx0_instr_i0_s1_p <= rv0_t0_i0_s1_p_q
    rv0_fx0_instr_i0_s1_t <= rv0_t0_i0_s1_t_q
    rv0_fx0_instr_i0_s2_v <= rv0_t0_i0_s2_v_q
    rv0_fx0_instr_i0_s2_p <= rv0_t0_i0_s2_p_q
    rv0_fx0_instr_i0_s2_t <= rv0_t0_i0_s2_t_q
    rv0_fx0_instr_i0_s3_v <= rv0_t0_i0_s3_v_q
    rv0_fx0_instr_i0_s3_p <= rv0_t0_i0_s3_p_q
    rv0_fx0_instr_i0_s3_t <= rv0_t0_i0_s3_t_q
    rv0_fx0_instr_i0_ilat <= rv0_t0_i0_ilat
    rv0_fx0_instr_i0_branch <= rv0_t0_i0_branch_q
    rv0_fx0_instr_i0_spare <= rv0_t0_i0_spare_q
    rv0_fx0_instr_i0_is_brick <= rv0_t0_i0_is_brick
    rv0_fx0_instr_i0_brick <= rv0_t0_i0_brick
    rv0_fx0_instr_i1_instr <= rv0_t0_i1_instr_q
    rv0_fx0_instr_i1_ifar <= rv0_t0_i1_ifar_q
    rv0_fx0_instr_i1_ucode <= rv0_t0_i1_ucode_q
    rv0_fx0_instr_i1_ucode_cnt <= rv0_t0_i1_ucode_cnt_q
    rv0_fx0_instr_i1_itag <= rv0_t0_i1_itag_q
    rv0_fx0_instr_i1_ord <= rv0_t0_i1_ord_q
    rv0_fx0_instr_i1_cord <= rv0_t0_i1_cord_q
    rv0_fx0_instr_i1_t1_v <= rv0_t0_i1_t1_v_q
    rv0_fx0_instr_i1_t1_p <= rv0_t0_i1_t1_p_q
    rv0_fx0_instr_i1_t1_t <= rv0_t0_i1_t1_t_q
    rv0_fx0_instr_i1_t2_v <= rv0_t0_i1_t2_v_q
    rv0_fx0_instr_i1_t2_p <= rv0_t0_i1_t2_p_q
    rv0_fx0_instr_i1_t2_t <= rv0_t0_i1_t2_t_q
    rv0_fx0_instr_i1_t3_v <= rv0_t0_i1_t3_v_q
    rv0_fx0_instr_i1_t3_p <= rv0_t0_i1_t3_p_q
    rv0_fx0_instr_i1_t3_t <= rv0_t0_i1_t3_t_q
    rv0_fx0_instr_i1_s1_v <= rv0_t0_i1_s1_v_q
    rv0_fx0_instr_i1_s1_p <= rv0_t0_i1_s1_p_q
    rv0_fx0_instr_i1_s1_t <= rv0_t0_i1_s1_t_q
    rv0_fx0_instr_i1_s2_v <= rv0_t0_i1_s2_v_q
    rv0_fx0_instr_i1_s2_p <= rv0_t0_i1_s2_p_q
    rv0_fx0_instr_i1_s2_t <= rv0_t0_i1_s2_t_q
    rv0_fx0_instr_i1_s3_v <= rv0_t0_i1_s3_v_q
    rv0_fx0_instr_i1_s3_p <= rv0_t0_i1_s3_p_q
    rv0_fx0_instr_i1_s3_t <= rv0_t0_i1_s3_t_q
    rv0_fx0_instr_i1_ilat <= rv0_t0_i1_ilat
    rv0_fx0_instr_i1_branch <= rv0_t0_i1_branch_q
    rv0_fx0_instr_i1_spare <= rv0_t0_i1_spare_q
    rv0_fx0_instr_i1_is_brick <= rv0_t0_i1_is_brick
    rv0_fx0_instr_i1_brick <= rv0_t0_i1_brick
    rv0_fx1_instr_i0_vld <= rv0_t0_i0_vld_q
    rv0_fx1_instr_i0_rte_fx1 <= rv0_t0_i0_rte_fx1_q
    rv0_fx1_instr_i1_vld <= rv0_t0_i1_vld_q
    rv0_fx1_instr_i1_rte_fx1 <= rv0_t0_i1_rte_fx1_q
    rv0_fx1_instr_i0_s1_dep_hit <= rv0_instr_i0_s1_dep_hit
    rv0_fx1_instr_i0_s2_dep_hit <= rv0_instr_i0_s2_dep_hit
    rv0_fx1_instr_i0_s3_dep_hit <= rv0_instr_i0_s3_dep_hit
    rv0_fx1_instr_i0_s1_itag <= rv0_t0_i0_s1_itag_q
    rv0_fx1_instr_i0_s2_itag <= rv0_t0_i0_s2_itag_q
    rv0_fx1_instr_i0_s3_itag <= rv0_t0_i0_s3_itag_q
    rv0_fx1_instr_i1_s1_dep_hit <= rv0_instr_i1_s1_dep_hit_loc
    rv0_fx1_instr_i1_s2_dep_hit <= rv0_instr_i1_s2_dep_hit_loc
    rv0_fx1_instr_i1_s3_dep_hit <= rv0_instr_i1_s3_dep_hit_loc
    rv0_fx1_instr_i1_s1_itag <= rv0_instr_i1_s1_itag_loc
    rv0_fx1_instr_i1_s2_itag <= rv0_instr_i1_s2_itag_loc
    rv0_fx1_instr_i1_s3_itag <= rv0_instr_i1_s3_itag_loc
    rv0_fx1_instr_i0_instr <= rv0_t0_i0_instr_q
    rv0_fx1_instr_i0_ucode <= rv0_t0_i0_ucode_q
    rv0_fx1_instr_i0_itag <= rv0_t0_i0_itag_q
    rv0_fx1_instr_i0_t1_v <= rv0_t0_i0_t1_v_q
    rv0_fx1_instr_i0_t1_p <= rv0_t0_i0_t1_p_q
    rv0_fx1_instr_i0_t2_v <= rv0_t0_i0_t2_v_q
    rv0_fx1_instr_i0_t2_p <= rv0_t0_i0_t2_p_q
    rv0_fx1_instr_i0_t3_v <= rv0_t0_i0_t3_v_q
    rv0_fx1_instr_i0_t3_p <= rv0_t0_i0_t3_p_q
    rv0_fx1_instr_i0_s1_v <= rv0_t0_i0_s1_v_q
    rv0_fx1_instr_i0_s1_p <= rv0_t0_i0_s1_p_q
    rv0_fx1_instr_i0_s1_t <= rv0_t0_i0_s1_t_q
    rv0_fx1_instr_i0_s2_v <= rv0_t0_i0_s2_v_q
    rv0_fx1_instr_i0_s2_p <= rv0_t0_i0_s2_p_q
    rv0_fx1_instr_i0_s2_t <= rv0_t0_i0_s2_t_q
    rv0_fx1_instr_i0_s3_v <= rv0_t0_i0_s3_v_q
    rv0_fx1_instr_i0_s3_p <= rv0_t0_i0_s3_p_q
    rv0_fx1_instr_i0_s3_t <= rv0_t0_i0_s3_t_q
    rv0_fx1_instr_i0_ilat <= rv0_t0_i0_ilat
    rv0_fx1_instr_i0_isStore <= rv0_t0_i0_isStore_q
    rv0_fx1_instr_i0_spare <= rv0_t0_i0_spare_q
    rv0_fx1_instr_i0_is_brick <= rv0_t0_i0_is_brick
    rv0_fx1_instr_i0_brick <= rv0_t0_i0_brick
    rv0_fx1_instr_i1_instr <= rv0_t0_i1_instr_q
    rv0_fx1_instr_i1_ucode <= rv0_t0_i1_ucode_q
    rv0_fx1_instr_i1_itag <= rv0_t0_i1_itag_q
    rv0_fx1_instr_i1_t1_v <= rv0_t0_i1_t1_v_q
    rv0_fx1_instr_i1_t1_p <= rv0_t0_i1_t1_p_q
    rv0_fx1_instr_i1_t2_v <= rv0_t0_i1_t2_v_q
    rv0_fx1_instr_i1_t2_p <= rv0_t0_i1_t2_p_q
    rv0_fx1_instr_i1_t3_v <= rv0_t0_i1_t3_v_q
    rv0_fx1_instr_i1_t3_p <= rv0_t0_i1_t3_p_q
    rv0_fx1_instr_i1_s1_v <= rv0_t0_i1_s1_v_q
    rv0_fx1_instr_i1_s1_p <= rv0_t0_i1_s1_p_q
    rv0_fx1_instr_i1_s1_t <= rv0_t0_i1_s1_t_q
    rv0_fx1_instr_i1_s2_v <= rv0_t0_i1_s2_v_q
    rv0_fx1_instr_i1_s2_p <= rv0_t0_i1_s2_p_q
    rv0_fx1_instr_i1_s2_t <= rv0_t0_i1_s2_t_q
    rv0_fx1_instr_i1_s3_v <= rv0_t0_i1_s3_v_q
    rv0_fx1_instr_i1_s3_p <= rv0_t0_i1_s3_p_q
    rv0_fx1_instr_i1_s3_t <= rv0_t0_i1_s3_t_q
    rv0_fx1_instr_i1_ilat <= rv0_t0_i1_ilat
    rv0_fx1_instr_i1_isStore <= rv0_t0_i1_isStore_q
    rv0_fx1_instr_i1_spare <= rv0_t0_i1_spare_q
    rv0_fx1_instr_i1_is_brick <= rv0_t0_i1_is_brick
    rv0_fx1_instr_i1_brick <= rv0_t0_i1_brick
    rv0_lq_instr_i0_vld <= rv0_t0_i0_vld_q
    rv0_lq_instr_i0_rte_lq <= rv0_t0_i0_rte_lq_q
    rv0_lq_instr_i1_vld <= rv0_t0_i1_vld_q
    rv0_lq_instr_i1_rte_lq <= rv0_t0_i1_rte_lq_q
    rv0_lq_instr_i0_s1_dep_hit <= rv0_instr_i0_s1_dep_hit
    rv0_lq_instr_i0_s2_dep_hit <= rv0_instr_i0_s2_dep_hit
    rv0_lq_instr_i0_s1_itag <= rv0_t0_i0_s1_itag_q
    rv0_lq_instr_i0_s2_itag <= rv0_t0_i0_s2_itag_q
    rv0_lq_instr_i1_s1_dep_hit <= rv0_instr_i1_s1_dep_hit_loc
    rv0_lq_instr_i1_s2_dep_hit <= rv0_instr_i1_s2_dep_hit_loc
    rv0_lq_instr_i1_s1_itag <= rv0_instr_i1_s1_itag_loc
    rv0_lq_instr_i1_s2_itag <= rv0_instr_i1_s2_itag_loc
    rv1_lq_instr_i0_vld_d <= rv0_t0_i0_vld_q
    rv1_lq_instr_i1_vld_d <= rv0_t0_i1_vld_q
    rv1_lq_instr_i0_rte_lq_d <= rv0_t0_i0_rte_lq_q
    rv1_lq_instr_i1_rte_lq_d <= rv0_t0_i1_rte_lq_q
    rv1_lq_instr_i0_rte_sq_d <= rv0_t0_i0_rte_sq_q
    rv1_lq_instr_i1_rte_sq_d <= rv0_t0_i1_rte_sq_q
    rv0_lq_instr_i0_instr <= rv0_t0_i0_instr_q
    rv0_lq_instr_i0_ifar <= rv0_t0_i0_ifar_q[11..0]
    rv1_lq_instr_i0_ucode_d <= rv0_t0_i0_ucode_q
    rv1_lq_instr_i0_2ucode_d <= rv0_t0_i0_2ucode_q
    rv1_lq_instr_i0_ucode_cnt_d <= rv0_t0_i0_ucode_cnt_q
    rv1_lq_instr_i0_itag_d <= rv0_t0_i0_itag_q
    rv0_lq_instr_i0_ord <= rv0_t0_i0_ord_q
    rv0_lq_instr_i0_cord <= rv0_t0_i0_cord_q
    rv0_lq_instr_i0_spec <= rv0_t0_i0_spec_q
    rv0_lq_instr_i0_t1_v <= rv0_t0_i0_t1_v_q
    rv0_lq_instr_i0_t1_p <= rv0_t0_i0_t1_p_q
    rv0_lq_instr_i0_t2_v <= rv0_t0_i0_t2_v_q
    rv0_lq_instr_i0_t2_p <= rv0_t0_i0_t2_p_q
    rv0_lq_instr_i0_t2_t <= rv0_t0_i0_t2_t_q
    rv0_lq_instr_i0_t3_v <= rv0_t0_i0_t3_v_q
    rv0_lq_instr_i0_t3_p <= rv0_t0_i0_t3_p_q
    rv0_lq_instr_i0_t3_t <= rv0_t0_i0_t3_t_q
    rv0_lq_instr_i0_s1_v <= rv0_t0_i0_s1_v_q
    rv0_lq_instr_i0_s1_p <= rv0_t0_i0_s1_p_q
    rv0_lq_instr_i0_s1_t <= rv0_t0_i0_s1_t_q
    rv0_lq_instr_i0_s2_v <= rv0_t0_i0_s2_v_q
    rv0_lq_instr_i0_s2_p <= rv0_t0_i0_s2_p_q
    rv0_lq_instr_i0_s2_t <= rv0_t0_i0_s2_t_q
    rv0_lq_instr_i0_s3_v <= rv0_t0_i0_s3_v_q
    rv0_lq_instr_i0_s3_p <= rv0_t0_i0_s3_p_q
    rv1_lq_instr_i0_s3_t_d <= rv0_t0_i0_s3_t_q
    rv1_lq_instr_i0_isLoad_d <= rv0_t0_i0_isLoad_q
    rv1_lq_instr_i0_isStore_d <= rv0_t0_i0_isStore_q
    rv0_lq_instr_i0_spare <= rv0_t0_i0_spare_q
    rv0_lq_instr_i0_is_brick <= rv0_t0_i0_is_brick
    rv0_lq_instr_i0_brick <= rv0_t0_i0_brick
    rv0_lq_instr_i1_instr <= rv0_t0_i1_instr_q
    rv0_lq_instr_i1_ifar <= rv0_t0_i1_ifar_q[11..0]
    rv1_lq_instr_i1_ucode_d <= rv0_t0_i1_ucode_q
    rv1_lq_instr_i1_2ucode_d <= lit(0, width: 1)
    rv1_lq_instr_i1_ucode_cnt_d <= rv0_t0_i1_ucode_cnt_q
    rv1_lq_instr_i1_itag_d <= rv0_t0_i1_itag_q
    rv0_lq_instr_i1_ord <= rv0_t0_i1_ord_q
    rv0_lq_instr_i1_cord <= rv0_t0_i1_cord_q
    rv0_lq_instr_i1_spec <= rv0_t0_i1_spec_q
    rv0_lq_instr_i1_t1_v <= rv0_t0_i1_t1_v_q
    rv0_lq_instr_i1_t1_p <= rv0_t0_i1_t1_p_q
    rv0_lq_instr_i1_t2_v <= rv0_t0_i1_t2_v_q
    rv0_lq_instr_i1_t2_p <= rv0_t0_i1_t2_p_q
    rv0_lq_instr_i1_t2_t <= rv0_t0_i1_t2_t_q
    rv0_lq_instr_i1_t3_v <= rv0_t0_i1_t3_v_q
    rv0_lq_instr_i1_t3_p <= rv0_t0_i1_t3_p_q
    rv0_lq_instr_i1_t3_t <= rv0_t0_i1_t3_t_q
    rv0_lq_instr_i1_s1_v <= rv0_t0_i1_s1_v_q
    rv0_lq_instr_i1_s1_p <= rv0_t0_i1_s1_p_q
    rv0_lq_instr_i1_s1_t <= rv0_t0_i1_s1_t_q
    rv0_lq_instr_i1_s2_v <= rv0_t0_i1_s2_v_q
    rv0_lq_instr_i1_s2_p <= rv0_t0_i1_s2_p_q
    rv0_lq_instr_i1_s2_t <= rv0_t0_i1_s2_t_q
    rv1_lq_instr_i1_s3_t_d <= rv0_t0_i1_s3_t_q
    rv1_lq_instr_i1_isLoad_d <= rv0_t0_i1_isLoad_q
    rv1_lq_instr_i1_isStore_d <= rv0_t0_i1_isStore_q
    rv0_lq_instr_i1_spare <= rv0_t0_i1_spare_q
    rv0_lq_instr_i1_is_brick <= rv0_t0_i1_is_brick
    rv0_lq_instr_i1_brick <= rv0_t0_i1_brick
    rv0_axu0_instr_i0_vld <= rv0_t0_i0_vld_q
    rv0_axu0_instr_i0_rte_axu0 <= rv0_t0_i0_rte_axu0_q
    rv0_axu0_instr_i1_vld <= rv0_t0_i1_vld_q
    rv0_axu0_instr_i1_rte_axu0 <= rv0_t0_i1_rte_axu0_q
    rv0_axu0_instr_i0_s1_dep_hit <= rv0_instr_i0_s1_dep_hit
    rv0_axu0_instr_i0_s2_dep_hit <= rv0_instr_i0_s2_dep_hit
    rv0_axu0_instr_i0_s3_dep_hit <= rv0_instr_i0_s3_dep_hit
    rv0_axu0_instr_i0_s1_itag <= rv0_t0_i0_s1_itag_q
    rv0_axu0_instr_i0_s2_itag <= rv0_t0_i0_s2_itag_q
    rv0_axu0_instr_i0_s3_itag <= rv0_t0_i0_s3_itag_q
    rv0_axu0_instr_i1_s1_dep_hit <= rv0_instr_i1_s1_dep_hit_loc
    rv0_axu0_instr_i1_s2_dep_hit <= rv0_instr_i1_s2_dep_hit_loc
    rv0_axu0_instr_i1_s3_dep_hit <= rv0_instr_i1_s3_dep_hit_loc
    rv0_axu0_instr_i1_s1_itag <= rv0_instr_i1_s1_itag_loc
    rv0_axu0_instr_i1_s2_itag <= rv0_instr_i1_s2_itag_loc
    rv0_axu0_instr_i1_s3_itag <= rv0_instr_i1_s3_itag_loc
    rv0_axu0_instr_i0_instr <= rv0_t0_i0_instr_q
    rv0_axu0_instr_i0_ucode <= rv0_t0_i0_ucode_q
    rv0_axu0_instr_i0_itag <= rv0_t0_i0_itag_q
    rv0_axu0_instr_i0_ord <= rv0_t0_i0_ord_q
    rv0_axu0_instr_i0_cord <= rv0_t0_i0_cord_q
    rv0_axu0_instr_i0_t1_v <= rv0_t0_i0_t1_v_q
    rv0_axu0_instr_i0_t1_p <= rv0_t0_i0_t1_p_q
    rv0_axu0_instr_i0_t2_p <= rv0_t0_i0_t2_p_q
    rv0_axu0_instr_i0_t3_p <= rv0_t0_i0_t3_p_q
    rv0_axu0_instr_i0_s1_v <= rv0_t0_i0_s1_v_q
    rv0_axu0_instr_i0_s1_p <= rv0_t0_i0_s1_p_q
    rv0_axu0_instr_i0_s2_v <= rv0_t0_i0_s2_v_q
    rv0_axu0_instr_i0_s2_p <= rv0_t0_i0_s2_p_q
    rv0_axu0_instr_i0_s3_v <= rv0_t0_i0_s3_v_q
    rv0_axu0_instr_i0_s3_p <= rv0_t0_i0_s3_p_q
    rv0_axu0_instr_i0_isStore <= rv0_t0_i0_isStore_q
    rv0_axu0_instr_i0_spare <= rv0_t0_i0_spare_q
    rv0_axu0_instr_i1_instr <= rv0_t0_i1_instr_q
    rv0_axu0_instr_i1_ucode <= rv0_t0_i1_ucode_q
    rv0_axu0_instr_i1_itag <= rv0_t0_i1_itag_q
    rv0_axu0_instr_i1_ord <= rv0_t0_i1_ord_q
    rv0_axu0_instr_i1_cord <= rv0_t0_i1_cord_q
    rv0_axu0_instr_i1_t1_v <= rv0_t0_i1_t1_v_q
    rv0_axu0_instr_i1_t1_p <= rv0_t0_i1_t1_p_q
    rv0_axu0_instr_i1_t2_p <= rv0_t0_i1_t2_p_q
    rv0_axu0_instr_i1_t3_p <= rv0_t0_i1_t3_p_q
    rv0_axu0_instr_i1_s1_v <= rv0_t0_i1_s1_v_q
    rv0_axu0_instr_i1_s1_p <= rv0_t0_i1_s1_p_q
    rv0_axu0_instr_i1_s2_v <= rv0_t0_i1_s2_v_q
    rv0_axu0_instr_i1_s2_p <= rv0_t0_i1_s2_p_q
    rv0_axu0_instr_i1_s3_v <= rv0_t0_i1_s3_v_q
    rv0_axu0_instr_i1_s3_p <= rv0_t0_i1_s3_p_q
    rv0_axu0_instr_i1_isStore <= rv0_t0_i1_isStore_q
    rv0_axu0_instr_i1_spare <= rv0_t0_i1_spare_q
    rv0_lq_instr_i0_ucode <= rv1_lq_instr_i0_ucode_d
    rv0_lq_instr_i0_ucode_cnt <= rv1_lq_instr_i0_ucode_cnt_d
    rv0_lq_instr_i0_itag <= rv1_lq_instr_i0_itag_d
    rv0_lq_instr_i0_isLoad <= rv1_lq_instr_i0_isLoad_d
    rv0_lq_instr_i1_ucode <= rv1_lq_instr_i1_ucode_d
    rv0_lq_instr_i1_ucode_cnt <= rv1_lq_instr_i1_ucode_cnt_d
    rv0_lq_instr_i1_itag <= rv1_lq_instr_i1_itag_d
    rv0_lq_instr_i1_isLoad <= rv1_lq_instr_i1_isLoad_d
    rv1_lq_instr_i0_ucode_preissue_d <= rv1_lq_instr_i0_ucode_d[1]
    rv1_lq_instr_i0_ifar_d <= rv0_lq_instr_i0_ifar
    rv_lq_rv1_i0_vld <= rv1_lq_instr_i0_vld_q
    rv_lq_rv1_i0_rte_lq <= rv1_lq_instr_i0_rte_lq_q
    rv_lq_rv1_i0_rte_sq <= rv1_lq_instr_i0_rte_sq_q
    rv_lq_rv1_i0_ucode_preissue <= rv1_lq_instr_i0_ucode_preissue_q
    rv_lq_rv1_i0_2ucode <= rv1_lq_instr_i0_2ucode_q
    rv_lq_rv1_i0_ucode_cnt <= rv1_lq_instr_i0_ucode_cnt_q
    rv_lq_rv1_i0_s3_t <= rv1_lq_instr_i0_s3_t_q
    rv_lq_rv1_i0_isLoad <= rv1_lq_instr_i0_isLoad_q
    rv_lq_rv1_i0_isStore <= rv1_lq_instr_i0_isStore_q
    rv_lq_rv1_i0_itag <= rv1_lq_instr_i0_itag_q
    rv_lq_rv1_i0_ifar <= rv1_lq_instr_i0_ifar_q
    rv1_lq_instr_i1_ucode_preissue_d <= rv1_lq_instr_i1_ucode_d[1]
    rv1_lq_instr_i1_ifar_d <= rv0_lq_instr_i1_ifar
    rv_lq_rv1_i1_vld <= rv1_lq_instr_i1_vld_q
    rv_lq_rv1_i1_rte_lq <= rv1_lq_instr_i1_rte_lq_q
    rv_lq_rv1_i1_rte_sq <= rv1_lq_instr_i1_rte_sq_q
    rv_lq_rv1_i1_ucode_preissue <= rv1_lq_instr_i1_ucode_preissue_q
    rv_lq_rv1_i1_2ucode <= rv1_lq_instr_i1_2ucode_q
    rv_lq_rv1_i1_ucode_cnt <= rv1_lq_instr_i1_ucode_cnt_q
    rv_lq_rv1_i1_s3_t <= rv1_lq_instr_i1_s3_t_q
    rv_lq_rv1_i1_isLoad <= rv1_lq_instr_i1_isLoad_q
    rv_lq_rv1_i1_isStore <= rv1_lq_instr_i1_isStore_q
    rv_lq_rv1_i1_itag <= rv1_lq_instr_i1_itag_q
    rv_lq_rv1_i1_ifar <= rv1_lq_instr_i1_ifar_q
    rv0_t0_i0_spare_d <= lit(0, width: 4)
    rv0_t0_i1_spare_d <= lit(0, width: 4)
    _siv_1 = cat(
      rv_dep0_scan_out, rv0_t0_i0_vld_reg_scout, rv0_t0_i0_rte_lq_q_reg_scout,
      rv0_t0_i0_rte_sq_q_reg_scout, rv0_t0_i0_rte_fx0_q_reg_scout, rv0_t0_i0_rte_fx1_q_reg_scout,
      rv0_t0_i0_rte_axu0_q_reg_scout, rv0_t0_i0_rte_axu1_q_reg_scout, rv0_t0_i0_instr_q_reg_scout,
      rv0_t0_i0_ifar_q_reg_scout, rv0_t0_i0_ucode_q_reg_scout, rv0_t0_i0_2ucode_q_reg_scout,
      rv0_t0_i0_ucode_cnt_q_reg_scout, rv0_t0_i0_itag_q_reg_scout, rv0_t0_i0_ord_q_reg_scout,
      rv0_t0_i0_cord_q_reg_scout, rv0_t0_i0_spec_q_reg_scout, rv0_t0_i0_t1_v_q_reg_scout,
      rv0_t0_i0_t1_p_q_reg_scout, rv0_t0_i0_t1_t_q_reg_scout, rv0_t0_i0_t2_v_q_reg_scout,
      rv0_t0_i0_t2_p_q_reg_scout, rv0_t0_i0_t2_t_q_reg_scout, rv0_t0_i0_t3_v_q_reg_scout,
      rv0_t0_i0_t3_p_q_reg_scout, rv0_t0_i0_t3_t_q_reg_scout, rv0_t0_i0_s1_v_q_reg_scout,
      rv0_t0_i0_s1_p_q_reg_scout, rv0_t0_i0_s1_t_q_reg_scout, rv0_t0_i0_s2_v_q_reg_scout,
      rv0_t0_i0_s2_p_q_reg_scout, rv0_t0_i0_s2_t_q_reg_scout, rv0_t0_i0_s3_v_q_reg_scout,
      rv0_t0_i0_s3_p_q_reg_scout, rv0_t0_i0_s3_t_q_reg_scout, rv0_t0_i0_s1_itag_q_reg_scout,
      rv0_t0_i0_s2_itag_q_reg_scout, rv0_t0_i0_s3_itag_q_reg_scout, rv0_t0_i0_ilat_q_reg_scout,
      rv0_t0_i0_branch_q_reg_scout, rv0_t0_i0_isLoad_q_reg_scout, rv0_t0_i0_isStore_q_reg_scout,
      rv0_t0_i0_spare_q_reg_scout, rv0_t0_i1_vld_reg_scout, rv0_t0_i1_rte_lq_q_reg_scout,
      rv0_t0_i1_rte_sq_q_reg_scout, rv0_t0_i1_rte_fx0_q_reg_scout, rv0_t0_i1_rte_fx1_q_reg_scout,
      rv0_t0_i1_rte_axu0_q_reg_scout, rv0_t0_i1_rte_axu1_q_reg_scout, rv0_t0_i1_instr_q_reg_scout,
      rv0_t0_i1_ifar_q_reg_scout, rv0_t0_i1_ucode_q_reg_scout, rv0_t0_i1_ucode_cnt_q_reg_scout,
      rv0_t0_i1_itag_q_reg_scout, rv0_t0_i1_ord_q_reg_scout, rv0_t0_i1_cord_q_reg_scout,
      rv0_t0_i1_spec_q_reg_scout, rv0_t0_i1_t1_v_q_reg_scout, rv0_t0_i1_t1_p_q_reg_scout,
      rv0_t0_i1_t1_t_q_reg_scout, rv0_t0_i1_t2_v_q_reg_scout, rv0_t0_i1_t2_p_q_reg_scout,
      rv0_t0_i1_t2_t_q_reg_scout, rv0_t0_i1_t3_v_q_reg_scout, rv0_t0_i1_t3_p_q_reg_scout,
      rv0_t0_i1_t3_t_q_reg_scout, rv0_t0_i1_s1_v_q_reg_scout, rv0_t0_i1_s1_p_q_reg_scout,
      rv0_t0_i1_s1_t_q_reg_scout, rv0_t0_i1_s2_v_q_reg_scout, rv0_t0_i1_s2_p_q_reg_scout,
      rv0_t0_i1_s2_t_q_reg_scout, rv0_t0_i1_s3_v_q_reg_scout, rv0_t0_i1_s3_p_q_reg_scout,
      rv0_t0_i1_s3_t_q_reg_scout, rv0_t0_i1_s1_itag_q_reg_scout, rv0_t0_i1_s2_itag_q_reg_scout,
      rv0_t0_i1_s3_itag_q_reg_scout, rv0_t0_i1_s1_dep_hit_q_reg_scout,
      rv0_t0_i1_s2_dep_hit_q_reg_scout, rv0_t0_i1_s3_dep_hit_q_reg_scout, rv0_t0_i1_ilat_q_reg_scout,
      rv0_t0_i1_branch_q_reg_scout, rv0_t0_i1_isLoad_q_reg_scout, rv0_t0_i1_isStore_q_reg_scout,
      rv0_t0_i1_spare_q_reg_scout, rv0_instr_i0_flushed_reg_scout, rv0_instr_i1_flushed_reg_scout,
      rv1_lq_instr_i0_vld_reg_scout, rv1_lq_instr_i0_rte_lq_reg_scout,
      rv1_lq_instr_i0_rte_sq_reg_scout, rv1_lq_instr_i0_ucode_preissue_reg_scout,
      rv1_lq_instr_i0_2ucode_reg_scout, rv1_lq_instr_i0_ucode_cnt_reg_scout,
      rv1_lq_instr_i0_s3_t_reg_scout, rv1_lq_instr_i0_isLoad_reg_scout,
      rv1_lq_instr_i0_isStore_reg_scout, rv1_lq_instr_i0_itag_reg_scout,
      rv1_lq_instr_i0_ifar_reg_scout, rv1_lq_instr_i1_vld_reg_scout, rv1_lq_instr_i1_rte_lq_reg_scout,
      rv1_lq_instr_i1_rte_sq_reg_scout, rv1_lq_instr_i1_ucode_preissue_reg_scout,
      rv1_lq_instr_i1_2ucode_reg_scout, rv1_lq_instr_i1_ucode_cnt_reg_scout,
      rv1_lq_instr_i1_s3_t_reg_scout, rv1_lq_instr_i1_isLoad_reg_scout,
      rv1_lq_instr_i1_isStore_reg_scout, rv1_lq_instr_i1_itag_reg_scout,
      rv1_lq_instr_i1_ifar_reg_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= cp_flush_reg_scout
    rv0_instr_i0_s1_dep_hit <= rv_dep0_rv0_instr_i0_s1_dep_hit
    rv0_instr_i0_s2_dep_hit <= rv_dep0_rv0_instr_i0_s2_dep_hit
    rv0_instr_i0_s3_dep_hit <= rv_dep0_rv0_instr_i0_s3_dep_hit
    rv0_instr_i1_s1_dep_hit <= rv_dep0_rv0_instr_i1_s1_dep_hit
    rv0_instr_i1_s2_dep_hit <= rv_dep0_rv0_instr_i1_s2_dep_hit
    rv0_instr_i1_s3_dep_hit <= rv_dep0_rv0_instr_i1_s3_dep_hit
    rv_dep0_scan_in <= rv0_t0_i0_vld_reg_scout
    cp_flush_reg_scin <= rv_dep0_scan_out
    rv0_t0_i0_vld_reg_scin <= rv0_t0_i0_rte_lq_q_reg_scout
    rv0_t0_i0_rte_lq_q_reg_scin <= rv0_t0_i0_rte_sq_q_reg_scout
    rv0_t0_i0_rte_sq_q_reg_scin <= rv0_t0_i0_rte_fx0_q_reg_scout
    rv0_t0_i0_rte_fx0_q_reg_scin <= rv0_t0_i0_rte_fx1_q_reg_scout
    rv0_t0_i0_rte_fx1_q_reg_scin <= rv0_t0_i0_rte_axu0_q_reg_scout
    rv0_t0_i0_rte_axu0_q_reg_scin <= rv0_t0_i0_rte_axu1_q_reg_scout
    rv0_t0_i0_rte_axu1_q_reg_scin <= rv0_t0_i0_instr_q_reg_scout[31]
    rv0_t0_i0_instr_q_reg_scin <= cat(rv0_t0_i0_instr_q_reg_scout[30..0], rv0_t0_i0_ifar_q_reg_scout[19])
    rv0_t0_i0_ifar_q_reg_scin <= cat(rv0_t0_i0_ifar_q_reg_scout[18..0], rv0_t0_i0_ucode_q_reg_scout[2])
    rv0_t0_i0_ucode_q_reg_scin <= cat(rv0_t0_i0_ucode_q_reg_scout[1..0], rv0_t0_i0_2ucode_q_reg_scout)
    rv0_t0_i0_2ucode_q_reg_scin <= rv0_t0_i0_ucode_cnt_q_reg_scout[2]
    rv0_t0_i0_ucode_cnt_q_reg_scin <= cat(rv0_t0_i0_ucode_cnt_q_reg_scout[1..0], rv0_t0_i0_itag_q_reg_scout[6])
    rv0_t0_i0_itag_q_reg_scin <= cat(rv0_t0_i0_itag_q_reg_scout[5..0], rv0_t0_i0_ord_q_reg_scout)
    rv0_t0_i0_ord_q_reg_scin <= rv0_t0_i0_cord_q_reg_scout
    rv0_t0_i0_cord_q_reg_scin <= rv0_t0_i0_spec_q_reg_scout
    rv0_t0_i0_spec_q_reg_scin <= rv0_t0_i0_t1_v_q_reg_scout
    rv0_t0_i0_t1_v_q_reg_scin <= rv0_t0_i0_t1_p_q_reg_scout[5]
    rv0_t0_i0_t1_p_q_reg_scin <= cat(rv0_t0_i0_t1_p_q_reg_scout[4..0], rv0_t0_i0_t1_t_q_reg_scout[2])
    rv0_t0_i0_t1_t_q_reg_scin <= cat(rv0_t0_i0_t1_t_q_reg_scout[1..0], rv0_t0_i0_t2_v_q_reg_scout)
    rv0_t0_i0_t2_v_q_reg_scin <= rv0_t0_i0_t2_p_q_reg_scout[5]
    rv0_t0_i0_t2_p_q_reg_scin <= cat(rv0_t0_i0_t2_p_q_reg_scout[4..0], rv0_t0_i0_t2_t_q_reg_scout[2])
    rv0_t0_i0_t2_t_q_reg_scin <= cat(rv0_t0_i0_t2_t_q_reg_scout[1..0], rv0_t0_i0_t3_v_q_reg_scout)
    rv0_t0_i0_t3_v_q_reg_scin <= rv0_t0_i0_t3_p_q_reg_scout[5]
    rv0_t0_i0_t3_p_q_reg_scin <= cat(rv0_t0_i0_t3_p_q_reg_scout[4..0], rv0_t0_i0_t3_t_q_reg_scout[2])
    rv0_t0_i0_t3_t_q_reg_scin <= cat(rv0_t0_i0_t3_t_q_reg_scout[1..0], rv0_t0_i0_s1_v_q_reg_scout)
    rv0_t0_i0_s1_v_q_reg_scin <= rv0_t0_i0_s1_p_q_reg_scout[5]
    rv0_t0_i0_s1_p_q_reg_scin <= cat(rv0_t0_i0_s1_p_q_reg_scout[4..0], rv0_t0_i0_s1_t_q_reg_scout[2])
    rv0_t0_i0_s1_t_q_reg_scin <= cat(rv0_t0_i0_s1_t_q_reg_scout[1..0], rv0_t0_i0_s2_v_q_reg_scout)
    rv0_t0_i0_s2_v_q_reg_scin <= rv0_t0_i0_s2_p_q_reg_scout[5]
    rv0_t0_i0_s2_p_q_reg_scin <= cat(rv0_t0_i0_s2_p_q_reg_scout[4..0], rv0_t0_i0_s2_t_q_reg_scout[2])
    rv0_t0_i0_s2_t_q_reg_scin <= cat(rv0_t0_i0_s2_t_q_reg_scout[1..0], rv0_t0_i0_s3_v_q_reg_scout)
    rv0_t0_i0_s3_v_q_reg_scin <= rv0_t0_i0_s3_p_q_reg_scout[5]
    rv0_t0_i0_s3_p_q_reg_scin <= cat(rv0_t0_i0_s3_p_q_reg_scout[4..0], rv0_t0_i0_s3_t_q_reg_scout[2])
    rv0_t0_i0_s3_t_q_reg_scin <= cat(rv0_t0_i0_s3_t_q_reg_scout[1..0], rv0_t0_i0_s1_itag_q_reg_scout[6])
    rv0_t0_i0_s1_itag_q_reg_scin <= cat(rv0_t0_i0_s1_itag_q_reg_scout[5..0], rv0_t0_i0_s2_itag_q_reg_scout[6])
    rv0_t0_i0_s2_itag_q_reg_scin <= cat(rv0_t0_i0_s2_itag_q_reg_scout[5..0], rv0_t0_i0_s3_itag_q_reg_scout[6])
    rv0_t0_i0_s3_itag_q_reg_scin <= cat(rv0_t0_i0_s3_itag_q_reg_scout[5..0], rv0_t0_i0_ilat_q_reg_scout[3])
    rv0_t0_i0_ilat_q_reg_scin <= cat(rv0_t0_i0_ilat_q_reg_scout[2..0], rv0_t0_i0_branch_q_reg_scout[63])
    rv0_t0_i0_branch_q_reg_scin <= cat(rv0_t0_i0_branch_q_reg_scout[62..0], rv0_t0_i0_isLoad_q_reg_scout)
    rv0_t0_i0_isLoad_q_reg_scin <= rv0_t0_i0_isStore_q_reg_scout
    rv0_t0_i0_isStore_q_reg_scin <= rv0_t0_i0_spare_q_reg_scout[3]
    rv0_t0_i0_spare_q_reg_scin <= cat(rv0_t0_i0_spare_q_reg_scout[2..0], rv0_t0_i1_vld_reg_scout)
    rv0_t0_i1_vld_reg_scin <= rv0_t0_i1_rte_lq_q_reg_scout
    rv0_t0_i1_rte_lq_q_reg_scin <= rv0_t0_i1_rte_sq_q_reg_scout
    rv0_t0_i1_rte_sq_q_reg_scin <= rv0_t0_i1_rte_fx0_q_reg_scout
    rv0_t0_i1_rte_fx0_q_reg_scin <= rv0_t0_i1_rte_fx1_q_reg_scout
    rv0_t0_i1_rte_fx1_q_reg_scin <= rv0_t0_i1_rte_axu0_q_reg_scout
    rv0_t0_i1_rte_axu0_q_reg_scin <= rv0_t0_i1_rte_axu1_q_reg_scout
    rv0_t0_i1_rte_axu1_q_reg_scin <= rv0_t0_i1_instr_q_reg_scout[31]
    rv0_t0_i1_instr_q_reg_scin <= cat(rv0_t0_i1_instr_q_reg_scout[30..0], rv0_t0_i1_ifar_q_reg_scout[19])
    rv0_t0_i1_ifar_q_reg_scin <= cat(rv0_t0_i1_ifar_q_reg_scout[18..0], rv0_t0_i1_ucode_q_reg_scout[2])
    rv0_t0_i1_ucode_q_reg_scin <= cat(rv0_t0_i1_ucode_q_reg_scout[1..0], rv0_t0_i1_ucode_cnt_q_reg_scout[2])
    rv0_t0_i1_ucode_cnt_q_reg_scin <= cat(rv0_t0_i1_ucode_cnt_q_reg_scout[1..0], rv0_t0_i1_itag_q_reg_scout[6])
    rv0_t0_i1_itag_q_reg_scin <= cat(rv0_t0_i1_itag_q_reg_scout[5..0], rv0_t0_i1_ord_q_reg_scout)
    rv0_t0_i1_ord_q_reg_scin <= rv0_t0_i1_cord_q_reg_scout
    rv0_t0_i1_cord_q_reg_scin <= rv0_t0_i1_spec_q_reg_scout
    rv0_t0_i1_spec_q_reg_scin <= rv0_t0_i1_t1_v_q_reg_scout
    rv0_t0_i1_t1_v_q_reg_scin <= rv0_t0_i1_t1_p_q_reg_scout[5]
    rv0_t0_i1_t1_p_q_reg_scin <= cat(rv0_t0_i1_t1_p_q_reg_scout[4..0], rv0_t0_i1_t1_t_q_reg_scout[2])
    rv0_t0_i1_t1_t_q_reg_scin <= cat(rv0_t0_i1_t1_t_q_reg_scout[1..0], rv0_t0_i1_t2_v_q_reg_scout)
    rv0_t0_i1_t2_v_q_reg_scin <= rv0_t0_i1_t2_p_q_reg_scout[5]
    rv0_t0_i1_t2_p_q_reg_scin <= cat(rv0_t0_i1_t2_p_q_reg_scout[4..0], rv0_t0_i1_t2_t_q_reg_scout[2])
    rv0_t0_i1_t2_t_q_reg_scin <= cat(rv0_t0_i1_t2_t_q_reg_scout[1..0], rv0_t0_i1_t3_v_q_reg_scout)
    rv0_t0_i1_t3_v_q_reg_scin <= rv0_t0_i1_t3_p_q_reg_scout[5]
    rv0_t0_i1_t3_p_q_reg_scin <= cat(rv0_t0_i1_t3_p_q_reg_scout[4..0], rv0_t0_i1_t3_t_q_reg_scout[2])
    rv0_t0_i1_t3_t_q_reg_scin <= cat(rv0_t0_i1_t3_t_q_reg_scout[1..0], rv0_t0_i1_s1_v_q_reg_scout)
    rv0_t0_i1_s1_v_q_reg_scin <= rv0_t0_i1_s1_p_q_reg_scout[5]
    rv0_t0_i1_s1_p_q_reg_scin <= cat(rv0_t0_i1_s1_p_q_reg_scout[4..0], rv0_t0_i1_s1_t_q_reg_scout[2])
    rv0_t0_i1_s1_t_q_reg_scin <= cat(rv0_t0_i1_s1_t_q_reg_scout[1..0], rv0_t0_i1_s2_v_q_reg_scout)
    rv0_t0_i1_s2_v_q_reg_scin <= rv0_t0_i1_s2_p_q_reg_scout[5]
    rv0_t0_i1_s2_p_q_reg_scin <= cat(rv0_t0_i1_s2_p_q_reg_scout[4..0], rv0_t0_i1_s2_t_q_reg_scout[2])
    rv0_t0_i1_s2_t_q_reg_scin <= cat(rv0_t0_i1_s2_t_q_reg_scout[1..0], rv0_t0_i1_s3_v_q_reg_scout)
    rv0_t0_i1_s3_v_q_reg_scin <= rv0_t0_i1_s3_p_q_reg_scout[5]
    rv0_t0_i1_s3_p_q_reg_scin <= cat(rv0_t0_i1_s3_p_q_reg_scout[4..0], rv0_t0_i1_s3_t_q_reg_scout[2])
    rv0_t0_i1_s3_t_q_reg_scin <= cat(rv0_t0_i1_s3_t_q_reg_scout[1..0], rv0_t0_i1_s1_itag_q_reg_scout[6])
    rv0_t0_i1_s1_itag_q_reg_scin <= cat(rv0_t0_i1_s1_itag_q_reg_scout[5..0], rv0_t0_i1_s2_itag_q_reg_scout[6])
    rv0_t0_i1_s2_itag_q_reg_scin <= cat(rv0_t0_i1_s2_itag_q_reg_scout[5..0], rv0_t0_i1_s3_itag_q_reg_scout[6])
    rv0_t0_i1_s3_itag_q_reg_scin <= cat(rv0_t0_i1_s3_itag_q_reg_scout[5..0], rv0_t0_i1_s1_dep_hit_q_reg_scout)
    rv0_t0_i1_s1_dep_hit_q_reg_scin <= rv0_t0_i1_s2_dep_hit_q_reg_scout
    rv0_t0_i1_s2_dep_hit_q_reg_scin <= rv0_t0_i1_s3_dep_hit_q_reg_scout
    rv0_t0_i1_s3_dep_hit_q_reg_scin <= rv0_t0_i1_ilat_q_reg_scout[3]
    rv0_t0_i1_ilat_q_reg_scin <= cat(rv0_t0_i1_ilat_q_reg_scout[2..0], rv0_t0_i1_branch_q_reg_scout[63])
    rv0_t0_i1_branch_q_reg_scin <= cat(rv0_t0_i1_branch_q_reg_scout[62..0], rv0_t0_i1_isLoad_q_reg_scout)
    rv0_t0_i1_isLoad_q_reg_scin <= rv0_t0_i1_isStore_q_reg_scout
    rv0_t0_i1_isStore_q_reg_scin <= rv0_t0_i1_spare_q_reg_scout[3]
    rv0_t0_i1_spare_q_reg_scin <= cat(rv0_t0_i1_spare_q_reg_scout[2..0], rv0_instr_i0_flushed_reg_scout)
    rv0_instr_i0_flushed_reg_scin <= rv0_instr_i1_flushed_reg_scout
    rv0_instr_i1_flushed_reg_scin <= rv1_lq_instr_i0_vld_reg_scout
    rv1_lq_instr_i0_vld_reg_scin <= rv1_lq_instr_i0_rte_lq_reg_scout
    rv1_lq_instr_i0_rte_lq_reg_scin <= rv1_lq_instr_i0_rte_sq_reg_scout
    rv1_lq_instr_i0_rte_sq_reg_scin <= rv1_lq_instr_i0_ucode_preissue_reg_scout
    rv1_lq_instr_i0_ucode_preissue_reg_scin <= rv1_lq_instr_i0_2ucode_reg_scout
    rv1_lq_instr_i0_2ucode_reg_scin <= rv1_lq_instr_i0_ucode_cnt_reg_scout[2]
    rv1_lq_instr_i0_ucode_cnt_reg_scin <= cat(rv1_lq_instr_i0_ucode_cnt_reg_scout[1..0], rv1_lq_instr_i0_s3_t_reg_scout[2])
    rv1_lq_instr_i0_s3_t_reg_scin <= cat(rv1_lq_instr_i0_s3_t_reg_scout[1..0], rv1_lq_instr_i0_isLoad_reg_scout)
    rv1_lq_instr_i0_isLoad_reg_scin <= rv1_lq_instr_i0_isStore_reg_scout
    rv1_lq_instr_i0_isStore_reg_scin <= rv1_lq_instr_i0_itag_reg_scout[6]
    rv1_lq_instr_i0_itag_reg_scin <= cat(rv1_lq_instr_i0_itag_reg_scout[5..0], rv1_lq_instr_i0_ifar_reg_scout[11])
    rv1_lq_instr_i0_ifar_reg_scin <= cat(rv1_lq_instr_i0_ifar_reg_scout[10..0], rv1_lq_instr_i1_vld_reg_scout)
    rv1_lq_instr_i1_vld_reg_scin <= rv1_lq_instr_i1_rte_lq_reg_scout
    rv1_lq_instr_i1_rte_lq_reg_scin <= rv1_lq_instr_i1_rte_sq_reg_scout
    rv1_lq_instr_i1_rte_sq_reg_scin <= rv1_lq_instr_i1_ucode_preissue_reg_scout
    rv1_lq_instr_i1_ucode_preissue_reg_scin <= rv1_lq_instr_i1_2ucode_reg_scout
    rv1_lq_instr_i1_2ucode_reg_scin <= rv1_lq_instr_i1_ucode_cnt_reg_scout[2]
    rv1_lq_instr_i1_ucode_cnt_reg_scin <= cat(rv1_lq_instr_i1_ucode_cnt_reg_scout[1..0], rv1_lq_instr_i1_s3_t_reg_scout[2])
    rv1_lq_instr_i1_s3_t_reg_scin <= cat(rv1_lq_instr_i1_s3_t_reg_scout[1..0], rv1_lq_instr_i1_isLoad_reg_scout)
    rv1_lq_instr_i1_isLoad_reg_scin <= rv1_lq_instr_i1_isStore_reg_scout
    rv1_lq_instr_i1_isStore_reg_scin <= rv1_lq_instr_i1_itag_reg_scout[6]
    rv1_lq_instr_i1_itag_reg_scin <= cat(rv1_lq_instr_i1_itag_reg_scout[5..0], rv1_lq_instr_i1_ifar_reg_scout[11])
    rv1_lq_instr_i1_ifar_reg_scin <= cat(rv1_lq_instr_i1_ifar_reg_scout[10..0], scan_in)
    perv_1to0_reg_din <= cat(func_sl_thold_1, sg_1)
    sg_0 <= perv_1to0_reg_q[0]
    func_sl_thold_0 <= perv_1to0_reg_q[1]
    sov <= cat(
      cp_flush_reg_scout, rv_dep0_scan_out, rv0_t0_i0_vld_reg_scout, rv0_t0_i0_rte_lq_q_reg_scout,
      rv0_t0_i0_rte_sq_q_reg_scout, rv0_t0_i0_rte_fx0_q_reg_scout, rv0_t0_i0_rte_fx1_q_reg_scout,
      rv0_t0_i0_rte_axu0_q_reg_scout, rv0_t0_i0_rte_axu1_q_reg_scout, rv0_t0_i0_instr_q_reg_scout,
      rv0_t0_i0_ifar_q_reg_scout, rv0_t0_i0_ucode_q_reg_scout, rv0_t0_i0_2ucode_q_reg_scout,
      rv0_t0_i0_ucode_cnt_q_reg_scout, rv0_t0_i0_itag_q_reg_scout, rv0_t0_i0_ord_q_reg_scout,
      rv0_t0_i0_cord_q_reg_scout, rv0_t0_i0_spec_q_reg_scout, rv0_t0_i0_t1_v_q_reg_scout,
      rv0_t0_i0_t1_p_q_reg_scout, rv0_t0_i0_t1_t_q_reg_scout, rv0_t0_i0_t2_v_q_reg_scout,
      rv0_t0_i0_t2_p_q_reg_scout, rv0_t0_i0_t2_t_q_reg_scout, rv0_t0_i0_t3_v_q_reg_scout,
      rv0_t0_i0_t3_p_q_reg_scout, rv0_t0_i0_t3_t_q_reg_scout, rv0_t0_i0_s1_v_q_reg_scout,
      rv0_t0_i0_s1_p_q_reg_scout, rv0_t0_i0_s1_t_q_reg_scout, rv0_t0_i0_s2_v_q_reg_scout,
      rv0_t0_i0_s2_p_q_reg_scout, rv0_t0_i0_s2_t_q_reg_scout, rv0_t0_i0_s3_v_q_reg_scout,
      rv0_t0_i0_s3_p_q_reg_scout, rv0_t0_i0_s3_t_q_reg_scout, rv0_t0_i0_s1_itag_q_reg_scout,
      rv0_t0_i0_s2_itag_q_reg_scout, rv0_t0_i0_s3_itag_q_reg_scout, rv0_t0_i0_ilat_q_reg_scout,
      rv0_t0_i0_branch_q_reg_scout, rv0_t0_i0_isLoad_q_reg_scout, rv0_t0_i0_isStore_q_reg_scout,
      rv0_t0_i0_spare_q_reg_scout, rv0_t0_i1_vld_reg_scout, rv0_t0_i1_rte_lq_q_reg_scout,
      rv0_t0_i1_rte_sq_q_reg_scout, rv0_t0_i1_rte_fx0_q_reg_scout, rv0_t0_i1_rte_fx1_q_reg_scout,
      rv0_t0_i1_rte_axu0_q_reg_scout, rv0_t0_i1_rte_axu1_q_reg_scout, rv0_t0_i1_instr_q_reg_scout,
      rv0_t0_i1_ifar_q_reg_scout, rv0_t0_i1_ucode_q_reg_scout, rv0_t0_i1_ucode_cnt_q_reg_scout,
      rv0_t0_i1_itag_q_reg_scout, rv0_t0_i1_ord_q_reg_scout, rv0_t0_i1_cord_q_reg_scout,
      rv0_t0_i1_spec_q_reg_scout, rv0_t0_i1_t1_v_q_reg_scout, rv0_t0_i1_t1_p_q_reg_scout,
      rv0_t0_i1_t1_t_q_reg_scout, rv0_t0_i1_t2_v_q_reg_scout, rv0_t0_i1_t2_p_q_reg_scout,
      rv0_t0_i1_t2_t_q_reg_scout, rv0_t0_i1_t3_v_q_reg_scout, rv0_t0_i1_t3_p_q_reg_scout,
      rv0_t0_i1_t3_t_q_reg_scout, rv0_t0_i1_s1_v_q_reg_scout, rv0_t0_i1_s1_p_q_reg_scout,
      rv0_t0_i1_s1_t_q_reg_scout, rv0_t0_i1_s2_v_q_reg_scout, rv0_t0_i1_s2_p_q_reg_scout,
      rv0_t0_i1_s2_t_q_reg_scout, rv0_t0_i1_s3_v_q_reg_scout, rv0_t0_i1_s3_p_q_reg_scout,
      rv0_t0_i1_s3_t_q_reg_scout, rv0_t0_i1_s1_itag_q_reg_scout, rv0_t0_i1_s2_itag_q_reg_scout,
      rv0_t0_i1_s3_itag_q_reg_scout, rv0_t0_i1_s1_dep_hit_q_reg_scout,
      rv0_t0_i1_s2_dep_hit_q_reg_scout, rv0_t0_i1_s3_dep_hit_q_reg_scout, rv0_t0_i1_ilat_q_reg_scout,
      rv0_t0_i1_branch_q_reg_scout, rv0_t0_i1_isLoad_q_reg_scout, rv0_t0_i1_isStore_q_reg_scout,
      rv0_t0_i1_spare_q_reg_scout, rv0_instr_i0_flushed_reg_scout, rv0_instr_i1_flushed_reg_scout,
      rv1_lq_instr_i0_vld_reg_scout, rv1_lq_instr_i0_rte_lq_reg_scout,
      rv1_lq_instr_i0_rte_sq_reg_scout, rv1_lq_instr_i0_ucode_preissue_reg_scout,
      rv1_lq_instr_i0_2ucode_reg_scout, rv1_lq_instr_i0_ucode_cnt_reg_scout,
      rv1_lq_instr_i0_s3_t_reg_scout, rv1_lq_instr_i0_isLoad_reg_scout,
      rv1_lq_instr_i0_isStore_reg_scout, rv1_lq_instr_i0_itag_reg_scout,
      rv1_lq_instr_i0_ifar_reg_scout, rv1_lq_instr_i1_vld_reg_scout, rv1_lq_instr_i1_rte_lq_reg_scout,
      rv1_lq_instr_i1_rte_sq_reg_scout, rv1_lq_instr_i1_ucode_preissue_reg_scout,
      rv1_lq_instr_i1_2ucode_reg_scout, rv1_lq_instr_i1_ucode_cnt_reg_scout,
      rv1_lq_instr_i1_s3_t_reg_scout, rv1_lq_instr_i1_isLoad_reg_scout,
      rv1_lq_instr_i1_isStore_reg_scout, rv1_lq_instr_i1_itag_reg_scout,
      rv1_lq_instr_i1_ifar_reg_scout
    )
  end
end

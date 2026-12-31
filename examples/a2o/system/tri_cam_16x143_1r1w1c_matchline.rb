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
# //********************************************************************
# //*
# //* TITLE: I-ERAT CAM Match Line Logic for Functional Model
# //*
# //* NAME: tri_cam_16x143_1r1w1c_matchline
# //*
# //*********************************************************************

# dev/verilog/trilib/tri_cam_16x143_1r1w1c_matchline.v:39 (fixed configuration)
class TriCam16x1431r1w1cMatchline < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_cam_16x143_1r1w1c_matchline"
  end

  input :addr_in, width: 52
  input :addr_enable, width: 2
  input :comp_pgsize, width: 3
  input :pgsize_enable
  input :entry_size, width: 3
  input :entry_cmpmask, width: 4
  input :entry_xbit
  input :entry_xbitmask, width: 4
  input :entry_epn, width: 52
  input :comp_class, width: 2
  input :entry_class, width: 2
  input :class_enable, width: 3
  input :comp_extclass, width: 2
  input :entry_extclass, width: 2
  input :extclass_enable, width: 2
  input :comp_state, width: 2
  input :entry_hv
  input :entry_ds
  input :state_enable, width: 2
  input :entry_thdid, width: 4
  input :comp_thdid, width: 4
  input :thdid_enable, width: 2
  input :entry_pid, width: 8
  input :comp_pid, width: 8
  input :pid_enable
  input :entry_v
  input :comp_invalidate
  output :match

  wire :entry_epn_b, width: 18
  wire :function_50_51
  wire :function_48_51
  wire :function_46_51
  wire :function_44_51
  wire :function_40_51
  wire :function_36_51
  wire :function_34_51
  wire :pgsize_eq_16K
  wire :pgsize_eq_64K
  wire :pgsize_eq_256K
  wire :pgsize_eq_1M
  wire :pgsize_eq_16M
  wire :pgsize_eq_256M
  wire :pgsize_eq_1G
  wire :pgsize_gte_16K
  wire :pgsize_gte_64K
  wire :pgsize_gte_256K
  wire :pgsize_gte_1M
  wire :pgsize_gte_16M
  wire :pgsize_gte_256M
  wire :pgsize_gte_1G
  wire :comp_or_34_35
  wire :comp_or_34_39
  wire :comp_or_36_39
  wire :comp_or_40_43
  wire :comp_or_44_45
  wire :comp_or_44_47
  wire :comp_or_46_47
  wire :comp_or_48_49
  wire :comp_or_48_51
  wire :comp_or_50_51
  wire :match_line, width: 73
  wire :pgsize_match
  wire :addr_match
  wire :class_match
  wire :extclass_match
  wire :state_match
  wire :thdid_match
  wire :pid_match
  wire :unused, width: 3
  wire :unused_2_2

  behavior do
    _match_line_1 = cat(
      entry_epn, entry_size, entry_class, entry_extclass, entry_hv, entry_ds, entry_pid, entry_thdid
    )
    _match_line_2 = (_match_line_1 ^ cat(addr_in, comp_pgsize, comp_class, comp_extclass, comp_state, comp_pid, comp_thdid))
    match_line <= (~_match_line_2)
    function_50_51 <= lit(0, width: 1)
    function_46_51 <= lit(0, width: 1)
    function_36_51 <= lit(0, width: 1)
    pgsize_eq_16K <= lit(0, width: 1)
    pgsize_eq_256K <= lit(0, width: 1)
    pgsize_eq_256M <= lit(0, width: 1)
    pgsize_gte_16K <= lit(0, width: 1)
    pgsize_gte_256K <= lit(0, width: 1)
    pgsize_gte_256M <= lit(0, width: 1)
    comp_or_34_35 <= lit(0, width: 1)
    comp_or_36_39 <= lit(0, width: 1)
    comp_or_44_45 <= lit(0, width: 1)
    comp_or_46_47 <= lit(0, width: 1)
    comp_or_48_49 <= lit(0, width: 1)
    comp_or_50_51 <= lit(0, width: 1)
    entry_epn_b <= (~entry_epn[17..0])
    pgsize_gte_1G <= (~entry_cmpmask[3])
    pgsize_gte_16M <= (~entry_cmpmask[2])
    pgsize_gte_1M <= (~entry_cmpmask[1])
    pgsize_gte_64K <= (~entry_cmpmask[0])
    pgsize_eq_1G <= entry_xbitmask[3]
    pgsize_eq_16M <= entry_xbitmask[2]
    pgsize_eq_1M <= entry_xbitmask[1]
    pgsize_eq_64K <= entry_xbitmask[0]
    function_34_51 <= (((~entry_xbit) | (~pgsize_eq_1G)) | reduce_or((entry_epn_b & addr_in[17..0])))
    function_40_51 <= (((~entry_xbit) | (~pgsize_eq_16M)) | reduce_or((entry_epn_b[11..0] & addr_in[11..0])))
    function_44_51 <= (((~entry_xbit) | (~pgsize_eq_1M)) | reduce_or((entry_epn_b[7..0] & addr_in[7..0])))
    function_48_51 <= (((~entry_xbit) | (~pgsize_eq_64K)) | reduce_or((entry_epn_b[3..0] & addr_in[3..0])))
    comp_or_48_51 <= (reduce_and(match_line[24..21]) | pgsize_gte_64K)
    comp_or_44_47 <= (reduce_and(match_line[28..25]) | pgsize_gte_1M)
    comp_or_40_43 <= (reduce_and(match_line[32..29]) | pgsize_gte_16M)
    comp_or_34_39 <= (reduce_and(match_line[38..33]) | pgsize_gte_1G)
    _addr_match_3 = (((((function_48_51 & function_44_51) & function_40_51) & function_34_51) & comp_or_34_39) & comp_or_40_43)
    _addr_match_4 = ((((_addr_match_3 & comp_or_44_47) & comp_or_48_51) & reduce_and(match_line[41..39])) & (reduce_and(match_line[72..42]) | (~addr_enable[0])))
    addr_match <= (_addr_match_4 | (~addr_enable[1]))
    pgsize_match <= (reduce_and(match_line[20..18]) | (~pgsize_enable))
    _class_match_5 = ((reduce_and(match_line[17..16]) | (~class_enable[0])) | ((~entry_extclass[0]) & (~comp_invalidate)))
    class_match <= (((match_line[17] | (~class_enable[2])) & (match_line[16] | (~class_enable[1]))) & _class_match_5)
    extclass_match <= ((match_line[15] | (~extclass_enable[1])) & (match_line[14] | (~extclass_enable[0])))
    state_match <= ((match_line[13] | (~state_enable[1])) & (match_line[12] | (~state_enable[0])))
    _thdid_match_6 = ((reduce_and(match_line[3..0]) | (~thdid_enable[0])) | ((~entry_extclass[0]) & (~comp_invalidate)))
    thdid_match <= ((reduce_or((entry_thdid & comp_thdid)) | (~thdid_enable[1])) & _thdid_match_6)
    pid_match <= ((reduce_and(match_line[11..4]) | ((~entry_extclass[0]) & (~comp_invalidate))) | (~pid_enable))
    _match_7 = ((((((addr_match & pgsize_match) & class_match) & extclass_match) & state_match) & thdid_match) & pid_match)
    match <= (_match_7 & entry_v)
    _unused_2_2_8 = cat(
      function_50_51, function_46_51, function_36_51, pgsize_eq_16K, pgsize_eq_256K, pgsize_eq_256M,
      pgsize_gte_16K, pgsize_gte_256K, pgsize_gte_256M, comp_or_34_35, comp_or_36_39, comp_or_44_45,
      comp_or_46_47, comp_or_48_49, comp_or_50_51
    )
    unused_2_2 <= reduce_or(_unused_2_2_8)
    unused <= cat(unused_2_2, lit(0, width: 1), lit(0, width: 1))
  end
end

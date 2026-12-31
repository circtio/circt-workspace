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
# //********************************************************************
# //*
# //* TITLE: MMU TLB Match Line Logic for Functional Model
# //*
# //* NAME: mmq_tlb_matchline
# //*
# //************ change log at end of this file ***************************
# //

# dev/verilog/work/mmq_tlb_matchline.v:44 (fixed configuration)
class MmqTlbMatchline < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_tlb_matchline"
  end

  input :vdd
  input :gnd
  input :addr_in, width: 52
  input :addr_enable, width: 9
  input :comp_pgsize, width: 4
  input :pgsize_enable
  input :entry_size, width: 4
  input :entry_cmpmask, width: 5
  input :entry_xbit
  input :entry_xbitmask, width: 5
  input :entry_epn, width: 52
  input :comp_class, width: 2
  input :entry_class, width: 2
  input :class_enable
  input :comp_extclass, width: 2
  input :entry_extclass, width: 2
  input :extclass_enable, width: 2
  input :comp_state, width: 2
  input :entry_gs
  input :entry_ts
  input :state_enable, width: 2
  input :entry_thdid, width: 4
  input :comp_thdid, width: 4
  input :thdid_enable
  input :entry_pid, width: 14
  input :comp_pid, width: 14
  input :pid_enable
  input :entry_lpid, width: 8
  input :comp_lpid, width: 8
  input :lpid_enable
  input :entry_ind
  input :comp_ind
  input :ind_enable
  input :entry_iprot
  input :comp_iprot
  input :iprot_enable
  input :entry_v
  input :comp_invalidate
  output :match
  output :dbg_addr_match
  output :dbg_pgsize_match
  output :dbg_class_match
  output :dbg_extclass_match
  output :dbg_state_match
  output :dbg_thdid_match
  output :dbg_pid_match
  output :dbg_lpid_match
  output :dbg_ind_match
  output :dbg_iprot_match

  wire :entry_epn_b, width: 22
  wire :function_50_51
  wire :function_48_51
  wire :function_46_51
  wire :function_44_51
  wire :function_40_51
  wire :function_36_51
  wire :function_34_51
  wire :pgsize_gte_16K
  wire :pgsize_gte_64K
  wire :pgsize_gte_256K
  wire :pgsize_gte_1M
  wire :pgsize_gte_16M
  wire :pgsize_gte_256M
  wire :pgsize_gte_1G
  wire :pgsize_eq_16K
  wire :pgsize_eq_64K
  wire :pgsize_eq_256K
  wire :pgsize_eq_1M
  wire :pgsize_eq_16M
  wire :pgsize_eq_256M
  wire :pgsize_eq_1G
  wire :comp_or_34_35
  wire :comp_or_36_39
  wire :comp_or_40_43
  wire :comp_or_44_45
  wire :comp_or_44_47
  wire :comp_or_46_47
  wire :comp_or_48_49
  wire :comp_or_48_51
  wire :comp_or_50_51
  wire :match_line, width: 86
  wire :pgsize_match
  wire :addr_match
  wire :class_match
  wire :extclass_match
  wire :state_match
  wire :thdid_match
  wire :pid_match
  wire :lpid_match
  wire :ind_match
  wire :iprot_match
  wire :addr_match_xbit_contrib
  wire :addr_match_lsb_contrib
  wire :addr_match_msb_contrib
  wire :unused_dc, width: 7
  wire :unused_dc_2_2
  wire :unused_dc_3_3
  wire :unused_dc_4_4
  wire :unused_dc_5_5
  wire :unused_dc_6_6

  behavior do
    _match_line_1 = cat(
      entry_epn, entry_size, entry_class, entry_extclass, entry_gs, entry_ts, entry_pid, entry_lpid,
      entry_ind, entry_iprot
    )
    _match_line_2 = cat(
      addr_in, comp_pgsize, comp_class, comp_extclass, comp_state, comp_pid, comp_lpid, comp_ind,
      comp_iprot
    )
    match_line <= (~(_match_line_1 ^ _match_line_2))
    function_50_51 <= lit(0, width: 1)
    function_46_51 <= lit(0, width: 1)
    pgsize_gte_16K <= lit(0, width: 1)
    pgsize_gte_256K <= lit(0, width: 1)
    pgsize_eq_16K <= lit(0, width: 1)
    pgsize_eq_256K <= lit(0, width: 1)
    comp_or_44_45 <= lit(0, width: 1)
    comp_or_46_47 <= lit(0, width: 1)
    comp_or_48_49 <= lit(0, width: 1)
    comp_or_50_51 <= lit(0, width: 1)
    entry_epn_b <= (~entry_epn[21..0])
    pgsize_gte_1G <= entry_cmpmask[4]
    pgsize_gte_256M <= entry_cmpmask[3]
    pgsize_gte_16M <= entry_cmpmask[2]
    pgsize_gte_1M <= entry_cmpmask[1]
    pgsize_gte_64K <= entry_cmpmask[0]
    pgsize_eq_1G <= entry_xbitmask[4]
    pgsize_eq_256M <= entry_xbitmask[3]
    pgsize_eq_16M <= entry_xbitmask[2]
    pgsize_eq_1M <= entry_xbitmask[1]
    pgsize_eq_64K <= entry_xbitmask[0]
    function_34_51 <= (((~entry_xbit) | (~pgsize_eq_1G)) | reduce_or((entry_epn_b[17..0] & addr_in[17..0])))
    function_36_51 <= (((~entry_xbit) | (~pgsize_eq_256M)) | reduce_or((entry_epn_b[15..0] & addr_in[15..0])))
    function_40_51 <= (((~entry_xbit) | (~pgsize_eq_16M)) | reduce_or((entry_epn_b[11..0] & addr_in[11..0])))
    function_44_51 <= (((~entry_xbit) | (~pgsize_eq_1M)) | reduce_or((entry_epn_b[7..0] & addr_in[7..0])))
    function_48_51 <= (((~entry_xbit) | (~pgsize_eq_64K)) | reduce_or((entry_epn_b[3..0] & addr_in[3..0])))
    comp_or_48_51 <= (reduce_and(match_line[37..34]) | pgsize_gte_64K)
    comp_or_44_47 <= (reduce_and(match_line[41..38]) | pgsize_gte_1M)
    comp_or_40_43 <= (reduce_and(match_line[45..42]) | pgsize_gte_16M)
    comp_or_36_39 <= (reduce_and(match_line[49..46]) | pgsize_gte_256M)
    comp_or_34_35 <= (reduce_and(match_line[51..50]) | pgsize_gte_1G)
    _addr_match_3 = (((((function_48_51 & function_44_51) & function_40_51) & function_36_51) & function_34_51) & comp_or_34_35)
    _addr_match_4 = (((((_addr_match_3 & comp_or_36_39) & comp_or_40_43) & comp_or_44_47) & comp_or_48_51) & (reduce_and(match_line[85..73]) | (~addr_enable[8])))
    _addr_match_5 = ((_addr_match_4 & (reduce_and(match_line[72..71]) | (~addr_enable[7]))) & (reduce_and(match_line[70..69]) | (~addr_enable[6])))
    _addr_match_6 = ((_addr_match_5 & (reduce_and(match_line[68..67]) | (~addr_enable[5]))) & (reduce_and(match_line[66..63]) | (~addr_enable[4])))
    _addr_match_7 = ((_addr_match_6 & (reduce_and(match_line[62..59]) | (~addr_enable[3]))) & (reduce_and(match_line[58..55]) | (~addr_enable[2])))
    addr_match <= ((_addr_match_7 & (reduce_and(match_line[54..52]) | (~addr_enable[1]))) | (~addr_enable[0]))
    addr_match_xbit_contrib <= ((((function_48_51 & function_44_51) & function_40_51) & function_36_51) & function_34_51)
    addr_match_lsb_contrib <= ((((comp_or_34_35 & comp_or_36_39) & comp_or_40_43) & comp_or_44_47) & comp_or_48_51)
    _addr_match_msb_contrib_8 = ((reduce_and(match_line[85..73]) | (~addr_enable[8])) & (reduce_and(match_line[72..71]) | (~addr_enable[7])))
    _addr_match_msb_contrib_9 = ((_addr_match_msb_contrib_8 & (reduce_and(match_line[70..69]) | (~addr_enable[6]))) & (reduce_and(match_line[68..67]) | (~addr_enable[5])))
    _addr_match_msb_contrib_10 = ((_addr_match_msb_contrib_9 & (reduce_and(match_line[66..63]) | (~addr_enable[4]))) & (reduce_and(match_line[62..59]) | (~addr_enable[3])))
    addr_match_msb_contrib <= ((_addr_match_msb_contrib_10 & (reduce_and(match_line[58..55]) | (~addr_enable[2]))) & (reduce_and(match_line[54..52]) | (~addr_enable[1])))
    pgsize_match <= (reduce_and(match_line[33..30]) | (~pgsize_enable))
    class_match <= (reduce_and(match_line[29..28]) | (~class_enable))
    extclass_match <= ((match_line[27] | (~extclass_enable[1])) & (match_line[26] | (~extclass_enable[0])))
    state_match <= ((match_line[25] | (~state_enable[1])) & (match_line[24] | (~state_enable[0])))
    thdid_match <= (reduce_or((entry_thdid & comp_thdid)) | (~thdid_enable))
    pid_match <= ((reduce_and(match_line[23..10]) | ((~reduce_or(entry_pid)) & (~comp_invalidate))) | (~pid_enable))
    lpid_match <= ((reduce_and(match_line[9..2]) | ((~reduce_or(entry_lpid)) & (~comp_invalidate))) | (~lpid_enable))
    ind_match <= (match_line[1] | (~ind_enable))
    iprot_match <= (match_line[0] | (~iprot_enable))
    _match_11 = ((((((addr_match & pgsize_match) & class_match) & extclass_match) & state_match) & thdid_match) & pid_match)
    match <= ((((_match_11 & lpid_match) & ind_match) & iprot_match) & entry_v)
    dbg_addr_match <= addr_match
    dbg_pgsize_match <= pgsize_match
    dbg_class_match <= class_match
    dbg_extclass_match <= extclass_match
    dbg_state_match <= state_match
    dbg_thdid_match <= thdid_match
    dbg_pid_match <= pid_match
    dbg_lpid_match <= lpid_match
    dbg_ind_match <= ind_match
    dbg_iprot_match <= iprot_match
    unused_dc_2_2 <= ((addr_match_xbit_contrib & addr_match_lsb_contrib) & addr_match_msb_contrib)
    unused_dc_3_3 <= reduce_or(entry_epn_b[21..18])
    unused_dc_4_4 <= (((comp_or_44_45 & comp_or_46_47) & comp_or_48_49) & comp_or_50_51)
    unused_dc_5_5 <= (function_50_51 & function_46_51)
    unused_dc_6_6 <= (((pgsize_gte_16K & pgsize_gte_256K) & pgsize_eq_16K) & pgsize_eq_256K)
    unused_dc <= cat(unused_dc_6_6, unused_dc_5_5, unused_dc_4_4, unused_dc_3_3, unused_dc_2_2, vdd, gnd)
  end
end

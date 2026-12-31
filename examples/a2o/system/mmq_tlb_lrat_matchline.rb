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
# //* TITLE: MMU TLB LRAT Match Line Logic for Functional Model
# //*
# //* NAME: mmq_tlb_lrat_matchline
# //*
# //************ change log at end of this file ***************************
# //
#
# //----------------------------------------------------------------------
# // Entity
# //----------------------------------------------------------------------

# dev/verilog/work/mmq_tlb_lrat_matchline.v:57 (fixed configuration)
class MmqTlbLratMatchline < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_tlb_lrat_matchline"
  end

  input :vdd
  input :gnd
  input :addr_in, width: 22
  input :addr_enable
  input :entry_size, width: 4
  input :entry_cmpmask, width: 7
  input :entry_xbit
  input :entry_xbitmask, width: 7
  input :entry_lpn, width: 22
  input :entry_lpid, width: 8
  input :comp_lpid, width: 8
  input :lpid_enable
  input :entry_v
  output :match
  output :dbg_addr_match
  output :dbg_lpid_match

  wire :entry_lpn_b, width: 20
  wire :function_24_43
  wire :function_26_43
  wire :function_30_43
  wire :function_32_43
  wire :function_34_43
  wire :function_36_43
  wire :function_40_43
  wire :pgsize_eq_16M
  wire :pgsize_eq_256M
  wire :pgsize_eq_1G
  wire :pgsize_eq_4G
  wire :pgsize_eq_16G
  wire :pgsize_eq_256G
  wire :pgsize_eq_1T
  wire :pgsize_gte_16M
  wire :pgsize_gte_256M
  wire :pgsize_gte_1G
  wire :pgsize_gte_4G
  wire :pgsize_gte_16G
  wire :pgsize_gte_256G
  wire :pgsize_gte_1T
  wire :comp_or_24_25
  wire :comp_or_26_29
  wire :comp_or_30_31
  wire :comp_or_32_33
  wire :comp_or_34_35
  wire :comp_or_36_39
  wire :comp_or_40_43
  wire :match_line, width: 30
  wire :addr_match
  wire :lpid_match
  wire :unused_dc, width: 3
  wire :unused_dc_2_2

  behavior do
    match_line <= (~(cat(entry_lpn, entry_lpid) ^ cat(addr_in, comp_lpid)))
    entry_lpn_b <= (~entry_lpn[19..0])
    pgsize_gte_1T <= entry_cmpmask[6]
    pgsize_gte_256G <= entry_cmpmask[5]
    pgsize_gte_16G <= entry_cmpmask[4]
    pgsize_gte_4G <= entry_cmpmask[3]
    pgsize_gte_1G <= entry_cmpmask[2]
    pgsize_gte_256M <= entry_cmpmask[1]
    pgsize_gte_16M <= entry_cmpmask[0]
    pgsize_eq_1T <= entry_xbitmask[6]
    pgsize_eq_256G <= entry_xbitmask[5]
    pgsize_eq_16G <= entry_xbitmask[4]
    pgsize_eq_4G <= entry_xbitmask[3]
    pgsize_eq_1G <= entry_xbitmask[2]
    pgsize_eq_256M <= entry_xbitmask[1]
    pgsize_eq_16M <= entry_xbitmask[0]
    function_24_43 <= (((~entry_xbit) | (~pgsize_eq_1T)) | reduce_or((entry_lpn_b & addr_in[19..0])))
    function_26_43 <= (((~entry_xbit) | (~pgsize_eq_256G)) | reduce_or((entry_lpn_b[17..0] & addr_in[17..0])))
    function_30_43 <= (((~entry_xbit) | (~pgsize_eq_16G)) | reduce_or((entry_lpn_b[13..0] & addr_in[13..0])))
    function_32_43 <= (((~entry_xbit) | (~pgsize_eq_4G)) | reduce_or((entry_lpn_b[11..0] & addr_in[11..0])))
    function_34_43 <= (((~entry_xbit) | (~pgsize_eq_1G)) | reduce_or((entry_lpn_b[9..0] & addr_in[9..0])))
    function_36_43 <= (((~entry_xbit) | (~pgsize_eq_256M)) | reduce_or((entry_lpn_b[7..0] & addr_in[7..0])))
    function_40_43 <= (((~entry_xbit) | (~pgsize_eq_16M)) | reduce_or((entry_lpn_b[3..0] & addr_in[3..0])))
    comp_or_24_25 <= (reduce_and(match_line[27..26]) | pgsize_gte_1T)
    comp_or_26_29 <= (reduce_and(match_line[25..22]) | pgsize_gte_256G)
    comp_or_30_31 <= (reduce_and(match_line[21..20]) | pgsize_gte_16G)
    comp_or_32_33 <= (reduce_and(match_line[19..18]) | pgsize_gte_4G)
    comp_or_34_35 <= (reduce_and(match_line[17..16]) | pgsize_gte_1G)
    comp_or_36_39 <= (reduce_and(match_line[15..12]) | pgsize_gte_256M)
    comp_or_40_43 <= (reduce_and(match_line[11..8]) | pgsize_gte_16M)
    _addr_match_1 = ((((reduce_and(match_line[29..28]) & comp_or_24_25) & comp_or_26_29) & comp_or_30_31) & comp_or_32_33)
    _addr_match_2 = (((((_addr_match_1 & comp_or_34_35) & comp_or_36_39) & comp_or_40_43) & function_24_43) & function_26_43)
    _addr_match_3 = (((((_addr_match_2 & function_30_43) & function_32_43) & function_34_43) & function_36_43) & function_40_43)
    addr_match <= (_addr_match_3 | (~addr_enable))
    lpid_match <= ((reduce_and(match_line[7..0]) | (~reduce_or(entry_lpid))) | (~lpid_enable))
    match <= ((addr_match & lpid_match) & entry_v)
    dbg_addr_match <= addr_match
    dbg_lpid_match <= lpid_match
    unused_dc_2_2 <= reduce_or(entry_size)
    unused_dc <= cat(unused_dc_2_2, vdd, gnd)
  end
end

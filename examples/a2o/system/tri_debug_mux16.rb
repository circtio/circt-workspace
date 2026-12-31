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
# //* TITLE: Debug Mux Component (16:1 Debug Groups; 4:1 Trigger Groups)
# //*
# //* NAME: tri_debug_mux16.vhdl
# //*
# //********************************************************************

# dev/verilog/trilib/tri_debug_mux16.v:39 (fixed configuration)
class TriDebugMux16 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_debug_mux16"
  end

  input :select_bits, width: 11
  input :dbg_group0, width: 32
  input :dbg_group1, width: 32
  input :dbg_group2, width: 32
  input :dbg_group3, width: 32
  input :dbg_group4, width: 32
  input :dbg_group5, width: 32
  input :dbg_group6, width: 32
  input :dbg_group7, width: 32
  input :dbg_group8, width: 32
  input :dbg_group9, width: 32
  input :dbg_group10, width: 32
  input :dbg_group11, width: 32
  input :dbg_group12, width: 32
  input :dbg_group13, width: 32
  input :dbg_group14, width: 32
  input :dbg_group15, width: 32
  input :trace_data_in, width: 32
  output :trace_data_out, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4

  wire :debug_grp_selected, width: 32
  wire :debug_grp_rotated, width: 32
  wire :unused
  wire :trace_data_out_7_0, width: 8
  wire :trace_data_out_15_8, width: 8
  wire :trace_data_out_23_16, width: 8
  wire :trace_data_out_31_24, width: 8

  behavior do
    unused <= select_bits[6]
    coretrace_ctrls_out <= coretrace_ctrls_in
    debug_grp_selected <= case_expr(select_bits[10..7], {
      0 => dbg_group0,
      1 => dbg_group1,
      2 => dbg_group2,
      3 => dbg_group3,
      4 => dbg_group4,
      5 => dbg_group5,
      6 => dbg_group6,
      7 => dbg_group7,
      8 => dbg_group8,
      9 => dbg_group9,
      10 => dbg_group10,
      11 => dbg_group11,
      12 => dbg_group12,
      13 => dbg_group13,
      14 => dbg_group14
    }, default: dbg_group15, width: 32)
    debug_grp_rotated <= case_expr(select_bits[5..4], {
      3 => cat(debug_grp_selected[23..0], debug_grp_selected[31..24]),
      2 => cat(debug_grp_selected[15..0], debug_grp_selected[31..16]),
      1 => cat(debug_grp_selected[7..0], debug_grp_selected[31..8])
    }, default: debug_grp_selected, width: 32)
    trace_data_out_7_0 <= mux((select_bits[0] == lit(0, width: 1)), trace_data_in[7..0], debug_grp_rotated[7..0])
    trace_data_out_15_8 <= mux((select_bits[1] == lit(0, width: 1)), trace_data_in[15..8], debug_grp_rotated[15..8])
    trace_data_out_23_16 <= mux((select_bits[2] == lit(0, width: 1)), trace_data_in[23..16], debug_grp_rotated[23..16])
    trace_data_out_31_24 <= mux((select_bits[3] == lit(0, width: 1)), trace_data_in[31..24], debug_grp_rotated[31..24])
    trace_data_out <= cat(trace_data_out_31_24, trace_data_out_23_16, trace_data_out_15_8, trace_data_out_7_0)
  end
end

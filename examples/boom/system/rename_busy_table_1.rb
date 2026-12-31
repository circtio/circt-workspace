# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RenameBusyTable_1.sv:46 (fixed configuration)
class RenameBusyTable1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "RenameBusyTable_1"
  end

  input :clock
  input :reset
  input :io_ren_uops_0_pdst, width: 6
  input :io_ren_uops_0_prs1, width: 6
  input :io_ren_uops_0_prs2, width: 6
  input :io_ren_uops_0_prs3, width: 6
  output :io_busy_resps_0_prs1_busy
  output :io_busy_resps_0_prs2_busy
  output :io_busy_resps_0_prs3_busy
  input :io_rebusy_reqs_0
  input :io_wb_pdsts_0, width: 6
  input :io_wb_pdsts_1, width: 6
  input :io_wb_valids_0
  input :io_wb_valids_1

  wire :busy_table, width: 48
  wire :_io_busy_resps_0_prs1_busy_T, width: 48
  wire :_io_busy_resps_0_prs2_busy_T, width: 48
  wire :_io_busy_resps_0_prs3_busy_T, width: 48
  wire :_busy_table_next_T, width: 64
  wire :_busy_table_wb_T_3, width: 64
  wire :_busy_table_wb_T, width: 64

  sequential clock: :clock do
    _busy_table_1 = ((_busy_table_wb_T[47..0] & io_wb_valids_0.replicate(48)) | (_busy_table_wb_T_3[47..0] & io_wb_valids_1.replicate(48)))
    _busy_table_2 = (((~_busy_table_1) & busy_table) | (_busy_table_next_T[47..0] & io_rebusy_reqs_0.replicate(48)))
    busy_table <= mux(reset, lit(0, width: 48), _busy_table_2)
  end

  behavior do
    _io_busy_resps_0_prs1_busy_T <= (busy_table >> io_ren_uops_0_prs1)
    _io_busy_resps_0_prs2_busy_T <= (busy_table >> io_ren_uops_0_prs2)
    _io_busy_resps_0_prs3_busy_T <= (busy_table >> io_ren_uops_0_prs3)
    _busy_table_next_T <= (lit(1, width: 64) << io_ren_uops_0_pdst)
    _busy_table_wb_T_3 <= (lit(1, width: 64) << io_wb_pdsts_1)
    _busy_table_wb_T <= (lit(1, width: 64) << io_wb_pdsts_0)
    io_busy_resps_0_prs1_busy <= _io_busy_resps_0_prs1_busy_T[0]
    io_busy_resps_0_prs2_busy <= _io_busy_resps_0_prs2_busy_T[0]
    io_busy_resps_0_prs3_busy <= _io_busy_resps_0_prs3_busy_T[0]
  end
end

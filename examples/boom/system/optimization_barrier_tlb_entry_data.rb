# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/OptimizationBarrier_TLBEntryData.sv:2 (fixed configuration)
class OptimizationBarrierTlbEntryData < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "OptimizationBarrier_TLBEntryData"
  end

  input :io_x_ppn, width: 20
  input :io_x_u
  input :io_x_ae_ptw
  input :io_x_ae_final
  input :io_x_pf
  input :io_x_gf
  input :io_x_sx
  input :io_x_px
  output :io_y_ppn, width: 20
  output :io_y_u
  output :io_y_ae_ptw
  output :io_y_ae_final
  output :io_y_pf
  output :io_y_gf
  output :io_y_sx
  output :io_y_px

  behavior do
    io_y_ppn <= io_x_ppn
    io_y_u <= io_x_u
    io_y_ae_ptw <= io_x_ae_ptw
    io_y_ae_final <= io_x_ae_final
    io_y_pf <= io_x_pf
    io_y_gf <= io_x_gf
    io_y_sx <= io_x_sx
    io_y_px <= io_x_px
  end
end

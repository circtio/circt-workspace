# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/OptimizationBarrier_EntryData.sv:2 (fixed configuration)
class OptimizationBarrierEntryData < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "OptimizationBarrier_EntryData"
  end

  input :io_x_ppn, width: 20
  input :io_x_u
  input :io_x_ae
  input :io_x_sw
  input :io_x_sx
  input :io_x_sr
  input :io_x_pw
  input :io_x_pr
  input :io_x_pal
  input :io_x_paa
  input :io_x_eff
  input :io_x_c
  output :io_y_ppn, width: 20
  output :io_y_u
  output :io_y_ae
  output :io_y_sw
  output :io_y_sx
  output :io_y_sr
  output :io_y_pw
  output :io_y_pr
  output :io_y_pal
  output :io_y_paa
  output :io_y_eff
  output :io_y_c

  behavior do
    io_y_ppn <= io_x_ppn
    io_y_u <= io_x_u
    io_y_ae <= io_x_ae
    io_y_sw <= io_x_sw
    io_y_sx <= io_x_sx
    io_y_sr <= io_x_sr
    io_y_pw <= io_x_pw
    io_y_pr <= io_x_pr
    io_y_pal <= io_x_pal
    io_y_paa <= io_x_paa
    io_y_eff <= io_x_eff
    io_y_c <= io_x_c
  end
end

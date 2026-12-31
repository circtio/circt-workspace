# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/OptimizationBarrier_PTE.sv:2 (fixed configuration)
class OptimizationBarrierPte < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "OptimizationBarrier_PTE"
  end

  input :io_x_ppn, width: 44
  input :io_x_d
  input :io_x_a
  input :io_x_g
  input :io_x_u
  input :io_x_x
  input :io_x_w
  input :io_x_r
  input :io_x_v
  output :io_y_ppn, width: 44
  output :io_y_d
  output :io_y_a
  output :io_y_g
  output :io_y_u
  output :io_y_x
  output :io_y_w
  output :io_y_r
  output :io_y_v

  behavior do
    io_y_ppn <= io_x_ppn
    io_y_d <= io_x_d
    io_y_a <= io_x_a
    io_y_g <= io_x_g
    io_y_u <= io_x_u
    io_y_x <= io_x_x
    io_y_w <= io_x_w
    io_y_r <= io_x_r
    io_y_v <= io_x_v
  end
end

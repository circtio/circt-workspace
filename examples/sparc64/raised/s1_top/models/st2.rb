# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# models/st2.v:2 (fixed configuration)
class St2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "st2"
  end

  input :acq_clk
  input :acq_data_in, width: 150
  input :acq_trigger_in, width: 150
  input :storage_enable
end

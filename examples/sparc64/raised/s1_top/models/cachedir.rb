# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# models/cachedir.v:4 (fixed configuration)
class Cachedir < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "cachedir"
  end

  input :clock
  input :enable
  input :wren_a
  input :address_a, width: 8
  input :data_a, width: 29
  output :q_a, width: 29
  input :wren_b
  input :address_b, width: 8
  input :data_b, width: 29
  output :q_b, width: 29

  wire :tags_write_en
  wire :tags_write_en_2

  memory :tags, depth: 256, width: 29
  sync_write :tags, clock: :clock, enable: :tags_write_en,
             addr: :address_a, data: :data_a
  sync_write :tags, clock: :clock, enable: :tags_write_en_2,
             addr: :address_b, data: :data_b

  sequential clock: :clock do
    q_a <= mux(enable, mem_read_expr(:tags, address_a, width: 29), q_a)
    q_b <= mux(enable, mem_read_expr(:tags, address_b, width: 29), q_b)
  end

  behavior do
    tags_write_en <= (enable & wren_a)
    tags_write_en_2 <= (enable & wren_b)
  end
end

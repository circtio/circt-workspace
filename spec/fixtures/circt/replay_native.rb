# frozen_string_literal: true

# Reopen the register written by circt-host/test/session.c with Ruby.
# Engine libraries are installed, but the compiler tools are unavailable.
dir, backend = ARGV
abort 'Expected the model directory and backend' unless dir && backend
ENV['CIRCT_HOST_BIN'] = '/no/compiler'
ENV.delete('CIRCT_ROOT')
ENV['PATH'] = '/no/tools' if %w[interpreter arcilator verilator].include?(backend)
require 'circt'

model = CIRCT::Model.load(dir, backend: backend)
CIRCT::Session.open(model) do |sim|
  sim.poke(:d, 42).step(:clk).expect(:q, 42)
  sim.poke(:d, 99).evaluate.expect(:q, 42)
  sim.step(:clk).expect(:q, 99)
  wide = (1 << 192) + (1 << 151) + (1 << 70) + 333
  sim.poke(:d, wide).step(:clk).expect(:q, wide)
end
puts "Ruby replayed the saved C model on #{backend}."

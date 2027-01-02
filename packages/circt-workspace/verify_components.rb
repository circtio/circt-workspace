# frozen_string_literal: true

# Load the actual generators in a compiler-only process. A board build alone
# can miss standalone components and blocks unused by the default parameters.
require 'circt/components'
require 'circt/core'
%w[cpu8 mos6502 apple2 gameboy riscv].each { |board| require "circt/examples/#{board}" }

# These peripherals implement behavior in Ruby callbacks. A new callback must
# never turn a previously working hardware export into a silent omission.
peripherals = %i[Clint Memory Plic Uart VirtioBlk].map { |key| RHDL::Examples::RISCV.const_get(key) }
peripherals.each do |klass|
  CIRCT.compile(klass, frontend: :ruby, fresh: true)
  abort "#{klass} compiled a simulation-only callback"
rescue CIRCT::Typed::Unsupported => e
  location = klass.simulation_callback.source_location.join(':')
  raise unless e.message.include?('simulation-only') && e.message.include?(location)
end

classes = ObjectSpace.each_object(Class).select do |klass|
  klass < CIRCT::Component && klass.name&.start_with?('RHDL::HDL::', 'RHDL::Examples::', 'CIRCT::IP::')
end
hardware = classes - peripherals
found = CIRCT::Codegen.discover_components
missing = hardware - found
abort "Missing from component discovery: #{missing.join(', ')}" unless missing.empty?
abort 'Discovered simulation-only peripherals' unless (found & peripherals).empty?

hardware.sort_by(&:name).each do |klass|
  # The generic PRNG expects a transition function from its caller.
  params = klass == CIRCT::IP::PRNG ? { transition: ->(state) { state.add_wrap(1) } } : {}
  design = CIRCT.compile(klass, frontend: :ruby, parameters: params, fresh: true)
  abort "#{klass} skipped typed construction" unless design.provenance['construction'] == 'circt.construction.v2'
  abort "#{klass} has no FIRRTL 7" unless design.firrtl.start_with?('FIRRTL version 7.')
  abort "#{klass} has no verified MLIR" if design.mlir.empty?
rescue StandardError
  warn "Error compiling #{klass}"
  raise
end
abort 'Compiler loaded the Ruby interpreter' if defined?(CIRCT::Typed::Frame)
puts "Compiled #{hardware.size} generators and verified #{peripherals.size} software diagnostics without the interpreter."

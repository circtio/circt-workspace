# frozen_string_literal: true

require_relative 'runner'

directory, oracle, backends, *tests = ARGV
design = nil
backends.split(',').each do |backend|
  runner = if backend == 'ruby'
             RiscvMini::Runner.new(RiscvMini.core(directory), oracle, session: RiscvMini::RubyPins)
           else
             design ||= RiscvMini.design(directory)
             model = CIRCT::Backends.default.build(design, backend: backend.to_sym)
             RiscvMini::Runner.new(model, oracle)
           end
  results = tests.map { |name| runner.verify(name) }
  cycles = results.sum { |result| result.fetch(:cycles) }
  puts "#{File.basename(directory)} / #{backend}: #{results.size} ISA programs passed, #{cycles} identical cycles"
end

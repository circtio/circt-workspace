# frozen_string_literal: true

require_relative 'runner'

directory, oracle, backends, *tests = ARGV
design = RiscvMini.design(directory)
backends.split(',').each do |backend|
  model = CIRCT::Backends.default.build(design, backend: backend.to_sym)
  runner = RiscvMini::Runner.new(model, oracle)
  results = tests.map { |name| runner.verify(name) }
  cycles = results.sum { |result| result.fetch(:cycles) }
  puts "#{File.basename(directory)} / #{backend}: #{results.size} ISA programs passed, #{cycles} identical cycles"
end

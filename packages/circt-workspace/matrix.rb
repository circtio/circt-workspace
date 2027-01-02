# frozen_string_literal: true

# Run via packages:matrix, after check.rb installs the Ruby SDK into a
# temporary gem home. Exercise packaged clients, independent of workspace
# links or pre-existing npm, Cargo and model build directories.
require 'fileutils'
require 'json'
require 'tmpdir'

module FrontendMatrix
  ROOT = File.expand_path('..', __dir__)
  BACKENDS = %i[interpreter jit compiler arcilator verilator].freeze
  module_function

  def prepare_clients
    File.write('package.json', '{"private":true,"type":"module"}')
    system('npm', 'pack', '--offline', '--ignore-scripts', '--silent',
           File.join(ROOT, 'circt-js/core'), exception: true)
    system('npm', 'install', '--offline', '--ignore-scripts', '--no-audit', '--no-fund',
           File.expand_path(Dir.glob('circt-core-*.tgz').fetch(0)), exception: true)
    FileUtils.cp(File.join(ROOT, 'circt-js-examples/counter.mjs'), '.')
    File.write('emit.mjs', <<~JS)
      import { writeFile } from 'node:fs/promises'
      import { compileMLIR } from '@circt/core'
      import { counter } from './counter.mjs'
      import { defineModule, elaborate, uint } from '@circt/core/dsl'
      const Counter = defineModule('Counter', { bits: 8 }, (m, { bits }) => {
        const { clock, reset } = m.clocked()
        const state = m.reg('q', uint(bits), { clock, reset, init: 0 })
        state.connect(state.addWrap(1))
        m.output('count', uint(bits), state)
      })
      const graph = elaborate(Counter, { bits: Number(process.argv[2]) }, { locations:false })
      await writeFile('counter.json', JSON.stringify(graph))
      await writeFile('js.mlirbc', await compileMLIR(counter(Number(process.argv[2]))))
    JS

    system('cargo', 'package', '--locked', '--offline', '--allow-dirty', '--no-verify',
           '--manifest-path', File.join(ROOT, 'circt-rs/Cargo.toml'), '--target-dir', 'build', exception: true)
    FileUtils.mkdir_p(%w[circt-rs circt-rs-examples])
    archive = Dir.glob('build/package/circt-*.crate').fetch(0)
    system('tar', 'xzf', archive, '--strip-components=1', '-C', 'circt-rs', exception: true)
    %w[Cargo.toml Cargo.lock src].each do |entry|
      FileUtils.cp_r(File.join(ROOT, 'circt-rs-examples', entry), 'circt-rs-examples')
    end
  end

  # Independent of the Ruby emitter. Use native FIRRTL clock and reset
  # types so the matrix also exercises external counter designs.
  def firrtl_counter(bits)
    <<~FIR
      FIRRTL version 5.1.0
      circuit Counter:
        public module Counter:
          input clock: Clock
          input reset: UInt<1>
          output count: UInt<#{bits}>
          regreset q: UInt<#{bits}>, clock, reset, UInt<#{bits}>(0)
          connect q, tail(add(q, UInt<1>(1)), 1)
          connect count, q
    FIR
  end

  def designs(bits, component, program, reference)
    system('node', 'emit.mjs', bits.to_s, exception: true)
    # Both bindings consume the same construction graph. Check the installed
    # Ruby binding on the JS generator before exercising the compiled engines.
    graph = JSON.parse(File.read('counter.json'), symbolize_names: true)
    CIRCT::GraphInterpreter.open(graph) do |sim|
      raise "JS graph mismatch for #{bits} bits" unless CIRCT::Test.check(sim, program) == reference
    end
    generated = RHDL::Codegen::CIRCT::NativeBuilder.build(graph).fetch('firrtl')
    system('cargo', 'run', '--locked', '--offline', '--manifest-path', 'circt-rs-examples/Cargo.toml',
           '--', 'rs.mlirbc', bits.to_s, 'counter', exception: true)
    {
      rb: CIRCT.compile(component, frontend: :ruby, top: 'Counter', fresh: true),
      firrtl: CIRCT.compile(firrtl_counter(bits), frontend: :firrtl),
      js: CIRCT.compile(File.binread('js.mlirbc'), frontend: :mlir),
      js_graph: CIRCT.compile(generated, frontend: :firrtl),
      rs: CIRCT.compile(File.binread('rs.mlirbc'), frontend: :mlir)
    }
  end

  def check_sessions(label, design, program, reference, cache:)
    BACKENDS.each do |backend|
      puts "Checking #{label} on #{backend}"
      CIRCT::Session.open(design, backend: backend, cache: File.expand_path("models/#{cache}")) do |sim|
        raise "Ruby mismatch for #{label} on #{backend}" unless CIRCT::Test.check(sim, program) == reference
      end
    end
  end

  def check_counters
    cases = 0
    steps = 0
    CounterVectors.each do |bits, component, program, reference|
      designs(bits, component, program, reference).each do |language, design|
        raise "Unexpected #{language} top" unless design.top_name == 'Counter'

        check_sessions("#{language} #{bits}-bit counter", design, program, reference, cache: language)
        cases += BACKENDS.size
        steps += program.length * BACKENDS.size
      end
    end
    raise 'Missing counter vectors' if steps.zero?

    puts "Verified #{cases} frontend and backend combinations across #{steps} pin vectors."
  end

  def check_conditionals
    steps = 0
    LegacyConditionals.each do |name, component, program|
      puts "Checking #{name} on ruby"
      definition = component.elaborate
      reference = definition.simulate(backend: :ruby) do |sim|
        raise 'Missing independent Ruby oracle' unless sim.backend == :ruby

        CIRCT::Test.check(sim, program)
      end
      definition.simulate(backend: :graph) do |sim|
        raise "Graph mismatch for #{name}" unless sim.backend == :graph && CIRCT::Test.check(sim, program) == reference
      end
      design = CIRCT.compile(component, frontend: :ruby, top: name, fresh: true)
      check_sessions(name, design, program, reference, cache: 'legacy')
      steps += program.length
    end
    raise "Incomplete legacy conditional suite: #{steps} vectors" unless steps == 3_584

    engines = [:ruby, :graph, *BACKENDS]
    puts "Verified #{steps * engines.size} legacy pin vectors on #{engines.join(', ')}."
  end

  def check
    prepare_clients
    check_counters
    check_conditionals
  end
end

$stdout.sync = true
version = ARGV.fetch(0) { abort 'Run bundle exec rake packages:matrix from the workspace.' }
gem 'circt', "= #{version}"
native = Gem.bin_path('circt-sim', 'circt-native', version)
system(RbConfig.ruby, native, 'build', 'rust', 'all', exception: true)
require 'circt'
require_relative '../circt-rb/test/counter_vectors'
require_relative 'legacy_conditionals'

Dir.mktmpdir('circt-matrix') { |dir| Dir.chdir(dir) { FrontendMatrix.check } }

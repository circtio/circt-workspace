# frozen_string_literal: true

require 'circt/components'
require 'circt/core'
require 'rhdl/codegen/circt/native_builder'
require 'fileutils'
require 'json'
require 'tmpdir'

module ReplayBoards
  COMPONENTS = {
    'gameboy' => 'GameBoy::Gameboy', 'mos6502' => 'MOS6502::CPU',
    'apple2' => 'Apple2::Apple2', 'riscv' => 'RISCV::CPU'
  }.freeze
  DEFAULT = (COMPONENTS.keys + %w[ao486]).freeze

  module_function

  def compile(board)
    case board
    when 'ao486'
      require_relative '../../examples/ao486/utilities/runners/runtime_design'
      RHDL::Examples::AO486::RuntimeDesign.load.design
    when 'sparc64'
      # Read the checked-in trees with the same loader as ImportLoader,
      # without initializing the simulation utilities in the full board SDK.
      require 'rhdl/codegen/source/component_tree'
      path = File.join(RHDL::Examples.root, 'sparc64', 'raised', 's1_top')
      component = RHDL::Codegen::Source::ComponentTree.load(path).const_get(:S1Top, false)
      CIRCT.compile(component, frontend: :ruby, top: 's1_top', fresh: true)
    else
      require "circt/examples/#{board}"
      component = RHDL::Examples.const_get(COMPONENTS.fetch(board))
      CIRCT.compile(component, frontend: :ruby, fresh: true)
    end
  end

  # Capture the exact requests in this test process. Join child-first batches
  # into a single input so the Rust example also checks the fragment boundary.
  def capture(boards, dir)
    modules, files, latches = [], [], []
    recorder = Module.new do
      define_method(:build) do |payload|
        response = super(payload)
        modules.concat(payload.fetch(:modules, []))
        files.concat(response.fetch('files', []))
        latches.concat(response.fetch('latches', []))
        response
      end
    end
    RHDL::Codegen::CIRCT::NativeBuilder.singleton_class.prepend(recorder)
    boards.map do |board|
      [modules, files, latches].each(&:clear)
      unit = compile(board)
      if defined?(CIRCT::Sim::Simulator) || defined?(CIRCT::Typed::Frame)
        raise "Compiling #{board} loaded the Ruby interpreter"
      end
      unless unit.provenance.values_at('frontend', 'construction', 'lowering') == %w[ruby circt.construction.v2 firrtl] &&
             modules.any?
        raise "Missing typed Ruby construction for #{board}"
      end

      top = unit.top_name
      File.binwrite(File.join(dir, 'construction', "#{top}.fir"), unit.firrtl)
      puts "#{board} compiled #{modules.size} modules and #{unit.firrtl.bytesize} FIRRTL bytes"
      { request: { top: top, modules: modules.dup }, files: files.uniq, latches: latches.dup }
    end
  end

  def run(boards)
    unknown = boards - DEFAULT - %w[sparc64]
    abort "Unknown boards #{unknown.join(', ')}" unless unknown.empty?

    Dir.mktmpdir('circt-board-replay') do |dir|
      FileUtils.mkdir(File.join(dir, 'construction'))
      FileUtils.cp(File.expand_path('../circt-conformance/specialization.json', __dir__), dir)
      cases = capture(boards.empty? ? DEFAULT : boards.uniq, dir)
      corpus = { format: 'circt.conformance.construction.v1', firrtl: '7.0.0', cases: cases }
      File.write(File.join(dir, 'construction.json'), JSON.generate(corpus))
      system('cargo', 'run', '--locked', '--quiet', '-p', 'circt-builder', '--example', 'conformance', '--', dir,
             chdir: File.expand_path('../circt-host', __dir__), exception: true)
    end
  end
end

if $PROGRAM_NAME == __FILE__
  $stdout.sync = true
  ReplayBoards.run(ARGV)
end

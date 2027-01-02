# frozen_string_literal: true

require 'circt/components'
require 'circt/core'
require 'digest'
require 'fileutils'
require 'json'
require 'tmpdir'

module ReplayBoards
  COMPONENTS = {
    'gameboy' => %w[gameboy GameBoy::Gameboy],
    'mos6502' => %w[mos6502 MOS6502::CPU],
    'apple2' => %w[apple2 Apple2::Apple2],
    'cpu8' => %w[cpu8 CPU8::CPU],
    'riscv' => %w[riscv RISCV::CPU],
    'riscv_pipeline' => %w[riscv RISCV::Pipeline::CPU]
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
      library, name = COMPONENTS.fetch(board)
      require "circt/examples/#{library}"
      component = RHDL::Examples.const_get(name)
      CIRCT.compile(component, frontend: :ruby, fresh: true)
    end
  end

  # Check the generator output at the last boundary before Rust. A host
  # response alone cannot show which operations the frontend submitted.
  def check_request!(request)
    raise 'Missing typed construction format' unless request.fetch(:format) == 'circt.construction.v2'
    return if request.key?(:header)
    raise 'Empty construction batch' if request.fetch(:modules).empty?

    request.fetch(:modules).each do |mod|
      unexpected = mod.keys & %i[exprs assigns processes ports instances memories write_ports]
      raise "Untyped fields on #{mod.fetch(:name)}: #{unexpected.join(', ')}" unless unexpected.empty?
      items = mod.fetch(:items)
      items.each_with_index do |item, id|
        case item.fetch(:op)
        when :input, :output, :reg, :wire, :memory, :literal
          item.fetch(:type).fetch(:kind)
        when :prim
          item.fetch(:name)
          item.fetch(:args).each do |arg|
            raise "Non-local operand #{arg} at #{mod.fetch(:name)}[#{id}]" unless
              arg.is_a?(Integer) && arg >= 0 && arg < id
          end
        end
      end
      mod.fetch(:body).each do |statement|
        next unless statement.fetch(:op) == :connect
        %i[dst src].each do |pin|
          operand = statement.fetch(pin)
          raise "Invalid #{pin} for #{mod.fetch(:name)}" unless operand.is_a?(Integer) && operand.between?(0, items.size - 1)
        end
      end
    end
  end

  # Prove that emitted spans can navigate back to the checked-out hardware.
  # Imported trees have their own source provenance tests.
  def check_sources!(board, unit)
    map = unit.debug_map
    root = File.expand_path('../..', __dir__)
    sizes = map.to_h.fetch('files').to_h do |source, digest|
      path = File.expand_path(source, root)
      raise "#{board} stale source digest for #{source}" unless Digest::SHA256.file(path).hexdigest == digest
      [source, File.foreach(path).count]
    end
    outputs = unit.interface.select { |port| port.direction.to_s == 'out' }
    raise "#{board} has no top-level outputs" if outputs.empty?
    outputs.each do |port|
      found = map.resolve(port.name).any? do |span|
        span.line.between?(1, sizes.fetch(span.file, 0)) &&
          File.expand_path(span.file, root).start_with?(File.join(root, 'packages/circt-rb-examples/'))
      end
      raise "#{board} output #{port.name} has no hardware source" unless found
    end
    puts "#{board} resolved #{outputs.length} outputs against #{sizes.length} source files"
  end

  # Join child-first batches into one circuit. Replay that circuit through
  # both the public Rust API and the host byte decoder and compare it with the
  # original batched FIRRTL, including source labels and latch policy.
  def capture(boards, dir)
    modules, layers, files, latches = [], [], [], []
    recorder = Module.new do
      define_method(:request) do |operation, payload|
        return super(operation, payload) unless operation == 'build'

        ReplayBoards.check_request!(payload)
        modules.concat(payload.fetch(:modules, []))
        layers.concat(payload.fetch(:layers, []))
        response = super(operation, payload)
        files.concat(response.fetch('files', []))
        latches.concat(response.fetch('latches', []))
        response
      end
    end
    CIRCT::NativeCore.singleton_class.prepend(recorder)
    boards.map do |board|
      [modules, layers, files, latches].each(&:clear)
      unit = compile(board)
      if defined?(CIRCT::Sim::Simulator) || defined?(CIRCT::Typed::Frame)
        raise "Compiling #{board} loaded the Ruby interpreter"
      end
      unless unit.provenance.values_at('frontend', 'construction', 'lowering') == %w[ruby circt.construction.v2 firrtl] &&
             modules.any?
        raise "Missing typed Ruby construction for #{board}"
      end

      check_sources!(board, unit) if COMPONENTS.key?(board)
      top = unit.top_name
      File.binwrite(File.join(dir, 'construction', "#{top}.fir"), unit.firrtl)
      puts "#{board} compiled #{modules.size} modules and #{unit.firrtl.bytesize} FIRRTL bytes"
      request = { format: 'circt.construction.v2', top: top, modules: modules.dup }
      request[:layers] = layers.dup unless layers.empty?
      { request: request, files: files.uniq, latches: latches.dup }
    end
  end

  def run(boards)
    unknown = boards - DEFAULT - %w[sparc64]
    abort "Unknown boards #{unknown.join(', ')}" unless unknown.empty?

    Dir.mktmpdir('circt-board-replay') do |dir|
      FileUtils.mkdir(File.join(dir, 'construction'))
      cases = capture(boards.empty? ? DEFAULT : boards.uniq, dir)
      corpus = { format: 'circt.conformance.construction.v2', firrtl: '7.0.0', cases: cases }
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

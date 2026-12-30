# frozen_string_literal: true

require 'circt'
require 'fileutils'
require 'json'
require 'open3'
require 'tmpdir'
require_relative 'runner'

module RiscvMini
  class Project
    REFERENCE = File.join(__dir__, 'reference')
    HARDWARE = File.join(__dir__, 'hardware')
    UPSTREAM = '3eda724c437c73f3192fcbaaf76ae93b5eb870b0'
    CHISEL = '6.2.0'
    SCALA = '2.13.7'
    CONFIGS = { 'area' => 'MiniConfig().core', 'simple' => 'CoreConfig(xlen = 32)' }.freeze

    def initialize(work)
      @work = File.expand_path(work)
      @classes = File.join(@work, 'classes')
      FileUtils.mkdir_p(@classes)
    end

    def elaborate
      unless File.directory?(REFERENCE) && run('git', 'rev-parse', 'HEAD', dir: REFERENCE).strip == UPSTREAM
        raise 'Initialize the pinned submodule with git submodule update --init examples/riscv_mini/reference'
      end
      dirty = run('git', 'status', '--porcelain', '--', 'src/main', 'tests', 'build.sbt', dir: REFERENCE)
      raise "Modified upstream inputs:\n#{dirty}" unless dirty.empty?

      # Keep scalac's own scala-reflect separate from Chisel's newer runtime.
      compiler = fetch("org.scala-lang:scala-compiler:#{SCALA}")
      dependencies = fetch("org.chipsalliance:chisel_2.13:#{CHISEL}")
      plugin = fetch('--intransitive', "org.chipsalliance:chisel-plugin_#{SCALA}:#{CHISEL}")
      inputs = Dir.glob('src/main/scala/**/*.scala', base: REFERENCE).sort
      run('java', '-cp', compiler, 'scala.tools.nsc.Main', '-cp', dependencies,
          '-d', @classes, "-Xplugin:#{plugin}", '-language:reflectiveCalls',
          *inputs, '../Emit.scala', dir: REFERENCE)

      tool = RHDL::Codegen::CIRCT::Verifier.require_tool!('firtool')
      CONFIGS.each_key do |name|
        output = File.join(@work, name)
        FileUtils.mkdir_p(output)
        run('java', '-cp', [@classes, dependencies].join(File::PATH_SEPARATOR), 'Emit', output, name,
            env: { 'CHISEL_FIRTOOL_PATH' => File.dirname(tool) }, dir: REFERENCE)
      end
    end

    def generate(destination)
      if Dir.exist?(destination) && !Dir.empty?(destination)
        raise "Use an empty output directory to preserve edits: #{destination}"
      end

      manifest = { 'schema' => 1, 'upstream' => "https://github.com/ucb-bar/riscv-mini/tree/#{UPSTREAM}",
                   'chisel' => CHISEL, 'scala' => SCALA, 'configurations' => {} }
      CONFIGS.each do |name, constructor|
        input = File.join(@work, name, 'Core.fir')
        report = CIRCT::Import.from_source(input, frontend: :firrtl, top: 'Core')
        raise report.diagnostics.map(&:message).join("\n") unless report.success?

        directory = File.join(destination, name)
        result = CIRCT::Raise.to_dsl(report, out_dir: directory, strict: true)
        raise result.diagnostics.map(&:message).join("\n") unless result.success?

        modules = report.metadata.fetch('modules').transform_values do |mod|
          # The SDK report retains all operation locations. Keep a compact
          # map for user-named signals in the distributed example.
          locations = mod.fetch('locations').filter_map do |key, origins|
            next if key.start_with?('_') || key.match?(/_next_\d+\z/) || origins.empty?

            span = origins.first
            [key, span.values_at('file', 'line', 'column').join(':')]
          end.to_h
          mod.merge('locations' => locations)
        end
        build = report.metadata.merge('constructor' => constructor, 'modules' => modules)
        manifest['configurations'][name] = build
      end
      FileUtils.cp(File.join(REFERENCE, 'LICENSE'), File.join(destination, 'LICENSE'))
      File.write(File.join(destination, 'manifest.json'), JSON.pretty_generate(manifest) + "\n")
    end

    def check
      candidate = File.join(@work, 'regenerated')
      generate(candidate)
      files = ->(dir) { Dir.glob('**/*', base: dir).select { |name| File.file?(File.join(dir, name)) } }
      changed = (files.call(HARDWARE) | files.call(candidate)).reject do |path|
        original = File.join(HARDWARE, path)
        generated = File.join(candidate, path)
        File.file?(original) && File.file?(generated) && FileUtils.compare_file(original, generated)
      end
      raise "riscv-mini generated source drift: #{changed.join(', ')}" unless changed.empty?
    end

    def verify(backends:, tests:)
      CONFIGS.each_key do |name|
        dir = File.join(@work, name)
        objects = File.join(dir, 'objects')
        run('verilator', '--cc', '--exe', '--build', '-j', '2', '--top-module', 'Core',
            '--x-initial', '0', '--x-assign', '0', '-Wno-fatal', '--Mdir', objects,
            File.join(dir, 'reference.sv'), File.join(__dir__, 'reference_main.cpp'))
        # A clean process loads the tracked components. No compiler objects,
        # generated classes or intermediate files from import are reused.
        verifier = [RbConfig.ruby, File.join(__dir__, 'verify.rb'), File.join(HARDWARE, name),
                    File.join(objects, 'VCore')]
        compiled = backends - ['ruby']
        puts run(*verifier, compiled.join(','), *tests) unless compiled.empty?
        next unless backends.include?('ruby')

        # The only executable the Ruby candidate needs is the absolute oracle
        # path. Keep compiler tools and native backends out of this process.
        puts run(*verifier, 'ruby', *tests, env: { 'PATH' => '/nonexistent', 'RHDL_MINIMAL_RUNTIME' => '1' })
      end
    end

    private

    def fetch(*args)
      run('cs', 'fetch', '--classpath', *args).strip
    end

    def run(*command, dir: @work, env: {})
      out, err, status = Open3.capture3(env, *command, chdir: dir)
      raise "#{command.first} failed (#{status.exitstatus})\n#{out}\n#{err}" unless status.success?

      out
    rescue Errno::ENOENT => e
      raise "Missing riscv-mini dependency: #{e.message}"
    end
  end
end

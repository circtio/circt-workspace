# frozen_string_literal: true

require 'optparse'
require_relative 'hardware'
require_relative 'simulation'

module Processor
  class Runner
    def initialize(project)
      @project = project
    end

    def main(argv)
      jobs = nil
      input = nil
      build = nil
      sweep = false
      whole = false
      @out = nil
      command = argv.shift || 'demo'
      parser = OptionParser.new do |opts|
        opts.banner = "Usage: #{@project::COMMAND} COMMAND [options]"
        opts.separator @project::SUMMARY
        opts.separator "  demo      Exercise #{@project::BLOCK} in the default simulator (Ruby in standalone mode)"
        opts.separator '  source    Check the pinned upstream checkout'
        opts.separator '  import    Regenerate the editable unit into --out'
        opts.separator '  verify    Compare regenerated Ruby with the checked-in unit'
        opts.separator '  check     Compare the exported unit against upstream RTL with Icarus'
        opts.separator '  export    Lower the checked-in unit to FIRRTL, MLIR and SystemVerilog'
        opts.separator '  run       Build and run the upstream hardware with Verilator'
        opts.separator '  compare   Repeat with the Ruby unit substituted and compare traces'
        opts.separator '  replay    Compare a trusted pair of binaries without recompiling'
        opts.on('--out DIR', 'New or empty directory for import, export, run, compare or replay') { |path| @out = path }
        opts.on('--build DIR', 'Trusted local compare output for replay') { |path| build = path }
        opts.on('--sweep', "Replay the extended set of #{@project::SWEEP.size} program inputs") { sweep = true }
        opts.on('--input DIR', 'Trusted Ruby tree for demo, export, check or compare') { |path| input = path }
        if @project.const_defined?(:System, false)
          opts.on('--system', "Use the complete #{@project::System::TOP} for import, verify, export or compare") { whole = true }
        end
        opts.on('--jobs N', Integer, 'Parallel compiler workers (default 2)') { |n| jobs = n }
        opts.on('-h', '--help', 'Show this help') { puts opts; return }
      end
      return puts(parser) if %w[-h --help help].include?(command)

      parser.parse!(argv)
      raise ArgumentError, parser.to_s unless argv.empty? && %w[source demo import verify check export run compare replay].include?(command)
      raise ArgumentError, "#{command} does not take --jobs" if jobs && !%w[run compare].include?(command)
      raise ArgumentError, '--jobs must be positive' if jobs && !jobs.positive?
      raise ArgumentError, 'replay requires --build DIR' if command == 'replay' && build.to_s.empty?
      raise ArgumentError, "#{command} does not take --build" if build && command != 'replay'
      raise ArgumentError, "#{command} does not take --sweep" if sweep && command != 'replay'
      if input && !%w[demo export check compare].include?(command)
        raise ArgumentError, "#{command} does not take --input"
      end
      if whole && !%w[import verify export compare].include?(command)
        raise ArgumentError, "#{command} does not take --system"
      end
      raise ArgumentError, "Missing build directory: #{build}" if build && !File.directory?(build)

      @hardware = Hardware.new(@project, input: input, system: whole)
      if %w[import export run compare replay].include?(command)
        destination!(build)
      elsif @out
        raise ArgumentError, "#{command} does not write output files"
      end
      return @project.demo(@hardware.component) if command == 'demo'
      return puts(@hardware.export(@out)) if command == 'export'
      return Simulation.new(@hardware, @out).replay(build, sweep: sweep) if command == 'replay'

      Dir.mktmpdir(@project::COMMAND) do |tmp|
        source = @hardware.snapshot(File.join(tmp, 'source'))
        puts "#{@project::COMMAND} reference #{@project::REVISION}"
        case command
        when 'import' then @hardware.generate(source, @out)
        when 'check' then @project.check(source, @hardware.export(tmp), tmp)
        when 'verify'
          @hardware.verify(source)
          puts "#{@hardware.top} matches regenerated Ruby"
        when 'run', 'compare' then Simulation.new(@hardware, @out).compile(source, jobs || 2, compare: command == 'compare')
        end
      end
    rescue OptionParser::ParseError, ArgumentError, RuntimeError, SystemCallError, KeyError, JSON::ParserError => e
      abort "#{@project::COMMAND}: #{e.message}"
    end

    private

    def destination!(build)
      raise ArgumentError, 'Specify --out DIR' if @out.to_s.empty?

      @out = File.expand_path(@out)
      if File.symlink?(@out) || (File.exist?(@out) && !(File.directory?(@out) && Dir.empty?(@out)))
        raise ArgumentError, "Choose a new or empty output directory: #{@out}"
      end
      ancestor = @out
      ancestor = File.dirname(ancestor) until File.exist?(ancestor)
      roots = %w[reference raised system].map { |name| File.join(@project::ROOT, name) }
      (roots + [@hardware.raised, build]).compact.uniq.each do |root|
        next unless File.directory?(root)

        raise ArgumentError, "Build outside #{root}" if (File.realpath(ancestor) + '/').start_with?(File.realpath(root) + '/')
      end
      FileUtils.mkdir_p(@out)
    end
  end
end

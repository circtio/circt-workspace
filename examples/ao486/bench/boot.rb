# frozen_string_literal: true

# From the workspace root, run bundle exec ruby -Ilib examples/ao486/bench/boot.rb
require 'digest'
require 'json'
require 'optparse'
require 'rhdl'
require_relative '../utilities/runners/headless_runner'

# Keep the headless runner, display sampling and guest interaction identical
# across revisions. Compilation, initial media loading and reset are untimed.
class CpuBoot
  QUANTUM = 10_000

  def initialize(mode:, startup_key:)
    @host = RHDL::Examples::AO486::HeadlessRunner.new(mode: mode, headless: true, threads: 1, startup_key: startup_key)
    @cpu = @host.runner
    @automatic = startup_key
    @marked = {}
  end

  def run
    boot
    command('ver', 'VER', 'MS-DOS Version 6.22')
    command('echo', 'ECHO CIRCT', 'CIRCT')
    warn @text
  ensure
    @cpu.close
  end

  private

  def boot
    @host.load_dos
    @cpu.ensure_sim!
    raise 'Expected a cold boot' unless @cpu.cycles_run.zero?

    @start = clock
    advance(12_000_000, 'prompt') { prompt? }
    raise 'Unexpected startup key state' unless @automatic == @marked.key?('startup_key')
  end

  def prompt?
    mark('reset') if @cpu.cycles_run == QUANTUM
    mark('dos') if @text.include?('Starting MS-DOS')
    mark('startup_key') if @state[:startup_key_sent]
    @text.match?(/PROMPT \$P\$G\s+A:\\>\z/)
  end

  def clock
    Process.clock_gettime(Process::CLOCK_MONOTONIC)
  end

  def mark(stage)
    return if @marked[stage]

    elapsed = clock - @start
    cycles = @cpu.cycles_run
    puts JSON.generate(stage: stage, cycles: cycles, elapsed_ms: (elapsed * 1000).round(3),
                       hz: (cycles / elapsed).round, startup_key: @state[:startup_key_sent],
                       pc: @state.dig(:pc, :trace), screen_sha256: Digest::SHA256.hexdigest(@text))
    @marked[stage] = true
  end

  def advance(limit, stage)
    (limit / QUANTUM).times do
      @state = @host.run(max_cycles: QUANTUM)
      @text = @host.render_display.lines.map(&:rstrip).join("\n").rstrip.delete_suffix('_').rstrip
      next unless yield

      mark(stage)
      return
    end
    raise "Missing #{stage} at #{@cpu.cycles_run} clocks\n#{@text}"
  end

  def command(stage, input, output)
    @host.send_keys("#{input}\r")
    advance(3_000_000, stage) do
      @text.include?("A:\\>#{input}") && @text.include?("\n#{output}\n") && @text.end_with?('A:\>')
    end
  end
end

if $PROGRAM_NAME == __FILE__
  options = { mode: :verilog, startup_key: true }
  OptionParser.new do |parser|
    parser.banner = 'Usage: ruby -Ilib examples/ao486/bench/boot.rb [--arcilator] [--no-startup-key]'
    parser.on('--arcilator', 'Run Arcilator instead of Verilator') { options[:mode] = :circt }
    parser.on('--no-startup-key', 'Wait for the DOS startup timer') { options[:startup_key] = false }
  end.parse!
  abort "Unexpected arguments: #{ARGV.join(' ')}" unless ARGV.empty?
  $stdout.sync = true
  CpuBoot.new(**options).run
end

# frozen_string_literal: true

module Boom
  ROOT = File.expand_path('..', __dir__)
  COMMAND = 'boom'
  SUMMARY = 'SonicBOOM SmallBoomV3Config tile with branch and register renaming hardware'
  REVISION = '700ee91a2c604969668521fdf702450b12e280eb'
  SOURCES = %w[rtl top_module_hierarchy.json].freeze
  NOTICE = 'SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.'
  BLOCK = 'BoomRename'
  MODEL = 'BoomBoard'
  UNITS = %w[BranchMaskGenerationLogic RenameFreeList RenameBusyTable].freeze
  CASES = { 'fallthrough' => [1, 1], 'short' => [5, 1], 'delayed' => [37, 5] }.freeze
  LENGTHS = [1, 2, 3, 4, 5, 7, 10, 16, 19, 28, 31, 32, 34, 37, 47, 61, 62, 63].freeze
  SWEEP = LENGTHS.product([1, 2, 3, 4, 5, 8, 16, 32]).freeze
  module_function

  def stage(source)
    units = UNITS.map { |name| File.read(File.join(source, 'rtl', "#{name}.sv")) }
    ["`define SYNTHESIS", *units, File.read(File.join(__dir__, 'rename.sv'))].join("\n")
  end

  def install(source, rtl)
    text = File.read(rtl)
    UNITS.each do |name|
      body = text[/^module #{name}\(.*?^endmodule/m] or raise "Missing #{name}"
      File.write(File.join(source, 'rtl', "#{name}.sv"), body + "\n")
    end
  end

  def build_args(_source, _dir)
    %w[-Irtl -DSYNTHESIS] + %w[memories board].map { |file| File.join(ROOT, "simulation/#{file}.sv") }
  end

  def check(source, rtl, dir)
    original = File.join(dir, 'original.sv')
    names = Regexp.union(UNITS + [BLOCK])
    File.write(original, stage(source).gsub(/\b#{names}\b/) { |name| "Golden#{name}" })
    simulation = File.join(ROOT, 'simulation')
    { 'memories' => [File.join(simulation, 'memories.sv')], 'rename' => [original, rtl] }.each do |name, files|
      bench = File.join(simulation, "#{name}_tb.sv")
      image = File.join(dir, "#{name}.vvp")
      raise "Cannot build BOOM #{name} test" unless system(
        'iverilog', '-g2012', '-DSYNTHESIS', '-s', "#{name}_tb", '-o', image, *files, bench
      )
      raise "BOOM #{name} test failed" unless system('vvp', image)
    end
  end

  class Rename
    PINS = %i[reset branch flush resolved keep recover bad_tag request release_valid released
              src1 src2 wb0 wb1 wb2 writeback].freeze
    OUTPUTS = %i[tag mask full available dest busy1 busy2].freeze

    def initialize(component)
      @dut = component.new('rename')
      step(reset: 1)
      step # prime the registered free-list selection
    end

    def step(**pins)
      @dut.set_input(:clock, 0)
      PINS.each { |pin| @dut.set_input(pin, pins.fetch(pin, 0)) }
      3.times { @dut.propagate }
      @dut.set_input(:clock, 1)
      3.times { @dut.propagate }
      OUTPUTS.to_h { |pin| [pin, @dut.get_output(pin)] }
    end
  end

  def demo(component)
    rename = Rename.new(component)
    puts 'Action              Live branches   Next register   Busy r1 r2'
    steps = [
      ['Checkpoint 0', { branch: 1 }], ['Allocate r1', { request: 1 }],
      ['Checkpoint 1', { branch: 1 }], ['Allocate r2', { request: 1 }],
      ['Recover branch 1', { recover: 1, bad_tag: 1, keep: 1, resolved: 2 }],
      ['Allocate r3', { request: 1 }], ['Write back r1', { writeback: 1, wb0: 1 }],
      ['Reuse r2', { request: 1 }], ['Resolve branch 0', { resolved: 1 }]
    ]
    steps.each do |action, pins|
      state = rename.step(src1: 1, src2: 2, **pins)
      puts format('%-20s     %08b             %2d         %d  %d', action, *state.values_at(:mask, :dest, :busy1, :busy2))
    end
  end

  def validate(events, n, latency)
    sum = n * (n + 1) / 2
    stores = events.grep(/^TRACE \d+ W /).map { |line| line.split.drop(3) }
    expected = [['10020000', sum.to_s(16)], ['10020004', (sum + 1).to_s(16)]]
    raise "Wrong BOOM stores: #{stores.inspect}" unless stores == expected

    # Expect the same architectural stream regardless of prediction or bus delays.
    prefix = %w[00100093 01f09093 0000a203 00000293]
    loop_body = %w[004282b3 fff20213 fe021ce3]
    suffix = %w[0050a423 0080a303 00130313 100203b7 0053a023 0330000f 0063a223]
    commits = events.grep(/^TRACE \d+ C /).map { |line| line.split.last }
    raise 'Incorrect BOOM retirement stream' unless commits == prefix + loop_body * n + suffix

    cold = events.find_index { |line| line.match?(/^TRACE \d+ A 6 0 6 \d+ 80000000 ff$/) }
    raise 'Missing BOOM cache line acquisition' unless cold
    request = events[cold].split
    grant = events.drop(cold + 1).find { |line| line.match?(/^TRACE \d+ D /) }
    expected_grant = "TRACE #{request[1].to_i + latency} D 5 #{request[6]} #{n.to_s(16)}"
    raise 'Incorrect TileLink grant or delay' unless grant == expected_grant && events.grep(/^TRACE \d+ E 0$/).size == 1

    branches = events.grep(/^TRACE \d+ B /).map(&:split)
    misses = branches.count { |event| event.last == '1' }
    raise 'Missing BOOM branch allocation' if branches.count { |event| event[3] == '1' } < n
    raise 'Missing BOOM branch resolution' unless branches.any? { |event| Integer(event[6], 16).positive? }
    # With N=1 the cold predictor correctly predicts the loop exit.
    raise 'Unexpected BOOM branch recovery' if n == 1 && misses.positive?
    raise 'Missing BOOM branch recovery' if n > 1 && misses.zero?

    done = /\ADONE (\d+) (\d+) (\d+)\z/.match(events.last.to_s)
    unless done && done[2].to_i == commits.size && done[3].to_i == misses
      raise 'Incorrect BOOM completion counts'
    end
  end
end

require_relative 'system'

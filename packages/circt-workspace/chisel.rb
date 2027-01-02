# frozen_string_literal: true

# Test the handwritten Ruby generators. Generating the expected traces is a
# separate job that cannot see Ruby or any of the interpreter backends.
require 'circt'
require 'tmpdir'

module ChiselParity
  ROOT = File.expand_path('../circt-conformance/chisel/traces', __dir__)
  BACKENDS = %i[ruby interpreter jit compiler arcilator verilator].freeze

  class Arithmetic < CIRCT::Component
    input :a, sint(8)
    input :b, sint(8)
    input :shift, uint(3)
    %i[wrap full difference product quotient remainder left right].each { |key| output key, sint }
    output :less, bool
    output :pair, uint
    output :parity, bool
    output :negated, sint
    output :magnitude, sint
    output :unsigned_neg, uint
    output :mixed, sint
    output :unsigned_zero, bool
    output :wrapped_diff, uint
    output :extended_diff, uint

    behavior do
      wrap <= a.add_wrap(b)
      full <= a.add_full(b)
      difference <= a.sub_full(b)
      product <= a * b
      quotient <= a / b
      remainder <= a % b
      less <= (a < b)
      left <= a.shift_left_full(shift)
      right <= a >> shift
      pair <= cat(a, b)
      parity <= a.as_uint.reduce_xor
      negated <= -a
      magnitude <= a.abs
      unsigned_neg <= -b.as_uint
      mixed <= b.as_uint * a
      unsigned_zero <= !a.as_uint
      wrapped_diff <= a.as_uint - b.as_uint
      extended_diff <= a.as_uint.sub_full(b.as_uint)
    end
  end

  class Accumulate < CIRCT::Component
    clocked!
    input :enable, bool
    input :load, bool
    input :data, uint(8)
    output :total, uint
    behavior do
      value = reg(:r, uint(8), init: 0)
      when_(enable) { value <= value.add_wrap(data) }
      when_(load) { value <= data }
      total <= value
    end
  end

  class ClockTransfer < CIRCT::Component
    clocked!
    input :sampleClock, clock
    input :clear, bool
    input :enable, bool
    input :data, uint(8)
    output :source, uint(8)
    output :captured, uint(8)
    output :delayed, uint(8)

    behavior do
      source <= reg_enable(data, enable, init: 33)
      with_clock_and_reset(sampleClock, clear.as_async_reset) do
        captured <= reg_next(source, init: 165)
      end
      delayed <= reg_next(captured, init: 42)
    end
  end

  class Relay < CIRCT::Component
    MODE = enum(idle: 0, send: 3, stop: 5)
    PAYLOAD = bundle(mode: MODE, data: vec(2, uint(5)), side: mixed_vec(bool, sint(4)))
    CHANNEL = bundle(valid: bool, ready: flipped(bool), bits: PAYLOAD)
    io :rx, flipped(CHANNEL)
    io :tx, CHANNEL
    behavior { tx <= rx }
  end

  class Routing < CIRCT::Component
    input :mode, Relay::MODE
    input :x, uint(5)
    input :y, uint(5)
    input :side, sint(4)
    input :index, bool
    input :valid, bool
    input :ready, bool
    output :tag, Relay::MODE
    output :word, uint
    output :lane, uint
    output :accept, bool
    behavior do
      first = instance(:first, Relay)
      second = instance(:second, Relay)
      first.rx.bits.mode <= mode
      first.rx.bits.data[0] <= x
      first.rx.bits.data[1] <= y
      first.rx.bits.side[0] <= index
      first.rx.bits.side[1] <= side
      first.rx.valid <= valid
      second.rx <= first.tx
      second.tx.ready <= ready
      word <= second.tx.bits.as_uint
      lane <= second.tx.bits.data[index]
      accept <= first.rx.fire
      tag <= :idle
      switch(second.tx.bits.mode) do
        on(:idle) { tag <= :stop }
        on(:send) { tag <= :send }
      end
    end
  end

  class Storage < CIRCT::Component
    clocked!
    input :rd, uint(3)
    input :wr, uint(3)
    input :d, uint(16)
    input :mask, uint(2)
    input :en, bool
    input :we, bool
    output :async_data, uint(16)
    output :old_data, uint(16)
    output :new_data, uint(16)
    output :one_lane, uint(16)
    output :one_word, uint(16)
    behavior do
      lane = wire(:lane, vec(1, uint(16)))
      lane[0] <= 0
      lane[wr] <= d
      one_lane <= lane[rd]
      single = memory(:single, uint(16), depth: 1)
      single.write(wr, d, enable: we)
      one_word <= single.read(rd)
      valid = reg(:v, bool, init: false)
      valid <= en
      word = vec(2, uint(8))
      { async_data: nil, old_data: :old, new_data: :new }.each do |pin, mode|
        ram = memory(:"bank_#{pin}", word, depth: 8, sync: !mode.nil?, read_under_write: mode || :undefined)
        ram.write(wr, d.as_type_of(word), mask: mask.as_type_of(vec(2, bool)), enable: we)
        self[pin] <= mux(mode ? valid : en, ram.read(rd, enable: en).as_uint, 0)
      end
    end
  end

  class BinaryUtilities < CIRCT::Component
    input :a, uint(8)
    input :b, uint(3)
    %i[ones binary one enc reverse fill converted selected updated progress matrix flags].each { |key| output key, uint }
    output :pattern, bool
    behavior do
      x = a.take(6)
      updated <= x.bit_set(b, a[1])
      progress <= vec_iterate(x, 4) { |v| v.add_wrap(2) }.as_uint
      matrix <= vec_tabulate(2, 3) { |i, j| x.add_wrap(i * 3).add_wrap(j) }.as_uint
      flags <= cat(pop_count_at_least(2, x), pop_count_greater_than(3, x),
                   pop_count_equal(4, x), a[1].implies(x[0]))
      ones <= pop_count(a)
      binary <= mux(a.reduce_or, priority_encoder(a), 0)
      one <= uint_to_oh(b, 8)
      enc <= priority_encoder_oh(a)
      self[:reverse] <= reverse(a)
      self[:fill] <= fill(4, a[1, 0])
      pattern <= bit_pat('b0??1?0?1').matches?(a)
      converted <= binary_to_gray(a)
      selected <= mux_lookup(b, a, {0 => 42, 6 => 0, 7 => 99})
    end
  end

  class Buffered < CIRCT::Component
    clocked!
    parameter :depth, default: 3
    parameter :flow, default: false
    parameter :pipe, default: false
    parameter :sync, default: false
    input :req, uint(3)
    input :data, uint(24)
    input :ready, bool
    input :flush, bool
    output :grant, uint(3)
    output :chosen, uint(2)
    output :count, uint(3)
    output :valid, bool
    output :bits, uint(8)
    behavior do
      arb = instance(:arb, CIRCT::IP::RRArbiter, type: uint(8), ports: 3, init_last_grant: true)
      3.times do |i|
        arb.requests[i].valid <= req[i]
        arb.requests[i].bits <= data[8 * i + 7, 8 * i]
      end
      buf = instance(:q, CIRCT::IP::Queue, type: uint(8), entries: depth, pipe: param(:pipe),
                     flow: flow, sync: sync, has_flush: true)
      buf.enq <= arb.out
      buf.flush <= flush
      buf.deq.ready <= ready
      grant <= cat(*arb.requests.to_a.reverse.map(&:ready))
      chosen <= arb.chosen
      count <= buf.count
      valid <= buf.deq.valid
      bits <= mux(valid, buf.deq.bits, 0)
    end
  end

  class BurstControl < CIRCT::Component
    clocked!
    input :req, uint(3)
    input :data, uint(24)
    input :ready, bool
    input :releaseMask, uint(3)
    output :grant, uint(3)
    output :chosen, uint(2)
    output :live, bool
    output :stickyGrant, uint(3)
    output :stickyChosen, uint(2)
    output :stickyLive, bool
    output :passed, bool
    output :payload, uint(8)
    output :history, uint(8)
    output :index, uint(4)
    output :wrap, bool

    behavior do
      beats = instance(:beats, CIRCT::IP::LockingRRArbiter, ports: 3, lock_count: 3,
                       needs_lock: ->(beat) { beat[7] }, init_last_grant: true)
      sticky = instance(:owner, CIRCT::IP::LockUntilReleaseRRArbiter, ports: 3)
      [beats, sticky].each do |arb|
        arb.requests.each.with_index do |port, i|
          port.valid <= req[i]
          port.bits <= data[8 * i + 7, 8 * i]
        end
        arb.out.ready <= ready
      end
      3.times { |i| sticky.release[i] <= releaseMask[i] }
      grant <= cat(*beats.requests.to_a.reverse.map(&:ready))
      chosen <= beats.chosen
      live <= beats.out.valid
      stickyGrant <= cat(*sticky.requests.to_a.reverse.map(&:ready))
      stickyChosen <= sticky.chosen
      stickyLive <= sticky.out.valid
      stage = instance(:delay, CIRCT::IP::Pipe, latency: 2)
      stage.enq.valid <= beats.out.fire
      stage.enq.bits <= beats.out.bits
      passed <= stage.deq.valid
      payload <= mux(stage.deq.valid, stage.deq.bits, 0)
      history <= shift_register(sticky.out.bits, 3, init: 0, enable: sticky.out.fire)
      cursor = instance(:cursor, CIRCT::IP::Counter, start: 2, stride: 3, modulus: 4)
      cursor.enable <= beats.out.fire
      index <= cursor.value
      wrap <= cursor.wrap
    end
  end

  CASES = {
    'burst' => [BurstControl, 5, :step],
    'arithmetic' => [Arithmetic, 3, :evaluate],
    'accumulate' => [Accumulate, 4, :step],
    'clocks' => [ClockTransfer, 4, {0 => nil, 1 => :clock, 2 => :sampleClock}],
    'records' => [Routing, 7, :evaluate],
    'storage' => [Storage, 7, :step],
    'utilities' => [BinaryUtilities, 2, :evaluate],
    'fifo' => [Buffered, 5, :step],
    'bypass' => [Buffered, 5, :step, { depth: 1, pipe: true, flow: true }],
    'sram' => [Buffered, 5, :step, { depth: 4, flow: true, sync: true }]
  }.freeze

  module_function

  # Use ordinary generator exports for the oracle. This exercises the
  # production clock tree directly, independently of the test-only clock
  # controls used for manual evaluate/commit and verification monitors.
  def simulate(generator, parameters, backend, cache)
    definition = generator.elaborate(**parameters)
    return yield generator.from_definition(definition) if backend == :ruby

    CIRCT::Session.open(definition.compile, backend: backend, cache: cache) do |raw|
      yield CIRCT::Typed::Session.new(definition, raw, [])
    end
  end

  def run(name, backend, cache)
    generator, inputs, event, parameters = CASES.fetch(name)
    rows = File.readlines(File.join(ROOT, "#{name}.tsv"), chomp: true)
    header = rows.shift.split("\t").map(&:to_sym)
    # Traces with independently scheduled clocks reserve the first column
    # for the edge selector. Zero means settle without a rising edge.
    scheduled = header.first == :edge
    raise "Invalid edge schedule for #{name}" unless scheduled == event.is_a?(Hash)
    header.shift if scheduled
    raise "Empty Chisel trace #{name}" if rows.empty?
    simulate(generator, parameters || {}, backend, cache) do |sim|
      rows.each_with_index do |row, n|
        values = row.split("\t").map { |value| Integer(value) }
        clock = event.fetch(values.shift) if scheduled
        raise "Bad #{name} row #{n}" unless values.size == header.size
        header.take(inputs).each_with_index { |key, i| sim.poke(key, values.fetch(i)) }
        if scheduled
          clock ? sim.step(clock) : sim.evaluate
        else
          sim.public_send(event)
        end
        header.zip(values).drop(inputs).each { |pin, expected| sim.expect(pin, expected) }
      rescue StandardError => e
        raise "#{name} #{backend} row #{n} (#{row})\n#{e.message}"
      end
    end
    puts "#{name} #{backend} matched #{rows.size} ChiselSim vectors"
  end
end

if $PROGRAM_NAME == __FILE__
  $stdout.sync = true
  traces = Dir.glob('*.tsv', base: ChiselParity::ROOT).map { |file| File.basename(file, '.tsv') }
  raise 'Register a handwritten Ruby design for every ChiselSim trace' unless traces.sort == ChiselParity::CASES.keys.sort
  backends = ENV.fetch('BACKENDS', ChiselParity::BACKENDS.join(',')).split(',').map(&:to_sym)
  raise 'Specify at least one supported backend' if backends.empty? || !(backends - ChiselParity::BACKENDS).empty?
  Dir.mktmpdir('chisel-parity-') do |cache|
    (ARGV.empty? ? ChiselParity::CASES.keys : ARGV).each do |name|
      backends.each { |backend| ChiselParity.run(name, backend, cache) }
    end
  end
end

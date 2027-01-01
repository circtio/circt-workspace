# frozen_string_literal: true

module NVDLA
  # The checker computes in signed Ruby integers. It packs bytes only at
  # the AXI boundary, independently of the C++ memory and hardware.
  class Layer
    GLYPH = %w[...##... ..####.. .##..##. .##..##. .######. .##..##. .##..##. ........].freeze
    KERNELS = [
      [[0, 0, 0], [0, 1, 0], [0, 0, 0]],
      [[-1, -1, -1], [-1, 8, -1], [-1, -1, -1]],
      [[0, -1, 0], [-1, 5, -1], [0, -1, 0]]
    ].freeze

    def initialize(filter, pattern)
      unless filter.is_a?(Integer) && filter.between?(0, 2) && pattern.is_a?(Integer) && pattern.between?(0, 3)
        raise ArgumentError, 'Expected filter 0..2 and pattern 0..3'
      end

      @kernel = KERNELS.fetch(filter)
      @pattern = pattern
    end

    def feature(x, y, c)
      return 0 unless (1..8).cover?(x) && (1..8).cover?(y)
      return (5 * x + 7 * y + 3 * c + 2 * @pattern) % 11 - 5 unless c.zero?
      return (23 * x + 17 * y + 31 * @pattern) % 159 - 79 unless @pattern.zero?

      GLYPH.fetch(y - 1)[x - 1] == '#' ? 48 : 8
    end

    def weight(x, y, output, c)
      return c.zero? ? @kernel.fetch(y).fetch(x) : 0 if output.zero?

      ((3 * y + x + 1) * (output + 1) + 3 * c + output) % 5 - 2
    end

    def tensor
      Array.new(512) do |index|
        pixel, output = index.divmod(8)
        y, x = pixel.divmod(8)
        sum = 8.times.sum do |c|
          3.times.sum do |dy|
            3.times.sum { |dx| feature(x + dx, y + dy, c) * weight(dx, dy, output, c) }
          end
        end
        sum.clamp(-128, 127)
      end
    end

    def inputs
      words = {}
      64.times do |i|
        words[i * 8] = Array.new(8) { |c| feature(i % 8 + 1, i / 8 + 1, c) }.pack('c8').unpack1('Q<')
      end
      72.times do |i|
        tap, output = i.divmod(8)
        lane = Array.new(8) { |c| weight(tap % 3, tap / 3, output, c) }
        words[0x400 + i * 8] = lane.pack('c8').unpack1('Q<')
      end
      8.times { |i| words[0x640 + i * 8] = 0 } # 128-byte weight alignment
      words
    end

    def dst = 0x800
    def kernel = 0x400
    def settings = SETTINGS
  end

  # Check the programmed layer independently of the C++ write order.
  # Several engines must agree on the same dimensions, pitches and bases.
  SETTINGS = {
    0x3ffffe => [0x1004], # SDP group 0 interrupt
    0 => [0x90bc, 0x90c0, 0x90c8, 0x3014, 0x3018, 0x3034, 0x3064, 0x3068, 0x30a4, 0x30b0,
          0x400c, 0x4010, 0x4028, 0x404c, 0x4050, 0x500c, 0x600c, 0x700c, 0x702c],
    1 => [0x9058, 0x906c, 0x90b0, 0x90b4, 0x90c4, 0x302c, 0x3074],
    7 => [0x903c, 0x9040, 0x9044, 0x3020, 0x3060, 0x3070, 0x4018, 0x4024, 0x4040, 0x4048, 0x7014],
    0x70007 => [0x301c, 0x3024, 0x4014, 0x4030, 0x403c, 0x7010],
    64 => [0x9050, 0x3040, 0x7020], 512 => [0x9054, 0x3048, 0x7024],
    0x800 => [0x9048, 0x7018], 0x400 => [0x307c],
    0x10001 => [0x304c, 0x4054, 0x7028], 0x1010101 => [0x30b4], 0xf000f => [0x30bc, 0x405c],
    71 => [0x306c], 640 => [0x3080, 0x4034], 0x20002 => [0x402c], 63 => [0x4044]
  }.flat_map { |value, offsets| offsets.map { |offset| [offset, value] } }.to_h.freeze
  ENABLES = [0x9038, 0x7008, 0x5008, 0x6008, 0x4008, 0x3010].map { |offset| [offset, 1] }.freeze

  # Check accepted requests, responses and final data independently in
  # both traces. The common runner also compares cycle numbers verbatim.
  def self.validate(events, filter, pattern)
    network = Mnist.new(pattern) if filter == 3
    layers = network ? network.stages : [Layer.new(filter, pattern)]
    rows = events.last&.start_with?('DONE ') ? events[0...-1] : events
    groups = rows.slice_after { |row| row.include?(' I ') }.to_a
    raise 'Unexpected NVDLA event after completion' if groups.size > layers.size
    raise 'Missing NVDLA completion' unless groups.size == layers.size

    cycle = started = reads = writes = 0
    layers.each_with_index do |layer, index|
      cycle, started, r, w = validate_layer(groups[index], layer, index, cycle)
      reads += r
      writes += w
    end
    summary = "DONE #{cycle} #{started} #{reads} #{writes} #{writes * 8}"
    if network
      scores = network.scores
      summary += " digit #{scores.index(scores.max)} scores #{scores.join(' ')}"
    end
    raise 'Wrong NVDLA completion summary' unless events.last == summary
  end

  def self.validate_layer(events, layer, stage, cycle)
    source = layer.inputs
    destination = layer.tensor.pack('c*').unpack('Q<*')
    reads = {}
    writes = {}
    registers = []
    started = 0
    read = address = response = poll = interrupt = nil
    ready = stage.positive?
    events.each do |event|
      match = /\ATRACE (\d+) ([A-Z]) ([a-f0-9]+) ([a-f0-9]+) ([a-f0-9]{16})\z/.match(event)
      raise 'Unexpected NVDLA event' unless match && !interrupt && match[1].to_i >= cycle

      cycle = match[1].to_i
      id, addr, value = match.captures.drop(2).map(&:hex)
      case match[2]
      when 'Q'
        raise 'Invalid CBUF flush request' if ready || poll || addr != 0x300c || id != 0 || value != 0

        poll = true
      when 'C'
        raise 'Invalid CBUF flush response' unless poll && addr == 0x300c && id.zero? && [0, 1].include?(value)

        ready = value == 1
        poll = false
      when 'P'
        raise 'Invalid CSB write' unless ready && id == registers.size && value <= 0xffff_ffff && started.zero?

        registers << [addr, value]
        started = cycle if addr == 0x3010 && value == 1
      when 'A'
        unless started.positive? && !read && value.zero? && source.key?(addr) &&
               !reads.key?(addr) && id == (addr < layer.kernel ? 8 : 9)
          raise 'Invalid AXI read request'
        end

        read = [id, addr]
      when 'R'
        raise 'Invalid AXI read response' unless [id, addr] == read && value == source.fetch(addr)

        reads[addr] = value
        read = nil
      when 'D'
        raise 'Invalid AXI write address' unless started.positive? && !address && !response && value.zero? && id == 1

        address = [id, addr]
      when 'W'
        index, offset = (addr - layer.dst).divmod(8)
        unless address == [id, addr] && offset.zero? && (0...destination.size).cover?(index) && !writes.key?(index)
          raise 'Invalid AXI write data'
        end
        raise "Wrong INT8 convolution at pixel #{index}" unless destination[index] == value

        writes[index] = value
        response = address
        address = nil
      when 'B'
        raise 'Invalid AXI write response' unless response == [id, addr] && value.zero?

        response = nil
      when 'I'
        if read || address || response || poll || writes.size != destination.size || value != 1 || !id.zero? || !addr.zero?
          raise 'Invalid NVDLA completion interrupt'
        end
        interrupt = cycle
      else
        raise 'Unknown NVDLA transaction'
      end
    end

    if stage.positive?
      switch = [[0x100c, 0x3f003f]] + [9, 7, 5, 6, 4, 3].map { |id| [id * 4096 + 4, stage % 2] }
      raise 'Wrong NVDLA register group switch' unless registers.shift(switch.size) == switch
    end
    settings = layer.settings
    unless registers.last(ENABLES.size) == ENABLES && registers.first == [0x1004, settings.fetch(0x1004)] &&
           registers.length == settings.size + ENABLES.size && registers.first(settings.size).to_h == settings
      raise 'Wrong CSB start sequence'
    end
    raise 'Missing DMA reads' unless reads == source
    raise 'Missing NVDLA completion' unless interrupt

    [interrupt, started, reads.size, writes.size]
  end
end

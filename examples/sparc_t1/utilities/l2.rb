# frozen_string_literal: true

module SparcT1
  # The PLI binding order is in verif/env/cmp/l2warm.v. Keep the original
  # SRAM instance names relative to OpenSPARCT1 for both simulation builds.
  module L2
    extend self

    PA_LIMIT = 1 << 40
    DRAM_LIMIT = 1 << 37 # tools/pli/iop/bw_lib.c only queues dev < 0x200
    TAG_PAIRS = %w[01 23 45 67 89 ab].freeze

    # Hamming positions 1,2,4,... hold check bits. The high bit of each
    # syndrome supplies even parity across data and check bits together.
    SYNDROMES = (3..38).reject { |p| (p & (p - 1)).zero? }.map do |p|
      p | ((1 + p.digits(2).sum) % 2 << 6)
    end.freeze

    def data_ecc(word)
      code = 0
      word.bit_length.times { |bit| code ^= SYNDROMES.fetch(bit) if word[bit] == 1 }
      code
    end

    # sctag_tagdp.v places the overall parity bit at bit zero.
    def tag_ecc(tag)
      code = data_ecc(tag)
      ((code & 31) << 1) | (code >> 6)
    end

    # Validate every physical array at model startup, even when a short
    # test never uses some of the higher ways.
    def layout
      widths = {}
      4.times do |bank|
        16.times { |array| widths["sctag#{bank}.subarray_#{array}.inq_ary"] = 108 }
        12.times do |way|
          widths[tag_path(bank, way)] = 28
          4.times { |offset| widths[data_path(bank, way, offset)] = 156 }
        end
      end
      widths.sort.to_h
    end

    # Capture all possible owners of each requested sector. Hardware may
    # have moved, invalidated or duplicated a tag since preload.
    def witnesses(addresses)
      table = {}
      addresses.map { |pa| pa & ~15 }.uniq.sort.each do |pa|
        bank, set, = fields(pa)
        path, row = vd_row(bank, set)
        put(table, path, 108, row, nil)
        12.times do |way|
          put(table, tag_path(bank, way), 28, set, nil)
          put(table, data_path(bank, way, pa[4, 2]), 156, set, nil)
        end
      end
      table
    end

    # Sun l2warm.cc with valid=1, dirty=0. Allocate successive free ways
    # per bank/set in address order so no random replacement loses input.
    # Warm the expanded zero-filled TSB ranges too, without requiring DRAM.
    def warm(memory)
      table = {}
      4.times do |bank|
        16.times do |array|
          table["sctag#{bank}.subarray_#{array}.inq_ary"] = { width: 108, rows: (0...32).to_h { |i| [i, 0] } }
        end
      end
      counts = Hash.new(0)
      previous = -1
      memory.each_line do |pa, bytes|
        unless pa.is_a?(Integer) && pa.between?(previous + 1, PA_LIMIT - 1) && (pa & 63).zero? && bytes.bytesize == 64
          raise ArgumentError, "expected ordered, aligned 64-byte memory line at #{pa.inspect}"
        end
        previous = pa
        next if pa >= DRAM_LIMIT

        bank, set, tag = fields(pa)
        key = pa[6, 12]
        way = counts[key]
        raise ArgumentError, "bank #{bank}, set #{set} exceeds 12 ways" if way == 12

        counts[key] += 1
        put(table, tag_path(bank, way), 28, set, (tag << 6) | tag_ecc(tag))

        # Low two set bits select one of four interleaved VUAD columns.
        # Valid occupies bits [103:52] with parity in its last four bits.
        vd, row = vd_row(bank, set)
        column = set & 3
        table.fetch(vd)[:rows][row] ^= (1 << (52 + way * 4 + column)) | (1 << (100 + column))

        bytes.unpack('N16').each_slice(4).with_index do |words, offset|
          packed = words.reduce(0) { |value, word| (value << 39) | (word << 7) | data_ecc(word) }
          put(table, data_path(bank, way, offset), 156, set, packed)
        end
      end
      table
    end

    # Return only the captured ways at a PA. Useful even when an entry has
    # been invalidated or its parity is bad.
    def decode(table, pa)
      bank, set, = fields(pa)
      path, row = vd_row(bank, set)
      vd = raw(table, path, 108, row) >> (set & 3)
      dirty, valid = [0, 52].map { |base| 13.times.sum { |i| vd[base + i * 4] << i } }
      parity_ok = [dirty, valid].all? { |bits| bits.digits(2).sum.even? }
      12.times.filter_map do |way|
        path = tag_path(bank, way)
        next unless table.dig(path, :rows)&.key?(set)

        value = raw(table, path, 28, set)
        tag = value >> 6
        { bank: bank, set: set, way: way, tag: tag, valid: valid[way] == 1, dirty: dirty[way] == 1,
          parity_ok: parity_ok, ecc_ok: (value & 63) == tag_ecc(tag) }
      end
    end

    # Capture just these rows after the run. Do not use the original PA
    # mapping as evidence that the line is still resident.
    def watch(preload, addresses)
      subset = {}
      sectors(preload, addresses) do |locations, _|
        locations.each do |path, row|
          entry = preload.fetch(path)
          put(subset, path, entry[:width], row, entry.fetch(:rows).fetch(row))
        end
      end
      subset
    end

    def readback(table, addresses)
      result = {}
      sectors(table, addresses) do |locations, requested|
        path, row = locations.last
        data = raw(table, path, 156, row)
        words = Array.new(4) do |i|
          pair = data[(3 - i) * 39, 39]
          word = pair >> 7
          raise ArgumentError, "data ECC mismatch at #{path}[#{row}]" unless (pair & 127) == data_ecc(word)

          word
        end
        bytes = words.pack('N4')
        requested.each { |pa| result[pa] = bytes.getbyte(pa & 15) }
      end
      result
    end

    private

    def sectors(table, addresses)
      addresses.group_by { |pa| pa >> 4 }.each_value do |requested|
        pa = requested.first
        bank, set, tag = fields(pa)
        matches = decode(table, pa).select { |entry| entry[:valid] && entry[:tag] == tag }
        raise ArgumentError, format('PA 0x%x evicted, invalid or ambiguous', pa) unless matches.size == 1

        hit = matches.first
        raise ArgumentError, "VUAD parity mismatch at bank #{bank}, set #{set}" unless hit[:parity_ok]
        raise ArgumentError, "tag ECC mismatch at bank #{bank}, set #{set}" unless hit[:ecc_ok]

        way = hit[:way]
        yield [vd_row(bank, set), [tag_path(bank, way), set], [data_path(bank, way, pa[4, 2]), set]], requested
      end
    end

    def fields(pa)
      raise ArgumentError, "not a DRAM PA: #{pa.inspect}" unless pa.is_a?(Integer) && pa.between?(0, DRAM_LIMIT - 1)

      [pa[6, 2], pa[8, 10], pa >> 18]
    end

    def tag_path(bank, way)
      "sctag#{bank}.tag.subbank#{TAG_PAIRS.fetch(way / 2)}.way#{way & 1}"
    end

    def vd_row(bank, set)
      ["sctag#{bank}.subarray_#{8 + (set >> 7)}.inq_ary", set[2, 5]]
    end

    def data_path(bank, way, offset)
      "scdata#{bank}.subbank_#{3 - offset}.data_array_#{way / 4}.mem_#{way[1]}.way#{way & 1}_decc"
    end

    def put(table, path, width, index, value)
      (table[path] ||= { width: width, rows: {} })[:rows][index] = value
    end

    def raw(table, path, width, index)
      value = table.dig(path, :rows, index)
      unless value.is_a?(Integer) && value >= 0 && value.bit_length <= width && table[path][:width] == width
        raise ArgumentError, "missing or invalid #{width}-bit SRAM observation #{path}[#{index}]"
      end
      value
    end
  end
end

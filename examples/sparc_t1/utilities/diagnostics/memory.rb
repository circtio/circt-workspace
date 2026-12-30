# frozen_string_literal: true

module SparcT1
  module Diagnostics
    # Goldfinger block.c writes physical addresses and big-endian 64-bit
    # words. Compressed TSB runs are explicit zeroes, unlike gaps in the map.
    class Memory
      LIMIT = 1 << 40
      MAX_BYTES = 1 << 20 # The registered images expand to less than 224 KiB.

      def initialize(image)
        @words = {}
        address = nil
        image.each_line.with_index(1) do |line, number|
          text = line.strip
          next if text.empty? || text == '// MMU IMAGE'

          case text
          when %r{\A@(\h{16})(?:\s+//.*)?\z}
            address = Regexp.last_match(1).hex
            next if address < LIMIT && address % 8 == 0
          when %r{\A// zero_bytes (\d+)\z}
            count = Integer(Regexp.last_match(1), 10)
            if count.between?(8, MAX_BYTES) && count % 8 == 0
              address = write(address, Array.new(count / 8, 0), number)
              next
            end
          when /\A\h{16}(?:\s+\h{16}){0,3}\z/
            address = write(address, text.split.map(&:hex), number)
            next
          end
          raise ArgumentError, "invalid mem.image line #{number}"
        end
        raise ArgumentError, 'empty mem.image' if @words.empty?

        @words.freeze
      end

      def fetch(pa)
        (@words.fetch(pa & ~7) >> (8 * (7 - (pa & 7)))) & 0xff
      end

      def read(pa, size)
        size.times.reduce(0) { |result, i| (result << 8) | fetch(pa + i) }
      end

      # Only cache fills pad the uninitialized part of a partial line.
      def each_line
        return enum_for(__method__) unless block_given?

        @words.keys.map { |pa| pa & ~63 }.uniq.sort.each do |pa|
          yield pa, Array.new(8) { |i| @words.fetch(pa + i * 8, 0) }.pack('Q>*')
        end
      end

      private

      def write(pa, words, number)
        unless pa && pa + 8 * words.size <= LIMIT && 8 * (@words.size + words.size) <= MAX_BYTES
          raise ArgumentError, "missing or invalid mem.image address on line #{number}"
        end
        words.each do |word|
          raise ArgumentError, "overlapping mem.image data on line #{number}" if @words.key?(pa)

          @words[pa] = word
          pa += 8
        end
        pa
      end
    end
  end
end

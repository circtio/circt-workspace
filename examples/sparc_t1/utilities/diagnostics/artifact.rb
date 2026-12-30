# frozen_string_literal: true

module SparcT1
  module Diagnostics
    class Artifact
      INPUTS = %w[diag.s mem.image symbol.tbl diag.ev].freeze
      FILES = (INPUTS + %w[diag.exe GPLv2_License_OpenSPARCT1.txt]).freeze
      HOOKS = %w[.RED_SEC.trig_warm_reset .RED_EXT_SEC.trig_warm_reset .KERNEL.kernel_printhex .KERNEL.kernel_printdec].freeze
      TRAPS = %w[.HTRAPS.good_trap .HTRAPS.bad_trap .TRAPS.good_trap .TRAPS.bad_trap].freeze

      attr_reader :name, :memory, :symbols, :good_traps, :bad_traps, :forbidden_pcs, :expected_bytes, :metadata, :event_addresses

      def initialize(name, dir)
        @profile = Diagnostics.profile(name)
        @name = name
        data = INPUTS.to_h { |file| [file, File.binread(File.join(dir, file))] }
        @memory = Memory.new(data.fetch('mem.image'))
        @symbols = parse_symbols(data.fetch('symbol.tbl'))
        @good_traps = trap_addresses('good_trap')
        @bad_traps = trap_addresses('bad_trap')
        raise ArgumentError, 'overlapping good and bad traps' unless (good_traps & bad_traps).empty?

        @forbidden_pcs = verify_hooks(data.fetch('diag.ev'))
        @expected_bytes = witnesses.freeze
        # Match a clean build of the pinned Sun source even when the caller
        # rewrites the manifest. Symbol order is not significant to sims.
        data['symbol.tbl'] = data.fetch('symbol.tbl').lines.sort.join
        unless Digest::SHA256.hexdigest(data.values.join("\0")) == @profile.fetch(:fingerprint)
          raise ArgumentError, "input mismatch for #{name}"
        end
        # The W stage carries only the low 48 VA bits. Require translated
        # physical PCs to agree at each trap or hook in these pinned images.
        @event_addresses = (TRAPS + HOOKS).to_h do |label|
          symbol = symbols.fetch(label)
          [symbol[:va][0, 48], symbol[:pa]]
        end.freeze
        unless event_addresses.size == 8 && event_addresses.values.uniq.size == 8
          raise ArgumentError, 'ambiguous trap or hook address'
        end

        @metadata = {
          'name' => name, 'revision' => Source::REVISION, 'source' => "verif/diag/assembly/#{@profile[:source]}",
          'fast_boot_pc' => symbols.fetch('.RED_EXT_SEC.Power_On_Reset')[:pa], 'max_cycle' => max_cycle,
          'rtl_timeout' => rtl_timeout, 'finish_mask' => finish_mask, 'good_traps' => good_traps,
          'bad_traps' => bad_traps, 'forbidden_pcs' => forbidden_pcs,
          'sha256' => FILES.to_h { |file| [file, Digest::SHA256.file(File.join(dir, file)).hexdigest] }
        }
      end

      def max_cycle = @profile.fetch(:max_cycle)
      def rtl_timeout = 50_000
      def finish_mask = @profile.fetch(:mask)
      def witness = Witness.new(symbols: symbols, name: name)

      # Input events are W-stage retired trap and forbidden physical PCs,
      # in cycle order. The same strand may loop at its good trap. Its bit
      # still counts once and a later bad trap still fails.
      def validate!(traps:, memory:, cycles:)
        raise ArgumentError, "invalid cycle count #{cycles}" unless cycles.is_a?(Integer) && cycles.between?(1, max_cycle)

        raise ArgumentError, 'expected a trap event list' unless traps.respond_to?(:each)
        raise ArgumentError, 'expected a byte map' unless memory.respond_to?(:fetch)

        mask = 0
        last = 0
        traps.each do |row|
          raise ArgumentError, "invalid trap event #{row.inspect}" unless row.is_a?(Hash)

          cycle, strand, pc = row.values_at(:cycle, :strand, :pc)
          unless cycle.is_a?(Integer) && cycle.between?(last, cycles) && strand.is_a?(Integer) && strand.between?(0, 31)
            raise ArgumentError, "invalid trap event #{row.inspect}"
          end
          last = cycle
          if row.key?(:va) && (!event_addresses.key?(row[:va]) || event_addresses[row[:va]] != pc)
            raise ArgumentError, "virtual and physical trap addresses disagree: #{row.inspect}"
          end
          raise ArgumentError, "bad trap on strand #{strand}" if bad_traps.include?(pc)
          raise ArgumentError, "unsupported event on strand #{strand}" if forbidden_pcs.include?(pc)
          raise ArgumentError, "unknown trap PC #{pc.inspect}" unless pc.is_a?(Integer) && good_traps.include?(pc)

          mask |= 1 << strand
        end
        unless mask == finish_mask
          raise ArgumentError, format('good trap mask %08x, expected %08x', mask, finish_mask)
        end

        expected_bytes.each do |pa, byte|
          next if byte.eql?(memory.fetch(pa, nil))

          raise ArgumentError, format('memory mismatch at PA 0x%x, expected 0x%02x', pa, byte)
        end
        true
      end

      private

      def parse_symbols(text)
        table = {}
        text.each_line.with_index(1) do |line, number|
          match = line.match(/\A([\w.]+)\s+(\h{16}) (X|\h{10}) (\h{10})\s*\z/)
          raise ArgumentError, "invalid symbol.tbl line #{number}" unless match
          raise ArgumentError, "duplicate symbol #{match[1]}" if table.key?(match[1])

          table[match[1]] = { va: match[2].hex, ra: match[3] == 'X' ? nil : match[3].hex, pa: match[4].hex }.freeze
        end
        table.freeze
      end

      # Sun's sims,1.262 passes column four (PA) to pc_cmp.v.
      def trap_addresses(label)
        %w[.HTRAPS .TRAPS].map do |section|
          symbols.fetch("#{section}.#{label}") { raise ArgumentError, "missing #{section}.#{label}" }.fetch(:pa)
        end.freeze
      end

      # All images contain shared cold-reset and kernel printing hooks.
      # These are outside the fast-boot paths. A simulator must report
      # entry into any hook, never silently ignore a requested operation.
      def verify_hooks(events)
        expected = HOOKS.map do |label|
          va = format('%016x', symbols.fetch(label).fetch(:va))
          if label.end_with?('warm_reset')
            "trig_pc_d (1,0x#{va}) -> warmrst()"
          else
            function = label.delete_prefix('.KERNEL.kernel_')
            %(trig_pc_d(1,64'h#{va}) -> #{function}("diag#{function}", %o2))
          end
        end
        raise ArgumentError, 'unsupported or missing diag.ev hooks' unless expected == events.lines(chomp: true)

        HOOKS.map { |label| symbols.fetch(label).fetch(:pa) }.freeze
      end

      def witnesses
        if @profile.key?(:scratch)
          # The last input is INT32_MIN. FITOD stores a double, FITOS a
          # single followed by four untouched zero bytes. Both store FSR=0.
          base = symbols.fetch('.MAIN.scratch')[:pa]
          return [@profile[:scratch], 0].pack('Q>2').bytes.each_with_index.to_h { |byte, i| [base + i, byte] }
        end
        return {} if finish_mask == 1

        # hboot.s barrier and tso_false_sharing_8c_veryshort.s:145-160.
        # The base is incremented by 4*t twice, then four stores increment
        # the value. The last word is (VA + 8*t + 3), at PA + 4*t.
        area = symbols.fetch('.MAIN.protected_area')
        bytes = { symbols.fetch('.RED_EXT_SEC.sync_thr_counter')[:pa] => 32 }
        32.times do |strand|
          word = [area[:va] + strand * 8 + 3].pack('N')
          word.bytes.each_with_index { |byte, i| bytes[area[:pa] + strand * 4 + i] = byte }
        end
        bytes
      end
    end
  end
end

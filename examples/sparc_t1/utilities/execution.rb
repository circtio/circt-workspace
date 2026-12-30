# frozen_string_literal: true

require_relative 'diagnostics'
require_relative 'l2/preload'

module SparcT1
  module Simulator
    # Always run the same Sun image against both independent builds. The
    # driver stops on physical trap addresses, while this second check also
    # verifies the W-stage virtual PCs against the pinned symbol table.
    RECORD = /\A([1-9]\d*)\t(\d+)\t(\h{1,12})\t(\h{1,10})\n\z/
    RUN_INPUTS = %w[program.txt load.txt].freeze
    RUN_OUTPUTS = %w[cycles.txt readback.txt retire.tsv dram.tsv].freeze
    module_function

    def write_program(path, diag)
      File.open(path, 'wx') do |io|
        io.puts "T1-PROGRAM-2 #{diag.max_cycle} #{diag.rtl_timeout} #{diag.finish_mask}"
        { good: diag.good_traps, bad: diag.bad_traps, event: diag.forbidden_pcs }.each do |kind, values|
          values.each { |pc| io.printf("%s %x\n", kind, pc) }
        end
        diag.memory.each_line do |pa, bytes|
          if pa < L2::DRAM_LIMIT
            io.printf("dram %x %s\n", pa, bytes.unpack1('H*'))
            next
          end
          raise ArgumentError, format('unmapped PA 0x%x', pa) unless pa >> 28 == 0xfff

          # No implicit zeros for gaps in the boot ROM.
          64.times do |offset|
            byte = begin
              diag.memory.fetch(pa + offset)
            rescue KeyError
              next
            end
            io.printf("ssi %x %02x\n", pa + offset, byte)
          end
        end
      end
    end

    # Independent of the DIMM model, observe each channel at the L2
    # controller boundary. Sun resets with L2 bypass enabled, so require
    # the first fetch to reach DRAM even when the L2 arrays are preloaded.
    def check_dram(dir, diag, cycles)
      lines = diag.memory.each_line.to_h
      boot = diag.metadata.fetch('fast_boot_pc')
      path = File.join(dir, 'dram.tsv')
      prior, channel, n = 0, -1, 0
      File.foreach(path) do |line|
        n += 1
        row = line.match(/\A([1-9]\d*)\t([0-3])\t(\h{1,10})\n\z/)
        raise ArgumentError, "malformed DRAM request #{n}" unless row

        cycle, bank, pa = row[1].to_i, row[2].to_i, row[3].hex
        unless cycle.between?(prior, cycles) && (cycle > prior || bank > channel)
          raise ArgumentError, "out-of-order DRAM request #{n}"
        end
        unless pa < L2::DRAM_LIMIT && (pa & 31).zero? && pa[6, 2] == bank && lines.key?(pa & ~63)
          raise ArgumentError, format('unexpected DRAM read on bank %d at PA 0x%x', bank, pa)
        end
        if n == 1
          raise ArgumentError, 'wrong DRAM boot address' if pa != boot

          first = RECORD.match(File.open(File.join(dir, 'retire.tsv'), &:gets))
          raise ArgumentError, 'DRAM boot fetch must occur by first writeback' unless first && cycle <= first[1].to_i
        end

        prior, channel = cycle, bank
      end
      raise ArgumentError, 'missing DRAM reads' if n.zero?

      { 'requests' => n, 'sha256' => Digest::SHA256.file(path).hexdigest }
    end

    def check_trace(dir, diag, memory)
      counts = File.read(File.join(dir, 'cycles.txt')).match(/\A([1-9]\d*) ([1-9]\d*)\n\z/)
      raise ArgumentError, 'missing or invalid trace counts' unless counts

      cycles, retired = counts.captures.map(&:to_i)
      raise ArgumentError, 'invalid trace dimensions' unless cycles <= diag.max_cycle && retired <= 8 * cycles

      traps, progress = [], {}
      timeout = diag.rtl_timeout
      good = 0
      witness = diag.witness
      addresses = diag.event_addresses
      physical = addresses.values
      boot = diag.metadata.fetch('fast_boot_pc')
      path = File.join(dir, 'retire.tsv')
      prior, last_core, n = 0, -1, 0
      File.foreach(path) do |line|
        n += 1
        row = RECORD.match(line)
        raise ArgumentError, "malformed trace record #{n}" unless row

        cycle, strand, va, pa = row[1].to_i, row[2].to_i, row[3].hex, row[4].hex
        unless cycle.between?(prior, cycles) && strand < 32 && (cycle > prior || strand / 4 > last_core)
          raise ArgumentError, "out-of-order trace at retirement #{n}"
        end
        if n == 1 && (pa != boot || va != boot || !strand.zero?)
          raise ArgumentError, format('wrong boot vector on strand %d, VA 0x%x PA 0x%x', strand, va, pa)
        end
        # Monitor::sample updates progress before checking the timeout.
        # A retirement exactly on the deadline therefore keeps the run alive.
        raise ArgumentError, 'no W-stage progress within rtl_timeout' if cycle - prior > timeout
        if progress[strand] && good[strand].zero? && cycle - progress[strand] > timeout
          raise ArgumentError, "rtl_timeout on active strand #{strand}"
        end
        prior = cycle
        last_core = strand / 4
        progress[strand] = cycle
        witness.observe(strand: strand, va: va, pa: pa)
        next unless addresses.key?(va) || physical.include?(pa)
        raise ArgumentError, "trace VA/PA disagreement at retirement #{n}" unless addresses[va] == pa

        good |= 1 << strand if diag.good_traps.include?(pa)
        traps << { cycle: cycle, strand: strand, pc: pa }
      end
      raise ArgumentError, "incomplete trace, got #{n} of #{retired} retirements" unless n == retired
      raise ArgumentError, 'no W-stage progress within rtl_timeout during drain' if cycles - prior > timeout

      diag.validate!(traps: traps, memory: memory, cycles: cycles)
      first_traps = traps.uniq { |row| row[:strand] }
      # TSO keeps the clocks running to drain store buffers after the last
      # strand passes. RED stops on the first good trap.
      drain = diag.finish_mask == 1 ? 0 : 128
      unless first_traps.any? && cycles == first_traps.last.fetch(:cycle) + drain
        raise ArgumentError, 'incorrect completion cycle for the trap trace'
      end
      { 'cycles' => cycles, 'retired' => n, 'strands' => progress.keys.sort, 'sha256' => Digest::SHA256.file(path).hexdigest,
        'program' => witness.validate!, 'good_traps' => first_traps, 'checked_bytes' => memory.size }
    end

    def compare_traces(reference, candidate)
      File.open(reference) do |a|
        File.open(candidate) do |b|
          row = 0
          loop do
            left, right = a.gets, b.gets
            return true unless left || right

            row += 1
            next if left == right

            raise "Difference at retirement #{row}, Sun #{left&.chomp.inspect}, raised #{right&.chomp.inspect}"
          end
        end
      end
    end

    def run_hashes(dir, names)
      names.to_h { |name| [name, Digest::SHA256.file(File.join(dir, name)).hexdigest] }
    end

    def verify_run!(dir, hashes)
      hashes.each do |name, expected|
        path = File.join(dir, name)
        next if File.file?(path) && Digest::SHA256.file(path).hexdigest == expected

        raise "Missing or changed chip8 run file #{path}"
      end
    end

    def compare_inputs!(dir, hashes)
      programs = hashes.values.map { |files| files.fetch('program.txt') }
      raise 'Different chip8 programs' unless programs.uniq.one?

      # Only the first line selects the profile-specific C++ binding.
      preloads = ROLES.map do |profile|
        File.open(File.join(dir, profile.to_s, 'load.txt'), 'rb') do |io|
          raise "Invalid L2 preload header for #{profile}" unless io.gets == "T1-L2-1 #{profile}\n"

          Digest::SHA256.hexdigest(io.read)
        end
      end
      raise 'Different chip8 L2 preloads' unless preloads.uniq.one?
    end

    def execute(binary:, profile:, diag:, out_dir:)
      dir = Output.create(out_dir)
      write_program(File.join(dir, 'program.txt'), diag)
      L2::Preload.write(File.join(dir, 'load.txt'), diag, profile: profile)
      hashes = run_hashes(dir, RUN_INPUTS)
      log = File.join(dir, 'run.log')
      executable = File.expand_path(binary)
      ok = system([executable, executable], chdir: dir, out: log, err: [:child, :out])
      raise "#{profile} failed on #{diag.name}, see #{log}\n#{File.readlines(log).last(8).join}" unless ok

      hashes.merge!(run_hashes(dir, RUN_OUTPUTS))
      memory = L2::Preload.readback(File.join(dir, 'readback.txt'), diag)
      stats = check_trace(dir, diag, memory)
      stats['dram'] = check_dram(dir, diag, stats.fetch('cycles'))
      verify_run!(dir, hashes)
      yield hashes.freeze if block_given?
      stats
    end

    def compare(binaries:, diag:, out_dir:)
      dir = Output.create(out_dir)
      hashes = {}
      results = ROLES.to_h do |profile|
        yield "#{diag.name} on #{profile}" if block_given?
        stats = execute(binary: binaries.verified_path(profile), profile: profile,
                        diag: diag, out_dir: File.join(dir, profile.to_s)) { |files| hashes[profile] = files }
        [profile, stats]
      end
      # The first run can change while the second simulator is executing.
      binaries.verify!
      hashes.each { |profile, files| verify_run!(File.join(dir, profile.to_s), files) }
      compare_inputs!(dir, hashes)
      compare_traces(*%w[reference raised].map { |name| File.join(dir, name, 'retire.tsv') })
      # Both profiles dump the same sorted array rows. Checking result
      # bytes and ECC alone would miss a clean line in place of a dirty one.
      readbacks = hashes.values.map { |files| files.fetch('readback.txt') }
      raise "Different chip8 L2 readback on #{diag.name}" unless readbacks.uniq.one?
      raise "Different completion times or observations on #{diag.name}" unless results[:raised] == results[:reference]

      report = { 'build_sha256' => binaries.hashes, 'run_sha256' => hashes,
                 'diagnostic' => diag.metadata, 'observations' => results }
      File.write(File.join(dir, 'comparison.json'), JSON.pretty_generate(report) + "\n")
      results[:raised]
    end
  end
end

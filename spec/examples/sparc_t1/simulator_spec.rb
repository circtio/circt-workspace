# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../examples/sparc_t1/utilities/simulator'

RSpec.describe SparcT1::Simulator do
  let(:witness) { double('program counters', observe: nil, validate!: { 'strands' => 1 }) }
  let(:diag) { image }
  let(:boot_memory) { SparcT1::Diagnostics::Memory.new("@0000000000040020\n0500000003000b77\n") }

  def image(max_cycle: 100, finish_mask: 1)
    double('verified chip8 image', name: 'example', witness: witness, max_cycle: max_cycle,
                                   rtl_timeout: 20, finish_mask: finish_mask,
                                   event_addresses: { 0x122000 => 0x1000122000, 0x122020 => 0x1000122020 },
                                   good_traps: [0x1000122000], bad_traps: [0x1000122020],
                                   forbidden_pcs: [], metadata: { 'fast_boot_pc' => 0x40020 })
  end

  around do |example|
    Dir.mktmpdir do |dir|
      @dir = dir
      File.write(File.join(dir, 'cycles.txt'), "10 2\n")
      @file = File.join(dir, 'retire.tsv')
      File.write(@file, "1\t0\t40020\t40020\n10\t0\t122000\t1000122000\n")
      example.run
    end
  end

  # Exercise real process launching and receipt publication cheaply, including
  # an executable replaced while the other half of the pair is still running.
  def comparison_fixture
    dir = File.join(@dir, 'local build')
    FileUtils.mkdir_p(File.join(dir, 'reference/chip8'))
    File.write(File.join(dir, 'reference/chip8/top.v'), 'source')
    FileUtils.mkdir_p(File.join(dir, 'export'))
    %w[fir mlir sv].each { |ext| File.write(File.join(dir, "export/OpenSPARCT1.#{ext}"), ext) }
    %w[reference raised].each do |role|
      path = File.join(dir, role, 'VT1')
      FileUtils.mkdir_p(File.dirname(path))
      File.write(path, <<~SCRIPT)
        #!/bin/sh
        set -eu
        echo #{role}
        echo '10 2' > cycles.txt
        printf '1\\t0\\t40020\\t40020\\n10\\t0\\t122000\\t1000122000\\n' > retire.tsv
        printf '1\\t0\\t40020\\n' > dram.tsv
        echo T1-L2-READBACK-1 > readback.txt
      SCRIPT
      yield role, path if block_given?
      File.chmod(0o700, path)
    end
    allow(diag).to receive(:memory).and_return(boot_memory)
    allow(diag).to receive(:expected_bytes).and_return({})
    allow(diag).to receive(:validate!)
    inputs = { 'ruby' => '1' * 64, 'harness' => '2' * 64 }
    described_class.record_build(dir, inputs, described_class.artifacts(dir))
  end

  it 'executes each verified file by its exact path, including spaces' do
    build = comparison_fixture
    out = File.join(@dir, 'result')
    described_class.compare(binaries: build, diag: diag, out_dir: out)
    report = JSON.parse(File.read(File.join(out, 'comparison.json')))
    expect(report.fetch('build_sha256')).to eq(build.hashes)
    %w[reference raised].each do |role|
      expect(File.read(File.join(out, role, 'run.log'))).to eq("#{role}\n")
      files = %w[program.txt load.txt cycles.txt readback.txt retire.tsv dram.tsv]
      expect(report.fetch('run_sha256').fetch(role)).to eq(
        files.to_h { |name| [name, Digest::SHA256.file(File.join(out, role, name)).hexdigest] }
      )
    end
  end

  %w[program.txt load.txt cycles.txt readback.txt retire.tsv dram.tsv].each do |name|
    it "does not publish a receipt if reference #{name} changes before the second run" do
      build = comparison_fixture
      out = File.join(@dir, 'result')
      expect do
        described_class.compare(binaries: build, diag: diag, out_dir: out) do |stage|
          File.truncate(File.join(out, 'reference', name), 0) if stage.end_with?('raised')
        end
      end.to raise_error(/changed.*#{Regexp.escape(name)}/)
      expect(File).not_to exist(File.join(out, 'comparison.json'))
    end
  end

  %w[program.txt load.txt].each do |name|
    it "rejects a process that changes its #{name} despite matching observations" do
      build = comparison_fixture do |role, path|
        File.open(path, 'a') { |io| io.puts ": > #{name}" } if role == 'raised'
      end
      out = File.join(@dir, 'result')
      expect do
        described_class.compare(binaries: build, diag: diag, out_dir: out)
      end.to raise_error(/changed.*#{Regexp.escape(name)}/)
      expect(File).not_to exist(File.join(out, 'comparison.json'))
    end
  end

  it 'requires the same program for both runs even when observations agree' do
    build = comparison_fixture
    allow(described_class).to receive(:write_program).and_wrap_original do |writer, path, image|
      writer.call(path, image)
      File.open(path, 'a') { |io| io.puts 'event 1234' } if path.end_with?('/raised/program.txt')
    end
    out = File.join(@dir, 'result')
    expect do
      described_class.compare(binaries: build, diag: diag, out_dir: out)
    end.to raise_error(/Different.*program/)
    expect(File).not_to exist(File.join(out, 'comparison.json'))
  end

  it 'permits only the profile name to differ in the two L2 preload files' do
    build = comparison_fixture
    allow(SparcT1::L2::Preload).to receive(:write).and_wrap_original do |writer, path, image, profile:|
      writer.call(path, image, profile: profile)
      File.open(path, 'a') { |io| io.puts 'unexpected row' } if profile == :raised
    end
    out = File.join(@dir, 'result')
    expect do
      described_class.compare(binaries: build, diag: diag, out_dir: out)
    end.to raise_error(/Different.*preload/)
    expect(File).not_to exist(File.join(out, 'comparison.json'))
  end

  it 'rejects a lost L2 dirty bit even when bytes match and parity checks pass' do
    pa = 0x40020
    cache = SparcT1::L2.warm(boot_memory)
    build = comparison_fixture do |role, path|
      File.open(path, 'a') do |script|
        script.puts "cat >> readback.txt <<'ROWS'"
        SparcT1::L2.witnesses([pa]).sort.each do |name, entry|
          entry[:rows].each_key do |row|
            value = cache.dig(name, :rows, row) || 0
            # Set dirty and its parity in the reference only (bank 0, set 0, way 0).
            value |= 1 | (1 << 48) if role == 'reference' && name == 'sctag0.subarray_8.inq_ary'
            script.printf("%s %d %0*x\n", name, row, entry[:width] / 4, value)
          end
        end
        script.puts 'ROWS'
      end
    end
    allow(diag).to receive(:expected_bytes).and_return(pa => boot_memory.fetch(pa))
    expect(diag).to receive(:validate!).twice.with(hash_including(memory: diag.expected_bytes))
    out = File.join(@dir, 'result')
    expect do
      described_class.compare(binaries: build, diag: diag, out_dir: out)
    end.to raise_error(/Different.*L2 readback/)
    expect(File).not_to exist(File.join(out, 'comparison.json'))
  end

  it 'rejects the reference preload header on the raised process' do
    build = comparison_fixture
    allow(SparcT1::L2::Preload).to receive(:write).and_wrap_original do |writer, path, image, **|
      writer.call(path, image, profile: :reference)
    end
    out = File.join(@dir, 'result')
    expect do
      described_class.compare(binaries: build, diag: diag, out_dir: out)
    end.to raise_error(/preload header for raised/)
    expect(File).not_to exist(File.join(out, 'comparison.json'))
  end

  it 'rechecks the candidate before running it when a build changes during a replay' do
    build = comparison_fixture
    out = File.join(@dir, 'result')
    expect do
      described_class.compare(binaries: build, diag: diag, out_dir: out) do |stage|
        File.open(build.paths[:raised], 'a') { |file| file.puts '# changed' } if stage.end_with?('raised')
      end
    end.to raise_error(/changed binary/)
    expect(File).not_to exist(File.join(out, 'raised/run.log'))
    expect(File).not_to exist(File.join(out, 'comparison.json'))
  end

  it 'does not publish a receipt when an earlier executable changes during the second run' do
    build = comparison_fixture
    out = File.join(@dir, 'result')
    expect do
      described_class.compare(binaries: build, diag: diag, out_dir: out) do |stage|
        File.open(build.paths[:reference], 'a') { |file| file.puts '# changed' } if stage.end_with?('raised')
      end
    end.to raise_error(/changed binary/)
    expect(File).not_to exist(File.join(out, 'comparison.json'))
  end

  it 'requires an explicit nonempty set of known diagnostics before creating a replay directory' do
    out = File.join(@dir, 'result')
    known = SparcT1::Diagnostics::PROFILES.keys.first
    [[], [known, known], ['../elsewhere']].each do |names|
      expect { described_class.replay(binaries: nil, names: names, out_dir: out) }.to raise_error(ArgumentError, /diagnostic/)
      expect(File).not_to exist(out)
    end
  end

  it 'assembles every requested image before starting a cold chip build' do
    out = File.join(@dir, 'cold')
    first, last = SparcT1::Diagnostics::DEFAULTS
    expect(SparcT1::Diagnostics).to receive(:build).with(first, out_dir: end_with('red_pcr_pic-image')).and_return(diag)
    expect(SparcT1::Diagnostics).to receive(:build).with(last, out_dir: end_with('tso_fs8cvs-image')).and_raise('Midas failed')
    expect(described_class).not_to receive(:build)
    expect do
      described_class.build_and_compare(names: [first, last], out_dir: out)
    end.to raise_error('Midas failed')
    expect(File).not_to exist(File.join(out, 'build'))
  end

  it 'shares a single cold build across the selected targets, in the requested order' do
    out = File.join(@dir, 'cold')
    names = SparcT1::Diagnostics::DEFAULTS.reverse
    allow(SparcT1::Diagnostics).to receive(:build) { |name, **| name }
    expect(described_class).to receive(:build).once.with(out_dir: File.join(out, 'build'),
                                                        input_dir: @dir, jobs: 3).and_return(:pair)
    names.each do |name|
      run = File.join(out, 'runs', name.split(':').first)
      expect(described_class).to receive(:compare).with(binaries: :pair, diag: name, out_dir: run).ordered.and_return(:pass)
    end
    result = described_class.build_and_compare(names: names, out_dir: out, input_dir: @dir, jobs: 3)
    expect(result).to eq(names.to_h { |name| [name, :pass] })
  end

  it 'protects the Sun tree when calling the Ruby API directly' do
    stub_const('SparcT1::Output::REFERENCE', @dir)
    out = File.join(@dir, 'result')
    expect { described_class.compare(binaries: nil, diag: diag, out_dir: out) }.to raise_error(ArgumentError, /outside/)
    expect do
      described_class.execute(binary: '', profile: :reference, diag: diag, out_dir: out)
    end.to raise_error(ArgumentError, /outside/)
    expect(File).not_to exist(out)
  end

  it 'packs complete DRAM lines independently of the sparse SSI boot ROM' do
    memory = SparcT1::Diagnostics::Memory.new(<<~IMAGE)
      @0000000000040020
      0500000003000b77 8410a00082106230
      @000000fff0000040
      0001020304050607
    IMAGE
    allow(diag).to receive(:memory).and_return(memory)
    path = File.join(@dir, 'program.txt')
    described_class.write_program(path, diag)
    commands = File.readlines(path, chomp: true)
    expect(commands.first).to eq('T1-PROGRAM-2 100 20 1')
    expect(commands.grep(/^dram /)).to eq(["dram 40000 #{'00' * 32}0500000003000b778410a00082106230#{'00' * 16}"])
    expect(commands.grep(/^ssi /)).to eq(8.times.map { |i| format('ssi %x %02x', 0xfff0000040 + i, i) })
  end

  it 'requires a reset vector request in the L2 log and rejects unwarmed addresses or a broken trace' do
    memory = SparcT1::Diagnostics::Memory.new("@0000000000040020\n0500000003000b77\n")
    allow(diag).to receive(:memory).and_return(memory)
    path = File.join(@dir, 'dram.tsv')
    ok = "1\t0\t40020\n"
    File.write(path, ok)
    expect(described_class.check_dram(@dir, diag, 10)).to include('requests' => 1)
    ['', "1\t0\t40000\n", "11\t0\t40020\n", "1\t1\t40020\n", ok * 2,
     ok + "2\t0\t48020\n", ok + "2\t0\t40023\n", ok + 'truncated'].each do |bad|
      File.write(path, bad)
      expect { described_class.check_dram(@dir, diag, 10) }.to raise_error(ArgumentError, /DRAM/)
    end
  end

  it 'requires the first DRAM read no later than the first writeback' do
    memory = SparcT1::Diagnostics::Memory.new("@0000000000040020\n0500000003000b77\n")
    allow(diag).to receive(:memory).and_return(memory)
    File.write(File.join(@dir, 'dram.tsv'), "2\t0\t40020\n")
    expect { described_class.check_dram(@dir, diag, 10) }.to raise_error(ArgumentError, /DRAM.*writeback/)
  end

  it 'checks trap symbols using their physical addresses and preserves virtual PCs for comparison' do
    expect(diag).to receive(:validate!).with(
      traps: [{ cycle: 10, strand: 0, pc: 0x1000122000 }], memory: {}, cycles: 10
    )
    expect(witness).to receive(:observe).with(strand: 0, va: 0x40020, pa: 0x40020).ordered
    expect(witness).to receive(:observe).with(strand: 0, va: 0x122000, pa: 0x1000122000).ordered
    expect(witness).to receive(:validate!).ordered.and_return('strands' => 1)
    stats = described_class.check_trace(@dir, diag, {})
    expect(stats).to include('cycles' => 10, 'retired' => 2, 'strands' => [0], 'program' => { 'strands' => 1 })
    expect(stats.fetch('sha256')).to eq(Digest::SHA256.file(@file).hexdigest)
  end

  it 'rejects counts padded past the completion trap even if the W-stage log is intact' do
    allow(diag).to receive(:validate!)
    File.write(File.join(@dir, 'cycles.txt'), "11 2\n")
    expect { described_class.check_trace(@dir, diag, {}) }.to raise_error(ArgumentError, /completion cycle/)
  end

  it 'allows progress at the timeout boundary but rejects a later first or subsequent writeback' do
    File.write(File.join(@dir, 'cycles.txt'), "40 2\n")
    allow(diag).to receive(:validate!)
    File.write(@file, "20\t0\t40020\t40020\n40\t0\t122000\t1000122000\n")
    expect(described_class.check_trace(@dir, diag, {})).to include('cycles' => 40)
    [21, 19].each do |first|
      File.write(@file, "#{first}\t0\t40020\t40020\n40\t0\t122000\t1000122000\n")
      expect { described_class.check_trace(@dir, diag, {}) }.to raise_error(ArgumentError, /rtl_timeout/)
    end
  end

  it 'times out an active strand even while another core retires, and checks global progress during drain' do
    # Strands 0 and 4 reach good traps at 41 and 42. Progress every 20
    # cycles suffices through the 128-cycle drain ending at cycle 170.
    pair = image(max_cycle: 200, finish_mask: 0x11)
    allow(pair).to receive(:validate!)
    rows = [[1, 0, '40020', '40020'], [21, 0, '40024', '40024'], [22, 4, '40020', '40020'],
            [41, 0, '122000', '1000122000'], [42, 4, '122000', '1000122000']]
    [4, 8, 12, 16, 0].each_with_index do |offset, i|
      rows << [62 + i * 20, 4, (0x122000 + offset).to_s(16), (0x1000122000 + offset).to_s(16)]
    end
    rows << [150, 0, '122004', '1000122004']
    File.write(File.join(@dir, 'cycles.txt'), "170 #{rows.size}\n")
    trace = rows.map { |row| row.join("\t") + "\n" }.join
    File.write(@file, trace)
    expect(described_class.check_trace(@dir, pair, {})).to include('cycles' => 170)

    File.write(@file, trace.sub("22\t4", "21\t4"))
    expect { described_class.check_trace(@dir, pair, {}) }.to raise_error(ArgumentError, /rtl_timeout.*strand 4/)
    File.write(@file, trace.sub("150\t0", "149\t0"))
    expect { described_class.check_trace(@dir, pair, {}) }.to raise_error(ArgumentError, /rtl_timeout/)
  end

  it 'rejects missing, malformed, out-of-order or duplicate retirements and the wrong reset vector' do
    ["1\t0\t40020\t40020\n10\t0\t122000\t122000\n", "", "1\t0\t40020\t40020\n", "2\t0\t40020\t40020\n1\t0\t122000\t1000122000\n", "1\t0\t40020\t40020\n1\t3\t122000\t1000122000\n",
     "1\t0\t40020\t40020\n11\t0\t122000\t1000122000\n", "1\t0\t40020\t40020\n2\t32\t122000\t1000122000\n",
     "1\t0\t40020\t40020\n10\t0\t122000\t1000122000", "1\t0\t40024\t40024\n10\t0\t122000\t1000122000\n"].each do |corrupt|
      File.write(@file, corrupt)
      expect { described_class.check_trace(@dir, diag, {}) }.to raise_error(ArgumentError, /trace|boot/)
    end
  end

  it 'locates a single different non-trap instruction even with identical completion counts' do
    copy = File.join(@dir, 'candidate.tsv')
    FileUtils.cp(@file, copy)
    expect(described_class.compare_traces(@file, copy)).to be(true)
    File.write(copy, "1\t0\t40024\t40024\n10\t0\t122000\t1000122000\n")
    expect { described_class.compare_traces(@file, copy) }.to raise_error(/retirement 1.*40020.*40024/)
    File.write(copy, "1\t0\t40020\t40020\n")
    expect { described_class.compare_traces(@file, copy) }.to raise_error(/retirement 2/)
    expect { described_class.compare_traces(copy, @file) }.to raise_error(/retirement 2/)
  end
end

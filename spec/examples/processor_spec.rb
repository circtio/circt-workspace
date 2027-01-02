# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'rbconfig'
require_relative '../../examples/common/processor/runner'
require_relative '../../examples/sparc_t2/utilities/source'
require_relative '../../examples/a2o/utilities/source'
require_relative '../../examples/boom/utilities/source'
require_relative '../../examples/nvdla/utilities/source'

RSpec.describe Processor::Runner do
  around do |example|
    Dir.mktmpdir do |tmp|
      @tmp = tmp
      example.run
    end
  end

  def runner(project = A2O)
    described_class.new(project)
  end

  def fails_with(argv, message, project = A2O)
    expect do
      expect { runner(project).main(argv) }.to raise_error(SystemExit) { |e| expect(e.status).to eq(1) }
    end.to output(message).to_stderr
  end

  [A2O, Boom, NVDLA, SparcT2].each do |project|
    it "matches the standalone Ruby #{project::COMMAND} demo in the full SDK" do
      bin = File.join(project::ROOT, 'bin', project::COMMAND)
      env = { 'PATH' => '/nonexistent', 'CIRCT_GRAPH_LIBRARY' => '/nonexistent', 'RHDL_MINIMAL_RUNTIME' => nil,
              'RUBYOPT' => nil, 'RUBYLIB' => nil }
      out, err, status = Open3.capture3(env, RbConfig.ruby, '--disable-gems', bin, 'demo')
      expect(status).to be_success, err
      expect(out).not_to be_empty
      expect { runner(project).main(%w[demo]) }.to output(out).to_stdout
    end
  end

  it 'binds the processor FIRRTL and Verilog to the actual typed Ruby export' do
    hardware = Processor::Hardware.new(A2O)
    rtl = hardware.export(@tmp)
    expect(File.open(File.join(@tmp, "#{A2O::BLOCK}.fir"), &:readline)).to start_with('FIRRTL version 7.')
    receipt = JSON.parse(File.read(File.join(@tmp, 'provenance.json')))
    expect(receipt).to include('design' => A2O::BLOCK, 'frontend' => 'ruby',
                               'construction' => 'circt.construction.v2', 'lowering' => 'firrtl')
    expect(receipt.fetch('rtl')).to eq([rtl, rtl.sub(/\.sv$/, '.fir')].to_h do |path|
      [File.basename(path), Digest::SHA256.file(path).hexdigest]
    end)
  end

  it 'refuses to export an old or mixed processor hierarchy' do
    hardware = Processor::Hardware.new(A2O)
    compiler = double
    design = double(executable!: true, source_map: { 'old' => :generated },
                    provenance: { 'frontend' => 'ruby', 'lowering' => 'firrtl' })
    allow(hardware).to receive(:component).and_return(compiler)
    expect(compiler).to receive(:to_circt_design).with(top_name: A2O::BLOCK, fresh: true).twice.and_return(design)
    expect { hardware.export(@tmp) }.to raise_error(/typed Ruby/)
    design.provenance['construction'] = 'circt.construction.v2'
    design.source_map['child'] = :source
    expect { hardware.export(@tmp) }.to raise_error(/typed Ruby/)
    expect(Dir.empty?(@tmp)).to be(true)
  end

  it 'reports the first timing difference even if both traces have the right result' do
    expected = ['PICK 400 1', 'TRACE 420 W 0 1000 f', 'TRACE 453 W 0 1040 10', 'DONE 453 1 0']
    late = expected.dup
    late[1] = 'TRACE 421 W 0 1000 f'
    [expected, late].each { |events| SparcT2.validate(events, 5, 1) }
    expect { Processor::Simulation.compare_events!('one', expected, late) }
      .to raise_error(/one differs at event 2: .*420.*421/)
    expect { Processor::Simulation.compare_events!('one', expected, expected.take(3)) }
      .to raise_error(/event 4: .*DONE.*nil/)
    expect { Processor::Simulation.compare_events!('one', expected, expected) }.not_to raise_error
  end

  it 'gives the exact checkout command when a reference is missing' do
    board = Module.new
    board.const_set(:ROOT, File.join(@tmp, 'example'))
    board.const_set(:BLOCK, 'Unit')
    expect { Processor::Hardware.new(board).snapshot(File.join(@tmp, 'src')) }
      .to raise_error(/git submodule update --init --depth 1 -- examples\/example\/reference/)
  end

  it 'refuses to mix generated outputs with inputs or a previous run' do
    fails_with(%w[compare], /Specify --out/)
    fails_with(%w[check --out x], /does not write/)
    fails_with(%w[compare --jobs 0], /positive/)
    link = File.join(@tmp, 'src')
    File.symlink(File.join(A2O::ROOT, 'raised'), link)
    fails_with(['import', '--out', File.join(link, 'fresh')], /Build outside/)
    fails_with(['run', '--out', @tmp], /new or empty/)
    expect(Dir.children(@tmp)).to eq(['src'])
  end

  it 'accepts a separate Ruby input tree for editing and rejects missing inputs' do
    fails_with(['demo', '--input', File.join(@tmp, 'missing')], /Ruby input directory/)
    fails_with(['verify', '--input', @tmp], /does not take/)
    copy = File.join(@tmp, 'copy')
    FileUtils.cp_r(File.join(A2O::ROOT, 'raised'), copy)
    expect { runner.main(['demo', '--input', copy]) }.to output(/Dispatch mask/).to_stdout
    fails_with(['export', '--input', copy, '--out', File.join(copy, 'out')], /Build outside/)
  end

  it 'keeps whole-system builds separate from standalone unit demos' do
    [SparcT2, A2O, Boom, NVDLA].each do |board|
      fails_with(%w[demo --system], /does not take --system/, board)
      fails_with(%w[run --system], /does not take --system/, board)
      hardware = Processor::Hardware.new(board, system: true)
      expect(hardware.top).to eq(board::System::TOP)
      expect(hardware.raised).to eq(File.join(board::ROOT, 'system'))
      expect(Processor::Hardware.new(board).top).to eq(board::BLOCK)
    end
    fails_with(['demo', '--input', File.join(Boom::ROOT, 'raised')], /Expected A2oTags/)
  end

  describe 'replaying a trusted processor comparison' do
    let(:build) { File.join(@tmp, 'build') }
    let(:logs) { File.join(@tmp, 'output') }
    let(:replay) { ['replay', '--build', build, '--out', logs] }
    let(:summary) { File.join(build, 'summary.json') }

    before do
      stub_const('SparcT2::CASES', { 'one' => [5, 1] })
      hashes = %w[reference ruby].to_h do |role|
        FileUtils.mkdir_p(File.join(build, role))
        path = File.join(build, role, 'Vt2')
        File.write(path, <<~SH)
          #!/bin/sh
          # #{role}
          test "$1" = 5 && test "$2" = 1 || exit 2
          echo 'PICK 400 1'
          echo 'TRACE 420 W 0 1000 f'
          echo 'TRACE 453 W 0 1040 10'
          echo 'DONE 453 1 0'
        SH
        File.chmod(0o700, path)
        [role, Digest::SHA256.file(path).hexdigest]
      end
      File.write(summary, JSON.generate({
        processor: 'sparc-t2', top: 't2', revision: SparcT2::REVISION,
        harness_sha256: Digest::SHA256.file(File.join(SparcT2::ROOT, 'simulation/main.cpp')).hexdigest,
        substitution: { mode: 'system', block: 't2' }, binary_sha256: hashes,
        runs: { one: { arguments: [5, 1], events: 4, done: 'DONE 453 1 0',
                       trace_sha256: Digest::SHA256.hexdigest("PICK 400 1\nTRACE 420 W 0 1000 f\nTRACE 453 W 0 1040 10\nDONE 453 1 0\n") } }
      }))
    end

    it 'runs exactly the selected binaries without compilation or a vendor checkout' do
      expect { runner(SparcT2).main(replay) }.to output(/one: 4 matching events/).to_stdout
      report = JSON.parse(File.read(File.join(logs, 'summary.json')))
      expect(report.dig('runs', 'one', 'events')).to eq(4)
      expect(report['binary_sha256']).to eq(JSON.parse(File.read(summary))['binary_sha256'])
      expect(File.read(File.join(logs, 'ruby/one.log'))).to eq(File.read(File.join(logs, 'reference/one.log')))
      expect(Dir.glob('**/*.log', base: build)).to be_empty
    end

    it 'requires a matching processor, both unmodified binaries and separate output' do
      fails_with(replay.dup, /different processor/, A2O)
      fails_with(['replay', '--build', build, '--out', File.join(build, 'runs')], /Build outside/, SparcT2)
      File.open(File.join(build, 'ruby/Vt2'), 'a') { |file| file.puts '# changed' }
      fails_with(replay.dup, /changed.*ruby/i, SparcT2)
      expect(Dir.glob('**/*.log', base: logs)).to be_empty
    end

    it 'does not treat a single reference run as a comparison' do
      File.write(summary, JSON.generate(JSON.parse(File.read(summary)).except('substitution')))
      fails_with(replay, /comparison/, SparcT2)
    end

    it 'rejects an incomplete comparison before starting either executable' do
      File.write(summary, JSON.generate(JSON.parse(File.read(summary)).except('runs')))
      fails_with(replay, /missing.*runs/i, SparcT2)
      expect(Dir.glob('**/*.log', base: logs)).to be_empty
    end

    it 'checks the saved trace as well as agreement between the two binaries' do
      record = JSON.parse(File.read(summary))
      record['runs']['one']['trace_sha256'] = 'b' * 64
      File.write(summary, JSON.generate(record))
      fails_with(replay, /differs from the original comparison/, SparcT2)
      expect(File.exist?(File.join(logs, 'summary.json'))).to be(false)
    end

    it 'rejects unrelated options and missing builds' do
      fails_with(%w[replay], /requires --build/)
      fails_with(%w[compare --build x], /does not take --build/)
      fails_with(%w[demo --sweep], /does not take --sweep/)
      fails_with(replay + %w[--system], /does not take --system/)
      fails_with(replay + %w[--jobs 3], /does not take --jobs/)
      fails_with(['replay', '--build', File.join(@tmp, 'missing'), '--out', logs], /Missing build directory/)
    end
  end

  it 'includes each default program exactly once in the extended inputs' do
    { SparcT2 => 126, A2O => 63, Boom => 144, NVDLA => 22 }.each do |project, count|
      expect(project::SWEEP.uniq.size).to eq(count)
      expect(project::SWEEP.size).to eq(count)
      expect(project::SWEEP).to include(*project::CASES.values)
    end
  end

  [SparcT2, A2O, Boom, NVDLA].each do |board|
    it "ships the complete #{board::System::TOP} module inventory for the pinned revision" do
      require 'circt/raise'
      tree = Processor::Hardware.new(board, system: true).raised
      inventory = JSON.parse(File.read(File.join(tree, 'hierarchy.json')))
      expect(inventory).to include('revision' => board::REVISION, 'top' => board::System::TOP,
                                   'modules' => board::System::COUNT)
      names = inventory.fetch('modules_by_source').values.flatten
      expect(names.uniq.size).to eq(board::System::COUNT)
      expect(names).to include(board::System::TOP, *board::System::REQUIRED)
      expect(Dir.glob('**/*.rb', base: tree).sort).to eq(names.map { |n| "#{CIRCT::Raise.underscore(n)}.rb" }.sort)
    end
  end

  it 'runs an edited dependency from --input without changing the original instance' do
    copy = File.join(@tmp, 'copy')
    FileUtils.cp_r(File.join(A2O::ROOT, 'raised'), copy)
    path = File.join(copy, 'tri_agecmp.rb')
    File.write(path, File.read(path).sub('a_gte_b <= (~a_lt_b)', 'a_gte_b <= a_lt_b'))
    original = Processor::Hardware.new(A2O).component.new
    edited = Processor::Hardware.new(A2O, input: copy).component.new
    expect(A2O.tags(edited, 5, 2, 3)).to eq([7, 4, 0])
    expect(A2O.tags(original, 5, 2, 3)).to eq([7, 4, 1])
  end
end

# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../lib/rhdl/cli/tasks/ao486_task'
require 'json'
require 'tmpdir'

RSpec.describe RHDL::CLI::Tasks::AO486Task do
  FakeImportResult = Struct.new(:success?, :files_written, :output_dir, :workspace, :diagnostics,
                                :metadata, keyword_init: true)

  class FakeImporter
    DEFAULT_SOURCE_PATH = '/tmp/source.v'
    DEFAULT_TOP = 'ao486'

    class << self
      attr_accessor :last_init_kwargs, :next_result
    end

    def initialize(**kwargs)
      self.class.last_init_kwargs = kwargs
    end

    def run
      self.class.next_result
    end
  end

  class FakeHeadlessRunner
    class << self
      attr_accessor :last_init_kwargs, :instance
    end

    attr_reader :calls

    def initialize(**kwargs)
      self.class.last_init_kwargs = kwargs
      @calls = []
      self.class.instance = self
    end

    def load_bios
      @calls << :load_bios
    end

    def load_dos(**kwargs)
      @calls << [:load_dos, kwargs]
    end

    def dos_disk2_path
      '/fake/dos_disk2.img'
    end

    def hdd_path
      '/fake/hdd.img'
    end

    def load_hdd(**kwargs)
      @calls << [:load_hdd, kwargs]
    end

    def swap_dos(slot)
      @calls << [:swap_dos, slot]
    end

    def run
      @calls << :run
      :runner_state
    end
  end

  before do
    FakeImporter.last_init_kwargs = nil
    FakeImporter.next_result = nil
    FakeHeadlessRunner.last_init_kwargs = nil
    FakeHeadlessRunner.instance = nil
  end

  it 'ignores an interim AUTOEXEC prompt in an unlimited headless run' do
    output = StringIO.new
    prompt = 'A:\>_'
    temporary = "A:\\>ECHO ON\n#{prompt}"
    ready = "Startup complete\n#{prompt}"
    screen = nil
    runner = double('runner', close: true)
    allow(runner).to receive(:shell_prompt_display) { screen&.end_with?(prompt) ? screen : nil }
    allow(runner).to receive(:render_display) { screen }
    allow(runner).to receive(:run) do |&publish|
      [temporary, 'Loading...', 'Loading...', ready, ready, ready].each do |frame|
        screen = frame
        publish.call(shell_prompt_detected: true)
      end
    end
    task = described_class.new(action: :run, headless: true, output: output,
                               headless_runner_class: double('runner class', new: runner))
    task.run
    expect(output.string).to eq("#{ready}\n")
  end

  it 'prints a visible prompt after a single explicitly bounded headless run' do
    output = StringIO.new
    runner = double('runner', close: true, render_display: 'A:\>')
    allow(runner).to receive(:run).once.and_yield(shell_prompt_detected: true)
    task = described_class.new(action: :run, headless: true, cycles: 1_000, output: output,
                               headless_runner_class: double('runner class', new: runner))
    task.run
    expect(output.string).to eq("A:\\>\n")
  end

  it 'prints the guest display once when headless DOS reaches its prompt' do
    output = StringIO.new
    runner = double('runner', load_bios: true, load_dos: true, shell_prompt_display: 'A:\>',
                    render_display: 'A:\>', close: true)
    klass = double('runner class', new: runner)
    allow(runner).to receive(:run).and_yield(shell_prompt_detected: false)
                                  .and_yield(shell_prompt_detected: true)
                                  .and_yield(shell_prompt_detected: true)
                                  .and_return(:done)
    task = described_class.new(action: :run, headless: true, bios: true, dos: true,
                               headless_runner_class: klass, output: output)
    expect(task.run).to eq(:done)
    expect(output.string.lines.map(&:chomp)).to eq(['A:\>'])
    expect(runner).to have_received(:close).once
  end

  it 'runs default action through the AO486 headless runner surface using the DOS 6.22 default only' do
    task = described_class.new(
      action: :run,
      mode: :verilator,
      sim: :compile,
      bios: true,
      dos: true,
      debug: true,
      speed: 12_345,
      headless: true,
      cycles: 678,
      headless_runner_class: FakeHeadlessRunner
    )

    expect(task.run).to eq(:runner_state)
    expect(FakeHeadlessRunner.last_init_kwargs).to include(
      mode: :verilator,
      sim: :compile,
      debug: true,
      speed: 12_345,
      headless: true,
      cycles: 678
    )
    expect(FakeHeadlessRunner.instance.calls).to eq([
      :load_bios,
      [:load_dos, {}],
      :run
    ])
  end

  it 'loads the default hard disk image when DOS boot is requested with explicit hdd support' do
    task = described_class.new(
      action: :run,
      dos: true,
      hdd: true,
      headless_runner_class: FakeHeadlessRunner
    )

    task.run

    expect(FakeHeadlessRunner.instance.calls).to eq([
      [:load_dos, {}],
      [:load_hdd, { path: '/fake/hdd.img' }],
      :run
    ])
  end

  it 'does not load optional software artifacts unless requested' do
    task = described_class.new(
      action: :run,
      headless_runner_class: FakeHeadlessRunner
    )

    task.run
    expect(FakeHeadlessRunner.last_init_kwargs).to include(
      mode: described_class::DEFAULT_RUN_MODE,
      sim: described_class::DEFAULT_RUN_SIM,
      debug: false,
      headless: false
    )
    expect(FakeHeadlessRunner.instance.calls).to eq([:run])
  end

  it 'loads custom DOS disk1 and disk2 paths into separate runner slots for default run mode' do
    task = described_class.new(
      action: :run,
      dos_disk1: '/tmp/msdos622_boot.img',
      dos_disk2: '/tmp/msdos622_boot_copy.img',
      headless_runner_class: FakeHeadlessRunner
    )

    task.run

    expect(FakeHeadlessRunner.instance.calls).to eq(
      [
        [:load_dos, { path: '/tmp/msdos622_boot.img', slot: 0, activate: true }],
        [:load_dos, { path: '/tmp/msdos622_boot_copy.img', slot: 1, activate: false }],
        :run
      ]
    )
  end

  it 'imports a complete source project and exports its provenance without a stub strategy' do
    metadata = { 'top' => 'ao486', 'modules' => { 'ao486' => { 'configuration' => 'fixed' } } }
    FakeImporter.next_result = FakeImportResult.new(
      success?: true, output_dir: '/tmp/out', files_written: ['ao486.rb'], diagnostics: [], metadata: metadata
    )
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'metadata.json')
      task = described_class.new(action: :import, output_dir: '/tmp/out', importer_class: FakeImporter, report: path)
      expect { task.run }.to output(/AO486 import success=true files=1/).to_stdout
      expect(FakeImporter.last_init_kwargs).to include(
        source_path: FakeImporter::DEFAULT_SOURCE_PATH, top: 'ao486', output_dir: '/tmp/out'
      )
      expect(FakeImporter.last_init_kwargs.keys).not_to include(:import_strategy, :fallback_to_stubbed, :strict)
      expect(JSON.parse(File.read(path))).to eq(metadata)
    end
  end

  it 'requires output_dir for import action' do
    task = described_class.new(action: :import, importer_class: FakeImporter)
    expect { task.run }.to raise_error(ArgumentError, /AO486 import requires output_dir/)
  end

  it 'rejects symlinks and generated modules as explicit report paths, including directory aliases' do
    Dir.mktmpdir do |root|
      dir = File.join(root, 'generated')
      aliased = File.join(root, 'alias')
      Dir.mkdir(dir)
      File.symlink(dir, aliased)
      file = File.join(dir, 'cpu.rb')
      link = File.join(dir, 'report.json')
      File.write(file, '# Ruby CPU')
      File.symlink(file, link)
      FakeImporter.next_result = FakeImportResult.new(
        success?: true, files_written: [file], output_dir: dir, metadata: {}, diagnostics: []
      )
      [file, link, File.join(aliased, 'cpu.rb')].each do |path|
        task = described_class.new(action: :import, output_dir: dir, importer_class: FakeImporter, report: path)
        expect { task.run }.to raise_error(ArgumentError, /report/)
        expect(File.read(file)).to eq('# Ruby CPU')
        expect(File.symlink?(link)).to be(true)
      end
    end
  end

  %w[system.v dpram.sv].each do |name|
    it "protects the input #{name} from a report path through a directory alias" do
      Dir.mktmpdir do |dir|
        rtl = File.join(dir, 'rtl')
        aliased = File.join(dir, 'alias')
        Dir.mkdir(rtl)
        File.symlink(rtl, aliased)
        source = File.join(rtl, 'system.v')
        model = File.join(rtl, 'dpram.sv')
        File.write(source, 'module system; endmodule')
        File.write(model, 'module dpram; endmodule')
        FakeImporter.next_result = FakeImportResult.new(
          success?: true, files_written: ['system.rb'], output_dir: dir, metadata: {}, diagnostics: []
        )
        task = described_class.new(action: :import, output_dir: dir, importer_class: FakeImporter,
                                   top: 'system', source_path: source, models: { 'dpram' => model },
                                   report: File.join(aliased, name))
        expect { task.run }.to raise_error(ArgumentError, /report destination/)
        expect(File.read(source)).to eq('module system; endmodule')
        expect(File.read(model)).to eq('module dpram; endmodule')
      end
    end
  end

  it 'does not publish a success report on an incomplete import' do
    FakeImporter.next_result = FakeImportResult.new(
      success?: false, files_written: [], diagnostics: ['unbound model'], metadata: {}
    )
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'metadata.json')
      task = described_class.new(action: :import, output_dir: dir, importer_class: FakeImporter, report: path)
      expect { task.run }.to raise_error(RuntimeError, /AO486 import failed.*unbound model/m)
      expect(File.exist?(path)).to be(false)
    end
  end

  it 'runs parity action with parity spec' do
    captured = nil
    task = described_class.new(
      action: :parity,
      spec_runner: lambda { |cmd|
        captured = cmd
        true
      }
    )

    task.run
    joined = captured.join(' ')
    expect(joined).to include('spec/examples/ao486/import/parity_spec.rb')
  end

  it 'runs verify action with importer/parity/import-path specs' do
    captured = nil
    task = described_class.new(
      action: :verify,
      spec_runner: lambda { |cmd|
        captured = cmd
        true
      }
    )

    task.run
    joined = captured.join(' ')
    expect(joined).to include('spec/examples/ao486/import/cpu_importer_spec.rb')
    expect(joined).to include('spec/examples/ao486/import/parity_spec.rb')
    expect(joined).to include('spec/rhdl/import/import_paths_spec.rb')
  end

  it 'raises for unknown action' do
    task = described_class.new(action: :unknown)
    expect { task.run }.to raise_error(ArgumentError, /Unknown AO486 action/)
  end
end

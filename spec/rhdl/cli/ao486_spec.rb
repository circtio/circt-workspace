# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'rbconfig'
require 'fileutils'
require 'tmpdir'

RSpec.describe 'rhdl examples ao486 command', timeout: 30 do
  let(:project_root) { File.expand_path('../../..', __dir__) }
  let(:cli_path) { File.join(project_root, 'exe/rhdl') }

  def run_cli(*args)
    Open3.capture3(RbConfig.ruby, '-Ilib', cli_path, *args, chdir: project_root)
  end

  it 'does not expose ao486 as a top-level command' do
    stdout, stderr, status = run_cli('--help')

    expect(status.success?).to be(true)
    expect(stderr).not_to include('Unknown command')
    expect(stdout).not_to include("\nao486")
  end

  it 'shows ao486 under examples help' do
    stdout, stderr, status = run_cli('examples', '--help')

    expect(status.success?).to be(true)
    expect(stderr).not_to include('Unknown examples subcommand')
    expect(stdout).to include('ao486')
  end

  it 'rejects ao486 as a top-level command' do
    stdout, stderr, status = run_cli('ao486', '--help')

    expect(status.success?).to be(false)
    expect(stderr).to include('Unknown command')
  end

  it 'shows examples ao486 subcommands in nested help' do
    stdout, stderr, status = run_cli('examples', 'ao486', '--help')

    expect(status.success?).to be(true)
    expect(stderr).not_to include('Unknown examples ao486 subcommand')
    expect(stdout).to include('Usage: rhdl examples ao486 [options]')
    expect(stdout).to include('Default mode:')
    expect(stdout).to include('Run options:')
    expect(stdout).to include('-m, --mode ir|verilog|circt')
    expect(stdout).to include('--sim interpret|jit|compile')
    expect(stdout).to include('--bios')
    expect(stdout).to include('--dos')
    expect(stdout).to include('--dos-disk1 FILE')
    expect(stdout).to include('--dos-disk2 FILE', '--no-startup-key')
    expect(stdout).to include('--headless')
    expect(stdout).to include('--cycles N')
    expect(stdout).to include('-s, --speed CYCLES')
    expect(stdout).to include('-d, --debug')
    expect(stdout).to include('Subcommands:')
    expect(stdout).to include('system --benchmark', 'system --reference-cpu --benchmark')
    expect(stdout).to include('import --out tmp/ao486')
    expect(stdout).not_to include('import --out examples/ao486/raised')
    expect(stdout).to include('parity')
    expect(stdout).to include('verify')
  end

  it 'explains the native board without loading HDL, ROMs or a Ruby CPU host' do
    stdout, stderr, status = run_cli('examples', 'ao486', 'system', '--help')

    expect(status.success?).to be(true), stderr
    expect(stdout).to include('system.v', '--benchmark', '--no-startup-key', '--pgo', 'llvm-profdata', '--reference-cpu')
    expect(stdout).not_to include('CPU-top environment')
  end

  it 'keeps upstream CPU selection explicit and separate from guest arguments' do
    Dir.mktmpdir('ao486-launch') do |dir|
      launcher = File.join(dir, 'examples/ao486/bin/ao486-system')
      builder = File.join(dir, 'packages/circt-web/tools/ao486/system/build.py')
      FileUtils.mkdir_p([File.dirname(launcher), File.dirname(builder)])
      FileUtils.cp(File.join(project_root, 'examples/ao486/bin/ao486-system'), launcher, preserve: true)
      File.write(builder, "import sys\nprint(*sys.argv[1:], sep='\\n')\n")
      [[], %w[--pgo --reference-cpu]].each do |flags|
        args = %w[--benchmark --no-startup-key --cycles 5000]
        stdout, stderr, status = Open3.capture3(launcher, *args, *flags)
        expect(status.success?).to be(true), stderr
        expect(stdout.lines(chomp: true)).to eq(['--workspace', File.realpath(dir), '--native', *flags, '--run', *args])
      end
    end
  end

  it 'treats unknown flags as run-mode parser errors instead of unknown subcommands' do
    _stdout, stderr, status = run_cli('examples', 'ao486', '--nope')

    expect(status.success?).to be(false)
    expect(stderr).not_to include('Unknown examples ao486 subcommand')
    expect(stderr).to include('Error: invalid option: --nope')
  end

  it 'parses run-mode help without requiring a subcommand' do
    stdout, stderr, status = run_cli('examples', 'ao486', '-m', 'verilog', '--no-startup-key', '--help')

    expect(status.success?).to be(true)
    expect(stderr).not_to include('Unknown examples ao486 subcommand')
    expect(stdout).to include('Run the AO486 CPU-top environment.')
    expect(stdout).to include('--bios')
    expect(stdout).to include('--dos')
    expect(stdout).to include('--dos-disk1 FILE')
    expect(stdout).to include('--dos-disk2 FILE', '--no-startup-key')
    expect(stdout).to include('-s, --speed CYCLES')
    expect(stdout).to include('-d, --debug')
  end

  it 'passes the CPU startup key opt-out through to the selected runner' do
    require_relative '../../../examples/ao486/utilities/cli'
    require_relative '../../../examples/ao486/utilities/runners/headless_runner'

    host = instance_double(RHDL::Examples::AO486::HeadlessRunner, load_dos: nil, run: nil, close: nil)
    expect(RHDL::Examples::AO486::HeadlessRunner).to receive(:new)
      .with(hash_including(mode: :verilog, startup_key: false)).and_return(host)
    expect(RHDL::Examples::AO486::CLI.run(%w[-m verilog --dos --no-startup-key])).to eq(0)
  end

  it 'accepts custom DOS disk flags in default run mode', timeout: 20 do
    _stdout, stderr, status = run_cli(
      'examples', 'ao486',
      '--dos-disk1', 'examples/ao486/software/bin/msdos622_boot.img',
      '--dos-disk2', 'examples/ao486/software/bin/msdos622_boot.img',
      '--help'
    )

    expect(status.success?).to be(true)
    expect(stderr).not_to include('invalid option: --dos-disk1')
    expect(stderr).not_to include('invalid option: --dos-disk2')
  end

  it 'accepts compiler as a direct IR sim backend option' do
    _stdout, stderr, status = run_cli('examples', 'ao486', '--mode', 'ir', '--sim', 'compiler', '--help')

    expect(status.success?).to be(true)
    expect(stderr).not_to include('invalid option: --sim compiler')
  end

  it 'accepts circt as the shared public mode name' do
    _stdout, stderr, status = run_cli('examples', 'ao486', '-m', 'circt', '--help')

    expect(status.success?).to be(true)
    expect(stderr).not_to include('invalid argument: circt')
  end

  it 'rejects unexpected positional arguments in default run mode' do
    _stdout, stderr, status = run_cli('examples', 'ao486', '--bios', 'extra_arg')

    expect(status.success?).to be(false)
    expect(stderr).to include('Unexpected arguments: extra_arg')
  end

  it 'shows import-specific help' do
    stdout, stderr, status = run_cli('examples', 'ao486', 'import', '--help')

    expect(status.success?).to be(true)
    expect(stderr).not_to include('Unknown examples ao486 subcommand')
    expect(stdout).to include('Usage: rhdl examples ao486 import')
    expect(stdout).to include('rtl/ao486/ao486.v')
    expect(stdout).to include('--source FILE')
    expect(stdout).to include('--out DIR')
    expect(stdout).to include('--workspace DIR')
    expect(stdout).to include('--report FILE')
    expect(stdout).to include('default: ao486')
    expect(stdout).to include('--model NAME=FILE')
    expect(stdout).not_to include('--strategy', '--fallback', '--[no-]strict')
  end

  it 'requires --out for import' do
    _stdout, stderr, status = run_cli('examples', 'ao486', 'import')

    expect(status.success?).to be(false)
    expect(stderr).to include('Missing required option: --out DIR')
  end

  %w[--fallback --no-strict].each do |flag|
    it "rejects the retired option #{flag}" do
      _stdout, stderr, status = run_cli('examples', 'ao486', 'import', flag)
      expect(status.success?).to be(false)
      expect(stderr).to include('invalid option', flag)
    end
  end

  it 'fails cleanly for unknown explicit examples ao486 subcommand after a real subcommand token' do
    _stdout, stderr, status = run_cli('examples', 'ao486', 'unknown_subcommand')

    expect(status.success?).to be(false)
    expect(stderr).to include('Unexpected arguments: unknown_subcommand')
  end
end

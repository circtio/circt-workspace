# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'rbconfig'
require 'tmpdir'

RSpec.describe 'rhdl examples command', timeout: 30 do
  let(:project_root) { File.expand_path('../../..', __dir__) }
  let(:cli_path) { File.join(project_root, 'exe/rhdl') }

  def run_cli(*args)
    Open3.capture3(RbConfig.ruby, '-Ilib', cli_path, *args, chdir: project_root)
  end

  it 'shows riscv and sparc64 in examples help' do
    stdout, stderr, status = run_cli('examples', '--help')

    expect(status.success?).to be true
    expect(stderr).not_to include('Unknown examples subcommand')
    expect(stdout).to include('Subcommands:')
    expect(stdout).to include('gameboy')
    expect(stdout).to include('riscv')
    expect(stdout).to include('sparc64', 'sparc-t1', 'riscv-mini')
  end

  it 'dispatches the processor examples and describes their hardware comparisons' do
    %w[sparc-t2 a2o boom nvdla].each do |name|
      stdout, stderr, status = run_cli('examples', name, '--help')
      expect(status.success?).to be(true), stderr
      expect(stdout).to include("Usage: #{name}", 'compare', 'demo', 'verify', '--system', 'replay', '--build', '--sweep')
    end
  end

  it 'dispatches examples gameboy to the gameboy runner' do
    stdout, stderr, status = run_cli('examples', 'gameboy', '--help')

    expect(status.success?).to be true
    expect(stderr).not_to include('Unknown examples subcommand')
    expect(stdout).to include('Game Boy HDL Terminal Emulator')
    expect(stdout).to include('import')
    expect(stdout).not_to include('Unknown examples subcommand')
  end

  it 'dispatches examples gameboy import help to the gameboy importer' do
    stdout, stderr, status = run_cli('examples', 'gameboy', 'import', '--help')

    expect(status.success?).to be true
    expect(stderr).not_to include('Unknown examples subcommand')
    expect(stdout).to include('Usage: bin/gameboy import')
    expect(stdout).to include('Import the Game Boy reference design')
  end

  it 'dispatches examples riscv to the riscv runner' do
    stdout, stderr, status = run_cli('examples', 'riscv', '--help')

    expect(status.success?).to be true
    expect(stderr).not_to include('Unknown examples subcommand')
    expect(stdout).to include('RISC-V Core Runner')
    expect(stdout).not_to include('Unknown examples subcommand')
  end

  it 'finds the separate Sun chip8 and Chisel learning-core projects' do
    { 'sparc-t1' => 'Sun and Ruby-based chip8', 'riscv-mini' => 'riscv-mini generate' }.each do |name, text|
      stdout, stderr, status = run_cli('examples', name, '--help')
      expect(status.success?).to be(true), stderr
      expect(stdout).to include(text)
    end
  end

  it 'rejects repeated chip8 targets before trying to assemble or compile the Sun design' do
    Dir.mktmpdir do |work|
      out = File.join(work, 'compare')
      flags = %w[--diagnostic red_pcr_pic:chip8_mini --diagnostic tso_fs8cvs:chip8]
      _, stderr, status = run_cli('examples', 'sparc-t1', 'compare', '--input', work, '--out', out, *flags, *flags)
      expect(status.success?).to be(false)
      expect(stderr).to include('distinct Sun diagnostics')
      expect(File).not_to exist(out)
    end
  end

  it 'dispatches examples sparc64 to the sparc64 importer CLI' do
    stdout, stderr, status = run_cli('examples', 'sparc64', '--help')

    expect(status.success?).to be true
    expect(stderr).not_to include('Unknown examples subcommand')
    expect(stdout).to include('SPARC64 CIRCT import workflow')
    expect(stdout).to include('import')
  end

  it 'dispatches examples sparc64 import help to the sparc64 importer' do
    stdout, stderr, status = run_cli('examples', 'sparc64', 'import', '--help')

    expect(status.success?).to be true
    expect(stderr).not_to include('Unknown examples sparc64 subcommand')
    expect(stdout).to include('Usage: rhdl examples sparc64 import')
    expect(stdout).to include('Import the SPARC64 reference design')
  end
end

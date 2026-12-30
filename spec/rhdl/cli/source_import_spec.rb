# frozen_string_literal: true

require 'spec_helper'
require 'json'
require 'open3'
require 'rbconfig'
require 'tmpdir'

RSpec.describe 'circt import source frontends' do
  let(:root) { File.expand_path('../../..', __dir__) }
  let(:cli) { File.join(root, 'packages/circt-rb/gems/circt-cli/exe/circt') }
  let(:out) { File.join(@dir, 'generated') }
  let(:report) { File.join(@dir, 'translation.json') }
  let(:firrtl) do
    <<~FIR
      FIRRTL version 5.1.0
      circuit Pass :
        public module Pass :
          input a : UInt<7>
          output y : UInt<7>
          connect y, a
    FIR
  end

  around do |example|
    Dir.mktmpdir('circt-source-cli') do |dir|
      @dir = dir
      example.run
    end
  end

  def import(name, text, *args)
    input = File.join(@dir, name)
    File.write(input, text)
    stdout, stderr, status = Open3.capture3(RbConfig.ruby, cli, 'import', '--input', input, '--out', out,
                                             *args, chdir: root)
    expect(File.read(input)).to eq(text)
    [stdout, stderr, status]
  end

  it 'writes editable Ruby and its source metadata from a FIRRTL file, using the declared circuit as top' do
    stdout, stderr, status = import('design.fir', firrtl, '--mode', 'firrtl', '--report', report)
    expect(status.success?).to be(true), stdout + stderr
    result = JSON.parse(File.read(report))
    expect(result).to include('success' => true, 'top' => 'Pass', 'module_count' => 1)
    expect(result.fetch('source_import').fetch('frontend')).to eq('firrtl')
    expect(result.fetch('raised_files')).to eq([File.join(out, 'pass.rb')])
    expect(File.read(result['raised_files'].first)).to include('class Pass')
    expect(Dir.children(out)).to eq(['pass.rb'])
  end

  it 'uses the FIRRTL compiler directly with --no-raise and honors --mlir-out' do
    path = File.join(out, 'custom.mlir')
    stdout, stderr, status = import('design.fir', firrtl, '--mode', 'firrtl', '--no-raise', '--mlir-out', path)
    expect(status.success?).to be(true), stdout + stderr
    expect(File.read(path)).to include('hw.module @Pass', 'i7')
    expect(Dir.children(out)).to eq(['custom.mlir'])
  end

  it 'reports FIRRTL translation errors and writes no Ruby' do
    stdout, stderr, status = import('design.fir', firrtl, '--mode', 'firrtl', '--top', 'Missing')
    expect(status.success?).to be(false)
    expect(stdout + stderr).to include('Missing')
    result = JSON.parse(File.read(File.join(out, 'import_report.json')))
    expect(result.fetch('success')).to be(false)
    expect(result.fetch('import_diagnostics')).not_to be_empty
    expect(Dir.glob(File.join(out, '*.rb'))).to be_empty
  end

  it 'passes named include, define and parameter options to the source-aware Verilog frontend' do
    File.write(File.join(@dir, 'constants.vh'), "parameter WIDTH = 4\n")
    source = <<~SV
      module Echo #(
        `include "constants.vh"
      )(input logic [WIDTH-1:0] a, output logic [WIDTH-1:0] y);
        `ifdef ENABLE
          assign y = a;
        `endif
      endmodule
    SV
    stdout, stderr, status = import('echo.sv', source, '--mode', 'verilog', '--source-aware', '--top', 'Echo',
                                   '--include-dir', @dir, '--define', 'ENABLE', '--parameter', 'WIDTH=7')
    expect(status.success?).to be(true), stdout + stderr
    result = JSON.parse(File.read(File.join(out, 'import_report.json')))
    expect(result).to include('success' => true, 'top' => 'Echo')
    expect(result.fetch('source_import').fetch('modules')).to have_key('Echo')
    expect(File.read(File.join(out, 'echo.rb'))).to include('class Echo', 'parameter')
  end

  [
    [%w[--mode verilog --source-aware], '--top'],
    [%w[--mode mixed --source-aware], '--source-aware'],
    [%w[--mode firrtl --parameter WIDTH=8], '--parameter'],
    [%w[--mode verilog --parameter WIDTH=8], '--source-aware'],
    [%w[--mode verilog --source-aware --top Pass --parameter WIDTH=oops], 'WIDTH=oops']
  ].each do |args, message|
    it "rejects #{args.join(' ')} before creating output" do
      _, stderr, status = import('design.fir', firrtl, *args)
      expect(status.success?).to be(false)
      expect(stderr).to include(message)
      expect(stderr.lines.length).to eq(1)
      expect(Dir.exist?(out)).to be(false)
    end
  end

  it 'protects an input file accidentally selected as the MLIR destination' do
    _, stderr, status = import('design.fir', firrtl, '--mode', 'firrtl', '--no-raise',
                               '--mlir-out', File.join(@dir, 'design.fir'))
    expect(status.success?).to be(false)
    expect(stderr).to include('overwrite source file')
  end

  it 'protects generated Ruby when the FIRRTL report path names the same file' do
    ruby = File.join(out, 'pass.rb')
    _, stderr, status = import('design.fir', firrtl, '--mode', 'firrtl', '--report', ruby)
    expect(status.success?).to be(false)
    expect(stderr).to include('report destination')
    expect(File.read(ruby)).to include('class Pass')
  end

  it 'protects generated Ruby when the Verilog report path uses a directory alias' do
    aliased = File.join(@dir, 'alias')
    File.symlink(out, aliased)
    source = 'module Echo(input logic a, output logic y); assign y = a; endmodule'
    _, stderr, status = import('echo.sv', source, '--mode', 'verilog', '--source-aware', '--top', 'Echo',
                               '--report', File.join(aliased, 'echo.rb'))
    expect(status.success?).to be(false)
    expect(stderr).to include('report destination')
    expect(File.read(File.join(out, 'echo.rb'))).to include('class Echo')
  end

  it 'rejects raw tool arguments before invoking either source frontend' do
    %w[firrtl verilog].each do |mode|
      args = mode == 'verilog' ? %w[--source-aware --top Pass] : []
      _, stderr, status = import('design.fir', firrtl, '--mode', mode, *args, '--tool-arg=--ir-hw')
      expect(status.success?).to be(false)
      expect(stderr).to include('--tool-arg')
      expect(stderr).not_to include('import_task.rb:')
    end
  end
end

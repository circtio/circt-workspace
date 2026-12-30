# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'tmpdir'
require 'rbconfig'
require 'circt/cli'

RSpec.describe 'rhdl export executable', timeout: 60 do
  def circt_export(*args)
    Open3.capture3(RbConfig.ruby, '-Ilib', 'packages/circt-rb/gems/circt-cli/exe/circt', 'export', *args)
  end

  it 'writes the exact fresh FIRRTL for a parameterized instance with a custom top' do
    Dir.mktmpdir do |dir|
      ref = 'arithmetic/alu_16bit'
      out, err, status = circt_export('--lang', 'firrtl', '--out', dir, '--top', 'ArithmeticUnit', ref)
      expect(status.success?).to be(true), (out + err)
      expect(Dir.children(dir)).to eq(['ArithmeticUnit.fir'])
      text = File.read(File.join(dir, 'ArithmeticUnit.fir'))
      expected = CIRCT.compile(CIRCT::CLI::Config.resolve_component(ref), frontend: :ruby, top: 'ArithmeticUnit', fresh: true)
      expect(text).to eq(expected.firrtl)
      replay = CIRCT.compile(text, frontend: :firrtl)
      expect(replay.top_name).to eq('ArithmeticUnit')
      expect(replay.interface.find { |port| port.name == 'a' }.width).to eq(16)
      expect(replay.bytecode).to eq(expected.bytecode)
    end
  end

  it 'rejects explicit Verilog exporter flags with FIRRTL, even when the tool is the default' do
    Dir.mktmpdir do |dir|
      [['--tool', 'firtool'], ['--tool-arg', '--foo']].each do |flag, value|
        _out, err, status = circt_export('--all', '--lang', 'firrtl', '--out', dir, flag, value)
        expect(status.success?).to be(false)
        expect(err).to include(flag, 'Verilog')
        expect(Dir.children(dir)).to be_empty
      end
    end
  end

  it 'exports a Counter with the default tool from the pinned release' do
    Dir.mktmpdir do |dir|
      out, err, status = Open3.capture3(RbConfig.ruby, '-Ilib', 'exe/rhdl', 'export',
                                      '--lang', 'verilog', '--out', dir, 'RHDL::HDL::Counter')
      expect(status.success?).to be(true), (out + err)
      expect(File.read(File.join(dir, 'counter.v'))).to include('module counter')
    end
  end

  it 'returns a failure if components fail in a batch' do
    Dir.mktmpdir do |dir|
      out, err, status = Open3.capture3(RbConfig.ruby, '-Ilib', 'exe/rhdl', 'export',
                                       '--all', '--scope', 'lib', '--out', dir, '--tool', File.join(dir, 'absent'))
      expect(status.success?).to be(false)
      expect(out + err).to include('Exported 0 components', 'failed')
    end
  end
end

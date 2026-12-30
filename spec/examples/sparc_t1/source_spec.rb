# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/sparc_t1/utilities/source'

RSpec.describe SparcT1::Source do
  it 'selects Sun chip8 with all eight processors and the full memory hierarchy' do
    source = described_class.new
    expect(source.top).to eq('OpenSPARCT1')
    expect(source.files).to include('design/sys/iop/rtl/iop.v', 'design/sys/iop/sparc/rtl/sparc.v')
    expect(source.files.uniq).to eq(source.files)
    expect(source.defines.keys).to include(*8.times.map { |n| "RTL_SPARC#{n}" },
                                           'RTL_FPU', 'RTL_CCX', 'RTL_DRAM02', 'RTL_DRAM13')
    expect(source.defines).not_to have_key('FPGA_SYN')
    expect(source.verify!).to be(true)
  end

  it 'uses all chip8 lists in configuration order and resolves the JBI include only once' do
    source = described_class.new
    expect(source.lists.length).to eq(45)
    expect(source.files.length).to eq(720)
    expect(source.libraries.length).to eq(89)
    expect(source.headers.size).to eq(12)
    expect(source.files & source.headers).to be_empty
    expect(source.inputs.length).to eq(779)
    expect(source.headers).to include('design/sys/iop/jbi/jbi_mout/rtl/jbi_demux_4to16.v')
    expect(source.files).to include('lib/u1/u1.behV', 'lib/m1/m1.behV')
    expect(source.defines.keys).to include('RTL', 'MODEL_CMP8', 'SYSTEM_DV_MATCH')
    expect(source.defines.size).to eq(51)
  end

  it 'rejects a missing core or bank even when its name still appears in a comment' do
    source = described_class.new
    top = source.read(described_class::IOP)
    %w[sparc7 sctag2 scbuf0 scdata1 dram13].each do |name|
      changed = top.sub(/^(\s*\w+\s+#{name})\s*$/, '/* \1 */')
      expect { source.check_instances!(changed) }.to raise_error(RuntimeError, /#{name}/)
    end
  end

  it 'rejects edited files against the pinned tree' do
    source = described_class.new
    allow(File).to receive(:binread).and_call_original
    allow(File).to receive(:binread).with(source.abs(described_class::IOP)).and_return('unverified')
    expect { source.verify! }.to raise_error(RuntimeError, /Modified OpenSPARC input.*iop.v/)
  end

  it 'rejects a missing reference or a different commit' do
    expect { described_class.new(root: __dir__) }.to raise_error(ArgumentError, /submodule/)
    expect { described_class.verify_files!(__dir__, []) }.to raise_error(RuntimeError, /revision/)
  end
end

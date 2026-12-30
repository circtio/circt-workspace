# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../../../examples/ao486/utilities/runners/hdl_model'

RSpec.describe RHDL::Examples::AO486::HdlModel do
  it 'services independent CPU edges and unsigned bus transfers across native batch boundaries' do
    compiler = HdlToolchain.which('c++')
    skip 'C++17 compiler unavailable' unless compiler

    pins = described_class::PORTS.keys + described_class::HISTORY_SIGNALS
    reads = pins.to_h { |name| [name, 'return pins[idx];'] }
    writes = described_class::INPUTS.keys.to_h { |name| [name, 'pins[idx] = value;'] }
    source = described_class.source(reads, writes, declarations: '#include <cassert>', model: <<~CPP)
      uint64_t pins[SIGNAL_COUNT]{};
      void reset() { std::memset(pins, 0, sizeof(pins)); }
      void eval();
    CPP

    Dir.mktmpdir('ao486_bus') do |dir|
      path = File.join(dir, 'bus.cpp')
      executable = File.join(dir, 'bus')
      File.write(path, source + File.read(File.join(__dir__, 'pc_bus.cpp')))
      described_class.run!(compiler, '-std=c++17', path, '-o', executable)
      described_class.run!(executable)
    end
  end
end

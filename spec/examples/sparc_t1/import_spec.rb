# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/sparc_t1/utilities/importer'

RSpec.describe SparcT1::Importer do
  it 'rejects an incomplete or disconnected hierarchy' do
    mod = lambda { |name, children| { 'definition' => name, 'instances' => children } }
    root = mod.call('OpenSPARCT1', { 'sparc0' => 'sparc' })
    table = { 'OpenSPARCT1' => root, 'sparc' => mod.call('sparc', {}) }
    expect { described_class.check_modules!(table) }.to raise_error(/sparc1/)
    root['instances']['sparc1'] = 'W1'
    expect { described_class.check_modules!(table) }.to raise_error(/sparc1/)
  end

  it 'does not overwrite an edited tree when regenerating' do
    Dir.mktmpdir do |dir|
      edited = File.join(dir, 'edited.rb')
      File.write(edited, 'local change')
      expect { described_class.generate(out_dir: dir) }.to raise_error(ArgumentError, /empty/)
      expect(File.read(edited)).to eq('local change')
    end
  end
end

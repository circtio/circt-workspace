# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../examples/sparc_t1/utilities/simulator'

RSpec.describe 'OpenSPARC T1 build provenance' do
  let(:sim) { SparcT1::Simulator }

  around do |example|
    Dir.mktmpdir do |dir|
      @root = dir
      @input = File.join(dir, 'ruby')
      %w[reference/chip8 raised ruby export].each { |path| FileUtils.mkdir_p(File.join(dir, path)) }
      File.write(File.join(dir, 'reference/chip8/root.sv'), 'original')
      %w[fir mlir sv].each { |ext| File.write(File.join(dir, "export/OpenSPARCT1.#{ext}"), ext) }
      File.write(File.join(@input, 'counter.rb'), 'first')
      %w[reference raised].each do |name|
        file = File.join(dir, name, 'VT1')
        File.write(file, name)
        File.chmod(0o700, file)
      end
      example.run
    end
  end

  it 'records the actual Ruby sources, every lowering stage and both distinct executables' do
    inputs = sim.build_inputs(@input)
    File.write(File.join(@input, 'import_report.json'), 'unused')
    expect(sim.build_inputs(@input)).to eq(inputs)
    build = sim.record_build(@root, inputs, sim.artifacts(@root))
    expect(build.hashes).to include(
      'reference' => Digest::SHA256.hexdigest('reference'), 'raised' => Digest::SHA256.hexdigest('raised'),
      'firrtl' => Digest::SHA256.hexdigest('fir'), 'mlir' => Digest::SHA256.hexdigest('mlir'),
      'system_verilog' => Digest::SHA256.hexdigest('sv')
    )
    expect(build.hashes.values).to all(match(/\A\h{64}\z/))
    File.write(File.join(@input, 'counter.rb'), 'second')
    expect(sim.build_inputs(@input).fetch('ruby')).not_to eq(inputs.fetch('ruby'))
    # Replaying a saved artifact must still identify the *original* input.
    expect(sim.binaries(@root).hashes).to eq(build.hashes)
    File.write(File.join(@root, 'raised/VT1'), 'changed')
    expect { sim.binaries(@root) }.to raise_error(/changed binary/)
  end

  it 'rejects changes between Verilation and the end of compilation' do
    inputs = sim.build_inputs(@input)
    %w[reference/chip8/root.sv export/OpenSPARCT1.sv reference/VT1].each do |path|
      before = sim.artifacts(@root)
      File.open(File.join(@root, path), 'a') { |file| file.puts 'changed' }
      expect { sim.record_build(@root, inputs, before) }.to raise_error(/changed during the build/)
      expect(File).not_to exist(File.join(@root, 'sha256.json'))
    end
  end

  it 'rejects identical executables, even in different files' do
    File.write(File.join(@root, 'raised/VT1'), 'reference')
    expect { sim.record_build(@root, sim.build_inputs(@input), sim.artifacts(@root)) }.to raise_error(/distinct/)
  end
end

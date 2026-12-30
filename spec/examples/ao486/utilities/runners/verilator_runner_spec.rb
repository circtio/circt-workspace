# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../../../examples/ao486/utilities/runners/verilator_runner'

RSpec.describe RHDL::Examples::AO486::VerilatorRunner do
  it 'reuses an identical emitted CPU across imports and rebuilds when compilation inputs change' do
    Dir.mktmpdir do |dir|
      stub_const("#{described_class}::BUILD_ROOT", File.join(dir, 'build'))
      package = Struct.new(:digest, :verilog_path)
      initial = package.new('first', File.join(dir, 'first.sv'))
      edited = package.new('second', File.join(dir, 'second.sv'))
      [initial, edited].each { |cpu| File.write(cpu.verilog_path, 'module ao486; endmodule') }

      toolchain = RHDL::Codegen::Verilog::Toolchain
      versions = { 'verilator' => '1', 'verilator_root' => '1', 'clang++' => '1' }
      allow(toolchain).to receive(:check!) do
        toolchain::Installation.new("Verilator #{toolchain::VERSION} rev #{versions.fetch('verilator')}",
                                    File.join(dir, versions.fetch('verilator_root')))
      end
      allow(RHDL::Codegen::BuildManifest).to receive(:version).with('clang++') { versions.fetch('clang++') }
      header = File.join(dir, 'pc.hpp')
      File.write(header, 'device logic')
      stub_const('RHDL::Examples::AO486::HdlModel::HEADERS', [header])
      wrapper = 'original wrapper'
      allow(RHDL::Examples::AO486::HdlModel).to receive(:verilator_source) { wrapper }
      compilations = 0
      allow(RHDL::Codegen::Verilog::VerilogSimulator).to receive(:new).and_wrap_original do |constructor, **options|
        constructor.call(**options).tap do |simulator|
          allow(simulator).to receive(:compile_backend) do
            compilations += 1
            File.write(simulator.shared_library_path, "build #{compilations}")
          end
        end
      end

      first = described_class.runtime_bundle(package: initial)
      second = described_class.runtime_bundle(package: edited)
      expect(second.fetch(:package)).to equal(edited)
      expect(second.fetch(:library_path)).to eq(first.fetch(:library_path))
      expect(compilations).to eq(1)

      File.write(edited.verilog_path, 'module ao486; wire modified; endmodule')
      changed_cpu = described_class.runtime_bundle(package: edited)
      expect(changed_cpu.fetch(:library_path)).not_to eq(first.fetch(:library_path))
      wrapper = 'changed wrapper'
      changed_wrapper = described_class.runtime_bundle(package: edited)
      expect(changed_wrapper.fetch(:library_path)).not_to eq(changed_cpu.fetch(:library_path))
      expect(compilations).to eq(3)

      described_class.runtime_bundle(package: edited, threads: 2)
      expect(compilations).to eq(4)
      versions.each_key do |tool|
        versions[tool] = '2'
        expect do
          described_class.runtime_bundle(package: edited)
        end.to change { compilations }.by(1), "did not rebuild after changing #{tool}"
      end
      described_class.runtime_bundle(package: edited)
      expect(compilations).to eq(7)

      File.write(header, 'new device logic')
      changed_host = described_class.runtime_bundle(package: edited)
      expect(changed_host.fetch(:library_path)).not_to eq(changed_wrapper.fetch(:library_path))
      expect(compilations).to eq(8)
      described_class.runtime_bundle(package: edited)
      expect(compilations).to eq(8)
    end
  end
end

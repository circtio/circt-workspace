# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../examples/ao486/utilities/runners/hdl_model'

require_relative '../../../../examples/ao486/utilities/import/cpu_importer'
require_relative '../../../../examples/ao486/utilities/import/cpu_parity_programs'
require_relative '../../../../examples/ao486/utilities/runners/ir_runner'

RSpec.describe 'AO486 trace pins from the source-raised Ruby CPU' do
  include AO486SpecSupport::HeadlessImportRunnerHelper

  let(:package) { AO486SpecSupport::ParityPackage.load }
  let(:model) { RHDL::Examples::AO486::HdlModel }

  it 'matches every input and output width on the native board ABI', timeout: 240 do
    ports = package.design.top.ports
    inputs, outputs = ports.partition { |port| port.direction == :in }
    expect(inputs.to_h { |port| [port.name.to_s, port.width] }).to eq(model::INPUTS)
    expect(outputs.to_h { |port| [port.name.to_s, port.width] }).to eq(model::OUTPUTS)
    expect(outputs.map { |port| port.name.to_s }).to include(*model::HISTORY_PINS.values)
    write = package.design.hierarchy.fetch('write')
    expect(write.ports.map { |port| port.name.to_s }).to include('trace_wr_finished', 'trace_wr_ready', 'trace_wr_hlt_in_progress')
  end

  it 'retains all externally observed trace pins through firtool SystemVerilog export', timeout: 240 do
    source = File.read(package.verilog_path)
    header = source[/^module ao486\s*\(.*?\);/m]
    expect(header).not_to be_nil
    model::OUTPUTS.each_key do |name|
      expect(header).to match(/\b#{Regexp.escape(name)}\b/)
    end
    expect(source).not_to include("assign trace_retired = 1'h0;")
  end

  it 'publishes live fetch and retirement values with stable history aliases', timeout: 240 do
    backend = AO486SpecSupport::IRBackendHelper.cpu_runtime_ir_backend
    skip 'IR compiler/JIT backend unavailable' unless backend

    runtime = build_ao486_import_headless_runner(package, mode: :ir, sim: backend)
    RHDL::Examples::AO486::Import::CpuParityPrograms.fetch(:prime_sieve).load_into(runtime)
    runtime.reset
    fetches = []
    writes = []
    192.times do |cycle|
      runtime.step(cycle)
      model::HISTORY_PINS.each do |history, pin|
        expect(runtime.peek(history)).to eq(runtime.peek(pin))
      end
      fetches << runtime.peek('trace_prefetch_eip') if runtime.peek('trace_fetch_valid').positive?
      writes << runtime.peek('trace_wr_eip') if runtime.peek('trace_retired').positive?
    end
    expect(fetches.uniq.length).to be > 1
    expect(writes.uniq.length).to be > 1
  ensure
    runtime&.runner&.close
  end
end

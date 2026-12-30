# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/sim/session'
require_relative '../../../../examples/ao486/utilities/import/cpu_parity_programs'

RSpec.describe 'AO486 original RTL and source-raised CPU parity', timeout: 1200 do
  let(:cpu) { RHDL::Examples::AO486 }
  let(:programs) { cpu::Import::CpuParityPrograms.all_programs }

  # Verilator supplies every stimulus, including the real Avalon refill beats.
  # A mismatch in the regenerated CPU cannot feed back into the reference.
  it 'replays reset, instruction fetches, writeback and memory stores on both clock phases' do
    skip 'Verilator not available' unless HdlToolchain.verilator_available?
    skip 'llvm-mc and llvm-objcopy required' unless cpu::Import::CpuParityPrograms.assembler_available?
    backend = AO486SpecSupport::IRBackendHelper.cpu_runtime_ir_backend
    skip 'Native IR compiler or JIT not available' unless backend

    reference = AO486SpecSupport::ParityPackage.reference
    package = AO486SpecSupport::ParityPackage.load
    expect(package.design.provenance).to include('frontend' => 'ruby', 'lowering' => 'firrtl')
    model = cpu::IrRunner.runtime_bundle(backend: backend, package: package).fetch(:model)
    expect(model.manifest.fetch('mlir_sha256')).to eq(Digest::SHA256.hexdigest(package.design.mlir))
    programs.each do |program|
      program.load_into(reference)
      rows = reference.run_pin_trace(max_cycles: program.max_cycles)
      expect(rows.last.values_at('trace_wr_hlt_in_progress', 'trace_wr_ready')).to eq([1, 1]), program.name.to_s
      program.expected_final_registers.each { |pin, value| expect(rows.last.fetch(pin)).to eq(value) }
      program.expected_memory.each do |address, byte|
        expect(reference.read_bytes(address, 1)).to eq([byte])
        expect(rows).to include(a_hash_including('avm_write' => 1, 'avm_address' => address / 4))
      end
      RHDL::Sim::Session.open(model) do |sim|
        rows.each_with_index do |row, index|
          cpu::HdlModel::INPUTS.each_key { |pin| sim.poke(pin, row.fetch(pin)) }
          row.fetch('clk').zero? ? sim.evaluate : sim.commit
          next if index.zero? # Before the first synchronous reset edge.

          cpu::HdlModel::OUTPUTS.each_key do |pin|
            next if sim.peek(pin) == row.fetch(pin)

            message = "program=#{program.name} cycle=#{index / 2} clk=#{row.fetch('clk')} pin=#{pin}"
            expect(sim.peek(pin)).to eq(row.fetch(pin)), "#{message} expected=#{row.fetch(pin)} actual=#{sim.peek(pin)}"
          end
        end
      end
    end
  end
end

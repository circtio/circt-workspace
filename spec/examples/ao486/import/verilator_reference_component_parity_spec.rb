# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'

require_relative '../../../../examples/ao486/utilities/import/cpu_parity_programs'
require_relative '../../../../examples/ao486/utilities/runners/verilator_runner'

RSpec.describe 'AO486 staged-Verilog Verilator compact benchmark smoke', slow: true do
  def require_program_assembler!
    skip 'llvm-mc not available' unless HdlToolchain.which('llvm-mc')
    skip 'llvm-objcopy not available' unless HdlToolchain.which('llvm-objcopy')
  end

  def verify_expected_final_state!(state, program)
    expect(state.fetch('trace_wr_hlt_in_progress')).to eq(1), "program=#{program.name}"
    expect(state.fetch('trace_wr_ready')).to eq(1), "program=#{program.name}"
    program.expected_final_registers.each do |signal_name, expected_value|
      expect(state.fetch(signal_name)).to eq(expected_value), "program=#{program.name} signal=#{signal_name}"
    end
  end

  it 'completes the compact benchmark set with the direct staged-Verilog reference frontend', timeout: 1200 do
    require_program_assembler!
    skip 'verilator not available' unless HdlToolchain.verilator_available?

    runner = AO486SpecSupport::ParityPackage.reference
    programs = RHDL::Examples::AO486::Import::CpuParityPrograms.benchmark_programs
    expect(programs).not_to be_empty
    programs.each do |program|
      program.load_into(runner)
      rows = runner.run_pin_trace(max_cycles: program.max_cycles)
      expect(rows.first(2).map { |row| row.values_at('clk', 'rst_n') }).to eq([[0, 0], [1, 0]])
      fetch = rows.find { |row| row['avm_read'] == 1 }
      expect(fetch.values_at('avm_address', 'avm_burstcount')).to eq([0x3fff8, 8])
      expect(rows.last.values_at('trace_wr_hlt_in_progress', 'trace_wr_ready')).to eq([1, 1])
      trace = runner.run_step_trace(max_cycles: program.max_cycles)
      expect(trace).not_to be_empty, "program=#{program.name}"
      program.expected_memory.each do |address, byte|
        expect(runner.read_bytes(address, 1)).to eq([byte]), "program=#{program.name} address=#{address}"
      end
      verify_expected_final_state!(runner.run_final_state(max_cycles: program.max_cycles), program)
    end
  end
end

RSpec.describe RHDL::Examples::AO486::Import::CpuParityPrograms do
  it 'encodes signed and unsigned multiply and a real data store in the reset window' do
    skip 'llvm-mc and llvm-objcopy required' unless described_class.assembler_available?

    signed = described_class.fetch(:imul_store)
    unsigned = described_class.fetch(:mul_store)
    expect(signed.bytes).to eq([0x31, 0xc0, 0x8e, 0xd8, 0xb8, 0xfe, 0xfe, 0xbb,
                                3, 0, 0xf7, 0xeb, 0xa3, 0, 2, 0xf4])
    expect(unsigned.bytes).to eq(signed.bytes.dup.tap { |bytes| bytes[11] = 0xe3 })
    expect(signed.expected_memory).to eq(0x200 => 0xfa, 0x201 => 0xfc)
    expect(signed.expected_final_registers.fetch('trace_arch_edx')).to eq(0xffff)
    expect(unsigned.expected_final_registers.fetch('trace_arch_edx')).to eq(2)
  end
end

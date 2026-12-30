# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require 'fileutils'

require_relative '../../../../examples/ao486/utilities/import/cpu_importer'
require_relative '../../../../examples/ao486/utilities/import/cpu_parity_programs'
require_relative '../../../../examples/ao486/utilities/runners/ir_runner'
require_relative '../../../../examples/ao486/utilities/runners/verilator_runner'

RSpec.describe 'AO486 CPU parity-package current write-trace parity', slow: true do
  include AO486SpecSupport::HeadlessImportRunnerHelper

  def flatten_step_trace(trace)
    trace.flat_map do |event|
      Array(event.bytes).each_with_index.map { |byte, idx| [event.eip + idx, byte] }
    end
  end

  def parity_programs
    RHDL::Examples::AO486::Import::CpuParityPrograms.all_programs
  end

  def require_program_assembler!
    skip 'llvm-mc not available' unless HdlToolchain.which('llvm-mc')
    skip 'llvm-objcopy not available' unless HdlToolchain.which('llvm-objcopy')
  end

  def require_ir_backend!
    backend = AO486SpecSupport::IRBackendHelper.cpu_runtime_ir_backend
    skip 'IR compiler/JIT backend unavailable' unless backend

    backend
  end

  it 'matches the selected IR backend and Verilator on the write-trace byte-stream surface for the named parity programs', timeout: 900 do
    require_program_assembler!
    skip 'circt-opt not available' unless HdlToolchain.which('circt-opt')
    skip 'firtool not available' unless HdlToolchain.which('firtool')
    skip 'verilator not available' unless HdlToolchain.verilator_available?
    backend = require_ir_backend!

    package = AO486SpecSupport::ParityPackage.load
    ir_runtime = build_ao486_import_headless_runner(package, mode: :ir, sim: backend)

    verilator_runtime = AO486SpecSupport::ParityPackage.reference

    parity_programs.each do |program|
      program.load_into(ir_runtime)
      ir_trace = flatten_step_trace(ir_runtime.run(max_cycles: program.max_cycles))
      expect(ir_trace).not_to be_empty, "program=#{program.name}"

      program.load_into(verilator_runtime)
      verilator_trace = flatten_step_trace(verilator_runtime.run_step_trace(max_cycles: program.max_cycles))
      expect(verilator_trace).not_to be_empty, "program=#{program.name}"

      expect(verilator_trace).to eq(ir_trace), "program=#{program.name}"
    end
  ensure
    ir_runtime&.runner&.close
  end
end

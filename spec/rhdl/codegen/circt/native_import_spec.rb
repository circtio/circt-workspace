# frozen_string_literal: true

require 'spec_helper'
require 'circt'
require 'circt/raise'
require 'tmpdir'

RSpec.describe 'Shared native import and raising', timeout: 60 do
  let(:core) { RHDL::Codegen::CIRCT::NativeCore }
  let(:firrtl) do
    <<~FIRRTL
      FIRRTL version 5.1.0
      circuit Complement:
        public module Complement: @[src/Complement.scala 13:2]
          input a: UInt<8>
          output y: UInt<8>
          connect y, not(a)
    FIRRTL
  end

  it 'imports source facts without embedding generated code and recompiles the resulting Ruby through FIRRTL' do
    plan = core.request('import.firrtl', text: firrtl)
    expect(plan.fetch('metadata').fetch('modules').fetch('Complement')).to include(
      'source' => 'src/Complement.scala', 'configuration' => 'fixed'
    )
    expect(plan.to_s).not_to include('RHDL::Sim::', 'hw.module')
    report = CIRCT::Import.from_firrtl(firrtl)
    expect(report.metadata).to eq(plan.fetch('metadata'))
    components = CIRCT::Raise.to_components(report, strict: true)
    fresh = components.components.fetch('Complement').to_circt_design(fresh: true)
    expect(fresh.mlir).to include('comb.xor')
    CIRCT::Session.open(fresh, backend: :interpreter) do |sim|
      sim.poke(:a, 0x15).evaluate.expect(:y, 0xea)
    end
  end

  it 'supports both direct and source-level paths using the same standalone toolchain' do
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'Word.sv')
      File.write(path, <<~SYSTEMVERILOG)
        module Word #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] y);
          assign y = ~a;
        endmodule
      SYSTEMVERILOG
      source = core.request('import.verilog', path: path, top: 'Word', parameters: { W: 12 })
      expect(source.fetch('modules').fetch('Word').fetch('ports').first.fetch(2)).to eq('W')
      expect(source.fetch('metadata').fetch('modules').fetch('Word')).to include(
        'declared_defaults' => { 'W' => 8 }, 'parameters' => { 'W' => 12 }, 'configuration' => 'reusable'
      )
      paths = %w[import.compile_verilog import.compile_mixed]
      paths.each do |operation|
        output = core.request(operation, path: path, top: 'Word', tool_args: ['-GW=12'])
        expect(output.fetch('provenance').fetch('command')).to include('--ir-moore', '--ir-hw')
        expect(output.fetch('files').map { |file| File.expand_path(file) }).to eq([path])
        mlir = output.fetch('mlir')
        expect(mlir).to include('hw.module @Word', 'i12')
        hardware = core.request('import.hw', mlir: [mlir].pack('m0'))
        graph = hardware.fetch('modules').last
        expect(hardware.fetch('plans').last).to eq(core.request('raise.hw', module: graph))
        result = CIRCT::Raise.to_components(mlir, strict: true)
        fresh = result.components.fetch('Word').to_circt_design(fresh: true)
        CIRCT::Session.open(fresh, backend: :interpreter) do |sim|
          sim.poke(:a, 0x212).evaluate.expect(:y, 0xded)
        end
      end
    end
  end

  it 'keeps an initializer declared on an ANSI output port through source raising and fresh compilation' do
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'BootState.sv')
      File.write(path, <<~SYSTEMVERILOG)
        module BootState(input clk, d, output reg q = 1'b1);
          always @(posedge clk) q <= d;
        endmodule
      SYSTEMVERILOG
      expect do
        CIRCT.compile(path, frontend: :systemverilog, top: 'BootState')
      end.to raise_error(RHDL::Codegen::CIRCT::FrontendError, /BootState.sv:1:.*initializer on output port 'q'/)
      report = CIRCT::Import.from_source(path, frontend: :systemverilog, top: 'BootState')
      expect(report).to be_success
      expect(report.metadata.dig('modules', 'BootState', 'startup_unknown')).to be_empty
      components = CIRCT::Raise.to_components(report, strict: true)
      design = components.components.fetch('BootState').to_circt_design(fresh: true)
      CIRCT::Session.open(design, backend: :interpreter) do |sim|
        sim.poke(:clk, 0).poke(:d, 0).evaluate.expect(:q, 1)
        sim.step(:clk).expect(:q, 0)
      end
    end
  end

  it 'rejects a malformed hardware graph, invalid overrides and competing output modes before running tools' do
    expect do
      core.request('raise.hw', module: { name: 'Cycle', exprs: [{ resize: [1, 0] }] })
    end.to raise_error(ArgumentError, /expression|operand|reference/i)
    expect do
      core.request('import.verilog', path: 'not-read.sv', top: 'Word', parameters: { W: '8; bad' })
    end.to raise_error(ArgumentError, /integer override/)
    expect do
      core.request('import.firrtl', text: '', parameters: { W: 5 })
    end.to raise_error(ArgumentError, /fixed configuration/)
    expect do
      core.request('import.verilog_args', extra_args: %w[--ir-hw --ir-moore])
    end.to raise_error(ArgumentError, /single --ir-hw/)
  end
end

# frozen_string_literal: true

require 'spec_helper'
require_relative 'ao486_runner_harness'

RSpec.describe 'IR AO486 runner extension across native backends' do
  include AO486RunnerHarness

  def backend_available?(backend)
    case backend
    when :jit
      RHDL::Sim::Native::IR::JIT_AVAILABLE
    when :interpreter
      RHDL::Sim::Native::IR::INTERPRETER_AVAILABLE
    when :compiler
      RHDL::Sim::Native::IR::COMPILER_AVAILABLE
    else
      false
    end
  end

  def clock_probe(gated:)
    harness do
      output :bus_clk
      output :observed_count, width: 8
      behavior { bus_clk <= (gated ? clk & rst_n : clk) }
      sequential(clock: :bus_clk) { observed_count <= observed_count + 1 }
    end
  end

  shared_examples 'ao486 runner backend' do |backend|
    before do
      skip "#{backend} backend not available" unless backend_available?(backend)
    end

    it "detects imported ao486 CPU-top IR as a native :ao486 runner on #{backend}" do
      sim = RHDL::Sim::Native::IR::Simulator.new(
        signature_json(backend),
        backend: backend,
        skip_signal_widths: true,
        retain_ir_json: false
      )

      expect(sim.runner_mode?).to be(true)
      expect(sim.runner_kind).to eq(:ao486)
    end

    it "supports sparse main-memory and ROM roundtrips through the runner ABI on #{backend}" do
      sim = RHDL::Sim::Native::IR::Simulator.new(
        signature_json(backend),
        backend: backend,
        skip_signal_widths: true,
        retain_ir_json: false
      )

      expect(sim.runner_load_rom([0xF0, 0x0F], 0xF0000)).to be(true)
      expect(sim.runner_load_memory([0x12, 0x34, 0x56], 0x1000, false)).to be(true)

      expect(sim.runner_read_rom(0xF0000, 2)).to eq([0xF0, 0x0F])
      expect(sim.runner_read_memory(0x1000, 3, mapped: false)).to eq([0x12, 0x34, 0x56])
      expect(sim.runner_read_memory(0xF0000, 2, mapped: true)).to eq([0xF0, 0x0F])
    end

    it "supports floppy-image roundtrips through the disk runner ABI on #{backend}" do
      sim = RHDL::Sim::Native::IR::Simulator.new(
        signature_json(backend),
        backend: backend,
        skip_signal_widths: true,
        retain_ir_json: false
      )

      expect(sim.runner_load_disk([0xF0, 0x0D, 0x12, 0x34], 0x20)).to be(true)
      expect(sim.runner_read_disk(0x20, 4)).to eq([0xF0, 0x0D, 0x12, 0x34])
    end

    it "services Avalon ROM reads through runner_run_cycles on #{backend}" do
      sim = RHDL::Sim::Native::IR::Simulator.new(
        read_harness_json(backend),
        backend: backend,
        skip_signal_widths: true,
        retain_ir_json: false
      )

      expect(sim.runner_load_rom([0x78, 0x56, 0x34, 0x12], 0xF0000)).to be(true)

      result = sim.runner_run_cycles(12)

      expect(result[:cycles_run]).to eq(12)
      expect(sim.peek('observed_word')).to eq(0x1234_5678)
    end

    it "retains AO486 IO-read probe metadata after the bus handshake on #{backend}" do
      sim = RHDL::Sim::Native::IR::Simulator.new(
        io_read_harness_json(backend, address: 0x64),
        backend: backend,
        skip_signal_widths: true,
        retain_ir_json: false
      )

      result = sim.runner_run_cycles(3)

      expect(result[:cycles_run]).to eq(3)
      expect(sim.peek('observed_done')).to eq(1)
      expect(sim.peek('observed_word')).to eq(0x18)
      expect(sim.runner_ao486_last_io_read).to eq({ address: 0x64, length: 1 })
      expect(sim.runner_ao486_last_io_write).to be_nil
    end
  end

  include_examples 'ao486 runner backend', :jit
  include_examples 'ao486 runner backend', :interpreter

  %i[jit interpreter compiler].each do |backend|
    it "returns settled outputs for direct and gated clock batches on #{backend}" do
      skip "#{backend} backend not available" unless backend_available?(backend)

      [false, true].each do |gated|
        design = clock_probe(gated: gated)
        saved = RHDL::Sim::Native::IR.sim_json(design, backend: backend)
        [design, saved].each do |input|
          sim = RHDL::Sim::Native::IR::Simulator.new(input, backend: backend)
          expect(sim.has_signal?('bus_clk')).to be(true)
          # The first cycle is reset, so only the ungated domain sees its edge.
          sim.runner_run_cycles(1)
          expect(sim.peek('observed_count')).to eq(gated ? 0 : 1)
          expect(sim.peek('bus_clk')).to eq(gated ? 0 : 1)
          sim.runner_run_cycles(4)
          expect(sim.peek('observed_count')).to eq(gated ? 4 : 5)
          expect(sim.peek('bus_clk')).to eq(1)
        ensure
          sim&.close
        end
      end
    end

    it "waits an extra cycle only for eight-beat Avalon reads on #{backend}" do
      skip "#{backend} backend not available" unless backend_available?(backend)

      [1, 8].each do |beats|
        payload = RHDL::Sim::Native::IR.sim_json(read_harness(beats: beats), backend: backend)
        sim = RHDL::Sim::Native::IR::Simulator.new(payload, backend: backend)
        words = (1..beats).map { |i| i * 0x0101_0101 }
        expect(sim.runner_load_rom(words.pack('V*').bytes, 0xF0000)).to be(true)

        sim.runner_run_cycles(2) # Reset, then accept the Avalon address.
        if beats == 8
          sim.runner_run_cycles(1)
          expect(sim.peek('avm_readdatavalid')).to eq(0)
        end
        words.each do |word|
          sim.runner_run_cycles(1)
          expect(sim.peek('avm_readdatavalid')).to eq(1)
          expect(sim.peek('observed_word')).to eq(word)
        end
      end
    end
  end
end

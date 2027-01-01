# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'tmpdir'
require_relative '../../../../lib/rhdl/cli/tasks/utilities/web_apple2_verilator_build'

RSpec.describe RHDL::CLI::Tasks::WebApple2VerilatorBuild do
  let(:mod) { described_class }

  around do |example|
    original_root = ENV['VERILATOR_ROOT']
    mod.instance_variable_set(:@resolved_verilator_root, nil)
    example.run
    ENV['VERILATOR_ROOT'] = original_root
    mod.instance_variable_set(:@resolved_verilator_root, nil)
  end

  describe '.missing_tools' do
    it 'returns an array of tool names' do
      result = mod.missing_tools
      expect(result).to be_an(Array)
      result.each { |entry| expect(entry).to be_a(String) }
    end

    it 'includes required tools in constants' do
      expect(mod::REQUIRED_TOOLS).to include('verilator', 'em++')
    end
  end

  describe '.tools_available?' do
    it 'matches missing_tools emptiness' do
      expect(mod.tools_available?).to eq(mod.missing_tools.empty?)
    end
  end

  describe '.resolved_verilator_root' do
    it 'uses only the runtime reported by the verified installation' do
      sdk = RHDL::Codegen::Verilog::Toolchain
      allow(sdk).to receive(:check!).and_return(sdk::Installation.new('Verilator 5.048', '/tmp/verilator-root'))
      ENV['VERILATOR_ROOT'] = '/tmp/stale'
      expect(mod.resolved_verilator_root).to eq('/tmp/verilator-root')
    end
  end

  describe '.verilated_runtime_sources' do
    it 'returns runtime source paths under resolved VERILATOR_ROOT' do
      allow(mod).to receive(:resolved_verilator_root).and_return('/tmp/verilator-root')
      expect(mod.verilated_runtime_sources).to eq(
        [
          '/tmp/verilator-root/include/verilated.cpp',
          '/tmp/verilator-root/include/verilated_threads.cpp'
        ]
      )
    end
  end

  describe '.build_signal_entries' do
    it 'contains both inputs and outputs' do
      entries = mod.build_signal_entries
      names = entries.map { |entry| entry[:name] }

      expect(names).to include('clk_14m', 'reset', 'ram_addr', 'pc_debug', 'video', 'read_key', 'video_address')
      expect(entries.find { |entry| entry[:name] == 'clk_14m' }[:kind]).to eq(:in)
      expect(entries.find { |entry| entry[:name] == 'ram_addr' }[:kind]).to eq(:out)
    end

    it 'includes width metadata' do
      entries = mod.build_signal_entries
      expect(entries.find { |entry| entry[:name] == 'ram_addr' }[:width]).to eq(16)
      expect(entries.find { |entry| entry[:name] == 'speaker' }[:width]).to eq(1)
      expect(entries).to include(a_hash_including(name: 'cycle2_debug', width: 1, kind: :out))
    end
  end

  describe '.build_wrapper_source' do
    subject(:source) { mod.build_wrapper_source }

    it 'exports required sim and runner API symbols' do
      %w[
        sim_create sim_destroy sim_free_error sim_wasm_alloc sim_wasm_dealloc
        sim_get_caps sim_signal sim_exec sim_trace sim_blob
        runner_get_caps runner_mem runner_run runner_control runner_probe
      ].each do |name|
        expect(source).to include("export_name(\"#{name}\")"), "missing export #{name}"
      end
    end

    it 'contains Apple II-specific runner constants' do
      expect(source).to include('RUNNER_KIND_APPLE2')
      expect(source).to include('RUNNER_MEM_SPACE_MAIN')
      expect(source).to include('RUNNER_CONTROL_SET_RESET_VECTOR')
    end

    it 'advertises runner mode so the web snapshot loader can set the Apple II reset vector' do
      skip 'C++ compiler unavailable' unless HdlToolchain.which('c++')

      # The wrapper owns the ROM and probe API. A pin-only model exercises
      # both without rebuilding the CPU or requiring Emscripten.
      Dir.mktmpdir('apple2-wrapper') do |dir|
        internal, ports = mod.build_signal_entries.partition { |pin| pin[:field].start_with?('rootp->') }
        fields = internal.map { |pin| pin[:field].delete_prefix('rootp->') }.join(', ')
        pins = ports.map { |pin| pin[:name] }.join(', ')
        File.write(File.join(dir, 'Vapple2___024root.h'), "struct Root { unsigned #{fields}; };")
        File.write(File.join(dir, 'Vapple2.h'), "struct Vapple2 { struct Root* rootp; unsigned #{pins}; void eval() {} };")
        File.write(File.join(dir, 'verilated.h'), 'namespace Verilated { void commandArgs(int, const char**) {} }')
        test = <<~CPP
          #include <cstdio>
          int main() {
            void *ctx = sim_create(nullptr, 0, 14, nullptr);
            auto mode = runner_probe(ctx, RUNNER_PROBE_IS_MODE, 0);
            auto accepted = runner_control(ctx, RUNNER_CONTROL_SET_RESET_VECTOR, 0xB82A, 0);
            uint8_t bytes[2] = {};
            runner_mem(ctx, RUNNER_MEM_OP_READ, RUNNER_MEM_SPACE_MAIN, 0xFFFC, bytes, 2, RUNNER_MEM_FLAG_MAPPED);
            std::printf("mode=%u accepted=%d vector=%02x%02x", mode, accepted, bytes[1], bytes[0]);
            sim_destroy(ctx);
          }
        CPP
        exe = File.join(dir, 'probe')
        log, status = Open3.capture2e('c++', '-std=c++17', '-I', dir, '-x', 'c++', '-', '-o', exe,
                                     stdin_data: source + test)
        expect(status).to be_success, log
        output, status = Open3.capture2e(exe)
        expect(status).to be_success, output
        expect(output).to eq('mode=1 accepted=1 vector=b82a')
      end
    end

    it 'includes Verilator top and cycle bridge logic' do
      expect(source).to include('#include "Vapple2.h"')
      expect(source).to include('run_14m_cycle')
      expect(source).to include('ctx->dut->ram_addr')
    end
  end

  describe '.build' do
    it 'returns false with warning when required tools are missing' do
      allow(mod).to receive(:missing_tools).and_return(['verilator'])
      expect(mod).to receive(:warn).with(/verilator WASM build skipped/)
      expect(mod.build).to be(false)
    end
  end
end

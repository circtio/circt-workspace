# frozen_string_literal: true

require_relative 'web_verilator_build'
require_relative 'web_verilator_signals'

module RHDL
  module CLI
    module Tasks
      # Both standalone CPUs use a 16-bit address bus and byte-wide RAM.
      # The host bridges the actual RTL pins inside the WASM batch. Only
      # stepping, snapshots and memory transfers need to cross the JS ABI.
      module WebByteCpuVerilatorAdapter
        include WebVerilatorBuild
        include WebVerilatorSignals

        PROJECT_ROOT = File.expand_path('../../../../..', __dir__)
        PKG_DIR = File.join(PROJECT_ROOT, 'web/assets/pkg')
        VERILATOR_PREFIX = 'Vcore'
        LINK_EXPORTS = %w[
          sim_create sim_destroy sim_free_error sim_wasm_alloc sim_wasm_dealloc
          sim_get_caps sim_signal sim_exec sim_trace sim_blob
          runner_get_caps runner_mem runner_run runner_control runner_probe
        ].freeze
        MODEL_FLAGS = %w[--x-initial 0 --public-flat-rw].freeze
        CXX_FLAGS = %w[-include cstdint].freeze
        INITIAL_MEMORY = 32 * 1024 * 1024

        def build(dest_dir: PKG_DIR)
          FileUtils.mkdir_p(self::VERILOG_DIR)
          File.write(self::VERILOG_FILE, top_class.to_verilog_hierarchy)
          File.write(self::WRAPPER_SOURCE, build_wrapper_source)
          generate_compat_source
          build_model
          install_wasm(dest_dir)
          puts "  Wrote #{File.join(dest_dir, File.basename(self::WASM_OUTPUT))}"
          true
        end

        def build_wrapper_source
          <<~CPP
            #include "Vcore.h"
            #include "Vcore___024root.h"
            #include "verilated.h"
            #include <algorithm>
            #include <cstdlib>
            #include <cstring>

            double sc_time_stamp() { return 0; }

            struct SimContext {
              Vcore* dut = new Vcore;
              uint8_t memory[65536] = {};
              bool rom[65536] = {};
              uint16_t vector = 0;
              uint32_t toggles = 0;
              bool dirty = false;

              ~SimContext() { delete dut; }

              #{bus_methods}

              void reset() {
                dut->clk = 0;
                dut->rst = 1;
                dut->eval();
                dut->clk = 1;
                dut->eval();
                dut->clk = 0;
                dut->rst = 0;
                resetCPU();
                dirty = false;
                toggles = 0;
                dut->eval();
                settle();
              }

              void run(uint32_t cycles) {
                dirty = false;
                for (uint32_t i = 0; i < cycles; ++i) {
                  dut->clk = 0;
                  dut->eval();
                  bridge();
                  dut->clk = 1;
                  dut->eval();
                }
                // Align the sampled byte with the address visible after
                // the final edge. Do not commit another memory operation.
                settle();
              }
            };

            #{signal_adapter}

            extern "C" {
            void* sim_wasm_alloc(uint32_t size) { return std::malloc(size ? size : 1); }
            void sim_wasm_dealloc(void* ptr, uint32_t) { std::free(ptr); }
            void sim_free_error(char* ptr) { std::free(ptr); }

            SimContext* sim_create(const char*, uint32_t, uint32_t, char** error) {
              if (error) *error = nullptr;
              static const char* argv[] = { "web" };
              Verilated::commandArgs(1, argv);
              auto* ctx = new SimContext;
              ctx->reset();
              return ctx;
            }
            void sim_destroy(SimContext* ctx) { delete ctx; }
            int sim_get_caps(SimContext* ctx, uint32_t* out) {
              if (!ctx || !out) return 0;
              *out = 1u | (1u << 4); // indexed signals, batched runner
              return 1;
            }

            int sim_exec(SimContext* ctx, uint32_t op, uint32_t n, uint32_t, uint32_t* out, char**) {
              if (!ctx || !out) return 0;
              *out = 0;
              switch (op) {
                // Driven-clock mode and the 6502 bootstrap set clk themselves.
                case 0: case 1: case 2: ctx->dut->eval(); return 1;
                case 5: ctx->reset(); return 1;
                case 6: ctx->run(n); *out = n; return 1;
                case 7: *out = SIGNAL_COUNT; return 1;
                case 8: *out = REGISTER_COUNT; return 1;
                default: return 0;
              }
            }
            int sim_trace(SimContext*, uint32_t, const char*, uint32_t*) { return 0; }

            int runner_get_caps(SimContext* ctx, uint32_t* caps) {
              if (!ctx || !caps) return 0;
              caps[0] = #{self::KIND};
              caps[1] = 3; // RAM and ROM
              caps[2] = 3; // reset vector and speaker reset
              caps[3] = 7; // kind, mode and speaker
              return 1;
            }

            uint32_t runner_mem(SimContext* ctx, uint32_t op, uint32_t space, uint32_t offset,
                                uint8_t* bytes, uint32_t length, uint32_t) {
              if (!ctx || !bytes || space > 1 || offset >= 65536 || op > 2) return 0;
              length = std::min(length, 65536u - offset);
              if (op == 0) {
                std::memcpy(ctx->memory + offset, bytes, length);
                if (space == 1) std::memset(ctx->rom + offset, 1, length);
              } else if (op == 1) {
                std::memcpy(bytes, ctx->memory + offset, length);
              } else {
                for (uint32_t i = 0; i < length; ++i)
                  if (!ctx->rom[offset + i]) ctx->memory[offset + i] = bytes[i];
              }
              return length;
            }

            int runner_run(SimContext* ctx, uint32_t cycles, uint8_t key, uint32_t ready,
                           uint32_t, uint32_t* out) {
              if (!ctx || !out) return 0;
              const auto before = ctx->toggles;
              const bool accepted = ready && ctx->sendKey(key);
              ctx->run(cycles);
              out[0] = ctx->dirty;
              out[1] = accepted;
              out[2] = cycles;
              out[3] = ctx->toggles - before;
              out[4] = 0;
              return 1;
            }

            int runner_control(SimContext* ctx, uint32_t op, uint32_t value, uint32_t) {
              if (!ctx) return 0;
              if (op == 0) { ctx->setVector(value); return 1; }
              if (op == 1) { ctx->toggles = 0; return 1; }
              return 0;
            }
            uint32_t runner_probe(SimContext* ctx, uint32_t op, uint32_t) {
              if (!ctx) return 0;
              return op == 0 ? #{self::KIND} : op == 1 ? 1 : op == 2 ? ctx->toggles : 0;
            }
            }
          CPP
        end
      end

      module WebCpu8VerilatorBuild
        include WebByteCpuVerilatorAdapter
        extend self

        KIND = 4
        TOP_MODULE = 'cpu_cpu'
        BUILD_DIR = File.join(PROJECT_ROOT, 'web/build/verilator/cpu')
        VERILOG_DIR = File.join(BUILD_DIR, 'verilog')
        VERILOG_FILE = File.join(VERILOG_DIR, 'cpu.v')
        WRAPPER_SOURCE = File.join(BUILD_DIR, 'cpu_wrapper.cpp')
        COMPAT_SOURCE = File.join(BUILD_DIR, 'cpu_compat.cpp')
        WASM_OUTPUT = File.join(BUILD_DIR, 'cpu_verilator.wasm')

        def top_class
          require File.join(PROJECT_ROOT, 'examples/8bit/hdl/cpu/cpu')
          RHDL::HDL::CPU::CPU
        end

        def bus_methods
          <<~CPP
            void setVector(uint16_t addr) { vector = addr; }
            void resetCPU() { dut->rootp->cpu_cpu__DOT__pc_reg__DOT__q_q = vector; }
            bool sendKey(uint8_t) { return false; } // keyboard uses mapped RAM
            void settle() {
              dut->mem_data_in = memory[dut->mem_addr];
              dut->eval();
            }
            void bridge() {
              const auto addr = dut->mem_addr;
              if (dut->mem_write_en && !rom[addr]) {
                memory[addr] = dut->mem_data_out;
                dirty |= addr >= 0x800 && addr < 0x800 + 80 * 24;
              }
              settle();
            }
          CPP
        end
      end

      module WebMos6502VerilatorBuild
        include WebByteCpuVerilatorAdapter
        extend self

        KIND = 2
        TOP_MODULE = 'mos6502_cpu'
        BUILD_DIR = File.join(PROJECT_ROOT, 'web/build/verilator/mos6502')
        VERILOG_DIR = File.join(BUILD_DIR, 'verilog')
        VERILOG_FILE = File.join(VERILOG_DIR, 'mos6502.v')
        WRAPPER_SOURCE = File.join(BUILD_DIR, 'mos6502_wrapper.cpp')
        COMPAT_SOURCE = File.join(BUILD_DIR, 'mos6502_compat.cpp')
        WASM_OUTPUT = File.join(BUILD_DIR, 'mos6502_verilator.wasm')

        def top_class
          require File.join(PROJECT_ROOT, 'examples/mos6502/hdl/cpu')
          RHDL::Examples::MOS6502::CPU
        end

        def bus_methods
          <<~CPP
            void setVector(uint16_t addr) {
              memory[0xfffc] = addr;
              memory[0xfffd] = addr >> 8;
            }
            void resetCPU() {
              dut->rdy = dut->irq = dut->nmi = 1;
              dut->ext_pc_load_en = dut->ext_sp_load_en = 0;
              dut->ext_a_load_en = dut->ext_x_load_en = dut->ext_y_load_en = 0;
            }
            bool sendKey(uint8_t key) {
              if (memory[0xc000] & 0x80) return false;
              memory[0xc000] = key | 0x80;
              return true;
            }
            void settle() {
              if (dut->rw) dut->data_in = memory[dut->addr];
              dut->eval();
            }
            void bridge() {
              const auto addr = dut->addr;
              if (addr == 0xc030) ++toggles;
              if (addr == 0xc010) memory[0xc000] &= 0x7f;
              if (!dut->rw && !rom[addr]) {
                memory[addr] = dut->data_out;
                dirty |= (addr >= 0x400 && addr < 0x800) || (addr >= 0x2000 && addr < 0x6000);
              }
              settle();
            }
          CPP
        end
      end
    end
  end
end

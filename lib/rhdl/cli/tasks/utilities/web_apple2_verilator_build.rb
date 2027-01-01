# frozen_string_literal: true

require 'fileutils'
require_relative 'web_verilator_build'
require_relative 'web_verilator_signals'

module RHDL
  module CLI
    module Tasks
      # Builds a Verilator-compiled Apple II WASM module for web benchmarking.
      #
      # Pipeline:
      #   RHDL -> Verilog -> Verilator C++ -> em++ -> apple2_verilator.wasm
      #
      # The produced module exports the same sim_/runner_ ABI surface used by
      # the web benchmark harness.
      module WebApple2VerilatorBuild
        PROJECT_ROOT = File.expand_path('../../../../..', __dir__)
        BUILD_DIR = File.join(PROJECT_ROOT, 'web', 'build', 'verilator', 'build')
        VERILOG_DIR = File.join(BUILD_DIR, 'verilog')
        VERILOG_FILE = File.join(VERILOG_DIR, 'apple2.v')
        WRAPPER_SOURCE = File.join(BUILD_DIR, 'verilator_wasm_wrapper.cpp')
        COMPAT_SOURCE = File.join(BUILD_DIR, 'verilator_wasm_compat.cpp')
        WASM_OUTPUT = File.join(BUILD_DIR, 'apple2_verilator.wasm')
        PKG_DIR = File.join(PROJECT_ROOT, 'web', 'assets', 'pkg')
        PKG_OUTPUT = File.join(PKG_DIR, 'apple2_verilator.wasm')

        TOP_MODULE = 'apple2_apple2'
        VERILATOR_PREFIX = 'Vapple2'

        RAM_SIZE = 48 * 1024
        ROM_SIZE = 12 * 1024

        REQUIRED_TOOLS = %w[verilator em++].freeze
        LINK_EXPORTS = %w[
          sim_create sim_destroy sim_free_error sim_wasm_alloc sim_wasm_dealloc
          sim_get_caps sim_signal sim_exec sim_trace sim_blob
          runner_get_caps runner_mem runner_run runner_control runner_probe
        ].freeze

        MODEL_FLAGS = %w[--x-initial unique --public-flat-rw].freeze
        CXX_FLAGS = %w[-include cstdint].freeze
        INITIAL_MEMORY = 64 * 1024 * 1024

        extend WebVerilatorBuild
        extend WebVerilatorSignals
        module_function

        # Build the Verilator Apple II WASM module.
        # Returns true if the WASM was built, false if skipped.
        def build(dest_dir: PKG_DIR)
          missing = missing_tools
          unless missing.empty?
            warn "WARNING: verilator WASM build skipped; missing tools: #{missing.join(', ')}"
            return false
          end

          verilated_cpp, verilated_threads_cpp = verilated_runtime_sources
          unless File.file?(verilated_cpp) && File.file?(verilated_threads_cpp)
            warn "WARNING: verilator runtime sources not found under #{resolved_verilator_root}"
            return false
          end

          FileUtils.mkdir_p(BUILD_DIR)
          FileUtils.mkdir_p(VERILOG_DIR)
          FileUtils.mkdir_p(dest_dir)

          puts 'Building verilator Apple II WASM module...'

          export_verilog
          generate_cpp_wrapper
          generate_compat_source
          build_model
          install_wasm(dest_dir)

          puts "  Wrote #{File.join(dest_dir, 'apple2_verilator.wasm')}"
          true
        end

        def missing_tools
          REQUIRED_TOOLS.select { |tool| !tool_available?(tool) }
        end

        def tools_available?
          missing_tools.empty?
        end

        def top_class
          require File.join(PROJECT_ROOT, 'examples/apple2/hdl/apple2')
          RHDL::Examples::Apple2::Apple2
        end

        def build_wrapper_source
          <<~CPP
            #include "Vapple2.h"
            #include "Vapple2___024root.h"
            #include "verilated.h"

            #include <cstdint>
            #include <cstdlib>
            #include <cstring>

            // Verilator runtime hook.
            double sc_time_stamp() { return 0; }

            namespace {
            constexpr uint32_t kRamSize = #{RAM_SIZE};
            constexpr uint32_t kRomSize = #{ROM_SIZE};

            struct SimContext {
              Vapple2* dut;
              uint8_t ram[kRamSize];
              uint8_t rom[kRomSize];
              uint8_t prev_speaker;
              uint32_t speaker_toggles;
              uint32_t text_dirty;
              bool key_cleared;
              uint32_t sub_cycles;
              uint32_t cycle_count;
            };

            static SimContext g_ctx{};
            static bool g_ctx_initialized = false;

            #{signal_adapter}

            static void run_14m_cycle(SimContext* ctx) {
              ctx->dut->clk_14m = 0;
              ctx->dut->eval();

              const uint32_t ram_addr = static_cast<uint32_t>(ctx->dut->ram_addr) & 0xFFFFu;
              if (ram_addr >= 0xD000u && ram_addr <= 0xFFFFu) {
                const uint32_t rom_offset = ram_addr - 0xD000u;
                ctx->dut->ram_do = (rom_offset < kRomSize) ? ctx->rom[rom_offset] : 0;
              } else if (ram_addr >= 0xC000u) {
                ctx->dut->ram_do = 0;
              } else if (ram_addr < kRamSize) {
                ctx->dut->ram_do = ctx->ram[ram_addr];
              } else {
                ctx->dut->ram_do = 0;
              }
              ctx->dut->eval();

              // K[7] is the PS/2 latch. Retain its falling edge even when
              // the entire keyboard transaction fits inside a fast batch.
              const bool held = ctx->dut->rootp->apple2_apple2__DOT__k & 0x80u;
              ctx->dut->clk_14m = 1;
              ctx->dut->eval();
              // Keep derived-clock behavior consistent with the native runner.
              ctx->dut->eval();

              if (held && !(ctx->dut->rootp->apple2_apple2__DOT__k & 0x80u)) ctx->key_cleared = true;

              if (ctx->dut->ram_we) {
                const uint32_t write_addr = static_cast<uint32_t>(ctx->dut->ram_addr) & 0xFFFFu;
                if (write_addr < 0xC000u && write_addr < kRamSize) {
                  ctx->ram[write_addr] = static_cast<uint8_t>(ctx->dut->d) & 0xFFu;
                  if ((write_addr >= 0x0400u && write_addr <= 0x07FFu)
                      || (write_addr >= 0x2000u && write_addr <= 0x5FFFu)) {
                    ctx->text_dirty = 1;
                  }
                }
              }

              const uint8_t speaker = static_cast<uint8_t>(ctx->dut->speaker) & 0x1u;
              if (speaker != ctx->prev_speaker) {
                ctx->speaker_toggles++;
                ctx->prev_speaker = speaker;
              }
            }
            }  // namespace

            extern "C" {
            // Capability flags mirrored from web/app/components/sim/runtime/wasm_ir_simulator.mjs
            #define SIM_CAP_SIGNAL_INDEX       (1u << 0)
            #define SIM_CAP_RUNNER_INTERP_JIT  (1u << 4)
            #define SIM_CAP_RUNNER             (1u << 6)

            // Exec ops
            #define SIM_EXEC_EVALUATE      0
            #define SIM_EXEC_TICK          1
            #define SIM_EXEC_TICK_FORCED   2
            #define SIM_EXEC_RESET         5
            #define SIM_EXEC_RUN_TICKS     6
            #define SIM_EXEC_SIGNAL_COUNT  7
            #define SIM_EXEC_REG_COUNT     8

            // Runner constants
            #define RUNNER_KIND_APPLE2      1
            #define RUNNER_MEM_OP_LOAD      0
            #define RUNNER_MEM_OP_READ      1
            #define RUNNER_MEM_OP_WRITE     2
            #define RUNNER_MEM_SPACE_MAIN   0
            #define RUNNER_MEM_SPACE_ROM    1
            #define RUNNER_MEM_FLAG_MAPPED  1

            #define RUNNER_CONTROL_SET_RESET_VECTOR 0
            #define RUNNER_CONTROL_RESET_SPEAKER    1

            #define RUNNER_PROBE_KIND            0
            #define RUNNER_PROBE_IS_MODE         1
            #define RUNNER_PROBE_SPEAKER_TOGGLES 2
            #define RUNNER_PROBE_SIGNAL          9

            struct RunnerRunResult {
              int32_t text_dirty;
              int32_t key_cleared;
              uint32_t cycles_run;
              uint32_t speaker_toggles;
              uint32_t frames_completed;
            };

            static uint32_t normalize_rom_offset(uint32_t offset) {
              if (offset >= 0xD000u && offset <= 0xFFFFu) {
                return offset - 0xD000u;
              }
              return offset;
            }

            __attribute__((export_name("sim_create")))
            void* sim_create(const char* json, uint32_t json_len, uint32_t sub_cycles, uint32_t* err_out) {
              (void)json;
              (void)json_len;
              if (err_out) *err_out = 0;

              if (!g_ctx_initialized) {
                const char* empty_args[] = {""};
                Verilated::commandArgs(1, empty_args);
                g_ctx.dut = new Vapple2();
                g_ctx_initialized = true;
              }

              std::memset(g_ctx.ram, 0, sizeof(g_ctx.ram));
              std::memset(g_ctx.rom, 0, sizeof(g_ctx.rom));
              g_ctx.prev_speaker = 0;
              g_ctx.speaker_toggles = 0;
              g_ctx.text_dirty = 0;
              g_ctx.sub_cycles = (sub_cycles > 0 && sub_cycles <= 14) ? sub_cycles : 14;
              g_ctx.cycle_count = 0;

              g_ctx.dut->clk_14m = 0;
              g_ctx.dut->flash_clk = 0;
              g_ctx.dut->reset = 1;
              g_ctx.dut->ram_do = 0;
              g_ctx.dut->pd = 0;
              g_ctx.dut->ps2_clk = 1;
              g_ctx.dut->ps2_data = 1;
              g_ctx.dut->gameport = 0;
              g_ctx.dut->pause = 0;
              g_ctx.dut->eval();

              return &g_ctx;
            }

            __attribute__((export_name("sim_destroy")))
            void sim_destroy(void* ctx_ptr) {
              (void)ctx_ptr;
              if (!g_ctx_initialized) return;
              delete g_ctx.dut;
              g_ctx.dut = nullptr;
              g_ctx_initialized = false;
            }

            __attribute__((export_name("sim_free_error")))
            void sim_free_error(void* err) {
              (void)err;
            }

            __attribute__((export_name("sim_wasm_alloc")))
            void* sim_wasm_alloc(uint32_t size) {
              return std::malloc(size > 0 ? size : 1);
            }

            __attribute__((export_name("sim_wasm_dealloc")))
            void sim_wasm_dealloc(void* ptr, uint32_t size) {
              (void)size;
              std::free(ptr);
            }

            __attribute__((export_name("sim_get_caps")))
            int32_t sim_get_caps(const void* ctx_ptr, uint32_t* caps_out) {
              if (!ctx_ptr || !caps_out) return 0;
              *caps_out = SIM_CAP_SIGNAL_INDEX | SIM_CAP_RUNNER_INTERP_JIT | SIM_CAP_RUNNER;
              return 1;
            }

            __attribute__((export_name("sim_exec")))
            int32_t sim_exec(void* ctx_ptr, uint32_t op, uint32_t arg0, uint32_t arg1,
                             uint32_t* out_value, uint32_t* err_out) {
              auto* ctx = static_cast<SimContext*>(ctx_ptr);
              (void)arg1;
              (void)err_out;
              if (!ctx || !ctx->dut) return 0;

              switch (op) {
              case SIM_EXEC_EVALUATE:
                ctx->dut->eval();
                if (out_value) *out_value = 1;
                return 1;
              case SIM_EXEC_TICK:
              case SIM_EXEC_TICK_FORCED:
                run_14m_cycle(ctx);
                if (out_value) *out_value = 1;
                return 1;
              case SIM_EXEC_RESET:
                ctx->speaker_toggles = 0;
                ctx->dut->reset = 1;
                for (int i = 0; i < 14; i++) run_14m_cycle(ctx);
                ctx->dut->reset = 0;
                for (int i = 0; i < 140; i++) run_14m_cycle(ctx);
                ctx->cycle_count = 0;
                if (out_value) *out_value = 1;
                return 1;
              case SIM_EXEC_RUN_TICKS:
                for (uint32_t i = 0; i < arg0; i++) run_14m_cycle(ctx);
                if (out_value) *out_value = arg0;
                return 1;
              case SIM_EXEC_SIGNAL_COUNT:
                if (out_value) *out_value = static_cast<uint32_t>(SIGNAL_COUNT);
                return 1;
              case SIM_EXEC_REG_COUNT:
                if (out_value) *out_value = REGISTER_COUNT;
                return 1;
              default:
                return 0;
              }
            }

            __attribute__((export_name("sim_trace")))
            int32_t sim_trace(void* ctx_ptr, uint32_t op, const char* str_arg, uint32_t* out_value) {
              (void)ctx_ptr;
              (void)str_arg;
              if (out_value) *out_value = 0;
              return (op == 3) ? 1 : 0;
            }

            __attribute__((export_name("runner_get_caps")))
            int32_t runner_get_caps(const void* ctx_ptr, uint32_t* caps_out) {
              if (!ctx_ptr || !caps_out) return 0;
              caps_out[0] = RUNNER_KIND_APPLE2;
              caps_out[1] = (1u << RUNNER_MEM_SPACE_MAIN) | (1u << RUNNER_MEM_SPACE_ROM);
              caps_out[2] = (1u << RUNNER_CONTROL_SET_RESET_VECTOR) | (1u << RUNNER_CONTROL_RESET_SPEAKER);
              caps_out[3] = (1u << RUNNER_PROBE_KIND) | (1u << RUNNER_PROBE_IS_MODE)
                          | (1u << RUNNER_PROBE_SPEAKER_TOGGLES) | (1u << RUNNER_PROBE_SIGNAL);
              return 1;
            }

            __attribute__((export_name("runner_mem")))
            uint32_t runner_mem(void* ctx_ptr, uint32_t op, uint32_t space,
                                uint32_t offset, uint8_t* data, uint32_t len, uint32_t flags) {
              auto* ctx = static_cast<SimContext*>(ctx_ptr);
              if (!ctx || !data) return 0;

              uint8_t* mem = nullptr;
              uint32_t mem_size = 0;
              uint32_t mem_offset = offset;
              switch (space) {
              case RUNNER_MEM_SPACE_MAIN:
                mem = ctx->ram;
                mem_size = kRamSize;
                break;
              case RUNNER_MEM_SPACE_ROM:
                mem = ctx->rom;
                mem_size = kRomSize;
                mem_offset = normalize_rom_offset(offset);
                break;
              default:
                return 0;
              }

              switch (op) {
              case RUNNER_MEM_OP_LOAD:
              case RUNNER_MEM_OP_WRITE: {
                uint32_t count = 0;
                for (uint32_t i = 0; i < len && (mem_offset + i) < mem_size; i++) {
                  mem[mem_offset + i] = data[i];
                  count++;
                }
                return count;
              }
              case RUNNER_MEM_OP_READ: {
                if (space == RUNNER_MEM_SPACE_MAIN && (flags & RUNNER_MEM_FLAG_MAPPED)) {
                  uint32_t count = 0;
                  for (uint32_t i = 0; i < len; i++) {
                    const uint32_t addr = (offset + i) & 0xFFFFu;
                    if (addr >= 0xD000u) {
                      const uint32_t ro = addr - 0xD000u;
                      data[i] = (ro < kRomSize) ? ctx->rom[ro] : 0;
                    } else if (addr >= 0xC000u) {
                      data[i] = 0;
                    } else {
                      data[i] = (addr < kRamSize) ? ctx->ram[addr] : 0;
                    }
                    count++;
                  }
                  return count;
                }

                uint32_t count = 0;
                for (uint32_t i = 0; i < len && (mem_offset + i) < mem_size; i++) {
                  data[i] = mem[mem_offset + i];
                  count++;
                }
                return count;
              }
              default:
                return 0;
              }
            }

            __attribute__((export_name("runner_run")))
            int32_t runner_run(void* ctx_ptr, uint32_t cycles, uint8_t key_data,
                               int32_t key_ready, uint32_t mode, RunnerRunResult* result) {
              auto* ctx = static_cast<SimContext*>(ctx_ptr);
              if (!ctx || !ctx->dut) return 0;
              (void)key_data;
              (void)key_ready;
              (void)mode;

              ctx->text_dirty = 0;
              ctx->key_cleared = false;
              ctx->speaker_toggles = 0;

              const uint32_t n_14m = cycles * ctx->sub_cycles;
              for (uint32_t i = 0; i < n_14m; i++) {
                run_14m_cycle(ctx);
              }
              ctx->cycle_count += cycles;

              if (result) {
                result->text_dirty = ctx->text_dirty ? 1 : 0;
                result->key_cleared = ctx->key_cleared ? 1 : 0;
                result->cycles_run = cycles;
                result->speaker_toggles = ctx->speaker_toggles;
                result->frames_completed = 0;
              }
              return 1;
            }

            __attribute__((export_name("runner_control")))
            int32_t runner_control(void* ctx_ptr, uint32_t op, uint32_t arg0, uint32_t arg1) {
              auto* ctx = static_cast<SimContext*>(ctx_ptr);
              if (!ctx || !ctx->dut) return 0;
              (void)arg1;

              switch (op) {
              case RUNNER_CONTROL_SET_RESET_VECTOR:
                if (0x2FFDu < kRomSize) {
                  ctx->rom[0x2FFCu] = static_cast<uint8_t>(arg0 & 0xFFu);
                  ctx->rom[0x2FFDu] = static_cast<uint8_t>((arg0 >> 8) & 0xFFu);
                }
                return 1;
              case RUNNER_CONTROL_RESET_SPEAKER:
                ctx->speaker_toggles = 0;
                ctx->prev_speaker = static_cast<uint8_t>(ctx->dut->speaker) & 0x1u;
                return 1;
              default:
                return 0;
              }
            }

            __attribute__((export_name("runner_probe")))
            uint32_t runner_probe(void* ctx_ptr, uint32_t op, uint32_t arg0) {
              auto* ctx = static_cast<SimContext*>(ctx_ptr);
              if (!ctx || !ctx->dut) return 0;

              switch (op) {
              case RUNNER_PROBE_KIND:
                return RUNNER_KIND_APPLE2;
              case RUNNER_PROBE_IS_MODE:
                return 1;
              case RUNNER_PROBE_SPEAKER_TOGGLES:
                return ctx->speaker_toggles;
              case RUNNER_PROBE_SIGNAL:
                if (arg0 >= static_cast<uint32_t>(SIGNAL_COUNT)) return 0;
                return signal_read(ctx, arg0);
              default:
                return 0;
              }
            }
            }  // extern "C"
          CPP
        end

        def generate_cpp_wrapper
          File.write(WRAPPER_SOURCE, build_wrapper_source)
        end

        def export_verilog
          puts '  Exporting Apple2 to Verilog...'
          File.write(VERILOG_FILE, top_class.to_verilog_hierarchy)
        end
      end
    end
  end
end

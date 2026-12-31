# frozen_string_literal: true

# Select by file *before* requiring any spec or starting a compiler. Defaults
# come from measured wall times, including shared setup. A new file runs in
# med unless a path group below assigns it to short or full.
module SpecLevels
  LEVELS = %i[short med full].freeze
  OPT_INS = %w[
    INCLUDE_SLOW_TESTS RUN_SLOW_TESTS
    RHDL_ENABLE_NON_VERILATOR_GAMEBOY_PARITY RHDL_LINUX_INCLUDE_COMPILER
  ].freeze

  # Patterns are relative to spec/, without the _spec.rb suffix.
  SHORT = %w[
    rhdl/{dsl*,gemspec,verilog_export}
    rhdl/diagram/**/*
    rhdl/hdl/**/*
    rhdl/cli/{config,rakefile_interface,task}
    rhdl/cli/tasks/{ao486,apple2,benchmark,diagram,disk_convert,export,hygiene,mos6502,tui}_task
    rhdl/cli/tasks/{import_task_mixed,web*}
    rhdl/cli/tasks/utilities/*
    rhdl/codegen/{build_manifest,schematic_live_signals}
    rhdl/codegen/circt/{api,arc_probes,verified_module,origins,circt_core,feedback,flatten,import,import_cleanup,mlir}
    rhdl/codegen/circt/{firrtl_frontend,firrtl_aggregates,ordered_assignments,raise,runtime_json,to_mlir_hierarchy_performance,typed_array}
    rhdl/sim/native/{abi,debug/*,ir/plan}
    examples/8bit/hdl/cpu/{assembler,behavioral_cpu,instruction_decoder}
    examples/{a2o,boom,nvdla,sparc_t2}/*
    examples/processor
    examples/ao486/utilities/runners/*
    examples/apple2/{input,output}/*
    examples/gameboy/hdl/{cpu/alu,cpu/mcode,cpu/registers,dma/*,memory/*,timer}
    examples/gameboy/utilities/{hdl_loader,import_cli,import_source_cache,tasks/*}
    examples/mos6502/hdl/{registers/*,address_gen/*,memory}
    examples/riscv_mini/ruby
    examples/riscv/{assembler_fp_encoding,fp_register_file,plic,register_file,uart,virtio_blk}
    examples/sparc64/runners/{arcilator,headless,ir,verilator}_runner
    examples/sparc64/runners/{ir_runner_mlir_opt_matrix,multicore,program_image_builder,toolchain}
    examples/sparc_t1/{build,import,simulator}
    examples/sparc_t1/diagnostics/{contract,witness}
  ].freeze

  # Cold full-chip builds and boots can take minutes even in examples
  # without :slow. Mirrored sources also share a costly inventory.
  FULL_ONLY = %w[
    examples/{ao486,sparc64}/import/unit/*/**/*
    examples/{ao486,sparc64}/import/{system_importer,unit/runtime_import_session}
    examples/ao486/import/{cpu*,parity,roundtrip,runtime*,trace_patch_series,verilator_reference_component_parity}
    examples/ao486/integration/{*_runner,*_runtime,*_boot_smoke,runner_interface,software_loading}
    examples/apple2/integration/**/*
    examples/gameboy/hdl/{gb,ppu/video,ppu/video_pipeline}
    examples/gameboy/import/gameplay
    examples/mos6502/integration/{karateka_divergence,verilator_runner}
    examples/riscv_mini/upstream
    examples/sparc64/integration/**/*
    examples/sparc64/runners/{import_loader,ir_runner_mlir_profile}
    examples/sparc_t1/{processor/boot,reusable_cells}
    examples/sparc_t1/diagnostics/{generation,sun_dram}
    rhdl/sim/native/ir/sparc64_runner_extension
  ].freeze

  def self.select(files, level)
    raise ArgumentError, "Unknown test level #{level.inspect}" unless LEVELS.include?(level)
    return files if level == :full

    files.select do |file|
      path = file.delete_prefix('spec/').delete_suffix('_spec.rb')
      next false if matches?(path, FULL_ONLY)

      level == :med || matches?(path, SHORT)
    end
  end

  def self.matches?(path, patterns)
    patterns.any? { |glob| File.fnmatch?(glob, path, File::FNM_PATHNAME | File::FNM_EXTGLOB) }
  end
  private_class_method :matches?

  def self.environment(level)
    # Passing nil to spawn unsets inherited flags, even a truthy "0".
    OPT_INS.to_h { |name| [name, level == :full ? '1' : nil] }
  end
end

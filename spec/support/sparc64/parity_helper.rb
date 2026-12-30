# frozen_string_literal: true

require 'digest'
require 'fileutils'
require 'json'
require 'open3'
require 'set'
require 'timeout'

require_relative '../../../examples/sparc64/utilities/import/system_importer'

module Sparc64ParityHelper
  RAISE_DEGRADE_OPS = %w[
    raise.behavior
    raise.expr
    raise.memory_read
    raise.case
    raise.sequential
  ].freeze
  PLACEHOLDER_PATTERNS = [
    /placeholder/i,
    /partial output/i,
    /unsupported/i,
    /fallback/i,
    /unable to raise/i
  ].freeze
  CLOCK_CANDIDATES = %w[
    clk
    clock
    clk_i
    clock_i
    rclk
    clk_sys
    sysclk
    sys_clock_i
  ].freeze
  RESET_CANDIDATES = %w[
    rst
    rst_i
    rstn
    rst_n
    reset
    reset_i
    resetn
    reset_n
    reset_ni
    sysrst
    sys_rst
  ].freeze
  QUIESCENT_INPUT_PATTERNS = [
    /\Ase\z/i,
    /\Asi\z/i,
    /_vld\b/i,
    /rdreq/i,
    /wrreq/i,
    /invreq/i,
    /stallreq/i,
    /quad_ld/i,
    /scan/i,
    /test/i,
    /bist/i,
    /mbist/i,
    /jtag/i
  ].freeze
  VERILATOR_WARNING_FLAGS = %w[
    --no-timing
    -Wno-fatal
    -Wno-ASCRANGE
    -Wno-MULTIDRIVEN
    -Wno-PINMISSING
    -Wno-WIDTHEXPAND
    -Wno-WIDTHTRUNC
    -Wno-UNOPTFLAT
    -Wno-CASEINCOMPLETE
  ].freeze
  VERILATOR_DEFAULT_FLAGS = %w[
    -DFPGA_SYN
    -DNO_SCAN
    -DCMP_CLK_PERIOD=1333
  ].freeze

  module_function

  LARGE_VECTOR_DESIGN_BYTES = 1024 * 1024
  # The complete S1 with real SRAMs takes about 100s to flatten and export.
  COMPILER_RUNTIME_EXPORT_TIMEOUT = ENV.fetch('SPARC64_COMPILER_RUNTIME_EXPORT_TIMEOUT', 240).to_f

  def diagnostic_messages(diagnostics)
    Array(diagnostics).map do |diag|
      if diag.respond_to?(:message)
        "[#{diag.respond_to?(:severity) ? diag.severity : 'warning'}]" \
          "#{diag.respond_to?(:op) && diag.op ? " #{diag.op}:" : ''} #{diag.message}"
      elsif diag.is_a?(Hash)
        "[#{diag['severity'] || diag[:severity] || 'warning'}]" \
          "#{diag['op'] || diag[:op] ? " #{diag['op'] || diag[:op]}:" : ''} #{diag['message'] || diag[:message]}"
      else
        diag.to_s
      end
    end
  end

  def degrade_diagnostics(diagnostics)
    Array(diagnostics).select do |diag|
      op = if diag.respond_to?(:op)
             diag.op.to_s
           elsif diag.is_a?(Hash)
             (diag['op'] || diag[:op]).to_s
           end
      RAISE_DEGRADE_OPS.include?(op)
    end
  end

  def placeholder_diagnostics(diagnostics)
    Array(diagnostics).select do |diag|
      message = if diag.respond_to?(:message)
                  diag.message.to_s
                elsif diag.is_a?(Hash)
                  (diag['message'] || diag[:message]).to_s
                else
                  diag.to_s
                end
      PLACEHOLDER_PATTERNS.any? { |pattern| pattern.match?(message) }
    end
  end

  def rhdl_level_report(generated_ruby_path:, original_verilog_path:, module_name:, suite_raise_diagnostics: [],
                        component_class: nil, expected_verilog_path: nil)
    source = File.read(generated_ruby_path)
    expected_verilog = File.read(expected_verilog_path || original_verilog_path)
    expected_body = module_body(expected_verilog, module_name)
    actual_level = infer_actual_rhdl_level(source)
    expected_level = infer_expected_rhdl_level(
      expected_verilog,
      module_name: module_name,
      actual_level: actual_level
    )
    if source.match?(/^\s+instance\s+/)
      expected_level = :behavioral if actual_level == :behavioral
      expected_level = :structural if actual_level == :structural
    end
    issues = []

    issues.concat(diagnostic_messages(degrade_diagnostics(suite_raise_diagnostics)).map { |line| "raise degrade: #{line}" })
    issues.concat(
      diagnostic_messages(placeholder_diagnostics(suite_raise_diagnostics)).map { |line| "placeholder output: #{line}" }
    )

    if expected_level == :sequential && !source.include?('sequential clock:')
      issues << "expected sequential DSL for #{module_name}, but #{generated_ruby_path} does not include `sequential clock:`"
    end
    if %i[sequential behavioral].include?(expected_level) && !source.include?('behavior do') &&
       !(expected_level == :sequential && registered_outputs_only?(expected_body, source))
      issues << "expected behavioral DSL for #{module_name}, but #{generated_ruby_path} does not include `behavior do`"
    end
    if expected_level == :structural && actual_level == :unknown && !outputless_module?(expected_body)
      issues << "expected at least structural DSL for #{module_name}, but #{generated_ruby_path} has no recognizable wiring/behavior blocks"
    end
    if source.match?(/TODO|unsupported|fallback/i)
      issues << "generated Ruby source for #{module_name} still contains fallback/placeholder text"
    end

    if component_class
      unless component_class.respond_to?(:verilog_module_name)
        issues << "#{component_class} does not expose `verilog_module_name`"
      end
      unless component_class.respond_to?(:to_circt_design)
        issues << "#{component_class} does not expose `to_circt_design`"
      end
      if component_class.respond_to?(:verilog_module_name) && component_class.verilog_module_name.to_s != module_name.to_s
        issues << "component class verilog_module_name=#{component_class.verilog_module_name.inspect} does not match #{module_name.inspect}"
      end
    end

    {
      expected_level: expected_level,
      actual_level: actual_level,
      source: source,
      issues: issues
    }
  end

  def deterministic_vector_plan(component_class:, functional_steps: 8, combinational_steps: 10, seed: nil)
    ports = component_ports(component_class)
    inputs = ports.reject { |port| port[:direction] == :out }
    clock_name = detect_clock_name(inputs)
    reset_info = detect_reset_info(inputs)
    seed ||= "#{component_class.respond_to?(:verilog_module_name) ? component_class.verilog_module_name : component_class.name}:sparc64"
    sequential = sequential_component?(component_class)

    steps = if sequential
              reset_steps(inputs, clock_name: clock_name, reset_info: reset_info, seed: seed) +
                functional_vector_steps(inputs, clock_name: clock_name, reset_info: reset_info,
                                        seed: seed, count: functional_steps)
            else
              functional_vector_steps(inputs, clock_name: clock_name, reset_info: reset_info,
                                      seed: seed, count: combinational_steps)
            end

    {
      clock_name: clock_name,
      reset_info: reset_info,
      sequential: sequential,
      steps: steps
    }
  end

  def ir_runtime_report(component_class:, vector_plan:)
    unless native_ir_available?
      return { success: false, error: 'IR native parity backend unavailable', fallback_allowed: true }
    end

    runtime_probe = compiler_runtime_probe(component_class)
    unless runtime_probe[:success]
      return { success: false, error: "IR compiler runtime export failed: #{runtime_probe[:error]}" }
    end

    backend = runtime_probe.fetch(:backend)
    sim = RHDL::Sim::Native::IR::Simulator.new(
      runtime_probe.fetch(:plan),
      backend: backend,
      sub_cycles: 0
    )
    outputs = component_ports(component_class).select { |port| port[:direction] == :out }

    results = vector_plan.fetch(:steps).map do |step|
      step.fetch(:inputs).each do |name, value|
        next if name.to_s == vector_plan[:clock_name].to_s

        sim.poke(name.to_s, value)
      end

      if vector_plan[:sequential]
        if vector_plan[:clock_name]
          sim.poke(vector_plan[:clock_name], 0)
          sim.evaluate
          sim.poke(vector_plan[:clock_name], 1)
          sim.tick
          sim.poke(vector_plan[:clock_name], 0)
          # Verilator samples after both edges. An evaluate here would
          # swallow the rising edge of an inverted clock.
          sim.tick
        else
          sim.tick
        end
      else
        sim.evaluate
      end

      outputs.each_with_object({}) do |port, acc|
        acc[port[:name].to_sym] = normalize_value(sim.peek(port[:name]), port[:width])
      end
    end

    { success: true, results: results, backend: backend }
  rescue StandardError => e
    backend_label =
      case backend
      when :jit then 'IR JIT'
      when :interpreter then 'IR interpreter'
      else 'IR compiler'
      end

    { success: false, error: "#{backend_label} execution failed: #{e.message}", fallback_allowed: false }
  ensure
    sim&.close
  end

  def ruby_runtime_report(component_class:, vector_plan:)
    component = component_class.new('dut')
    # Raised combinational blocks are pure functions of their wires. Reuse
    # unchanged results while settling large hierarchies on the Ruby backend.
    component.cache_combinational_behavior!
    outputs = component_ports(component_class).select { |port| port[:direction] == :out }

    results = vector_plan.fetch(:steps).map do |step|
      apply_component_inputs(component, step.fetch(:inputs), except: vector_plan[:clock_name])

      if vector_plan[:sequential]
        if vector_plan[:clock_name]
          drive_component_input(component, vector_plan[:clock_name], 0)
          component.propagate
          drive_component_input(component, vector_plan[:clock_name], 1)
          component.propagate
          drive_component_input(component, vector_plan[:clock_name], 0)
          component.propagate
        else
          component.propagate
        end
      else
        component.propagate
      end

      outputs.each_with_object({}) do |port, acc|
        acc[port[:name].to_sym] = normalize_value(read_component_output(component, port[:name]), port[:width])
      end
    end

    { success: true, results: results, backend: :ruby }
  rescue StandardError => e
    { success: false, error: "Ruby simulation failed: #{e.class}: #{e.message}" }
  end

  def parity_runtime_report(component_class:, vector_plan:)
    ir = ir_runtime_report(component_class: component_class, vector_plan: vector_plan)
    return ir if ir[:success]
    return ir unless ir[:fallback_allowed]

    ruby = ruby_runtime_report(component_class: component_class, vector_plan: vector_plan)
    return ruby.merge(native_ir_error: ir[:error]) if ruby[:success]

    {
      success: false,
      error: [
        ir[:error],
        ruby[:error]
      ].compact.join("\nRuby fallback also failed: ")
    }
  end

  def verilator_runtime_report(component_class:, module_name:, verilog_files:, original_verilog_path: nil,
                               staged_verilog_path: nil, base_dir:, vector_plan:, include_dirs: [],
                               extra_verilator_flags: [], parameter_overrides: {})
    verilator_flags = (VERILATOR_DEFAULT_FLAGS + Array(extra_verilator_flags)).uniq
    inputs = component_ports(component_class).reject { |port| port[:direction] == :out }
    outputs = component_ports(component_class).select { |port| port[:direction] == :out }
    cache_key = Digest::SHA256.hexdigest(
      JSON.generate(
        module_name: module_name,
        verilog_files: Array(verilog_files).map { |path| [path, Digest::SHA256.file(path).hexdigest] },
        staged_verilog_path: staged_verilog_path && [staged_verilog_path, Digest::SHA256.file(staged_verilog_path).hexdigest],
        include_dirs: Array(include_dirs).sort,
        vector_plan: vector_plan,
        ports: component_ports(component_class),
        wrapper_parameters: wrapper_parameter_suffix(parameter_overrides),
        extra_verilator_flags: verilator_flags
      )
    )
    build_dir = File.join(base_dir, "verilator_#{cache_key}")
    obj_dir = File.join(build_dir, 'obj_dir')
    FileUtils.mkdir_p(build_dir)
    FileUtils.mkdir_p(obj_dir)

    wrapper_top = "RhdlWrapper#{sanitized_module_token(module_name)}"
    wrapper_path = File.join(build_dir, 'wrapper.v')
    harness_path = File.join(build_dir, 'tb.cpp')
    binary_path = File.join(obj_dir, "V#{wrapper_top}")

    File.write(
      wrapper_path,
      wrapper_source(
        wrapper_top: wrapper_top,
        original_module_name: module_name,
        component_ports: component_ports(component_class),
        parameter_overrides: parameter_overrides,
        original_port_by_component_name: original_port_by_component_name(
          component_class: component_class,
          original_verilog_path: original_verilog_path || Array(verilog_files).first,
          staged_verilog_path: staged_verilog_path,
          module_name: module_name
        )
      )
    )
    File.write(
      harness_path,
      verilator_harness_source(
        wrapper_top: wrapper_top,
        component_ports: component_ports(component_class),
        vector_plan: vector_plan
      )
    )

    unless File.executable?(binary_path)
      cmd = [
        'verilator',
        '--cc',
        '--exe',
        '--build',
        '--top-module', wrapper_top,
        '--x-assign', '0',
        '--x-initial', '0',
        # Keep Verilator's module inlining. These short vector runs spend
        # most of their time compiling the generated C++, not simulating.
        '-CFLAGS', '-O0',
        '--output-split', '100000',
        '--Mdir', obj_dir,
        *VERILATOR_WARNING_FLAGS,
        *Array(include_dirs).sort.map { |dir| "-I#{dir}" },
        *verilator_flags,
        wrapper_path,
        *Array(verilog_files),
        harness_path
      ]
      stdout, stderr, status = Open3.capture3(*cmd)
      unless status.success?
        detail = [stdout, stderr].join("\n").lines.first(200).join
        return { success: false, error: "Verilator build failed:\n#{detail}" }
      end
    end

    stdout, stderr, status = Open3.capture3(binary_path)
    unless status.success?
      detail = [stdout, stderr].join("\n").lines.first(200).join
      return { success: false, error: "Verilator run failed:\n#{detail}" }
    end

    { success: true, results: parse_verilator_samples(stdout, outputs) }
  rescue StandardError => e
    { success: false, error: "Verilator parity execution failed: #{e.message}" }
  end

  def parity_report(component_class:, module_name:, verilog_files:, base_dir:, original_verilog_path: nil,
                    staged_verilog_path: nil, include_dirs: [], extra_verilator_flags: [], vector_plan: nil,
                    parameter_overrides: {})
    vector_plan ||= deterministic_vector_plan(component_class: component_class)
    runtime = parity_runtime_report(component_class: component_class, vector_plan: vector_plan)
    return runtime.merge(match: false) unless runtime[:success]

    verilator = verilator_runtime_report(
      component_class: component_class,
      module_name: module_name,
      verilog_files: verilog_files,
      original_verilog_path: original_verilog_path,
      staged_verilog_path: staged_verilog_path,
      base_dir: base_dir,
      vector_plan: vector_plan,
      include_dirs: include_dirs,
      extra_verilator_flags: extra_verilator_flags,
      parameter_overrides: parameter_overrides
    )
    return verilator.merge(
      match: false,
      ir_results: runtime[:results],
      runtime_results: runtime[:results],
      runtime_backend: runtime[:backend],
      native_ir_error: runtime[:native_ir_error],
      vector_plan: vector_plan
    ) unless verilator[:success]

    mismatch = first_result_mismatch(
      runtime[:results],
      verilator[:results],
      component_ports(component_class),
      steps: vector_plan.fetch(:steps)
    )
    {
      match: mismatch.nil?,
      mismatch: mismatch,
      vector_plan: vector_plan,
      ir_results: runtime[:results],
      runtime_results: runtime[:results],
      runtime_backend: runtime[:backend],
      native_ir_error: runtime[:native_ir_error],
      verilator_results: verilator[:results]
    }
  end

  def component_ports(component_class)
    Array(component_class._ports).map do |port|
      {
        name: port.name.to_s,
        direction: port.direction.to_sym,
        width: [port.width.to_i, 1].max
      }
    end.uniq { |port| port[:name] }
  end

  def parity_skip_reason(component_class:)
    return 'verilator not available' unless HdlToolchain.verilator_available?

    nil
  end

  def native_ir_available?
    RHDL::Sim::Native::IR::COMPILER_AVAILABLE || RHDL::Sim::Native::IR::JIT_AVAILABLE ||
      RHDL::Sim::Native::IR::INTERPRETER_AVAILABLE
  end

  def compiler_parity_skip_reason(component_class:)
    return 'IR native parity backend unavailable' unless native_ir_available?

    probe = compiler_runtime_probe(component_class)
    return if probe[:success]

    "IR native parity runtime export is not available for #{component_class}: #{probe[:error]}"
  end

  def ir_runtime_backend(mlir_bytes:)
    # Each unit runs just a handful of vectors. Avoid a several-minute rustc
    # build for full CPUs. Long program comparisons exercise the compiler.
    if RHDL::Sim::Native::IR::INTERPRETER_AVAILABLE && mlir_bytes >= LARGE_VECTOR_DESIGN_BYTES
      return :interpreter
    end
    return :compiler if RHDL::Sim::Native::IR::COMPILER_AVAILABLE
    return :jit if RHDL::Sim::Native::IR::JIT_AVAILABLE
    return :interpreter if RHDL::Sim::Native::IR::INTERPRETER_AVAILABLE

    :backend_unavailable
  end

  def sequential_component?(component_class, seen = Set.new)
    return false unless component_class.is_a?(Class)

    token = component_class.object_id
    return false if seen.include?(token)

    seen << token

    return true if component_class <= RHDL::Sim::SequentialComponent

    Array(component_class.respond_to?(:_instance_defs) ? component_class._instance_defs : []).any? do |instance_def|
      child_class = instance_def[:component_class]
      sequential_component?(child_class, seen)
    end
  rescue StandardError
    false
  end

  def detect_clock_name(input_ports)
    names = Array(input_ports).map { |port| port[:name].to_s }
    CLOCK_CANDIDATES.find { |candidate| names.include?(candidate) } ||
      names.find { |name| name.match?(/\A(?:clk|clock)(?:_|$)/i) }
  end

  def detect_reset_info(input_ports)
    names = Array(input_ports).map { |port| port[:name].to_s }
    ranked_candidates = names.filter_map.with_index do |candidate, index|
      score = reset_detection_score(candidate)
      next unless score.positive?

      [candidate, score, index]
    end
    name = ranked_candidates.max_by { |candidate, score, index| [score, -index] }&.first
    return nil unless name

    { name: name, active_low: active_low_reset_name?(name) }
  end

  def reset_detection_score(name)
    value = name.to_s
    return 0 unless reset_like_input_name?(value)

    score = 0
    score += 100 if RESET_CANDIDATES.include?(value)
    score += 80 if active_low_reset_name?(value)
    score += 40 if value.match?(/\A(?:[ag]?rst|[ag]?reset|sysrst)(?:$|_)/i)
    score -= 120 if value.match?(/(?:^|_)(?:en|enable)(?:$|_)/i) || value.end_with?('_en', '_enable')
    score -= 80 if value.match?(/(?:^|_)(?:tri|scan|bist|mbist|test|jtag)(?:$|_)/i)
    score
  end

  def active_low_reset_name?(name)
    value = name.to_s
    value.match?(/(?:^|_)(?:rstn|resetn|rst_n|reset_n|reset_ni|nreset)(?:$|_)/i) ||
      value.match?(/\A(?:[ag]?rst|[ag]?reset)(?:_l|_n|n)\z/i)
  end

  def reset_like_input_name?(name)
    value = name.to_s
    RESET_CANDIDATES.include?(value) ||
      value.match?(/\A(?:[ag]?rst|[ag]?reset|sysrst)(?:$|_)/i) ||
      value.match?(/\A(?:[ag]?rst|[ag]?reset|sysrst)(?:_l|_n|n)\z/i)
  end

  def reset_steps(inputs, clock_name:, reset_info:, seed:)
    return functional_vector_steps(inputs, clock_name: clock_name, reset_info: reset_info, seed: seed, count: 2) unless reset_info

    2.times.map do |index|
      {
        tag: :reset,
        inputs: build_inputs_for_step(
          inputs,
          clock_name: clock_name,
          reset_info: reset_info,
          functional_index: index,
          seed: seed,
          reset_state: :asserted
        )
      }
    end
  end

  def functional_vector_steps(inputs, clock_name:, reset_info:, seed:, count:)
    count.times.map do |index|
      {
        tag: :functional,
        inputs: build_inputs_for_step(
          inputs,
          clock_name: clock_name,
          reset_info: reset_info,
          functional_index: index,
          seed: seed,
          reset_state: :inactive
        )
      }
    end
  end

  def build_inputs_for_step(inputs, clock_name:, reset_info:, functional_index:, seed:, reset_state:)
    Array(inputs).each_with_object({}) do |port, acc|
      name = port[:name].to_s
      next if name == clock_name

      width = port[:width].to_i
      if reset_info && name == reset_info[:name]
        acc[name] = reset_state == :asserted ? asserted_reset_value(reset_info) : inactive_reset_value(reset_info)
      elsif reset_like_input_name?(name)
        acc[name] = inactive_reset_value(name: name, active_low: active_low_reset_name?(name))
      elsif quiescent_input_name?(name)
        acc[name] = safe_default_value(name, width)
      else
        acc[name] = deterministic_input_value(name, width, functional_index, seed)
      end
    end
  end

  def quiescent_input_name?(name)
    QUIESCENT_INPUT_PATTERNS.any? { |pattern| pattern.match?(name.to_s) }
  end

  def safe_default_value(name, width)
    if active_low_reset_name?(name)
      normalize_value(1, width)
    else
      0
    end
  end

  def asserted_reset_value(reset_info)
    reset_info[:active_low] ? 0 : 1
  end

  def inactive_reset_value(reset_info = nil, name: nil, active_low: nil)
    if reset_info.is_a?(Hash)
      name = reset_info[:name]
      active_low = reset_info[:active_low]
    elsif !reset_info.nil? && name.nil?
      active_low = reset_info
    end

    resolved_active_low = active_low.nil? ? active_low_reset_name?(name) : active_low
    resolved_active_low ? 1 : 0
  end

  def deterministic_input_value(name, width, functional_index, seed)
    return 0 if width <= 0

    mask = value_mask(width)
    case functional_index % 5
    when 0
      0
    when 1
      mask
    when 2
      normalize_value(alternating_pattern(width, 'a'), width)
    when 3
      normalize_value(alternating_pattern(width, '5'), width)
    else
      digest = Digest::SHA256.hexdigest("#{seed}:#{name}:#{functional_index}")
      normalize_value(digest.to_i(16), width)
    end
  end

  def alternating_pattern(width, nibble)
    digits = [(width / 4.0).ceil, 1].max
    ([nibble] * digits).join.to_i(16)
  end

  def first_result_mismatch(lhs, rhs, ports, steps: nil)
    return 'result count mismatch' unless lhs.length == rhs.length

    output_ports = Array(ports).select { |port| port[:direction] == :out }
    lhs.each_with_index do |lhs_result, idx|
      next if Array(steps)[idx]&.fetch(:tag, nil) == :reset

      rhs_result = rhs[idx] || {}
      output_ports.each do |port|
        key = port[:name].to_sym
        width = port[:width].to_i
        next if normalize_value(lhs_result[key], width) == normalize_value(rhs_result[key], width)

        return "vector #{idx} output #{key} mismatch ir=#{lhs_result[key].inspect} verilator=#{rhs_result[key].inspect}"
      end
    end

    nil
  end

  def apply_component_inputs(component, inputs, except: nil)
    Array(inputs).each do |name, value|
      next if name.to_s == except.to_s

      drive_component_input(component, name, value)
    end
  end

  def drive_component_input(component, name, value)
    key = component_signal_key(component.inputs, name)
    component.set_input(key, value)
  end

  def read_component_output(component, name)
    key = component_signal_key(component.outputs, name)
    component.get_output(key)
  end

  def component_signal_key(signal_hash, name)
    return name if signal_hash.key?(name)

    symbolized = name.to_sym
    return symbolized if signal_hash.key?(symbolized)

    raise KeyError, "unknown component signal #{name.inspect}"
  end

  def infer_expected_rhdl_level(verilog_source, module_name:, actual_level: nil)
    body = module_body(verilog_source, module_name)
    return :structural if outputless_module?(body)
    return :structural if actual_level == :structural && structural_wrapper_candidate?(body)
    return :behavioral if active_low_async_reset_module?(body)
    return :sequential if body.match?(/\balways(?:_ff|_comb|_latch)?\s*@\s*\([^)]*(?:posedge|negedge)[^)]*\)/m)
    return :behavioral if body.match?(/\balways(?:_ff|_comb|_latch)?\s*@/m)
    return :behavioral if body.match?(/\bassign\b/m)

    :structural
  end

  def infer_actual_rhdl_level(source)
    return :sequential if source.include?('sequential clock:')
    return :behavioral if source.include?('behavior do')
    return :structural if source.match?(/^\s+(?:wire|instance|port)\s+/)

    :unknown
  end

  # No separate combinational block is needed when the sequential blocks
  # drive every output directly in both the Verilog and raised DSL.
  def registered_outputs_only?(verilog_body, source)
    outputs = source.scan(/^\s*output\s+:(\w+)/).flatten
    return false if outputs.empty?

    verilog_targets = verilog_body.scan(/\b(\w+)\s*(?:\[[^\]]+\]\s*)?<=/).flatten
    ruby_targets = source.scan(/^\s*(\w+)\s*<=/).flatten
    (outputs - (verilog_targets & ruby_targets)).empty?
  end

  def module_body(verilog_source, module_name)
    stripped = strip_comments(verilog_source)
    match = stripped.match(/\bmodule\s+#{Regexp.escape(module_name.to_s)}\b(.*?)\bendmodule\b/m)
    raise "Unable to find module #{module_name.inspect} in Verilog source" unless match

    match[1]
  end

  def structural_wrapper_candidate?(module_body_text)
    instance_count = module_body_text.scan(
      /\b([A-Za-z_][A-Za-z0-9_$]*)\s*(?:#\s*(?:\([^;]*?\)|\d+))?\s+([A-Za-z_][A-Za-z0-9_$]*)\s*\(/m
    ).count do |target, _instance_name|
      !RHDL::Examples::SPARC64::Import::SystemImporter::INSTANCE_KEYWORDS.include?(target) && target != 'endcase'
    end
    instance_count.positive?
  end

  def outputless_module?(module_body_text)
    !module_body_text.match?(/^\s*(?:output|inout)\b/m)
  end

  def active_low_async_reset_module?(module_body_text)
    sensitivity = module_body_text[/\balways(?:_ff|_comb|_latch)?\s*@\s*\(([^)]*)\)/m, 1]
    return false unless sensitivity

    edge_terms = sensitivity.split(/\bor\b|,/).map(&:strip).select { |term| term.match?(/\b(?:posedge|negedge)\b/i) }
    return false unless edge_terms.length >= 2

    edge_terms.any? do |term|
      term.match?(/\bnegedge\s+(?:rst|reset)[A-Za-z0-9_$]*\b/i) ||
        term.match?(/\bnegedge\s+[A-Za-z_][A-Za-z0-9_$]*(?:_l|_n)\b/i)
    end
  end

  def strip_comments(text)
    text
      .gsub(%r{//.*$}, '')
      .gsub(%r{/\*.*?\*/}m, '')
  end

  def original_port_by_component_name(component_class:, original_verilog_path:, staged_verilog_path:, module_name:)
    ports = component_ports(component_class)
    names = ports.map { |port| port.fetch(:name) }
    if staged_verilog_path
      staged_order = parse_port_order(File.read(staged_verilog_path), module_name, expected: names)
    end
    original_order = parse_port_order(File.read(original_verilog_path), module_name, expected: staged_order || names)
    staged_order ||= original_order

    index_by_staged_name = staged_order.each_with_index.to_h
    original_name_by_sanitized_name = unique_mapping(original_order) { |name| sanitized_rhdl_identifier(name) }
    staged_index_by_sanitized_name = unique_mapping(staged_order.each_with_index.to_a) do |(name, _)|
      sanitized_rhdl_identifier(name)
    end
    # Fast-boot staging adds inputs (e.g. LSU packet bit 49). Keep driving
    # them on the raised design, but never alias a neighboring reference pin.
    added_inputs = (staged_order - original_order) if (original_order - staged_order).empty?
    ports.each_with_index.each_with_object({}) do |(port, fallback_index), mapping|
      name = port.fetch(:name)
      if port[:direction] == :in && added_inputs&.include?(name)
        mapping[name] = nil
        next
      end

      if original_order.include?(name)
        mapping[name] = name
        next
      end

      if original_name_by_sanitized_name.key?(name)
        mapping[name] = original_name_by_sanitized_name.fetch(name)
        next
      end

      idx = index_by_staged_name[name] || staged_index_by_sanitized_name[name] || fallback_index
      mapping[name] = original_order.fetch(idx, name)
    end
  end

  def parse_port_order(verilog_source, module_name, expected:)
    stripped = strip_comments(verilog_source)
    headers = stripped.scan(/\bmodule\s+#{Regexp.escape(module_name.to_s)}\b\s*(?:#\s*\(.*?\)\s*)?\((.*?)\)\s*;/m)
    raise "Unable to parse port order for #{module_name.inspect}" if headers.empty?

    orders = headers.map do |(header)|
      header = header.gsub(/\b(?:input|output|inout|wire|reg|logic|signed)\b/, ' ')
      header = header.gsub(/\[[^\]]+\]/, ' ')
      header.split(',').filter_map { |token| token.split.last }
    end.uniq
    return orders.first if orders.one?

    # Both RTL copies can retain inactive branches (bw_r_irf_register).
    # Match every elaborated pin by name, even when Ruby groups ports by
    # direction. Verilator independently preprocesses the original RTL.
    pins = expected.map { |name| sanitized_rhdl_identifier(name) }.sort
    matches = orders.select do |order|
      order.map { |name| sanitized_rhdl_identifier(name) }.sort == pins
    end
    return matches.first if matches.one?

    raise ArgumentError, "No unique Verilog header matches the elaborated pins for #{module_name.inspect}"
  end

  def unique_mapping(entries)
    Array(entries)
      .group_by { |entry| yield(entry) }
      .each_with_object({}) do |(key, grouped_entries), acc|
        next unless grouped_entries.one?

        acc[key] = block_given? ? yield_unique_mapping_value(grouped_entries.first) : grouped_entries.first
      end
  end

  def yield_unique_mapping_value(entry)
    entry.is_a?(Array) ? entry.last : entry
  end

  def sanitized_rhdl_identifier(name)
    value = name.to_s.gsub(/[^A-Za-z0-9_]/, '_')
    value = "_#{value}" if value.empty? || value.match?(/\A\d/)
    value = "_#{value}" if rhdl_reserved_identifier?(value)
    value
  end

  def rhdl_reserved_identifier?(value)
    reserved = %w[
      BEGIN END alias and begin break case class def defined? do else elsif end ensure false for if in module
      next nil not or redo rescue retry return self super then true undef unless until when while yield
      __FILE__ __LINE__ __ENCODING__
    ]
    reserved.include?(value.to_s) || value.to_s.match?(/\A_[1-9]\d*\z/)
  end

  def wrapper_source(wrapper_top:, original_module_name:, component_ports:, parameter_overrides:,
                     original_port_by_component_name:)
    lines = []
    lines << '`timescale 1ns/1ps'
    lines << "module #{wrapper_top}("
    lines << component_ports.map { |port| "  #{port[:name]}" }.join(",\n")
    lines << ');'
    component_ports.each do |port|
      lines << "  #{wrapper_direction(port[:direction])}#{wrapper_width(port[:width])} #{port[:name]};"
    end
    lines << ''
    lines << "  #{original_module_name}#{wrapper_parameter_suffix(parameter_overrides)} uut ("
    lines << component_ports.filter_map do |port|
      original_name = original_port_by_component_name.fetch(port[:name], port[:name])
      next unless original_name

      "    .#{original_name}(#{port[:name]})"
    end.join(",\n")
    lines << '  );'
    lines << 'endmodule'
    lines.join("\n")
  end

  def wrapper_direction(direction)
    direction == :out ? 'output' : 'input'
  end

  def wrapper_width(width)
    width.to_i > 1 ? " [#{width.to_i - 1}:0]" : ''
  end

  def sanitized_module_token(module_name)
    module_name.to_s.gsub(/[^A-Za-z0-9_]/, '_')
  end

  def wrapper_parameter_suffix(parameter_overrides)
    return '' if parameter_overrides.nil? || parameter_overrides.empty?

    parameters = parameter_overrides.transform_keys(&:to_s)
    assignments = parameters.sort.map do |name, value|
      # W1 pairs each Wishbone address with its decode width. Preserve
      # that width, including leading zeroes, in the reference instance.
      if name.match?(/\As\d+_addr\z/) && (width = parameters["#{name}_w"])
        unless width.is_a?(Integer) && width.positive? && value.is_a?(Integer) &&
               value >= 0 && value.bit_length <= width
          raise ArgumentError, "#{name} does not fit the recorded width #{width}"
        end
        value = "#{width}'h#{value.to_s(16)}"
      end
      ".#{name}(#{value})"
    end
    " #(\n    #{assignments.join(",\n    ")}\n  )"
  end

  def verilator_harness_source(wrapper_top:, component_ports:, vector_plan:)
    inputs = Array(component_ports).reject { |port| port[:direction] == :out }
    outputs = Array(component_ports).select { |port| port[:direction] == :out }
    clock_name = vector_plan[:clock_name]
    sequential = vector_plan[:sequential]

    lines = []
    lines << "#include \"V#{wrapper_top}.h\""
    lines << '#include "verilated.h"'
    lines << '#include <cstdint>'
    lines << '#include <cstdio>'
    lines << ''
    lines << 'static void print_wide_hex(const uint32_t* words, int word_count, int width) {'
    lines << '  int digits = (width + 3) / 4;'
    lines << '  for (int idx = word_count - 1; idx >= 0; --idx) {'
    lines << '    int chunk_digits = digits - (idx * 8);'
    lines << '    if (chunk_digits > 8) chunk_digits = 8;'
    lines << '    if (chunk_digits <= 0) chunk_digits = 1;'
    lines << '    std::printf("%0*x", chunk_digits, words[idx]);'
    lines << '  }'
    lines << '}'
    lines << ''
    lines << 'static void apply_inputs(V' + wrapper_top + '* dut, int idx) {'
    lines << '  switch (idx) {'
    vector_plan.fetch(:steps).each_with_index do |step, index|
      lines << "    case #{index}:"
      inputs.each do |port|
        value = step.fetch(:inputs).fetch(port[:name], safe_default_value(port[:name], port[:width]))
        lines.concat(verilator_assign_lines(target: "dut->#{port[:name]}", width: port[:width], value: value).map { |line| "      #{line}" })
      end
      lines << '      break;'
    end
    lines << '    default:'
    lines << '      break;'
    lines << '  }'
    lines << '}'
    lines << ''
    lines << 'static void emit_outputs(V' + wrapper_top + '* dut, int idx) {'
    lines << '  std::printf("SAMPLE %d", idx);'
    outputs.each do |port|
      lines.concat(verilator_print_lines(target: "dut->#{port[:name]}", name: port[:name], width: port[:width]).map { |line| "  #{line}" })
    end
    lines << '  std::printf("\\n");'
    lines << '}'
    lines << ''
    lines << 'int main(int argc, char** argv) {'
    lines << '  Verilated::commandArgs(argc, argv);'
    lines << "  V#{wrapper_top}* dut = new V#{wrapper_top}();"
    if clock_name
      lines << "  dut->#{clock_name} = 0;"
    end
    lines << "  for (int idx = 0; idx < #{vector_plan.fetch(:steps).length}; ++idx) {"
    lines << '    apply_inputs(dut, idx);'
    if sequential
      if clock_name
        lines << "    dut->#{clock_name} = 0;"
        lines << '    dut->eval();'
        lines << "    dut->#{clock_name} = 1;"
        lines << '    dut->eval();'
        lines << "    dut->#{clock_name} = 0;"
        lines << '    dut->eval();'
      else
        lines << '    dut->eval();'
      end
    else
      lines << '    dut->eval();'
    end
    lines << '    emit_outputs(dut, idx);'
    lines << '  }'
    lines << '  dut->final();'
    lines << '  delete dut;'
    lines << '  return 0;'
    lines << '}'
    lines.join("\n")
  end

  def verilator_assign_lines(target:, width:, value:)
    if width.to_i > 64
      words = split_words(normalize_value(value, width), width)
      words.each_with_index.map do |word, index|
        "#{target}[#{index}] = 0x#{format('%08x', word)}U;"
      end
    elsif width.to_i > 32
      ["#{target} = 0x#{normalize_value(value, width).to_s(16)}ULL;"]
    else
      ["#{target} = 0x#{normalize_value(value, width).to_s(16)}U;"]
    end
  end

  def verilator_print_lines(target:, name:, width:)
    digits = [(width.to_i / 4.0).ceil, 1].max
    if width.to_i > 64
      word_count = split_words(0, width).length
      [
        "std::printf(\" #{name}=\");",
        "print_wide_hex(#{target}, #{word_count}, #{width.to_i});"
      ]
    elsif width.to_i > 32
      ["std::printf(\" #{name}=%0#{digits}llx\", static_cast<unsigned long long>(#{target}));"]
    else
      ["std::printf(\" #{name}=%0#{digits}x\", static_cast<unsigned int>(#{target}));"]
    end
  end

  def split_words(value, width)
    word_count = [(width.to_i + 31) / 32, 1].max
    masked = normalize_value(value, width)
    Array.new(word_count) do |index|
      ((masked >> (index * 32)) & 0xFFFF_FFFF)
    end
  end

  def parse_verilator_samples(stdout, outputs)
    stdout.lines.filter_map do |line|
      next unless line.start_with?('SAMPLE ')

      sample = {}
      line.strip.split(' ').drop(2).each do |pair|
        key, value = pair.split('=')
        next unless key && value

        port = Array(outputs).find { |entry| entry[:name] == key }
        next unless port

        sample[key.to_sym] = normalize_value(value.to_i(16), port[:width])
      end
      sample
    end
  end

  def normalize_value(value, width)
    return 0 if width.to_i <= 0

    value.to_i & value_mask(width)
  end

  def value_mask(width)
    (1 << width.to_i) - 1
  end

  def compiler_runtime_probe(component_class)
    compiler_runtime_probe_mutex.synchronize do
      compiler_runtime_probe_cache[component_class] ||= begin
        Timeout.timeout(
          COMPILER_RUNTIME_EXPORT_TIMEOUT.positive? ? COMPILER_RUNTIME_EXPORT_TIMEOUT : nil,
          Timeout::Error,
          "compiler runtime export exceeded #{COMPILER_RUNTIME_EXPORT_TIMEOUT} second timeout"
        ) do
          design = component_class.to_circt_design(fresh: true)
          backend = ir_runtime_backend(mlir_bytes: design.mlir.bytesize)
          plan = RHDL::Sim::Native::IR.compiled_plan(design, backend: backend)
          { success: true, backend: backend, plan: plan }
        end
      rescue StandardError => e
        {
          success: false,
          error: "#{e.class}: #{e.message}"
        }
      end
    end
  end

  def compiler_runtime_probe_cache
    @compiler_runtime_probe_cache ||= {}
  end

  def compiler_runtime_probe_mutex
    @compiler_runtime_probe_mutex ||= Mutex.new
  end
end

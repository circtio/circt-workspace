# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'rbconfig'
require 'tmpdir'
require_relative '../../../../examples/ao486/utilities/import/cpu_parity_programs'
require_relative '../../../../examples/ao486/utilities/runners/runtime_design'

RSpec.describe 'AO486 editable whole-CPU round trip', slow: true, timeout: 600 do
  include AO486SpecSupport::HeadlessImportRunnerHelper

  # Check the complete elaborated hierarchy in one compilation. Module
  # tests compare each source file against Icarus and the two-state RTL
  # reference, including modules instantiated at multiple widths.
  def check_bindings(package)
    modules = package.metadata.fetch('modules')
    definitions = package.design.definitions
    expect(definitions.keys).to match_array(modules.keys)
    modules.each do |name, info|
      actual = definitions.fetch(name).instances.map do |instance|
        attrs = instance.attributes
        child = attrs.fetch('moduleName')
        inputs, outputs = definitions.fetch(child).ports.partition { |port| port.direction == :in }
        expect(attrs.fetch('argNames')).to eq(inputs.map(&:name))
        expect(attrs.fetch('resultNames')).to eq(outputs.map(&:name))
        [attrs.fetch('instanceName'), child]
      end
      expect(actual).to match_array(info.fetch('instances', {}).to_a), "changed child bindings in #{name}"
    end
  end

  def multiply_and_store(package)
    program = RHDL::Examples::AO486::Import::CpuParityPrograms.fetch(:imul_store)
    runtime = build_ao486_import_headless_runner(package, mode: :ir, sim: :compile)
    program.load_into(runtime)
    runtime.run(max_cycles: program.max_cycles)
    expect(runtime.final_state_snapshot.fetch('trace_wr_hlt_in_progress')).to eq(1)
    runtime.read_bytes(0x200, 2)
  ensure
    runtime&.runner&.close
  end

  it 'compiles the Ruby files in a clean process without the RTL checkout or Python' do
    runtime = RHDL::Examples::AO486::RuntimeDesign
    Dir.mktmpdir('ao486-clean') do |dir|
      FileUtils.cp(Dir.glob(File.join(runtime::ROOT, '*.rb')), dir)
      FileUtils.cp(File.join(runtime::ROOT, 'import_report.json'), dir)
      loader = File.expand_path('../../../../examples/ao486/utilities/runners/runtime_design', __dir__)
      script = <<~'RUBY'
        require 'circt'
        require ARGV.fetch(0)
        package = RHDL::Examples::AO486::RuntimeDesign.load
        design = package.design
        abort 'Wrong frontend' unless design.provenance.values_at('frontend', 'construction', 'lowering') == %w[ruby circt.construction.v2 firrtl]
        abort 'Missing child modules' unless design.hierarchy_names.sort == package.components.keys.sort
        puts package.digest
      RUBY
      env = { 'AO486_RUBY_DIR' => dir, 'CIRCT_EXAMPLES_ROOT' => File.join(dir, 'missing'),
              'CIRCT_SLANG_PYTHON' => File.join(dir, 'missing-python') }
      text, errors, status = Open3.capture3(env, RbConfig.ruby, '-e', script, loader, chdir: dir)
      expect(status.success?).to be(true), errors
      expect(text.strip).to eq(runtime.load(root: dir).digest)
    end
  end

  it 'propagates a multiplier edit through the submitted CPU, FIRRTL and the guest memory store' do
    runtime = RHDL::Examples::AO486::RuntimeDesign
    Dir.mktmpdir('ao486-ruby-only') do |dir|
      FileUtils.cp(Dir.glob(File.join(runtime::ROOT, '*.rb')), dir)
      FileUtils.cp(File.join(runtime::ROOT, 'import_report.json'), dir)
      original = runtime.load(root: dir)
      expect(original.design.source_map.values.uniq).to eq([:generated])
      expect(original.design.hierarchy_names).to match_array(original.components.keys)
      check_bindings(original)
      expect(multiply_and_store(original)).to eq([0xfa, 0xfc])

      # Change only a nested Ruby component. The HDL checkout, frozen MLIR
      # and any previously cached native artifact cannot supply this answer.
      path = File.join(dir, 'simple_mult.rb')
      source = File.read(path)
      expect(source).to include('out <= out_1')
      File.write(path, source.sub('out <= out_1', 'out <= lit(0x1234, width: param(:widthp))'))
      edited = runtime.load(root: dir)
      expect(edited.digest).not_to eq(original.digest)
      expect(edited.design.provenance.fetch('lowering')).to eq('firrtl')
      expect(multiply_and_store(edited)).to eq([0x34, 0x12])
    end
  end
end

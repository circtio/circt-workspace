# frozen_string_literal: true

require 'fileutils'
require 'digest'
require 'tmpdir'

require_relative '../shared_runtime_import'
require_relative 'parity_package'
require_relative '../../../examples/ao486/utilities/import/cpu_importer'

module AO486UnitSupport
  class RuntimeImportSession
    include SharedRuntimeImport

    ModuleRecord = Struct.new(
      :module_name, :component_class, :source_path, :source_relative_path,
      :staged_source_path, :generated_ruby_path, :generated_ruby_relative_path,
      :parameters, keyword_init: true
    )

    class << self
      def current
        mutex.synchronize do
          @current ||= new
          @current.prepare!
        end
      end

      def cleanup_current!
        mutex.synchronize do
          @current&.cleanup!
          @current = nil
        end
      end

      private

      def mutex
        @mutex ||= Mutex.new
      end
    end

    attr_reader :temp_root, :workspace_dir, :inventory_records, :inventory_by_source_relative_path,
                :package, :import_run_count, :stage

    def initialize(importer_class: RHDL::Examples::AO486::Import::CpuImporter, temp_root: Dir.mktmpdir('ao486-reference'))
      @temp_root = temp_root
      @workspace_dir = File.join(temp_root, 'rtl')
      @importer = importer_class.new(output_dir: temp_root)
      @import_run_count = 0
    end

    def prepare_inventory!
      @import_run_count += 1
      @stage = @importer.stage_verilog(workspace: workspace_dir)
      @package = AO486SpecSupport::ParityPackage.load
      root = ENV.fetch('AO486_RUBY_DIR', RHDL::Examples::AO486::RuntimeDesign::ROOT)
      @modules = package.metadata.fetch('modules').to_h do |name, info|
        definition = info.fetch('definition')
        file = "#{::CIRCT::Raise.underscore(name)}.rb"
        parameters = info.fetch('configuration') == 'reusable' ? info.fetch('parameters').transform_keys(&:to_sym) : {}
        [name, ModuleRecord.new(
          module_name: name, component_class: package.components.fetch(name),
          source_relative_path: info.fetch('source'), source_path: stage.fetch(:module_files_by_name).fetch(definition),
          staged_source_path: stage.fetch(:staged_module_files_by_name).fetch(definition),
          generated_ruby_path: File.join(root, file), generated_ruby_relative_path: file, parameters: parameters
        )]
      end
      # Count each upstream definition once, regardless of specialization.
      @inventory_records = stage.fetch(:closure_modules).map { |name| @modules.fetch(name) }
                                .reject { |record| record.source_relative_path.start_with?('models/') }
      @inventory_by_source_relative_path = inventory_records.group_by(&:source_relative_path)
    end

    def module_record(name)
      prepare!
      @modules.fetch(name)
    end

    def records_for_source(path)
      prepare!
      @modules.values.select { |record| record.source_relative_path == path }
    end

    def reference(name)
      prepare!
      RHDL::Codegen::CIRCT::Design.from_mlir(@reference_mlir ||= compile_reference, top: name)
    end

    def cleanup!
      FileUtils.remove_entry(temp_root) if Dir.exist?(temp_root)
      @cleanup_complete = true
    end

    def cleanup_complete?
      @cleanup_complete == true
    end

    private

    # An independent reference for module-level differential tests only.
    # Compile the original RTL directly, never reuse the generated Ruby design.
    def compile_reference
      circt = RHDL::Codegen::CIRCT
      path = File.join(temp_root, 'reference.mlir')
      includes = stage.fetch(:staged_include_dirs).map { |dir| "-I#{dir}" }
      result = circt::Tooling.verilog_to_circt_mlir(
        verilog_path: stage.fetch(:wrapper_path), out_path: path, extra_args: ['--top=ao486', *includes]
      )
      raise "AO486 RTL reference failed: #{result[:stderr]}" unless result[:success]

      normalized, = circt::Compiler.normalize(path)
      circt::Host.export_modules(circt::Verifier.compile(normalized).bytecode)
    end
  end

  module RuntimeImportRequirements
    module_function

    def require_reference_tree!(importer_class = RHDL::Examples::AO486::Import::CpuImporter)
      source_root = if importer_class.const_defined?(:DEFAULT_SOURCE_ROOT, false)
                      importer_class.const_get(:DEFAULT_SOURCE_ROOT, false)
                    else
                      File.dirname(importer_class::DEFAULT_SOURCE_PATH)
                    end
      skip 'AO486 reference tree not available' unless Dir.exist?(source_root)
      skip 'AO486 CPU top source not available' unless File.file?(importer_class::DEFAULT_SOURCE_PATH)
    end

    def require_import_tool!
      tool = RHDL::Codegen::CIRCT::Tooling::DEFAULT_VERILOG_IMPORT_TOOL
      skip "#{tool} not available" unless HdlToolchain.which(tool)
      skip 'circt-opt not available' unless HdlToolchain.which('circt-opt')
    end
  end
end

RSpec.configure do |config|
  config.after(:suite) do
    AO486UnitSupport::RuntimeImportSession.cleanup_current!
  end
end

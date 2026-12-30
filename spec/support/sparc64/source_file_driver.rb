# frozen_string_literal: true

require 'digest'
require 'fileutils'

module RHDL
  module Examples
    module SPARC64
      module Unit
        module SourceFileDriver
          module_function

          def install_examples(example_group, source_relative_path:, module_names:)
            normalized_source = source_relative_path.to_s
            normalized_modules = Array(module_names).map(&:to_s).sort.freeze

            example_group.include Sparc64UnitSupport::RuntimeImportRequirements

            example_group.let(:sparc64_runtime_session) do
              require_reference_tree!
              require_import_tool!
              Sparc64UnitSupport::RuntimeImportSession.current
            end

            example_group.let(:sparc64_source_records) do
              sparc64_runtime_session.modules_for_source(normalized_source)
            end

            example_group.it 'matches the emitted W1 coverage inventory for this source file', timeout: 480 do
              expect(sparc64_source_records.map(&:module_name)).to eq(normalized_modules)
            end

            normalized_modules.each do |module_name|
              example_group.it "#{module_name} preserves staged Verilog, raises to high-level RHDL, and matches original Verilog",
                               timeout: 480 do
                record = sparc64_runtime_session.module_record(module_name)

                aggregate_failures 'source-backed module metadata' do
                  expect(record.source_relative_path).to eq(normalized_source)
                  expect(record.generated_ruby_path).to be_a(String)
                  expect(File.file?(record.source_path)).to be(true)
                  expect(File.file?(record.staged_source_path)).to be(true)
                  expect(File.file?(record.generated_ruby_path)).to be(true)
                end

                source_report = SourceFileDriver.staged_verilog_report_for(
                  session: sparc64_runtime_session,
                  source_relative_path: normalized_source,
                  source_path: record.source_path,
                  staged_source_path: record.staged_source_path,
                  module_names: normalized_modules
                )
                expect(source_report[:match]).to be(true), SourceFileDriver.format_source_report(
                  normalized_source,
                  source_report
                )

                rhdl_report = Sparc64ParityHelper.rhdl_level_report(
                  generated_ruby_path: record.generated_ruby_path,
                  original_verilog_path: record.source_path,
                  expected_verilog_path: record.staged_source_path,
                  module_name: module_name,
                  suite_raise_diagnostics: sparc64_runtime_session.suite_raise_diagnostics,
                  component_class: record.component_class
                )
                expect(rhdl_report[:issues]).to eq([]), SourceFileDriver.format_rhdl_report(
                  module_name,
                  rhdl_report
                )

                if (skip_reason = Sparc64ParityHelper.parity_skip_reason(component_class: record.component_class))
                  skip(skip_reason)
                end

                parity_report = Sparc64ParityHelper.parity_report(
                  component_class: record.component_class,
                  module_name: module_name,
                  verilog_files: SourceFileDriver.parity_verilog_files_for(
                    session: sparc64_runtime_session,
                    module_name: module_name
                  ),
                  original_verilog_path: sparc64_runtime_session.reference_bundle
                      .fetch(:staged_source_paths_by_module).fetch(module_name),
                  parameter_overrides: sparc64_runtime_session.report_data
                      .fetch('source_import').fetch('modules').fetch(module_name).fetch('parameters'),
                  staged_verilog_path: record.staged_source_path,
                  base_dir: SourceFileDriver.parity_base_dir_for(
                    session: sparc64_runtime_session,
                    module_name: module_name
                  ),
                  include_dirs: sparc64_runtime_session.reference_bundle.fetch(:staged_include_dirs)
                )
                expect(parity_report[:match]).to be(true), SourceFileDriver.format_parity_report(
                  module_name,
                  parity_report
                )
              end
            end
          end

          # Audit the entire dependency closure against the original files,
          # the separately staged Verilator reference and the exact two-state
          # edits. No synthesis of guessed port stubs or source-only retries.
          def staged_verilog_report_for(session:, source_relative_path:, source_path:, staged_source_path:, module_names:)
            key = [session.temp_root, source_relative_path.to_s]
            source_cache_mutex.synchronize do
              source_report_cache[key] ||= begin
                report = session.report_data
                definitions = report.fetch('source_import').fetch('modules')
                module_names.each do |name|
                  next if definitions.fetch(name).fetch('source') == source_relative_path

                  raise ArgumentError, "SPARC64 source mismatch for #{name}"
                end
                files = report.fetch('provenance').fetch('files')
                dependencies = session.dependency_verilog_files_for_source(source_relative_path)
                mismatches = ([source_path] + dependencies).uniq.filter_map do |path|
                  file = path.delete_prefix("#{session.reference_root}/")
                  staged = path == source_path ? staged_source_path : session.staged_path_for_source(path)
                  metadata = files.fetch(file)
                  source = Digest::SHA256.file(path).hexdigest
                  actual = Digest::SHA256.file(staged).hexdigest
                  reference = File.join(session.reference_bundle.fetch(:staged_root), file)
                  expected = expected_staged_sha(file, File.binread(reference))
                  next if metadata['source_sha256'] == source && metadata['staged_sha256'] == actual && expected == actual

                  [file, source, expected, actual]
                end
                { match: mismatches.empty?, mismatches: mismatches }
              end
            end
          end

          def expected_staged_sha(file, reference)
            if file == Import::SourceBundle::DFQ
              unless Digest::SHA256.hexdigest(reference) == Import::SourceBundle::DFQ_BEFORE
                raise ArgumentError, 'Unexpected fill queue reference'
              end
              return Import::SourceBundle::DFQ_AFTER
            end

            expected = Import::SourceProfile.new.prepare(file, reference)
            Digest::SHA256.hexdigest(expected)
          end

          def parity_base_dir_for(session:, module_name:)
            File.join(session.temp_root, 'checks', 'parity', module_name.to_s)
          end

          # Verilator reads the independently prepared translation unit,
          # retaining the original X values and clocked register-file race.
          def parity_verilog_files_for(session:, module_name:)
            unit = session.reference_bundle
            raise KeyError, "No independent reference for #{module_name}" unless unit.fetch(:staged_source_paths_by_module).key?(module_name)

            [unit.fetch(:input_path)]
          end

          def format_source_report(source_relative_path, report)
            "Staged Verilog drift for #{source_relative_path}: #{report.fetch(:mismatches).inspect}"
          end

          def format_rhdl_report(module_name, report)
            issues = Array(report[:issues])
            body = issues.empty? ? report.inspect : issues.join("\n")
            [
              "raised RHDL check failed for #{module_name}",
              body
            ].join("\n")
          end

          def format_parity_report(module_name, report)
            detail_lines = []
            detail_lines << "runtime backend: #{report[:runtime_backend]}" if report[:runtime_backend]
            detail_lines << "native IR fallback: #{report[:native_ir_error]}" if report[:native_ir_error]
            detail_lines << (report[:mismatch] || report[:error] || report.inspect)
            [
              "behavioral parity failed for #{module_name}",
              detail_lines.join("\n")
            ].join("\n")
          end

          def source_report_cache
            @source_report_cache ||= {}
          end

          def source_cache_mutex
            @source_cache_mutex ||= Mutex.new
          end
        end
      end
    end
  end
end

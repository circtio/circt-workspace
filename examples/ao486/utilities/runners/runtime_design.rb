# frozen_string_literal: true

require 'circt/raise'
require 'digest'
require 'fileutils'
require 'json'
require 'monitor'
require 'tmpdir'

module RHDL
  module Examples
    module AO486
      # Simulation reads the editable Ruby package. Only the explicit import
      # command needs the RTL checkout, Slang and the project staging inputs.
      module RuntimeDesign
        ROOT = File.expand_path('../../raised', __dir__)
        @lock = Mutex.new

        def self.load(root: ENV.fetch('AO486_RUBY_DIR', ROOT))
          path = File.join(root, 'import_report.json')
          unless File.file?(path)
            raise "Missing #{path}. Regenerate with circt examples ao486 import --out #{root}"
          end

          manifest = File.read(path)
          metadata = JSON.parse(manifest)
          raise "Expected ao486 top in #{path}" unless metadata.fetch('top') == 'ao486'

          digest = Digest::SHA256.new.update(manifest)
          sources = metadata.fetch('modules').keys.sort.to_h do |name|
            source = File.read(File.join(root, "#{::CIRCT::Raise.underscore(name)}.rb"))
            digest.update(name).update(Digest::SHA256.digest(source))
            [name, source]
          end
          key = digest.hexdigest
          @lock.synchronize do
            return @current if @current&.digest == key

            @current = Package.new(metadata, sources, key)
          end
        end

        class Package
          attr_reader :metadata, :digest, :components

          def initialize(metadata, sources, digest)
            @metadata = metadata
            @digest = digest
            @lock = Monitor.new
            report = RHDL::Codegen::CIRCT::Source::Report.new(top: 'ao486', metadata: metadata, sources: sources)
            result = ::CIRCT::Raise.to_components(report, top: 'ao486', namespace: Module.new, strict: true)
            raise result.diagnostics.map(&:message).join("\n") unless result.success?

            @components = result.components.freeze
            @top = components.fetch('ao486')
          end

          def design
            @lock.synchronize do
              @design ||= @top.to_circt_design(top_name: 'ao486', fresh: true).tap do |cpu|
                unless cpu.provenance.values_at('frontend', 'construction', 'lowering') == %w[ruby circt.construction.v2 firrtl]
                  raise 'AO486 requires fresh typed Ruby to FIRRTL lowering'
                end
              end
            end
          end

          def mlir_path
            @lock.synchronize do
              @mlir_path ||= File.join(workspace, 'ao486.mlir').tap { |path| File.binwrite(path, design.mlir) }
            end
          end

          def verilog_path
            @lock.synchronize do
              @verilog_path ||= File.join(workspace, 'ao486.sv').tap do |path|
                result = RHDL::Codegen::CIRCT::Tooling.circt_mlir_to_verilog(mlir_path: mlir_path, out_path: path)
                raise "AO486 firtool export failed: #{result[:stderr]}" unless result[:success]
              end
            end
          end

          private

          def workspace
            @workspace ||= Dir.mktmpdir('ao486-firrtl').tap do |root|
              owner = Process.pid
              at_exit { FileUtils.remove_entry(root) if Process.pid == owner && File.directory?(root) }
            end
          end
        end
      end
    end
  end
end

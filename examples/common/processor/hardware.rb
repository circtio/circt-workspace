# frozen_string_literal: true

require 'digest'
require 'fileutils'
require 'json'
require 'open3'
require 'tmpdir'

module Processor
  # Keep the vendor checkout immutable. Both the board synthesis and the
  # independent reference use files from the named Git object, never a glob
  # over a working tree with local or generated files.
  class Hardware
    attr_reader :project, :raised, :top, :system_model

    def initialize(project, input: nil, system: false)
      @project = project
      @system_model = project.const_get(:System, false) if system
      @top = system ? @system_model::TOP : project::BLOCK
      @reference = File.join(project::ROOT, 'reference')
      @raised = File.expand_path(input || File.join(project::ROOT, system ? 'system' : 'raised'))
      raise "Missing Ruby input directory: #{@raised}" if input && !File.directory?(@raised)
    end

    def snapshot(dir)
      unless File.exist?(File.join(@reference, '.git'))
        raise "Initialize the reference with git submodule update --init --depth 1 -- examples/#{File.basename(project::ROOT)}/reference"
      end
      revision, status = Open3.capture2('git', '-C', @reference, 'rev-parse', 'HEAD')
      raise "Expected #{project::REVISION} in #{@reference}" unless status.success? && revision.strip == project::REVISION

      Dir.mkdir(dir)
      steps = [['git', '-C', @reference, 'archive', '--format=tar', project::REVISION, '--', *project::SOURCES],
               ['tar', '-xf', '-', '-C', dir]]
      raise 'Cannot extract pinned processor sources' unless Open3.pipeline(*steps).all?(&:success?)
      raise 'Unexpected symlink in processor inputs' if Dir.glob("#{dir}/**/*").any? { |p| File.symlink?(p) }

      dir
    end

    def generate(source, dest)
      require 'circt/raise'
      Dir.mktmpdir do |work|
        if system_model
          options = system_model.stage(source)
          path = File.join(source, 'root.sv')
          root = source
        else
          path = File.join(work, "#{top}.v")
          File.write(path, project.stage(source))
          options = {}
          root = work
        end
        report = CIRCT::Import.from_source(path, frontend: :verilog, top: top, source_root: root, **options)
        raise report.diagnostics.map(&:message).join("\n") unless report.success?

        modules = report.metadata.fetch('modules')
        verify_modules(modules.keys) if system_model
        emitted = CIRCT::Raise.to_dsl(report, out_dir: dest, top: top, strict: true)
        raise emitted.diagnostics.map(&:message).join("\n") unless emitted.success?

        emitted.files_written.each do |file|
          body = File.binread(file)
          body.insert(body.index("\n") + 1, "# #{project::NOTICE}\n")
          File.binwrite(file, body)
        end
        write_manifest(dest, modules) if system_model
      end
    end

    def verify(source)
      Dir.mktmpdir do |dir|
        path = File.join(dir, 'generated')
        generate(source, path)
        raise "Regenerated #{top} differs from checked-in Ruby" unless inventory(path) == inventory(raised)
      end
    end

    def component
      require 'circt/raise'
      require 'rhdl/codegen/source/component_tree'
      raise "Missing Ruby input directory: #{raised}" unless File.directory?(raised)

      scope = RHDL::Codegen::Source::ComponentTree.load(raised)
      name = CIRCT::Raise.camelize(top)
      raise "Expected #{name} in #{raised}" unless scope.const_defined?(name, false)

      scope.const_get(name, false)
    end

    def export(dir)
      require 'rhdl/codegen'
      design = component.to_circt_design(top_name: top, fresh: true)
      design.executable!
      unless design.provenance.fetch('lowering') == 'firrtl' && design.source_map.values.uniq == [:generated]
        raise 'Expected fresh Ruby hardware through FIRRTL'
      end
      verify_modules(design.hierarchy.keys) if system_model
      base = File.join(dir, top)
      firrtl = design.firrtl
      header = ''
      if project.const_defined?(:EXPORT_NOTICE, false)
        header = "// #{project::EXPORT_NOTICE}\n"
        firrtl = firrtl.sub("\n", "\n; #{project::EXPORT_NOTICE}\n")
        FileUtils.cp(File.join(project::ROOT, 'LICENSE'), dir)
      end
      File.write("#{base}.fir", firrtl)
      File.write("#{base}.mlir", header + design.mlir)
      File.write("#{base}.sv", header + RHDL::Codegen.verilog(design))
      "#{base}.sv"
    end

    private

    def verify_modules(names)
      missing = (system_model::REQUIRED + [top]) - names
      raise "Missing hardware in #{top}: #{missing.join(', ')}" unless missing.empty?
      raise "Expected #{system_model::COUNT} modules, got #{names.size}" unless names.size == system_model::COUNT
    end

    def write_manifest(dest, modules)
      # Count hierarchical instances, including repeated uses of the same
      # specialization, without expanding the full hierarchy in memory.
      sizes = {}
      size = lambda do |name|
        sizes[name] ||= 1 + modules.fetch(name).fetch('instances').values.sum { |child| size.call(child) }
      end
      manifest = {
        top: top, revision: project::REVISION, modules: modules.size,
        definitions: modules.values.map { |mod| mod.fetch('definition') }.uniq.size,
        instances_including_root: size.call(top),
        modules_by_source: modules.keys.sort.group_by { |name| modules.fetch(name).fetch('source') }.sort.to_h
      }
      raise "Disconnected modules in #{top}" unless sizes.size == modules.size
      File.write(File.join(dest, 'hierarchy.json'), JSON.pretty_generate(manifest) + "\n")
    end

    def inventory(dir)
      Dir.glob('**/*', base: dir, flags: File::FNM_DOTMATCH).sort.filter_map do |name|
        file = File.join(dir, name)
        next if File.directory?(file) && !File.symlink?(file)
        raise "Unexpected generated source #{file}" unless File.file?(file) && !File.symlink?(file)

        [name, Digest::SHA256.file(file).hexdigest]
      end.to_h
    end
  end
end

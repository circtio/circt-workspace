# frozen_string_literal: true

require 'fileutils'
require 'json'
require 'tmpdir'
require_relative 'stage'

module SparcT1
  # The deliverable is an ordinary editable tree. The reports are for
  # regeneration and inspection. No compiler operation is replayed from them.
  module Importer
    REQUIRED_COUNTS = {
      'sparc' => 8, 'sparc_ifu' => 8, 'bw_r_irf' => 8, 'bw_r_tlb' => 16,
      'fpu' => 1, 'ccx' => 1, 'dramctl' => 4, 'bw_r_l2t_subbank' => 24,
      'bw_r_l2d_32k' => 96, 'bw_r_rf32x108' => 64
    }.freeze
    module_function

    def generate(out_dir:, stage_dir: nil)
      out = Output.create(out_dir)
      require 'circt/raise'
      source = Source.new
      Dir.mktmpdir('t1-import') do |work|
        yield 'Preparing the chip8 digital design' if block_given?
        stage = Stage.new(source: source).build(out_dir: stage_dir || File.join(work, 'source'), profile: :raised)
        yield 'Elaborating OpenSPARCT1 with CIRCT Moore and Slang' if block_given?
        report = ::CIRCT::Import.from_source(stage.path, frontend: :verilog, top: source.top,
                                             include_dirs: stage.include_dirs, defines: stage.defines,
                                             bindings: stage.bindings, source_root: stage.root)
        raise report.diagnostics.map(&:message).join("\n") unless report.success?

        modules = report.metadata.fetch('modules')
        counts = check_modules!(modules)
        yield "Raising #{modules.size} module specializations to Ruby" if block_given?
        paths = destinations(modules)
        emitted = ::CIRCT::Raise.to_dsl(report, out_dir: File.join(work, 'classes'), top: source.top, strict: true)
        raise emitted.diagnostics.map(&:message).join("\n") unless emitted.success?

        Dir.mktmpdir('.t1-publish-', File.dirname(out)) do |scratch|
          tree = File.join(scratch, 'raised')
          publish(tree, paths, emitted.files_written)
          metadata = {
            'top' => source.top, 'configuration' => 'chip8', 'reference' => Source::REVISION,
            'source_import' => report.metadata, 'instances' => counts.sort.to_h,
            'raised_files' => paths.values.sort
          }
          File.write(File.join(tree, 'import_report.json'), JSON.pretty_generate(metadata) + "\n")
          File.write(File.join(tree, 'source_manifest.json'), JSON.pretty_generate(manifest(source, stage)) + "\n")
          # Validate declaration order and child constants before publication.
          Model.load(tree)
          File.rename(tree, out)
        end
        counts
      end
    end

    def check_modules!(modules)
      instances = modules.fetch(Source::TOP).fetch('instances')
      Source::REQUIRED.each do |type, names|
        names.each do |name|
          child = modules[instances[name]]
          raise "Missing chip8 instance #{name} of #{type}" unless child && child['definition'] == type
        end
      end
      counted, active = {}, {}
      visit = lambda do |name|
        return counted.fetch(name) if counted.key?(name)
        raise "Recursive hardware instance #{name}" if active[name]

        active[name] = true
        mod = modules.fetch(name)
        counts = Hash.new(0)
        counts[mod.fetch('definition')] += 1
        mod.fetch('instances').values.tally.each do |child, n|
          visit.call(child).each { |definition, number| counts[definition] += number * n }
        end
        active.delete(name)
        counted[name] = counts
      end
      counts = visit.call(Source::TOP)
      missing = modules.keys - counted.keys
      raise "Unreachable hardware #{missing.take(4).join(', ')}" unless missing.empty?

      REQUIRED_COUNTS.each do |type, expected|
        raise "Expected #{expected} #{type}, found #{counts[type]}" unless counts[type] == expected
      end
      counts
    end

    def destinations(modules)
      modules.each_with_object({}) do |(name, data), files|
        file = "#{::CIRCT::Raise.underscore(name)}.rb"
        raise "Duplicate Ruby file #{file}" if files.key?(file)

        path = data.fetch('source')
        unless path.match?(%r{\A(?:design/sys/iop|lib)/[\w./-]+\z}) && !path.split('/').include?('..')
          raise "Unexpected source path #{path}"
        end
        files[file] = File.join(File.dirname(path.delete_prefix('design/sys/iop/')), file)
      end
    end

    def publish(tree, paths, files)
      raise 'Incomplete chip8 translation' unless files.map { |file| File.basename(file) }.sort == paths.keys.sort

      files.each do |source|
        dest = File.join(tree, paths.fetch(File.basename(source)))
        FileUtils.mkdir_p(File.dirname(dest))
        body = File.binread(source)
        header = "# frozen_string_literal: true\n"
        raise "Invalid raised header in #{source}" unless body.start_with?("#{header}\n")

        body.insert(header.bytesize, '# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).')
        File.binwrite(dest, body)
      end
    end

    def manifest(source, stage)
      sha = ->(file) { Digest::SHA256.file(file).hexdigest }
      {
        'configuration' => Source::CHIP, 'top' => source.top, 'revision' => Source::REVISION,
        'semantics' => 'two-state', 'coordinates' => 'staged source', 'defines' => source.defines,
        'include_dirs' => source.includes, 'root_sha256' => sha.call(stage.path),
        'files' => source.files, 'headers' => source.headers,
        'inputs_sha256' => source.inputs.to_h { |path| [path, sha.call(source.abs(path))] },
        'staged_sha256' => (stage.files + source.headers).to_h { |path| [path, sha.call(File.join(stage.root, path))] },
        'changes' => stage.changes, 'binding_policy' => stage.bindings.sort.to_h
      }
    end

    def inventory(dir)
      Dir.glob('**/*', File::FNM_DOTMATCH, base: dir).sort.each_with_object({}) do |name, result|
        path = File.join(dir, name)
        raise "Unexpected link in generated tree #{name}" if File.symlink?(path)

        result[name] = Digest::SHA256.file(path).hexdigest if File.file?(path)
      end
    end

    def verify!(input_dir:, &progress)
      original = inventory(input_dir)
      Dir.mktmpdir('t1-check') do |dir|
        generate(out_dir: dir, &progress)
        fresh = inventory(dir)
        diff = (original.keys | fresh.keys).select { |file| original[file] != fresh[file] }
        raise "#{diff.size} changed chip8 files\n#{diff.first(12).join("\n")}" unless diff.empty?
      end
      true
    end
  end

  module Model
    ROOT = File.expand_path('../raised', __dir__)
    module_function

    def load(input_dir = ROOT)
      require 'circt/raise'
      require 'rhdl/codegen/source/component_tree'
      namespace = RHDL::Codegen::Source::ComponentTree.load(input_dir)
      namespace.const_get(::CIRCT::Raise.camelize(Source::TOP), false)
    end

    def compile(input_dir = ROOT)
      component = load(input_dir)
      design = component.to_circt_design(top_name: Source::TOP, fresh: true)
      unless design.source_map.values.uniq == [:generated] && design.provenance.fetch('lowering') == 'firrtl'
        raise 'Expected a fresh Ruby-to-FIRRTL build of every module'
      end
      design.executable!
      top = design.hierarchy.fetch(Source::TOP)
      instances = top.instances.to_h do |op|
        [op.attributes.fetch('instanceName'), op.attributes.fetch('moduleName')]
      end
      Source::REQUIRED.each do |type, names|
        names.each do |name|
          raise "Missing #{name} of #{type} in compiled chip8" unless instances[name] == type
        end
      end
      design
    end

    def export(input_dir: ROOT, out_dir:)
      require 'rhdl/codegen'
      out_dir = Output.create(out_dir)
      design = compile(input_dir)
      File.write(File.join(out_dir, "#{Source::TOP}.fir"), design.firrtl)
      File.write(File.join(out_dir, "#{Source::TOP}.mlir"), design.mlir)
      path = File.join(out_dir, "#{Source::TOP}.sv")
      File.write(path, RHDL::Codegen.verilog(design))
      path
    end
  end
end

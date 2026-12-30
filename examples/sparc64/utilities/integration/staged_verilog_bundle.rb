# frozen_string_literal: true

require 'digest'
require 'fileutils'
require 'json'
require 'tmpdir'
require 'rhdl/codegen/atomic_file'

require_relative '../import/system_importer'
require_relative 'import_patch_set'

module RHDL
  module Examples
    module SPARC64
      module Integration
        class StagedVerilogBundle
          DEFAULT_REFERENCE_ROOT = File.expand_path('../../reference', __dir__).freeze
          DEFAULT_TOP = 's1_top'
          DEFAULT_TOP_FILE = File.join(DEFAULT_REFERENCE_ROOT, 'os2wb', 's1_top.v').freeze
          DEFAULT_CACHE_ROOT = File.expand_path('../../../../tmp/sparc64_verilator_sources', __dir__).freeze
          MINIMAL_PATCHES_DIR = ImportPatchSet::MINIMAL_PATCH_DIR
          MINIMAL_MEM_SIZE = ImportPatchSet::MINIMAL_MEM_SIZE
          MINIMAL_PATCH_TARGETS = ImportPatchSet::MINIMAL_PATCH_TARGETS

          Result = Struct.new(
            :build_dir,
            :staged_root,
            :top_module,
            :top_file,
            :include_dirs,
            :source_files,
            :verilator_args,
            :fast_boot,
            keyword_init: true
          )

          attr_reader :cache_root, :reference_root, :top, :top_file, :fast_boot, :patches_dir_override

          def initialize(cache_root: ENV.fetch('CIRCT_SPARC64_RTL_CACHE', DEFAULT_CACHE_ROOT), reference_root: DEFAULT_REFERENCE_ROOT,
                         top: DEFAULT_TOP, top_file: DEFAULT_TOP_FILE, fast_boot: true, patches_dir: nil)
            @cache_root = File.expand_path(cache_root)
            @reference_root = File.expand_path(reference_root)
            @top = top.to_s
            @top_file = File.expand_path(top_file)
            @fast_boot = !!fast_boot
            @patches_dir_override = patches_dir
          end

          # Always stage against the current importer. Compilation is much
          # more expensive and depends only on what the HDL compiler sees.
          # Give identical staged inputs the same absolute paths across runs.
          def build
            FileUtils.mkdir_p(cache_root)
            # Receipts include absolute paths and -I flags. Resolve aliases
            # once so callers sharing a lock also share the compiler inputs.
            canonical_root = File.realpath(cache_root)
            Dir.mktmpdir('stage-', canonical_root) do |workspace|
              importer = build_importer(workspace_dir: workspace)
              staged = importer.write_import_source_bundle(workspace: workspace, reference: true)
              publish(staged, canonical_root)
            end
          end

          private

          def publish(staged, canonical_root)
            root = staged.fetch(:staged_root)
            top_file = staged.fetch(:staged_top_file).delete_prefix("#{root}/")
            inputs = staged_files(root)
            flags = staged.fetch(:tool_args).map { |arg| arg.sub("-I#{root}", '-I.') }
            digest = Digest::SHA256.hexdigest(JSON.generate([top, top_file, flags, inputs]))
            build_dir = File.join(canonical_root, digest)
            target = File.join(build_dir, 'source_rtl')
            result = Result.new(
              build_dir: build_dir, staged_root: target, top_module: top, fast_boot: fast_boot,
              top_file: File.join(target, top_file),
              include_dirs: staged.fetch(:staged_include_dirs).map { |path| path.sub(root, target) },
              source_files: staged.fetch(:source_files).map { |path| path.sub(root, target) },
              verilator_args: flags.map { |arg| arg.sub(/\A-I\./, "-I#{target}") }
            )

            FileUtils.mkdir_p(build_dir)
            File.open(File.join(build_dir, '.stage.lock'), 'a') do |lock|
              lock.flock(File::LOCK_EX)
              if staged_files(target) == inputs && result.include_dirs.all? { |dir| File.directory?(dir) }
                # Metadata can change independently of compiler inputs.
                manifest = File.binread(staged.fetch(:manifest_path))
                RHDL::Codegen::AtomicFile.write(File.join(target, 'source_manifest.json')) { |io| io.write(manifest) }
              else
                FileUtils.rm_rf(target)
                File.rename(root, target)
              end
              RHDL::Codegen::AtomicFile.write(File.join(build_dir, 'bundle.json')) do |io|
                io.write(JSON.pretty_generate(result.to_h))
              end
            end
            result
          end

          def staged_files(root)
            return unless File.directory?(root) && !File.symlink?(root)

            files = {}
            Dir.glob('**/*', base: root).sort.each do |relative|
              path = File.join(root, relative)
              return if File.symlink?(path)
              next if relative == 'source_manifest.json' || File.directory?(path)

              files[relative] = Digest::SHA256.file(path).hexdigest
            end
            files
          end

          def build_importer(workspace_dir: nil)
            Import::SystemImporter.new(
              reference_root: reference_root,
              top: top,
              top_file: top_file,
              output_dir: File.join(cache_root, '_unused'),
              workspace_dir: workspace_dir,
              keep_workspace: true,
              clean_output: false,
              strict: true,
              patches_dir: patches_dir,
              progress: ->(_message) {}
            )
          end

          def patches_dir
            ImportPatchSet.patches_dir(fast_boot: fast_boot, override: patches_dir_override)
          end
        end
      end
    end
  end
end

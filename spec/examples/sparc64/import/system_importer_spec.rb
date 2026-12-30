# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require 'json'
require 'pathname'

require_relative '../../../../examples/sparc64/utilities/import/system_importer'

RSpec.describe RHDL::Examples::SPARC64::Import::SystemImporter do
  def require_reference_tree!
    skip 'SPARC64 reference tree not available' unless Dir.exist?(described_class::DEFAULT_REFERENCE_ROOT)
    skip 'SPARC64 top source file not available' unless File.file?(described_class::DEFAULT_TOP_FILE)
  end

  def require_import_tool!
    tool = RHDL::Codegen::CIRCT::Tooling::DEFAULT_VERILOG_IMPORT_TOOL
    skip "#{tool} not available" unless HdlToolchain.which(tool)
    skip 'circt-opt not available' unless HdlToolchain.which('circt-opt')
  end

  def diagnostic_summary(result)
    lines = []
    lines.concat(Array(result.diagnostics)) if result.respond_to?(:diagnostics)
    Array(result.raise_diagnostics).each do |diag|
      if diag.respond_to?(:message)
        lines << "[#{diag.severity}]#{diag.respond_to?(:op) && diag.op ? " #{diag.op}:" : ''} #{diag.message}"
      else
        lines << diag.to_s
      end
    end
    lines.join("\n")
  end

  def new_importer(output_dir:, workspace_dir:, maintain_directory_structure: true, top: nil, top_file: nil, reference_root: nil,
                   patches_dir: nil)
    described_class.new(
      reference_root: reference_root || described_class::DEFAULT_REFERENCE_ROOT,
      output_dir: output_dir,
      workspace_dir: workspace_dir,
      keep_workspace: true,
      clean_output: true,
      maintain_directory_structure: maintain_directory_structure,
      top: top || 'W1',
      top_file: top_file,
      patches_dir: patches_dir,
      progress: ->(_msg) {}
    )
  end

  describe '#resolve_sources' do
    it 'builds a deterministic W1 source inventory', timeout: 120 do
      require_reference_tree!

      Dir.mktmpdir('sparc64_import_resolve') do |out_dir|
        Dir.mktmpdir('sparc64_import_resolve_ws') do |workspace|
          resolved = new_importer(output_dir: out_dir, workspace_dir: workspace).resolve_sources

          expect(resolved[:top][:name]).to eq('W1')
          expect(resolved[:top][:file]).to eq(File.expand_path('examples/sparc64/reference/Top/W1.v', Dir.pwd))
          expect(resolved[:files]).not_to be_empty
          expect(resolved[:closure_modules]).to include('W1', 'sparc', 'lsu', 'tlu', 'spu', 'fpu')
          expect(resolved[:module_files_by_name].fetch('W1')).to eq(File.expand_path('examples/sparc64/reference/Top/W1.v', Dir.pwd))
          expect(resolved[:module_files_by_name].fetch('sparc')).to eq(File.expand_path('examples/sparc64/reference/T1-CPU/rtl/sparc.v', Dir.pwd))
          expect(resolved[:module_files_by_name].fetch('bw_u1_buf_10x')).to eq(File.expand_path('examples/sparc64/reference/T1-common/u1/u1.V', Dir.pwd))
          expect(resolved[:files].all? { |entry| File.file?(entry[:path]) }).to be(true)
          expect(resolved[:include_dirs]).to include(
            File.expand_path('examples/sparc64/reference/T1-common/include', Dir.pwd)
          )
          expect(resolved[:files].map { |entry| entry[:path] }).not_to include(
            File.expand_path('examples/sparc64/reference/T1-common/srams/bw_r_tlb.v', Dir.pwd)
          )
          expect(resolved[:files].map { |entry| entry[:path] }).to include(
            File.expand_path('examples/sparc64/reference/T1-common/u1/u1.V', Dir.pwd)
          )
        end
      end
    end
  end

  describe '#run' do
    it 'imports the SPARC64 reference design with no diagnostics',
       timeout: ENV['TEST_ENV_NUMBER'] ? 900 : 480 do
      require_reference_tree!
      require_import_tool!

      Dir.mktmpdir('sparc64_import_out') do |out_dir|
        Dir.mktmpdir('sparc64_import_ws') do |workspace|
          result = new_importer(output_dir: out_dir, workspace_dir: workspace).run

          expect(result.success?).to be(true), diagnostic_summary(result)
          expect(Array(result.diagnostics)).to eq([])
          expect(Array(result.raise_diagnostics)).to eq([])
          expect(result.staged_root).to eq(File.join(workspace, 'source_rtl'))
          expect(result.staged_top_file).to eq(File.join(workspace, 'source_rtl', 'W1.sv'))
          expect(result.closure_modules).to include('W1', 'sparc', 'lsu', 'tlu', 'spu', 'fpu')
          expect(result.module_source_relpaths.fetch('W1')).to eq('Top/W1.v')
          expect(result.module_source_relpaths.fetch('sparc')).to eq('T1-CPU/rtl/sparc.v')
          expect(result.staged_source_paths_by_module.fetch('W1')).to eq(File.join(workspace, 'source_rtl', 'Top', 'W1.v'))
          expect(result.staged_source_paths_by_module.fetch('sparc')).to eq(File.join(workspace, 'source_rtl', 'T1-CPU/rtl/sparc.v'))
          expect(result.files_written).not_to be_empty
          relpaths = result.files_written.map do |path|
            Pathname.new(path).relative_path_from(Pathname.new(out_dir)).to_s
          end
          expect(relpaths).to include(
            'Top/w1.rb',
            's1_top/os2wb/s1_top.rb',
            's1_top/os2wb/os2wb_dual.rb',
            'WB/wb_conbus_top.rb',
            's1_top/T1-CPU/rtl/sparc.rb',
            's1_top/T1-CPU/lsu/lsu.rb',
            's1_top/T1-CPU/tlu/tlu.rb',
            's1_top/T1-CPU/spu/spu.rb',
            's1_top/T1-FPU/fpu.rb',
            's1_top/T1-common/common/dff_s.rb',
            's1_top/T1-common/u1/bw_u1_aoi21_4x.rb',
            's1_top/T1-common/srams/bw_r_dcd.rb'
          )
          expect(relpaths).not_to include(
            'w1.rb',
            's1_top.rb',
            'wb_conbus_top.rb',
            'sparc.rb',
            'dff_s.rb',
            'bw_u1_aoi21_4x.rb',
            'bw_r_dcd.rb'
          )
          # Slang suffixes are elaboration-specific and can change when a
          # new parameter width is encountered in the design.
          expect(relpaths.grep(%r{\As1_top/T1-common/common/dff_s_\d+\.rb\z})).not_to be_empty
          expect(relpaths.grep(/\Adff_s_\d+\.rb\z/)).to be_empty
          expect(File.file?(result.report_path)).to be(true)
          expect(Dir.glob(File.join(out_dir, '**', '*.mlir'), File::FNM_DOTMATCH)).to be_empty

          report = JSON.parse(File.read(result.report_path))
          expect(Array(report['import_diagnostics'])).to eq([])
          expect(Array(report['raise_diagnostics'])).to eq([])
          expect(report.dig('source_import', 'dialect')).to eq('moore')
          expect(report.dig('source_import', 'modules').keys).to contain_exactly(*relpaths.map do |path|
            File.read(File.join(out_dir, path))[/def self\.verilog_module_name\s+"([^"]+)"/, 1]
          end)
        end
      end
    end
  end

  describe 'patch directory support' do
    it 'rejects a missing patches_dir' do
      expect do
        described_class.new(output_dir: '/tmp/rhdl_sparc64_out', patches_dir: '/tmp/does_not_exist')
      end.to raise_error(ArgumentError, /patches_dir not found/)
    end

    it 'applies patches_dir before staging source inputs', timeout: 30 do
      Dir.mktmpdir('sparc64_patch_root') do |reference_root|
        Dir.mktmpdir('sparc64_patch_out') do |out_dir|
          Dir.mktmpdir('sparc64_patch_ws') do |workspace|
            FileUtils.mkdir_p(File.join(reference_root, 'fixture'))
            FileUtils.mkdir_p(File.join(reference_root, 'T1-common', 'include'))

            File.write(
              File.join(reference_root, 'fixture', 's1_top.v'),
              <<~VERILOG
                module s1_top(
                  output wire out
                );
                  leaf leaf_inst(
                    .out(out)
                  );
                endmodule
              VERILOG
            )
            File.write(
              File.join(reference_root, 'leaf.v'),
              <<~VERILOG
                module leaf(
                  output wire out
                );
                  assign out = 1'b0;
                endmodule
              VERILOG
            )

            patches_dir = File.join(reference_root, 'patches')
            FileUtils.mkdir_p(patches_dir)
            File.write(
              File.join(patches_dir, '0001-leaf.patch'),
              <<~PATCH
                diff --git a/leaf.v b/leaf.v
                --- a/leaf.v
                +++ b/leaf.v
                @@ -1,5 +1,5 @@
                 module leaf(
                   output wire out
                 );
                -  assign out = 1'b0;
                +  assign out = 1'b1;
                 endmodule
              PATCH
            )

            importer = new_importer(
              reference_root: reference_root,
              output_dir: out_dir,
              workspace_dir: workspace,
              top: 's1_top',
              top_file: File.join(reference_root, 'fixture', 's1_top.v'),
              patches_dir: patches_dir
            )

            resolved = importer.resolve_sources(workspace: workspace)
            bundle = importer.write_import_source_bundle(workspace: workspace, resolved: resolved)

            expect(resolved[:module_files_by_name].fetch('leaf')).to eq(File.join(workspace, 'patched_reference', 'leaf.v'))
            expect(File.read(File.join(bundle.fetch(:staged_root), 'leaf.v'))).to include("assign out = 1'b1;")
          end
        end
      end
    end

    it 'applies patches_dir when the importer workspace lives under the main repo root', timeout: 30 do
      Dir.mktmpdir('sparc64_patch_repo_root') do |reference_root|
        Dir.mktmpdir('sparc64_patch_repo_out') do |out_dir|
          repo_tmp_root = File.expand_path('../../../../tmp', __dir__)
          FileUtils.mkdir_p(repo_tmp_root)

          Dir.mktmpdir('sparc64_patch_repo_ws', repo_tmp_root) do |workspace|
            FileUtils.mkdir_p(File.join(reference_root, 'fixture'))
            FileUtils.mkdir_p(File.join(reference_root, 'T1-common', 'include'))

            File.write(
              File.join(reference_root, 'fixture', 's1_top.v'),
              <<~VERILOG
                module s1_top(
                  output wire out
                );
                  leaf leaf_inst(
                    .out(out)
                  );
                endmodule
              VERILOG
            )
            File.write(
              File.join(reference_root, 'leaf.v'),
              <<~VERILOG
                module leaf(
                  output wire out
                );
                  assign out = 1'b0;
                endmodule
              VERILOG
            )

            patches_dir = File.join(reference_root, 'patches')
            FileUtils.mkdir_p(patches_dir)
            File.write(
              File.join(patches_dir, '0001-leaf.patch'),
              <<~PATCH
                diff --git a/leaf.v b/leaf.v
                --- a/leaf.v
                +++ b/leaf.v
                @@ -1,5 +1,5 @@
                 module leaf(
                   output wire out
                 );
                -  assign out = 1'b0;
                +  assign out = 1'b1;
                 endmodule
              PATCH
            )

            importer = new_importer(
              reference_root: reference_root,
              output_dir: out_dir,
              workspace_dir: workspace,
              top: 's1_top',
              top_file: File.join(reference_root, 'fixture', 's1_top.v'),
              patches_dir: patches_dir
            )

            resolved = importer.resolve_sources(workspace: workspace)
            bundle = importer.write_import_source_bundle(workspace: workspace, resolved: resolved)

            expect(resolved[:module_files_by_name].fetch('leaf')).to eq(File.join(workspace, 'patched_reference', 'leaf.v'))
            expect(File.read(File.join(bundle.fetch(:staged_root), 'leaf.v'))).to include("assign out = 1'b1;")
          end
        end
      end
    end

    it 'keeps a patched top file on its relative path without staging a duplicate basename copy', timeout: 30 do
      Dir.mktmpdir('sparc64_patch_top_root') do |reference_root|
        Dir.mktmpdir('sparc64_patch_top_out') do |out_dir|
          Dir.mktmpdir('sparc64_patch_top_ws') do |workspace|
            FileUtils.mkdir_p(File.join(reference_root, 'fixture'))
            FileUtils.mkdir_p(File.join(reference_root, 'patches'))

            File.write(
              File.join(reference_root, 'fixture', 's1_top.v'),
              <<~VERILOG
                module s1_top(
                  output wire out
                );
                  assign out = 1'b0;
                endmodule
              VERILOG
            )

            File.write(
              File.join(reference_root, 'patches', '0001-top.patch'),
              <<~PATCH
                diff --git a/fixture/s1_top.v b/fixture/s1_top.v
                --- a/fixture/s1_top.v
                +++ b/fixture/s1_top.v
                @@ -1,5 +1,5 @@
                 module s1_top(
                   output wire out
                 );
                -  assign out = 1'b0;
                +  assign out = 1'b1;
                 endmodule
              PATCH
            )

            importer = new_importer(
              reference_root: reference_root,
              output_dir: out_dir,
              workspace_dir: workspace,
              top: 's1_top',
              top_file: File.join(reference_root, 'fixture', 's1_top.v'),
              patches_dir: File.join(reference_root, 'patches')
            )

            resolved = importer.resolve_sources(workspace: workspace)
            bundle = importer.write_import_source_bundle(workspace: workspace, resolved: resolved)

            expect(resolved[:top][:file]).to eq(File.join(workspace, 'patched_reference', 'fixture', 's1_top.v'))
            staged = File.join(workspace, 'source_rtl', 'fixture', 's1_top.v')
            expect(bundle.fetch(:staged_source_paths_by_module).fetch('s1_top')).to eq(staged)
            expect(File.read(bundle.fetch(:staged_top_file))).to include('fixture/s1_top.v')
            expect(File.read(staged)).to include("assign out = 1'b1;")
            expect(File).not_to exist(File.join(workspace, 'source_rtl', 's1_top.v'))
            expect(
              bundle.fetch(:tool_args).count { |path| path.end_with?('/fixture/s1_top.v') || path.end_with?('/s1_top.v') }
            ).to eq(0)
          end
        end
      end
    end
  end

end

# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require 'json'
require 'circt/raise'
require_relative '../../../../examples/sparc64/utilities/integration/import_loader'
require_relative '../../../../examples/sparc64/utilities/cli'

RSpec.describe 'SPARC64 editable source generation' do
  let(:integration) { RHDL::Examples::SPARC64::Integration }
  let(:importer) { RHDL::Examples::SPARC64::Import::SystemImporter }
  let(:cli) { RHDL::Examples::SPARC64::CLI }
  let(:reference) { File.join(@root, 'ref') }
  let(:out) { File.join(@root, 'out') }
  let(:top_file) { File.join(reference, 'test', 's1_top.v') }

  around do |example|
    Dir.mktmpdir('source-sparc') do |dir|
      @root = dir
      FileUtils.mkdir_p(File.dirname(top_file))
      FileUtils.mkdir_p(File.join(reference, 'T1-common', 'include'))
      File.write(top_file, <<~SV)
        module s1_top(input [7:0] addr, output [7:0] data);
          assign data = addr ^ 8'h84;
        endmodule
      SV
      example.run
    end
  end

  it 'uses the SDK from the default CLI, publishes only editable Ruby and deterministic provenance' do
    expect(CIRCT::Import).to receive(:from_source).twice.and_call_original
    trees = %w[a b].map do |tag|
      dest = File.join(out, tag)
      args = ['import', '--no-fast-boot', '--reference-root', reference, '--top-file', top_file, '--out', dest]
      expect(cli.run(args)).to eq(0)
      expect(Dir.glob('**/*', base: dest).reject { |path| File.directory?(File.join(dest, path)) })
        .to contain_exactly('import_report.json', 'source_manifest.json', 'test/s1_top.rb')
      report = JSON.parse(File.read(File.join(dest, 'import_report.json')))
      expect(report.dig('source_import', 'dialect')).to eq('moore')
      expect(report.dig('source_import', 'modules', 's1_top', 'source')).to eq('test/s1_top.v')
      expect(report.fetch('provenance')).to eq(JSON.parse(File.read(File.join(dest, 'source_manifest.json'))))
      expect(report.fetch('raised_files')).to eq(['test/s1_top.rb'])
      source = File.read(File.join(dest, 'test/s1_top.rb'))
      expect(source).to include('class S1Top', 'behavior do')
      expect(source).not_to match(/(?:from_mlir|core\.mlir|import_report|normalized|__raw)/)
      FileUtils.rm_f(File.join(dest, 'import_report.json'))
      FileUtils.rm_f(File.join(dest, 'source_manifest.json'))
      expect(integration::ImportLoader.load_component_class(import_dir: dest).verilog_module_name).to eq('s1_top')
      [source, report]
    end
    expect(trees.first).to eq(trees.last)
  end

  it 'dates every translation without moving source locations or replacing original notices' do
    File.write(top_file, <<~SV)
      // SPDX-License-Identifier: GPL-2.0-only
      module s1_top(input a, output y);
        buffer_cell u(.a(a), .y(y));
      endmodule
    SV
    File.write(File.join(reference, 'buffer_cell.v'), "module buffer_cell(input a, output y); assign y = a; endmodule\n")
    result = importer.new(reference_root: reference, top_file: top_file, output_dir: out, progress: ->(_) {}).run
    expect(result.success?).to be(true), result.diagnostics.join
    header = [
      '# frozen_string_literal: true',
      '# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.'
    ]
    expect(File.readlines(File.join(out, 'test/s1_top.rb'), chomp: true).first(5)).to eq(
      header + ['# // SPDX-License-Identifier: GPL-2.0-only', '', '# test/s1_top.v:2 (fixed configuration)']
    )
    expect(File.readlines(File.join(out, 'buffer_cell.rb'), chomp: true).first(3)).to eq(
      header + ['# buffer_cell.v:1 (fixed configuration)']
    )
  end

  it 'leaves existing Ruby files untouched when the importer rejects an unknown-dependent design' do
    options = { reference_root: reference, top_file: top_file, output_dir: out, progress: ->(_) {} }
    original = importer.new(**options).run
    expect(original.success?).to be(true), original.diagnostics.join
    contents = [*original.files_written, original.report_path, original.manifest_path].to_h { |path| [path, File.binread(path)] }
    File.write(top_file, "module s1_top(input a,output y); assign y=(a === 1'bx); endmodule\n")
    result = importer.new(**options, clean_output: true).run
    expect(result.success?).to be(false)
    expect(result.diagnostics.join).to match(/unknown|four-state|X\/Z|CaseEquality|X or Z/i)
    expect(result.files_written).to be_empty
    contents.each { |path, data| expect(File.binread(path)).to eq(data) }
  end

  it 'defaults to a separate ignored directory for comparison, preserving editable runtimes' do
    %w[s1_top W1].each do |top|
      instance = importer.new(top: top)
      expect(instance.output_dir).to end_with("/examples/sparc64/import/#{top}")
      expect(instance.clean_output).to be(false)
    end
    expect(integration::ImportLoader::DEFAULT_IMPORT_DIR).to end_with('/examples/sparc64/raised/s1_top')
  end

  it 'refuses protected and overlapping output paths before staging, even with --clean' do
    linked = File.join(@root, 'linked')
    File.symlink(reference, linked)
    workspace = File.join(@root, 'scratch')
    ['.', '..', linked, File.join(linked, 'child'), integration::ImportLoader.source_import_dir,
     workspace, File.join(workspace, 'out')].each do |dir|
      instance = importer.new(reference_root: reference, top_file: top_file, workspace_dir: workspace,
                              output_dir: dir, clean_output: true, progress: ->(_) {})
      expect(instance).not_to receive(:resolve_sources)
      result = instance.run
      expect(result.success?).to be(false)
      expect(result.diagnostics.join).to include('output')
    end
  end

  it 'never reuses a staging alias or clears a pre-existing patched reference' do
    workspace = File.join(@root, 'stage')
    previous = File.join(workspace, 'patched_reference')
    FileUtils.mkdir_p(previous)
    saved = File.join(previous, 'notes')
    File.write(saved, 'keep')
    options = { reference_root: reference, top_file: top_file, progress: ->(_) {} }
    patched = importer.new(**options, patches_dir: integration::ImportPatchSet::MINIMAL_PATCH_DIR)
    expect { patched.resolve_sources(workspace: workspace) }.to raise_error(ArgumentError, /already exists/)
    expect(File.read(saved)).to eq('keep')
    File.symlink(previous, File.join(workspace, 'source_rtl'))
    expect { importer.new(**options).write_import_source_bundle(workspace: workspace) }
      .to raise_error(ArgumentError, /already exists/)
    expect(Dir.children(previous)).to eq(['notes'])
  end

  it 'requires --clean and a matching previous import, never deleting unrelated files or links' do
    options = { reference_root: reference, top_file: top_file, output_dir: out, progress: ->(_) {} }
    result = importer.new(**options).run
    expect(result.success?).to be(true), result.diagnostics.join
    expect(importer.new(**options).run.success?).to be(false)
    options[:clean_output] = true
    saved = File.join(out, '.notes')
    File.write(saved, 'keep')
    unsafe = importer.new(**options)
    expect(unsafe).not_to receive(:resolve_sources)
    expect(unsafe.run.success?).to be(false)
    expect(File.read(saved)).to eq('keep')
    File.unlink(saved)
    source = result.files_written.fetch(0)
    File.rename(source, saved)
    File.symlink(saved, source)
    expect(importer.new(**options).run.success?).to be(false)
    expect(File.symlink?(source)).to be(true)
    File.unlink(source)
    File.rename(saved, source)
    replaced = importer.new(**options, maintain_directory_structure: false).run
    expect(replaced.success?).to be(true), replaced.diagnostics.join
    expect(File.exist?(source)).to be(false)
    expect(File.file?(File.join(out, 's1_top.rb'))).to be(true)
  end

  it 'raises the selected hierarchy and preserves a Verilog-1995 child specialization', timeout: 120 do
    File.write(top_file, <<~SV)
      module s1_top(input [3:0] a, output [3:0] y);
        middle child(.a(a), .y(y));
      endmodule
    SV
    File.write(File.join(reference, 'cells.v'), <<~SV)
      module leaf(din, q);
        parameter SIZE = 1;
        input [SIZE-1:0] din;
        output [SIZE-1:0] q;
        assign q = ~din;
      endmodule
      module middle(input [3:0] a, output [3:0] y);
        leaf #4 u_leaf(.din(a), .q(y));
      endmodule
      module ignored(input a, output y);
        assign y = a;
      endmodule
    SV
    result = importer.new(reference_root: reference, top_file: top_file, output_dir: out, progress: ->(_) {}).run
    expect(result.success?).to be(true), result.diagnostics.join
    report = JSON.parse(File.read(result.report_path))
    expect(report.dig('source_import', 'modules').keys).to contain_exactly('leaf', 'middle', 's1_top')
    expect(report.dig('source_import', 'modules', 'leaf', 'parameters')).to include('SIZE' => 4)
    expect(File.read(File.join(out, 'middle.rb'))).to include('instance :u_leaf, Leaf, SIZE: 4')
    device = integration::ImportLoader.load_component_class(import_dir: out).new(:probe)
    device.set_input(:a, 0b1100)
    expect(device.get_output(:y)).to eq(0b0011)
  end

  it 'fails when a nested device is unavailable instead of synthesizing a guessed stub' do
    File.write(top_file, <<~SV)
      module s1_top(input [3:0] a, output y);
        middle child(.a(a), .y(y));
      endmodule
      module middle(input [3:0] a, output y);
        unknown_cell #(.WIDTH(4)) u(.din(a), .y(y));
      endmodule
    SV
    result = importer.new(reference_root: reference, top_file: top_file, output_dir: out, progress: ->(_) {}).run
    expect(result.success?).to be(false)
    expect(result.diagnostics.join).to include('unknown_cell')
    expect(result.files_written).to be_empty
  end

  it 'leaves unaudited delays intact so source import rejects them' do
    File.write(top_file, <<~SV)
      module s1_top(input a, output y);
        assign #1 y = a;
        // synopsys translate_off
        initial $display("debug");
        // synopsys translate_on
      endmodule
    SV
    result = importer.new(reference_root: reference, top_file: top_file, output_dir: out, progress: ->(_) {}).run
    expect(result.success?).to be(false)
    expect(result.diagnostics.join).to match(/delay/i)
    expect(result.files_written).to be_empty
  end

  it 'shares a single editable CPU between both board profiles' do
    root = integration::ImportLoader.source_import_dir(top: 'W1')
    processor = integration::ImportLoader.source_import_dir
    expect(processor).to eq(File.join(root, 's1_top'))
    cpu = Dir.glob('**/*.rb', base: processor).map { |name| "s1_top/#{name}" }
    all = Dir.glob('**/*.rb', base: root).sort
    expect(cpu.size).to eq(490)
    expect(all - cpu).to eq(%w[Top/w1.rb WB/wb_conbus_arb.rb WB/wb_conbus_top.rb])
    expect(JSON.parse(File.read(File.join(root, 'import_report.json'))).fetch('raised_files')).to eq(all)
    expect(integration::ImportLoader.load_component_class(top: 'W1', import_top: 'W1').verilog_module_name).to eq('W1')
  end

  it 'resolves the production trees without an RTL import or intermediate artifacts' do
    expect(integration::ImportLoader.source_import_dir).to end_with('/examples/sparc64/raised/s1_top')
    expect(integration::ImportLoader.source_import_dir(top: 'W1')).to end_with('/examples/sparc64/raised')
    expect { integration::ImportLoader.source_import_dir(top: '../W1') }.to raise_error(ArgumentError)
    expect(integration::ImportLoader).not_to receive(:build_import_dir)
    expect(integration::ImportLoader).to receive(:load_tree!).with(import_dir: integration::ImportLoader.source_import_dir)
      .and_return(Module.new.tap { |m| m.const_set(:S1Top, Class.new) })
    integration::ImportLoader.load_component_class(fast_boot: true)
  end
end

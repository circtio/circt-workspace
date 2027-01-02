# frozen_string_literal: true

require 'spec_helper'
require 'circt/raise'
require 'rhdl/codegen'
require 'rhdl/codegen/source/component_tree'
require_relative '../../../examples/sparc_t1/utilities/importer'
require_relative '../../support/icarus_trace'

RSpec.describe 'OpenSPARC T1 editable chip8 tree', timeout: 60 do
  let(:root) { SparcT1::Model::ROOT }
  let(:report) { JSON.parse(File.read(File.join(root, 'import_report.json'))) }
  let(:manifest) { JSON.parse(File.read(File.join(root, 'source_manifest.json'))) }

  it 'identifies the source of every fixed parameter specialization' do
    modules = report.fetch('source_import').fetch('modules')
    fixed = modules.select { |_, mod| mod.fetch('configuration') == 'fixed' && mod.fetch('parameters').any? }
    expect(fixed.size).to eq(83)
    expect(modules.select { |_, mod| mod.key?('fixed_reason') }.keys).to match_array(fixed.keys)
    fixed.each_value do |mod|
      reason = mod.fetch('fixed_reason')
      expect(reason.fetch('code')).to match(/\A[a-z_]+\z/)
      expect(manifest.fetch('staged_sha256')).to have_key(reason.fetch('source'))
      expect(reason.fetch('line')).to be_positive
      expect(reason.fetch('column')).to be_positive
    end
  end

  it 'retains every chip8 specialization, binding and the original input hashes' do
    source = SparcT1::Source.new
    expect(report).to include('configuration' => 'chip8', 'top' => source.top, 'reference' => SparcT1::Source::REVISION)
    reader = report.fetch('source_import')
    expect(reader).to include('frontend' => 'verilog', 'dialect' => 'moore', 'slang' => '10.0.0', 'semantics' => 'two-state')
    modules = reader.fetch('modules')
    expect(modules.size).to eq(1369)
    counts = SparcT1::Importer.check_modules!(modules)
    expect(counts).to eq(report.fetch('instances'))
    expect(counts.values.sum).to eq(193_578)
    expect(modules.values.map { |m| m['configuration'] }.tally).to eq('reusable' => 474, 'fixed' => 895)
    expect(modules.values.count { |m| !m.fetch('startup_unknown').empty? }).to be_positive
    expect(report['raised_files']).to eq(Dir.glob('**/*.rb', base: root).sort)
    expect(manifest['inputs_sha256']).to eq(source.inputs.to_h { |file| [file, Digest::SHA256.file(source.abs(file)).hexdigest] })
    staged = manifest.fetch('staged_sha256')
    expect(staged.keys).to match_array(source.files + source.headers)
    modified = staged.keys.select { |path| staged.fetch(path) != manifest.fetch('inputs_sha256').fetch(path) }
    expect(modified).to match_array(manifest.fetch('changes').keys)
    expect(manifest['binding_policy']).to eq(SparcT1::Stage::Bundle.new.bindings)
    expect(manifest['changes'].values.flatten.map { |entry| entry['kind'] }).to include('async', 'phase', 'retirement')
  end

  it 'loads the full system from Ruby and refuses missing children even when a report exists' do
    expect(SparcT1::Model.load.verilog_module_name).to eq('OpenSPARCT1')
    Dir.mktmpdir do |dir|
      FileUtils.cp(File.join(root, 'rtl/open_sparct1.rb'), dir)
      FileUtils.cp(File.join(root, 'import_report.json'), dir)
      expect { SparcT1::Model.load(dir) }.to raise_error(NameError, /Unknown component .* referenced by OpenSparct1/)
    end
  end

  it 'checks all eight core bindings without loading every compiled operation into Ruby' do
    component = double
    bindings = SparcT1::Source::REQUIRED.flat_map { |kind, names| names.map { |name| [name, kind] } }.to_h
    design = double(top_instances: bindings)
    allow(SparcT1::Model).to receive(:load).and_return(component)
    allow(Processor::RubyExport).to receive(:compile).with(component, 'OpenSPARCT1').and_return(design)
    expect(SparcT1::Model.compile).to equal(design)
    bindings['sparc7'] = 'unexpected'
    expect { SparcT1::Model.compile }.to raise_error(/Missing sparc7 of sparc/)
  end

  it 'compiles a changed mux at a new width from Ruby alone and observes the new behavior' do
    text = File.read(File.join(root, 'common/rtl/mux4ds.rb'))
    Dir.mktmpdir do |dir|
      values = [text, text.sub('1 => in0,', '1 => in3,')].map do |body|
        File.write(File.join(dir, 'mux4ds.rb'), body)
        mux = RHDL::Codegen::Source::ComponentTree.load(dir).const_get(:Mux4ds)
        design = mux.to_circt_design(top_name: 'mux4ds', parameters: { SIZE: 7 }, fresh: true)
        expect_typed_ruby_design(design)
        expect(design.source_map).to eq('mux4ds' => :generated)
        rtl = File.join(dir, 'mux.sv')
        File.write(rtl, RHDL::Codegen.verilog(design))
        inputs = { in0: 7, in1: 7, in2: 7, in3: 7, sel0: 1, sel1: 1, sel2: 1, sel3: 1 }
        IcarusTrace.sample(dir, 'mux4ds', [rtl], [inputs, { dout: 7 }], [[0x41, 2, 3, 0x23, 1, 0, 0, 0]], clocks: [])
      end
      expect(values).to eq([['1000001'], ['0100011']])
    end
  end

  it 'propagates the edited PCR bit through all four strand selections in both interpreters', :slow, timeout: 240 do
    require 'circt/test'
    load File.expand_path('../../../examples/sparc_t1/tools/verify-edit', __dir__)
    Dir.mktmpdir('t1-pcr') do |edited|
      # Use the same reserved-bit edit as the full Sun bad-trap control.
      Chip8Edit.edit(root, edited)
      {root => 0, edited => 8}.each do |tree, expected|
        component = RHDL::Codegen::Source::ComponentTree.load(tree).const_get(:TluPib, false)
        design = component.to_circt_design(top_name: 'tlu_pib', fresh: true)
        expect_typed_ruby_design(design)

        # ASR 16 reads the performance control register one rising edge
        # after supplying the thread number and special-register address.
        read = {arst_l: 1, grst_l: 1, ifu_tlu_rsr_inst_d: 1, ifu_tlu_sraddr_d: 16}
        vectors = 4.times.flat_map do |strand|
          [{inputs: read.merge(rclk: 0, ifu_tlu_thrid_d: strand), outputs: {}},
           {inputs: {rclk: 1}, commit: true, outputs: {tlu_pib_rsr_data_e: expected}}]
        end
        reference = CIRCT::Test.check(RubyReference.build(component), vectors)
        CIRCT::Session.open(design, backend: :interpreter) do |sim|
          expect(CIRCT::Test.check(sim, vectors)).to eq(reference)
        end
      end
    end
  end

  it 'protects the entire Sun checkout even when staging a release subdirectory' do
    # A redirected checkout can have trailing symlinks and more than one release.
    Dir.mktmpdir do |dir|
      checkout = File.join(dir, 'sun')
      release = File.join(checkout, 'OpenSPARCT1.1.7')
      FileUtils.mkdir_p(release)
      link = File.join(dir, 'alias')
      File.symlink(checkout, link)
      stub_const('SparcT1::Output::REFERENCE', link)
      destination = File.join(checkout, 'build', 'tmp')
      expect { SparcT1::Output.create(destination, reference: release) }.to raise_error(/outside/)
      expect(File.exist?(File.dirname(destination))).to be(false)
    end
  end

  it 'protects a separately linked Sun release under its real path and checkout name' do
    Dir.mktmpdir do |dir|
      checkout = File.join(dir, 'sun')
      release = File.join(dir, 'actual-release')
      link = File.join(checkout, 'OpenSPARCT1.1.7')
      Dir.mkdir(checkout)
      Dir.mkdir(release)
      File.symlink(release, link)
      stub_const('SparcT1::Output::REFERENCE', checkout)
      stub_const('SparcT1::Source::ROOT', link)
      [link, release].each do |path|
        expect { SparcT1::Output.create(File.join(path, 'build')) }.to raise_error(ArgumentError, /outside/)
        expect(Dir.empty?(release)).to be(true)
      end
    end
  end

  it 'rejects existing files and symlinks into the pinned reference before writing' do
    Dir.mktmpdir do |dir|
      original = File.join(dir, 'vendor')
      Dir.mkdir(original)
      link = File.join(dir, 'link')
      File.symlink(original, link)
      expect { SparcT1::Output.create(File.join(link, 'scratch'), reference: original) }.to raise_error(/outside/)
      expect { SparcT1::Output.create(link) }.to raise_error(/overwrite/)
      expect(Dir.empty?(original)).to be(true)
      File.write(File.join(dir, 'keep'), 'my edits')
      expect { SparcT1::Model.export(out_dir: dir) }.to raise_error(/overwrite/)
      expect(File.read(File.join(dir, 'keep'))).to eq('my edits')
    end
  end
end

# frozen_string_literal: true

require 'spec_helper'
require 'digest'
require_relative '../../../../examples/sparc64/utilities/integration/import_loader'
require_relative '../../../../examples/sparc64/utilities/runners/arcilator_runner'
require_relative '../../../../examples/sparc64/utilities/runners/verilator_runner'

RSpec.describe 'SPARC64 raised sources', slow: true do
  include Sparc64IntegrationSupport

  # The parity matrix runs these artifacts. Check the exact inputs here so
  # a fallback to staged HDL cannot make both sides agree accidentally.
  it 'feeds the freshly raised S1 hierarchy to Arcilator and the Verilator exporter', timeout: 1800 do
    skip_unless_firtool!
    loader = RHDL::Examples::SPARC64::Integration::ImportLoader
    dir = loader.source_import_dir
    fresh = with_raised_s1(dir) do |root|
      design = loader.load_component_class(import_dir: root).to_circt_design(fresh: true)
      expect(design.top_name).to eq('s1_top')
      expect(design.source_map.values.uniq).to eq([:generated])
      Digest::SHA256.hexdigest(design.mlir)
    end
    expect(Dir.glob(File.join(dir, '**', '*.mlir'), File::FNM_DOTMATCH)).to be_empty

    arc = RHDL::Examples::SPARC64::ArcilatorRunner.new(
      import_dir: dir, source_kind: :rhdl_mlir, compile_now: false
    )
    input = arc.send(:resolve_source_mlir_input!)
    expect(Digest::SHA256.file(input).hexdigest).to eq(fresh)

    expect(RHDL::Codegen).to receive(:verilog_from_mlir).and_wrap_original do |export, mlir, **options|
      expect(Digest::SHA256.hexdigest(mlir)).to eq(fresh)
      export.call(mlir, **options)
    end
    RHDL::Examples::SPARC64::VerilatorRunner.new(
      import_dir: dir, source_kind: :rhdl_verilog, compile_now: false
    )
  end
end

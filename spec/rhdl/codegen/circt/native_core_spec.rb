# frozen_string_literal: true

require 'spec_helper'
require 'rhdl'
require 'circt/core'
require 'rhdl/sim/native/ir/plan'

RSpec.describe 'Native compiler integration' do
  let(:core) { RHDL::Codegen::CIRCT }
  let(:design) do
    CIRCT.compile(<<~FIR, frontend: :firrtl)
      FIRRTL version 5.1.0
      circuit Wire:
        public module Wire:
          input d: UInt<8>
          output q: UInt<8>
          connect q, d
    FIR
  end

  it 'owns immutable designs independently of the context lifetime' do
    unit = core::NativeCore.compile(:firrtl, design.firrtl)
    expect(unit.query('metadata').fetch('top')).to eq('Wire')
    expect(unit.call('bytecode')).to eq(design.bytecode)
    expect { unit.call('bad-query') }.to raise_error(ArgumentError, /Unsupported design operation/)
    expect(unit.close).to be(true)
    expect(unit.close).to be(false)
    expect { unit.call('mlir') }.to raise_error(ArgumentError, /closed/)
  end

  it 'inspects the existing native design without launching a second reader' do
    existing = design
    expect(core::Host).not_to receive(:read)
    expect(existing.operations.last.name).to eq('hw.output')
    expect(existing.definitions.fetch('Wire').ports).to eq(existing.interface)
    expect(existing.definitions).to be_frozen
    expect(existing.operations.last.operands).to be_frozen
  end

  it 'builds the plan in the core without materializing any projected Ruby objects' do
    require 'rhdl/codegen/circt/typed_view'
    expect(core::TypedView).not_to receive(:lower)
    expect(core::IR::ModuleOp).not_to receive(:new)
    plan = RHDL::Sim::Native::IR::Plan.compile(design, backend: :interpreter)
    expect(plan.bytes).to start_with("RHDP".b)
    expect(plan.model_id).to eq(design.model_key(:interpreter))
  end

  it 'uses the native verifier and tool version check across Ruby and direct clients' do
    existing = design
    expect(core::Verifier).not_to receive(:require_tool!)
    verified = core::Verifier.compile(existing.mlir)
    expect(verified.bytecode).to eq(existing.bytecode)
    expect(verified.fingerprint).to eq(existing.fingerprint)
    expect(verified.bytecode).to be_frozen
    expect(verified.fingerprint).to be_frozen
    replay = core::NativeCore.compile(:firrtl, existing.firrtl)
    expect(replay.call('bytecode')).to eq(verified.bytecode)
  ensure
    replay&.close
  end

  it 'keeps Fiddle inputs immutable during each call without freezing caller-owned strings' do
    native = core::NativeCore
    api = native.library
    text = design.mlir.dup
    top = +'Wire'
    operation = +'verify'
    expect(api).to receive(:circtio_context_create).twice.and_wrap_original do |fn, dir, size|
      expect(dir).to be_frozen
      fn.call(dir, size)
    end
    expect(api).to receive(:circtio_request).exactly(3).times.and_wrap_original do |fn, owner, op, op_len, data, size|
      expect(op).to be_frozen
      expect(data).to be_frozen
      fn.call(owner, op, op_len, data, size)
    end
    expect(api).to receive(:circtio_compile).and_wrap_original do |fn, ctx, format, data, len, name, size, flags|
      expect(data).to be_frozen
      expect(name).to be_frozen
      fn.call(ctx, format, data, len, name, size, flags)
    end
    native.call(operation, text)
    unit = native.compile(:mlir, text, top: top)
    expect(unit.call(+'bytecode', +'')).to eq(design.bytecode)
    expect([text, top, operation].none?(&:frozen?)).to be(true)
  ensure
    unit&.close
  end

  it 'keys custom backend outputs by filename and reserves cache metadata filenames' do
    Dir.mktmpdir do |dir|
      opts = { backend: :custom, tools: {}, cache: dir }
      %w[first.bin next.bin].each do |name|
        model = RHDL::Sim::Model.build(design, **opts, file: name) { |path| File.write(path, name) }
        expect(File.basename(model.path)).to eq(name)
        expect(File.read(model.path)).to eq(name)
      end
      ['manifest.json', 'sources.json', '../invalid', '.hidden', '', nil].each do |name|
        expect do
          RHDL::Sim::Model.build(design, **opts, file: name) { raise 'invalid name reached compiler' }
        end.to raise_error(ArgumentError, /Invalid model file/)
      end
    end
  end
end

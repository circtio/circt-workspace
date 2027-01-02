# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'rbconfig'
require_relative '../fixtures/circt/accumulator'

RSpec.describe 'Minimal Ruby runtime' do
  %w[rhdl/dsl circt/dsl].each do |entry|
    it "loads #{entry} from the checkout and defers the interpreter until instantiation" do
      lib = File.expand_path('../../lib', __dir__)
      program = <<~'RUBY'
        gate = Class.new(CIRCT::Component) do
          input :a
          output :y, type: :bool
          behavior { y <= ~a }
        end
        graph = gate.elaborate
        abort 'Missing port declarations' unless graph.ports.keys == %i[a y]
        abort 'Loaded the interpreter during declaration' if defined?(RHDL::Sim::Simulator) || defined?(CIRCT::Typed::Frame)
        gate.new.poke(:a, 0).evaluate.expect(:y, 1)
        abort 'Missing lazy Ruby interpreter' unless defined?(RHDL::Sim::Simulator)
        abort 'Loaded compiler or native tools' if defined?(RHDL::Codegen) || defined?(Fiddle)
      RUBY
      env = { 'PATH' => '/nonexistent', 'RUBYOPT' => nil, 'RUBYLIB' => nil, 'RHDL_MINIMAL_RUNTIME' => nil }
      output, status = Open3.capture2e(env, RbConfig.ruby, '--disable-gems', "-I#{lib}", "-r#{entry}", '-e', program)
      expect(status).to be_success, output
    end
  end

  it 'checks the dependency-free interpreter between and at every clock edge' do
    ruby_trace = AccumulatorVectors.ruby_trace
    expect(ruby_trace.length).to eq(514)
    expect(ruby_trace.first(8)).to eq([0, 0, 0, 250, 250, 4, 4, 4])
  end
end

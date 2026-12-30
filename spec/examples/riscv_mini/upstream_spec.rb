# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/riscv_mini/project'

RSpec.describe 'riscv-mini from upstream Chisel', slow: true, timeout: 600 do
  it 'regenerates both trees and matches the independently compiled Chisel CPU on all ISA programs' do
    Dir.mktmpdir do |dir|
      project = RiscvMini::Project.new(dir)
      project.elaborate
      project.check
      expect(RiscvMini::ISA.uniq.size).to eq(41)
      project.verify(backends: %w[interpreter], tests: RiscvMini::ISA)
    end
  end
end

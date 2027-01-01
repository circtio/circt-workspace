# frozen_string_literal: true

require 'spec_helper'
require 'circt'

# A shared calculation in two outputs can be folded before the FIRRTL
# annotations are restored. Resolve the individual Ruby assignments even
# when one operation drives both outputs or crosses an instance boundary.
RSpec.describe 'Ruby board source locations', timeout: 120 do
  [
    ['gameboy', 'GameBoy::Gameboy', 'cpu/sm83.rb', { debug_halt_n: :halt_n, debug_z_flag: :debug_z_flag }],
    ['riscv', 'RISCV::CPU', 'decoder.rb', { decoder__branch: :branch, decoder__jalr: :jalr }],
    ['apple2', 'Apple2::Apple2', 'cpu6502.rb', { cycle2_debug: :debug_cycle2 }],
    ['mos6502', 'MOS6502::CPU', 'control_unit.rb', { control__load_opcode: :load_opcode, control__alu_enable: :alu_enable }]
  ].each do |board, top, source, assignments|
    it "preserves assignment locations and source digests in #{board}" do
      require "circt/examples/#{board}"
      design = CIRCT.compile(RHDL::Examples.const_get(top), frontend: :ruby, fresh: true)
      debug = design.debug_map
      path = File.join(RHDL::Workspace.root, 'examples', board, 'hdl', source)
      lines = File.readlines(path)
      digest = Digest::SHA256.file(path).hexdigest
      assignments.each do |signal, output|
        locations = debug.resolve(signal).select { |span| File.basename(span.file) == File.basename(path) }
        expect(locations).to include(satisfy do |span|
          debug.to_h.fetch('files').fetch(span.file) == digest &&
            lines.fetch(span.line - 1).match?(/^\s*#{output}\s*<=/)
        end)
      end
    end
  end
end

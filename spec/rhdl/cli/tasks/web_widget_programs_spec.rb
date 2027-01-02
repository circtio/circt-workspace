# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/cli'

RSpec.describe 'Ruby programs paired with the web simulator books', timeout: 30 do
  # Each book defines top-level helpers and constants for its own IRB session.
  # Keep the books isolated while exercising their actual Ruby entry points.
  def load_book(name)
    scope = Module.new
    root = RHDL::CLI::Tasks::WebGenerateTask::WEB_ROOT
    load File.join(root, 'widgets', 'books', name, 'program.rb'), scope
    extend scope
  end

  it 'executes the MOS 6502 checksum and wraps the indirect jump within a page' do
    load_book('mos-6502')
    board, cpu = load_board
    trace = capture(board, cpu)
    expect(board.read_mem(0x20)).to eq(0x82)
    expect(trace.fetch(97)).to include(pc: 0x7856, a: 0x82)
  end

  it 'fetches the Apple II reset vector from external RAM and executes two NOPs' do
    pcs = []
    load_book('apple-ii')
    run_board([0xea, 0xea, 0x4c, 0x00, 0x02], ticks: 100, scans: []) do |_tick, board|
      pc = board.get_output(:pc_debug)
      pcs << pc if pc != pcs.last
    end
    expect(pcs).to end_with([0x0200, 0x0201, 0x0202])
  end

  it 'resets the SM83 and advances the Game Boy boot ROM address' do
    load_book('game-boy')
    expect(reset_cpu.get_output(:debug_pc)).to eq(0)
    board = reset_board
    expect(board.get_output(:boot_rom_addr)).to eq(0)
    3.times { board_dot(board) }
    expect(board.get_output(:boot_rom_addr)).to eq(1)
  end
end

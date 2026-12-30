# frozen_string_literal: true

require 'spec_helper'
require_relative 'support'

RSpec.shared_context 'AO486 DOS key polling' do
  let(:config_read) { { ax: 0x0201, cx: 0x2602, dx: 0, flags: 0 } }
  let(:keys) { [] }
  let(:sim) do
    double('CPU host',
           runner_ao486_dos_int13_state: config_read, runner_ao486_dos_int16_state: { ax: 0x0200 },
           runner_ao486_last_io_write: nil, runner_ao486_last_io_read: nil, runner_ao486_last_irq_vector: nil,
           runner_ao486_dos_int10_state: {}, runner_ao486_dos_int1a_state: {}, peek: 0,
           runner_load_memory: nil, runner_load_rom: nil, runner_replace_disk: nil, reset: nil)
  end

  before do
    allow(sim).to receive(:runner_read_memory) { |_, length, **| Array.new(length, 0) }
    allow(sim).to receive(:runner_run_cycles) do |n, key, ready|
      keys << key if ready
      { cycles_run: n, key_cleared: ready, text_dirty: false }
    end
  end

  def build(mode: :ir, disk: nil, startup_key: true)
    host = RHDL::Examples::AO486::HeadlessRunner.new(mode: mode, headless: true, startup_key: startup_key)
    host.load_dos(path: disk)
    runner = host.runner
    runner.instance_variable_set(:@sim, sim)
    allow(sim).to receive(:runner_read_disk) { |offset, length| runner.floppy_image.byteslice(offset, length).bytes }
    host
  end
end

RSpec.describe 'AO486 DOS startup key timing' do
  include_context 'AO486 DOS key polling'

  %i[ir circt verilog].each do |mode|
    it "sends one Backspace per reset across bounded #{mode} runs" do
      runner = build(mode: mode)
      expect(runner.run(max_cycles: 2_000_000)).to include(cycles_run: 2_000_000, startup_key_sent: true)
      runner.run(max_cycles: 100_000)
      expect(keys).to eq([8])
      expect(runner.reset.state[:startup_key_sent]).to be(false)
      runner.run(max_cycles: 100_000)
      expect(keys).to eq([8, 8])
    end
  end

  it 'waits for both the CONFIG.SYS read and the DOS keyboard poll' do
    runner = build
    allow(sim).to receive(:runner_ao486_dos_int13_state).and_return(config_read.merge(cx: 0x2601))
    runner.run(max_cycles: 100_000)
    expect(keys).to be_empty
    allow(sim).to receive(:runner_ao486_dos_int13_state).and_return(config_read)
    allow(sim).to receive(:runner_ao486_dos_int16_state).and_return({ ax: 0 })
    runner.run(max_cycles: 100_000)
    expect(keys).to be_empty
    allow(sim).to receive(:runner_ao486_dos_int16_state).and_return({ ax: 0x0108 })
    runner.run(max_cycles: 100_000)
    expect(keys).to eq([8])
  end
end

RSpec.describe 'AO486 DOS startup key disk selection and opt-out' do
  include_context 'AO486 DOS key polling'

  it 'preserves the original wait on request and on other media' do
    build(startup_key: false).run(max_cycles: 100_000)
    build(disk: File.join(RHDL::Examples::AO486::IrRunner::BIN_ROOT, 'fdboot.img')).run(max_cycles: 100_000)
    expect(keys).to be_empty
  end

  it 'does not inject a key if the DOS floppy is swapped out before the wait' do
    runner = build
    runner.run(max_cycles: 1)
    runner.load_dos(path: runner.software_path('bin/fdboot.img'), slot: 1, activate: false)
    runner.swap_dos(1)
    runner.run(max_cycles: 100_000)
    expect(keys).to be_empty
  end
end

RSpec.describe 'AO486 DOS startup key cancellation' do
  include_context 'AO486 DOS key polling'

  it 'stops listening for a startup poll at the shell prompt' do
    runner = build
    allow(runner.runner).to receive(:shell_prompt_visible?).and_return(true)
    runner.run(max_cycles: 1)
    runner.run(max_cycles: 100_000)
    expect(keys).to be_empty
  end

  it 'gives user keys priority even when they arrive before the poll' do
    runner = build
    runner.run(max_cycles: 1)
    runner.send_keys("VER\r")
    runner.run(max_cycles: 200_000)
    expect(keys).to eq("VER\r".bytes)
  end
end

# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/sim/native/abi'
require_relative 'support'

RSpec.describe 'AO486 native HDL runtime', timeout: 420 do
  include Ao486IntegrationSupport

  { circt: :arcilator, verilog: :verilator }.each do |mode, backend|
    it "executes the reset vector and BIOS on #{backend} through the headless ABI" do
      skip 'Arcilator unavailable' if mode == :circt && !HdlToolchain.arcilator_available?
      skip 'Verilator unavailable' if mode == :verilog && !HdlToolchain.verilator_available?

      runner = RHDL::Examples::AO486::HeadlessRunner.new(mode: mode, headless: true)
      runner.load_bios
      runner.run(max_cycles: 2)
      sim = runner.sim
      expect(sim).not_to be_nil
      expect(sim.is_a?(RHDL::Sim::Native::ABI::Simulator)).to be(true)
      expect(sim.runner_supported?).to be(true)
      expect(sim.runner_kind).to eq(:ao486)
      expect(sim.input_names).to include('rst_n', 'clk')
      expect(sim.output_names).to include('trace_wr_eip')
      expect(sim.peek('pipeline_inst__decode_inst__eip')).to eq(0xFFF0)
      expect(sim.runner_read_memory(0xFFFF0, 1, mapped: true)).to eq([0xEA])
      expect(sim.trace_supported?).to be(true)

      sim.trace_all_signals
      sim.trace_start
      sequence = []
      500.times do
        sim.runner_run_cycles(1)
        sim.trace_capture
        sequence << sim.peek_by_idx(sim.get_signal_idx('trace_wr_eip'))
        break if sequence.last == 0xE0A3
      end
      sim.trace_stop
      expect(sequence).to include(0xE05B, 0xE06B, 0xE071, 0xE0A3)
      expect(sim.peek('exception_inst__exc_vector')).to eq(0)
      expect(sim.trace_change_count).to be_positive
      expect(sim.trace_to_vcd).to include('$timescale', 'trace_wr_eip', '#')
    ensure
      sim&.close if sim&.respond_to?(:close)
    end

    it "runs a CPU-only batch including disk and keyboard I/O in one native call on #{backend}" do
      runner = boot_runner(backend)
      runner.load_bytes(0x7C00, startup_key_program)
      sim = runner.ensure_sim!
      # Count crossings, independent of CPU speed or the cost of building the model.
      calls = 0
      trace = TracePoint.new(:c_call) do |event|
        calls += 1 if event.method_id == :call && event.self.is_a?(Fiddle::Function)
      end
      result = trace.enable(target_thread: Thread.current) { sim.runner_run_cycles(12_000, 'd'.ord, true) }
      expect(result).to include(cycles_run: 12_000, key_cleared: true)
      expect(sim.runner_read_memory(0x0600, 2, mapped: false)).to eq(['d'.ord, 0x20])
      config_sector = 1_369 # CHS 38/0/2 on a 1.44 MiB disk
      request = a_hash_including(function: 2, lba: config_sector, flags: 0)
      expect(sim.runner_ao486_dos_int13_history).to include(request)
      expected = runner.floppy_image.byteslice(config_sector * 512, 512).bytes
      expect(sim.runner_read_memory(0x8000, 512, mapped: false)).to eq(expected)
      expect(calls).to eq(1)
    ensure
      runner&.close
    end

    it "batches pasted CPU-only input and keeps one byte per clock on #{backend}" do
      runner = boot_runner(backend)
      sim = runner.ensure_sim!
      # An unmapped byte must not keep Ruby retrying a one-clock run.
      runner.send_keys("\x00VER\r")
      expect(runner.run(cycles: 2)).to include(keyboard_buffer_size: 3)
      expect(sim.send(:read_io_byte, 0x60)).to eq(0x2F) # V
      expect(sim.send(:read_io_byte, 0x64)).to eq(0x18) # no next key yet
      runner.send_keys('d' * 64)
      expect(sim).not_to receive(:runner_run_cycles).with(1, anything, anything)
      expect(runner.run(cycles: 200)).to include(keyboard_buffer_size: 0, startup_key_sent: false)
      expect(Array.new(4) { sim.send(:read_io_byte, 0x60) }).to eq([0x12, 0x13, 0x1C, 0x20]) # ER, Enter, d
    ensure
      runner&.close
    end

    it "preserves binary serial output and last CPU-only port requests until reset on #{backend}" do
      runner = boot_runner(backend)
      program = [
        0xFA, 0xBA, 0xF8, 0x03,       # CLI, COM1 data port
        0xB0, 0x00, 0xEE, 0xB0, 0xFF, # write NUL, then load FF
        0xEE, 0xEC, 0xEB, 0xFE        # write FF, read the same port and spin
      ]
      runner.load_bytes(0x7C00, program)
      sim = runner.ensure_sim!
      sim.runner_run_cycles(12_000)
      expect(sim.serial_output).to eq("\x00\xFF".b)
      expect(sim.runner_ao486_last_io_read).to eq(address: 0x3F8, length: 1)
      expect(sim.runner_ao486_last_io_write).to include(address: 0x3F8, length: 1)
      expect(sim.runner_ao486_last_io_write[:data] & 0xFF).to eq(0xFF)
      runner.reset
      expect(sim.serial_output).to be_empty
      expect(sim.runner_ao486_last_io_read).to be_nil
      expect(sim.runner_ao486_last_io_write).to be_nil
    ensure
      runner&.close
    end

    it "matches single clocks across CPU-only batch boundaries on #{backend}" do
      runner = boot_runner(backend)
      reference = boot_runner(backend)
      batch = runner.ensure_sim!
      single = reference.ensure_sim!
      batch.runner_run_cycles(12_000)
      12_000.times { single.runner_run_cycles(1) }

      expect(batch.runner_ao486_pc_history).to include(a_hash_including(trace: 0xF841, exception_vector: 0x12))
      expect(batch.runner_ao486_pc_history).to eq(single.runner_ao486_pc_history)
      expect(batch.runner_ao486_dos_int13_history).to eq(single.runner_ao486_dos_int13_history)
      ivt_and_bda = single.runner_read_memory(0, 0x500, mapped: false)
      expect(batch.runner_read_memory(0, 0x500, mapped: false)).to eq(ivt_and_bda)
    ensure
      runner&.close
      reference&.close
    end

    it "reports text changes for a CPU-only batch scrolling an alternate page on #{backend}" do
      runner = boot_runner(backend)
      runner.load_bytes(0x7000, ['X'.ord, 0x1E, 'Y'.ord, 0x24])
      program = [
        0xFA, 0x31, 0xC0, 0x8E, 0xC0, 0xBD, 0x00, 0x70, # cli, ES:BP = 0000:7000
        0xB8, 0x03, 0x13, 0xBB, 0x07, 0x02,             # write string with attributes, page 2
        0xB9, 0x02, 0x00, 0xBA, 0x4F, 0x18,             # 2 cells starting at row 24, column 79
        0xCD, 0x10, 0xEB, 0xFE                          # INT 10h, spin
      ]
      runner.load_bytes(0x7C00, program)
      sim = runner.ensure_sim!
      expect(sim.runner_run_cycles(12_000)).to include(text_dirty: true)
      video = RHDL::Examples::AO486::DisplayAdapter
      page = video::TEXT_BASE + (2 * video::BUFFER_SIZE)
      last_row = page + (24 * video::DEFAULT_ROW_STRIDE)
      expect(sim.runner_read_memory(last_row - 2, 4)).to eq(['X'.ord, 0x1E, 'Y'.ord, 0x24])
      expect(sim.runner_read_memory(video::CURSOR_BDA + 4, 2)).to eq([1, 24])
      expect(sim.runner_run_cycles(128)).to include(text_dirty: false)
    ensure
      runner&.close
    end

    it "preserves sparse RAM and partial ROM overlays in the CPU-only batch runner on #{backend}" do
      runner = new_runner(backend)
      sim = runner.ensure_sim!
      # Cross a page boundary, then exercise the last word of the physical address space.
      [0x01FF_FFFE, 0xFFFF_FFFC].each do |base|
        expect(sim.runner_read_memory(base, 4)).to eq([0, 0, 0, 0])
        sim.runner_load_memory([1, 2, 3, 4], base)
        sim.runner_load_rom([0, 9], base + 1)
        expect(sim.runner_write_memory(base, [5, 6, 7, 8])).to eq(4)
        expect(sim.runner_read_memory(base, 4)).to eq([5, 0, 9, 8])
        expect(sim.runner_read_memory(base, 4, mapped: false)).to eq([5, 2, 3, 8])
        sim.runner_write_memory(base + 1, [10, 11], mapped: false)
        expect(sim.runner_read_memory(base, 4)).to eq([5, 0, 9, 8])
        expect(sim.runner_read_memory(base, 4, mapped: false)).to eq([5, 10, 11, 8])
        expect(sim.runner_read_memory(base - 1, 1)).to eq([0])
      end
    ensure
      runner&.close
    end

    it "keeps a mapped CPU-only RAM load writable on #{backend}" do
      runner = new_runner(backend)
      sim = runner.ensure_sim!
      expect(sim.runner_load_memory([1], 0x2000, true)).to be(true)
      sim.runner_write_memory(0x2000, [2])
      expect(sim.runner_read_memory(0x2000, 1)).to eq([2])
      expect(sim.runner_read_memory(0x2000, 1, mapped: false)).to eq([2])
    ensure
      runner&.close
    end

    it "checks CPU-only batch bounds and lifetime on #{backend}" do
      runner = new_runner(backend)
      sim = runner.ensure_sim!
      expect(sim.runner_run_cycles(0)).to include(cycles_run: 0, text_dirty: false, key_cleared: false)
      expect(sim.runner_ao486_pc_history).to be_empty
      expect { sim.runner_run_cycles(1.5) }.to raise_error(ArgumentError)
      expect { sim.runner_run_with_keys(1.5, 'a') }.to raise_error(ArgumentError)
      expect(sim.runner_ao486_pc_history).to be_empty
      expect(sim.runner_run_cycles(1, 0xFF, true)).to include(cycles_run: 1, key_cleared: false)
      expect { sim.runner_run_with_keys(1, 'ab') }.to raise_error(ArgumentError)
      expect { sim.runner_run_with_keys(-1, '') }.to raise_error(ArgumentError)
      expect { sim.runner_run_cycles(-1) }.to raise_error(ArgumentError)
      expect { sim.runner_run_cycles(1 << 32) }.to raise_error(RangeError)
      runner.close
      expect { sim.runner_run_cycles(1) }.to raise_error(IOError)
      expect { sim.runner_run_with_keys(1, 'a') }.to raise_error(IOError)
    ensure
      runner&.close
    end
  end

  def new_runner(backend, startup_key: true)
    skip 'Arcilator unavailable' if backend == :arcilator && !HdlToolchain.arcilator_available?
    skip 'Verilator unavailable' if backend == :verilator && !HdlToolchain.verilator_available?
    skip 'IR compiler unavailable' if backend == :ir && !RHDL::Sim::Native::IR::COMPILER_AVAILABLE

    ao486_runner_classes.fetch(backend).new(headless: true, startup_key: startup_key)
  end

  def boot_runner(backend)
    new_runner(backend).tap(&:load_dos)
  end

  # Exercise both guest BIOS calls without waiting for the full OS to boot.
  def startup_key_program
    [
      0xFA, 0x31, 0xC0, 0x8E, 0xC0, 0x8E, 0xD8, # cli, ES = DS = 0
      0xB8, 0x01, 0x02, 0xBB, 0x00, 0x80,       # read one sector to 0000:8000
      0xB9, 0x02, 0x26, 0x31, 0xD2, 0xCD, 0x13, # CONFIG.SYS at CHS 38/0/2
      0xB4, 0x01, 0xCD, 0x16, 0x74, 0xFA,       # poll until a key is ready
      0xB4, 0x00, 0xCD, 0x16, 0xA3, 0x00, 0x06, # read key and store AX at 0600
      0xEB, 0xFE
    ]
  end

  def expect_startup_backspace(runner)
    runner.load_bytes(0x7C00, startup_key_program)
    expect(runner.run(cycles: 128)).to include(shell_prompt_detected: false, startup_key_sent: false)
    expect(runner.run(cycles: 20_000)).to include(startup_key_sent: true, keyboard_buffer_size: 0)
    expect(runner.read_bytes(0x0600, 2, mapped: false)).to eq([0x08, 0x0E])
  end

  # The compiled IR test below boots the full OS. Run the same guest
  # keyboard check on both of the slower IR engines.
  %i[interpret jit].each do |engine|
    it "delivers Backspace to a DOS keyboard poll on IR #{engine}", slow: true, timeout: 1_200 do
      ir = RHDL::Sim::Native::IR
      available = engine == :jit ? ir::JIT_AVAILABLE : ir::INTERPRETER_AVAILABLE
      skip "IR #{engine} unavailable" unless available

      runner = RHDL::Examples::AO486::IrRunner.new(backend: engine, headless: true)
      runner.load_dos
      expect_startup_backspace(runner)
    ensure
      runner&.close
    end
  end

  %i[ir arcilator verilator].each do |backend|
    it "waits for a real key at the DOS poll when the shortcut is off on #{backend}" do
      runner = new_runner(backend, startup_key: false)
      runner.load_dos
      runner.load_bytes(0x7C00, startup_key_program)
      expect(runner.run(cycles: 20_000)).to include(startup_key_sent: false)
      expect(runner.read_bytes(0x0600, 2, mapped: false)).to eq([0, 0])
      runner.send_keys('d')
      expect(runner.run(cycles: 5_000)).to include(startup_key_sent: false, keyboard_buffer_size: 0)
      expect(runner.read_bytes(0x0600, 2, mapped: false)).to eq(['d'.ord, 0x20])
    ensure
      runner&.close
    end

    it "maps firmware into ROM when mounting DOS after inspecting #{backend}" do
      runner = new_runner(backend)
      runner.peek('trace_wr_eip')
      runner.load_dos
      expect(runner.read_bytes(0xFFFF0, 1)).to eq([0xEA])
      expect(runner.read_bytes(0xFFFF0, 1, mapped: false)).to eq([0])
      expect(runner.read_bytes(0x7C00, 512)).to eq(runner.floppy_image.byteslice(0, 512).bytes)
    ensure
      runner&.close
    end

    it "boots a disk mounted during a BIOS-only run on the next #{backend} reset" do
      runner = new_runner(backend)
      runner.load_bios
      runner.run(cycles: 8)
      runner.load_bytes(0x7C00, [0xF4])
      runner.load_dos
      expect(runner.read_bytes(0x7C00, 1)).to eq([0xF4])
      runner.reset
      expect(runner.read_bytes(0x7C00, 512)).to eq(runner.floppy_image.byteslice(0, 512).bytes)
      expect(runner.read_bytes(0xFE0C9, 3)).to eq(RHDL::Examples::AO486::IrRunner::DOS_POST_BOOTSTRAP_PATCH)
    ensure
      runner&.close
    end

    it "delivers translated keyboard input once without a duplicate IRQ on #{backend}" do
      runner = boot_runner(backend)
      runner.run(cycles: 12_000)
      runner.send_keys('V')
      state = runner.run(cycles: 1)
      expect(state[:keyboard_buffer_size]).to eq(0)
      expect(runner.sim.peek('interrupt_do')).to eq(0)
      expect(runner.sim.runner_ao486_last_irq_vector).to be_nil
      runner.run(cycles: 64)
      expect(runner.sim.peek('exception_inst__exc_vector')).not_to eq(0)
    ensure
      runner&.close
    end

    it "rearms the DOS startup key after resetting from a prompt on #{backend}" do
      runner = boot_runner(backend)
      runner.run(cycles: 1_500)
      sim = runner.sim
      video = RHDL::Examples::AO486::DisplayAdapter
      # DOS can reuse the loader's memory and leave a prompt on the display.
      sim.runner_write_memory(0x7C00, [0xFA, 0xEB, 0xFE], mapped: false)
      sim.runner_write_memory(video::TEXT_BASE, 'A:\>'.bytes.flat_map { |c| [c, 7] }, mapped: false)
      sim.runner_write_memory(video::CURSOR_BDA, [4, 0], mapped: false)
      expect(runner.run(cycles: 128)).to include(shell_prompt_detected: true)

      runner.reset
      expect(runner.read_bytes(0x7C00, 512, mapped: false)).to eq(runner.floppy_image.byteslice(0, 512).bytes)
      expect_startup_backspace(runner)
    ensure
      runner&.close
    end

    it "holds the timer interrupt vector through the CPU sampling edge on #{backend}" do
      runner = boot_runner(backend)
      # At this boundary dec_eip already points at the POST handoff,
      # while the registered decoder EIP will reach it on the next edge.
      runner.run(cycles: 1_000)
      sim = runner.sim
      expect(sim.peek('pipeline_inst__decode_inst__eip')).to eq(sim.peek('trace_arch_eip'))

      # The first timer period starts at the handoff. One cycle early
      # changes which instruction is interrupted during a FreeDOS boot.
      sim.runner_run_cycles(65_536)
      expect(sim.peek('interrupt_do')).to eq(0)
      sim.runner_run_cycles(1)
      expect(sim.peek('interrupt_do')).to eq(1)
      expect(sim.peek('interrupt_vector')).to eq(8)
      done = sim.get_signal_idx('interrupt_done')
      10_000.times do
        sim.runner_run_cycles(1)
        break if sim.peek_by_idx(done) == 1
      end

      # exception.v registers interrupt_done, then samples the vector on
      # the following rising edge. A premature clear dispatches vector zero.
      expect(sim.peek('interrupt_done')).to eq(1)
      expect(sim.peek('interrupt_vector')).to eq(8)
      sim.runner_run_cycles(1)
      expect(sim.peek('exception_inst__exc_vector')).to eq(8)

      sim.runner_run_cycles(10_000)
      expect(sim.runner_read_memory(0x046C, 4, mapped: false)).to eq([1, 0, 0, 0])
    ensure
      runner&.close
    end
  end

  it 'leaves guest interrupt handlers and loader data alone after POST' do
    skip 'Arcilator unavailable' unless HdlToolchain.arcilator_available?

    runner = RHDL::Examples::AO486::ArcilatorRunner.new(headless: true)
    runner.load_bios
    runner.load_dos
    runner.run(cycles: 1_500)
    sim = runner.sim

    # Reproduce the loader hooking INT 12h. The four bytes preceding its
    # handler belong to the guest, even when it chains to a different BIOS.
    vector = [0x03CD, 0x0070].pack('v2').bytes
    chain = [0x2000, 0xF000].pack('v2').bytes
    sim.runner_write_memory(0x12 * 4, vector, mapped: false)
    sim.runner_write_memory(0x0AC9, chain, mapped: false)
    sim.runner_run_cycles(1)
    expect(sim.runner_read_memory(0x0AC9, 4, mapped: false)).to eq(chain)
  ensure
    runner&.close
  end

  { arcilator: 1_800, ir: 7_200 }.each do |backend, timeout|
    it "boots DOS and processes keyboard input on #{backend}", slow: true, timeout: timeout do
      skip 'Arcilator unavailable' if backend == :arcilator && !HdlToolchain.arcilator_available?
      skip 'IR compiler unavailable' if backend == :ir && !RHDL::Sim::Native::IR::COMPILER_AVAILABLE

      options = { headless: true }
      options[:backend] = :compiler if backend == :ir
      runner = ao486_runner_classes.fetch(backend).new(**options)
      runner.load_dos
      state = boot_dos622(runner)
      expect(state[:startup_key_sent]).to be(true)
      expect(state[:shell_prompt_detected]).to be(true), runner.render_display
      expect(runner.render_display).to include('Booting MS-DOS 6.22')
      expect(runner.read_bytes(0x2A * 4, 4, mapped: false)).to eq([0xD2, 0x40, 0x0F, 0x00])

      runner.send_keys("VER\r")
      runner.run(cycles: 1_000_000)
      display = runner.render_display
      expect(display).to include('A:\\>VER', 'MS-DOS Version 6.22')
      expect(display).not_to include('Divide overflow')
    ensure
      runner&.close if runner.respond_to?(:close)
    end
  end
end

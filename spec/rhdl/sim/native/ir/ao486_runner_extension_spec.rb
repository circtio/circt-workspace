# frozen_string_literal: true

require 'spec_helper'
require_relative 'ao486_runner_harness'

RSpec.describe 'IR compiler AO486 runner extension' do
  include AO486RunnerHarness

  # The controller issues one bus transaction on each odd phase. The
  # corresponding read data arrives on the following even phase. A saturating
  # counter keeps the peripheral sequence from repeating on longer runs.
  def io_sequence(writes:, reads: [], indexed: false, irq: false, byte_writes: false)
    phases = {}
    writes.each_with_index do |(address, data, length), i|
      phases[2 * i + 1] = { io_write_do: 1, io_write_address: address, io_write_data: data,
                            io_write_length: length || 1 }
    end
    reads.each_with_index do |(address, length, _target), i|
      phases[2 * (writes.size + i) + 1] = { io_read_do: 1, io_read_address: address, io_read_length: length }
    end
    outputs = phases.values.flat_map(&:keys).uniq
    drives = outputs.to_h { |pin| [pin, :dynamic] }
    drives[:interrupt_done] = :dynamic if irq
    phase_width = [5, (2 * phases.size).bit_length].max

    design = harness(drives) do
      wire :phase, width: phase_width
      sequential clock: :clk do
        phase <= mux(phase == (1 << phase_width) - 1, phase, phase.add_wrap(1))
      end

      behavior do
        outputs.each do |pin|
          cases = phases.filter_map { |step, values| [step, values[pin]] if values.key?(pin) }.to_h
          idle = pin == :io_write_length && byte_writes ? 1 : 0
          self[pin] <= case_expr(phase, cases, width: self[pin].width, default: idle)
        end
      end

      if irq
        output :observed_interrupt
        output :observed_vector, width: 8
        behavior { interrupt_done <= interrupt_do }
        sequential clock: :clk do
          observed_interrupt <= mux(interrupt_do, 1, observed_interrupt)
          observed_vector <= mux(interrupt_do, interrupt_vector, observed_vector)
        end
      end

      # The INT 13h bridge counts acknowledged reads, independent of latency.
      if indexed
        wire :read_index, width: reads.size.bit_length
        output :observed_done
        sequential clock: :clk do
          advance = io_read_done & (read_index != reads.size - 1)
          read_index <= mux(advance, read_index.add_wrap(1), read_index)
          observed_done <= mux(io_read_done, 1, observed_done)
        end
      end
      reads.each_with_index do |(_address, _length, target), i|
        output target, width: 32
        sequential clock: :clk do
          ready = indexed ? (read_index == i) : (phase == 2 * (writes.size + i + 1))
          self[target] <= mux(io_read_done & ready, io_read_data, self[target])
        end
      end
    end
    RHDL::Sim::Native::IR.sim_json(design, backend: :compiler)
  end

  def irq_harness_json
    io_sequence(writes: [[0x21, 0xfe], [0x43, 0x34], [0x40, 4], [0x40, 0]], irq: true, byte_writes: true)
  end

  def fdc_dma_harness_json
    # Program DMA channel 2 for a 512-byte transfer to 0x7c00, then issue
    # the FDC read-data command with its eight command parameters.
    setup = [[0x0c, 0], [0x04, 0], [0x04, 0x7c], [0x0c, 0], [0x05, 0xff], [0x05, 1],
             [0x81, 0], [0x0b, 0x46], [0x0a, 2], [0x3f2, 0x1c]]
    command = [0xe6, 0, 0, 0, 1, 2, 1, 0x1b, 0xff].map { |byte| [0x3f5, byte] }
    io_sequence(writes: setup + command, byte_writes: true)
  end

  def dos_int13_harness_json(ax: 0x0201, bx: 0x0000, cx: 0x0002, es: 0x0060, dx: 0x0000)
    io_sequence(
      writes: [[0xed0, ax, 2], [0xed2, bx, 2], [0xed4, cx, 2], [0xed8, es, 2], [0xed6, dx, 2], [0xeda, 0]],
      reads: [[0xedc, 2, :observed_word], [0xf10, 2, :observed_bx], [0xf12, 2, :observed_cx],
              [0xf14, 2, :observed_dx], [0xf16, 1, :observed_flags]],
      indexed: true
    )
  end

  def dos_int10_harness_json
    io_sequence(writes: [[0xee0, 3, 2], [0xee8, 0], [0xee0, 0x0e41, 2], [0xee6, 0, 2], [0xee8, 0]])
  end

  def dos_int10_string_harness_json
    io_sequence(writes: [[0xee0, 0x1301, 2], [0xee2, 7, 2], [0xee4, 3, 2], [0xee6, 0, 2],
                         [0xef2, 0x0600, 2], [0xef4, 0, 2], [0xee8, 0]])
  end

  def dos_int16_harness_json(ax: 0x0000)
    io_sequence(writes: [[0xef8, ax, 2], [0xefa, 0]], reads: [[0xefc, 2, :observed_word], [0xefe, 1, :observed_flags]])
  end

  def dos_int1a_harness_json(ax: 0x0000, cx: 0x0000, dx: 0x0000)
    io_sequence(
      writes: [[0xf00, ax, 2], [0xf02, cx, 2], [0xf04, dx, 2], [0xf06, 0]],
      reads: [[0xf08, 2, :observed_ax], [0xf0a, 2, :observed_cx], [0xf0c, 2, :observed_dx], [0xf0e, 1, :observed_flags]]
    )
  end

  before do
    skip 'IR Compiler not available' unless RHDL::Sim::Native::IR::COMPILER_AVAILABLE
  end

  it 'detects imported ao486 CPU-top IR as a native :ao486 runner' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      signature_json,
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.compiled?).to be(true)
    expect(sim.runner_mode?).to be(true)
    expect(sim.runner_kind).to eq(:ao486)
  end

  it 'supports sparse main-memory and ROM roundtrips through the runner ABI' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      signature_json,
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    expect(sim.runner_load_rom([0xF0, 0x0F], 0xF0000)).to be(true)
    expect(sim.runner_load_memory([0x12, 0x34, 0x56], 0x1000, false)).to be(true)

    expect(sim.runner_read_rom(0xF0000, 2)).to eq([0xF0, 0x0F])
    expect(sim.runner_read_memory(0x1000, 3, mapped: false)).to eq([0x12, 0x34, 0x56])
    expect(sim.runner_read_memory(0xF0000, 2, mapped: true)).to eq([0xF0, 0x0F])
  end

  it 'supports floppy-image roundtrips through the disk runner ABI' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      signature_json,
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    expect(sim.runner_load_disk([0xF0, 0x0D, 0x12, 0x34], 0x20)).to be(true)
    expect(sim.runner_read_disk(0x20, 4)).to eq([0xF0, 0x0D, 0x12, 0x34])
  end

  it 'services Avalon ROM reads through runner_run_cycles' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      read_harness_json(code_address: nil),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)
    expect(sim.runner_load_rom([0x78, 0x56, 0x34, 0x12], 0xF0000)).to be(true)

    result = sim.runner_run_cycles(12)

    expect(result[:cycles_run]).to eq(12)
    expect(sim.peek('observed_word')).to eq(0x1234_5678)
  end

  it 'classifies single-beat Avalon data reads from avm_burstcount, not a concurrent icache request' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      read_harness_json(address: 0x1000, code_address: 0x2000, code_request: true),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)
    expect(sim.runner_load_memory([0x44, 0x33, 0x22, 0x11], 0x1000, false)).to be(true)
    expect(sim.runner_load_memory([0xDD, 0xCC, 0xBB, 0xAA], 0x2000, false)).to be(true)

    result = sim.runner_run_cycles(12)

    expect(result[:cycles_run]).to eq(12)
    expect(sim.peek('observed_word')).to eq(0x1122_3344)
  end

  it 'services queued IO reads through the runner ABI' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      io_read_harness_json,
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(3)

    expect(result[:cycles_run]).to eq(3)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x20)
  end

  it 'reports the reference-reset PS/2 controller status through queued IO reads' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      io_read_harness_json(address: 0x64),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(3)

    expect(result[:cycles_run]).to eq(3)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x18)
  end

  it 'retains the last AO486 IO-read metadata after the bus handshake completes' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      io_read_harness_json(address: 0x64),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(3)

    expect(result[:cycles_run]).to eq(3)
    expect(sim.runner_ao486_last_io_read).to eq({ address: 0x64, length: 1 })
    expect(sim.runner_ao486_last_io_write).to be_nil
  end

  it 'reports a queued PS/2 output-buffer-ready status through IO port 0x64' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      io_read_harness_json(address: 0x64),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(3, 'd'.ord, true)

    expect(result[:cycles_run]).to eq(3)
    expect(sim.peek('observed_word')).to eq(0x19)
    expect(sim.runner_ao486_last_io_read).to eq({ address: 0x64, length: 1 })
  end

  it 'returns a queued PS/2 scan code through IO port 0x60' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      io_read_harness_json(address: 0x60, once: true),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(3, 'd'.ord, true)

    expect(result[:cycles_run]).to eq(3)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x20)
    expect(sim.runner_ao486_last_io_read).to eq({ address: 0x60, length: 1 })
  end

  it 'surfaces timer IRQs after PIT/PIC programming through the runner ABI' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      irq_harness_json,
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(24)

    expect(result[:cycles_run]).to eq(24)
    expect(sim.peek('observed_interrupt')).to eq(1)
    expect(sim.peek('observed_vector')).to eq(0x08)
    expect(sim.runner_ao486_last_irq_vector).to eq(0x08)
  end

  it 'copies a floppy boot sector into RAM through DMA channel 2 and the FDC command path' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      fdc_dma_harness_json,
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    boot_sector = Array.new(512) { |idx| (idx * 7) & 0xFF }
    expect(sim.runner_load_disk(boot_sector, 0)).to be(true)

    result = sim.runner_run_cycles(48)

    expect(result[:cycles_run]).to eq(48)
    expect(sim.runner_read_memory(0x7C00, 16, mapped: false)).to eq(boot_sector.first(16))
  end

  it 'copies DOS stage data into RAM through the private INT 13h runner bridge' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int13_harness_json,
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    boot_sector = Array.new(512, 0)
    stage_sector = Array.new(512) { |idx| (idx * 11) & 0xFF }
    expect(sim.runner_load_disk(boot_sector + stage_sector, 0)).to be(true)

    result = sim.runner_run_cycles(40)

    expect(result[:cycles_run]).to eq(40)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x0001)
    expect(sim.peek('observed_bx')).to eq(0x0000)
    expect(sim.peek('observed_cx')).to eq(0x0002)
    expect(sim.peek('observed_dx')).to eq(0x0000)
    expect(sim.peek('observed_flags')).to eq(0)
    expect(sim.runner_ao486_last_io_write).to eq({ address: 0x0EDA, length: 1, data: 0x0000_0000 })
    expect(sim.runner_ao486_dos_int13_state).to eq(
      { ax: 0x0201, bx: 0x0000, cx: 0x0002, dx: 0x0000, es: 0x0060, result_ax: 0x0001, flags: 0 }
    )
    expect(sim.runner_read_memory(0x0600, 16, mapped: false)).to eq(stage_sector.first(16))
  end

  it 'records BIOS-compatible diskette controller result bytes for private INT 13h reads' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int13_harness_json(ax: 0x0202, bx: 0x0100, cx: 0x0205, es: 0x0080, dx: 0x0100),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    lba = ((2 * 2 + 1) * 18) + (0x05 - 1)
    disk_image = Array.new((lba + 2) * 512, 0)
    first_sector = Array.new(512) { |idx| (0x20 + idx) & 0xFF }
    second_sector = Array.new(512) { |idx| (0x60 + idx) & 0xFF }
    disk_image[lba * 512, 512] = first_sector
    disk_image[(lba + 1) * 512, 512] = second_sector
    expect(sim.runner_load_disk(disk_image, 0)).to be(true)

    result = sim.runner_run_cycles(40)

    expect(result[:cycles_run]).to eq(40)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x0002)
    expect(sim.peek('observed_flags')).to eq(0)
    expect(sim.runner_read_memory(0x0441, 8, mapped: false)).to eq([0x00, 0x21, 0x00, 0x00, 0x02, 0x01, 0x06, 0x02])
    expect(sim.runner_read_memory(0x0494, 1, mapped: false)).to eq([0x02])
    expect(sim.runner_read_memory(0x0900, 16, mapped: false)).to eq(first_sector.first(16))
    expect(sim.runner_read_memory(0x0B00, 16, mapped: false)).to eq(second_sector.first(16))
  end

  it 'ignores CL high cylinder bits on floppy DOS bridge reads used by the DOS loader trace' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int13_harness_json(ax: 0x0201, bx: 0x0000, cx: 0x1AC5, es: 0x0080, dx: 0x0100),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    lba = ((0x1A * 2 + 1) * 18) + (0x05 - 1)
    disk_image = Array.new((lba + 1) * 512, 0)
    stage_sector = Array.new(512) { |idx| (0xA0 + idx) & 0xFF }
    disk_image[lba * 512, 512] = stage_sector
    expect(sim.runner_load_disk(disk_image, 0)).to be(true)

    result = sim.runner_run_cycles(40)

    expect(result[:cycles_run]).to eq(40)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x0001)
    expect(sim.peek('observed_flags')).to eq(0)
    expect(sim.runner_read_memory(0x0800, 16, mapped: false)).to eq(stage_sector.first(16))
  end

  it 'aliases DOS bridge drive 1 reads onto the single mounted floppy image' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int13_harness_json(ax: 0x0201, bx: 0x0000, cx: 0x0101, es: 0x0080, dx: 0x0001),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    lba = ((1 * 2) * 18)
    disk_image = Array.new((lba + 1) * 512, 0)
    stage_sector = Array.new(512) { |idx| (0x50 + idx) & 0xFF }
    disk_image[lba * 512, 512] = stage_sector
    expect(sim.runner_load_disk(disk_image, 0)).to be(true)

    result = sim.runner_run_cycles(40)

    expect(result[:cycles_run]).to eq(40)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x0001)
    expect(sim.peek('observed_flags')).to eq(0)
    expect(sim.runner_read_memory(0x0800, 16, mapped: false)).to eq(stage_sector.first(16))
  end

  it 'aliases DOS bridge drive-count rebound reads onto the mounted floppy image' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int13_harness_json(ax: 0x0201, bx: 0x0000, cx: 0x0101, es: 0x0080, dx: 0x0002),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    lba = ((1 * 2) * 18)
    disk_image = Array.new((lba + 1) * 512, 0)
    stage_sector = Array.new(512) { |idx| (0x30 + idx) & 0xFF }
    disk_image[lba * 512, 512] = stage_sector
    expect(sim.runner_load_disk(disk_image, 0)).to be(true)

    result = sim.runner_run_cycles(40)

    expect(result[:cycles_run]).to eq(40)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x0001)
    expect(sim.peek('observed_flags')).to eq(0)
    expect(sim.runner_read_memory(0x0800, 16, mapped: false)).to eq(stage_sector.first(16))
  end

  it 'returns floppy geometry through the private INT 13h AH=08 runner bridge' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int13_harness_json(ax: 0x0800, bx: 0x0000, cx: 0x0000, es: 0x0000, dx: 0x0000),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(40)

    expect(result[:cycles_run]).to eq(40)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x0000)
    expect(sim.peek('observed_bx')).to eq(0x0400)
    expect(sim.peek('observed_cx')).to eq(0x4F12)
    expect(sim.peek('observed_dx')).to eq(0x0102)
    expect(sim.peek('observed_flags')).to eq(0)
  end

  it 'returns the current floppy status through the private INT 13h AH=01 runner bridge' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int13_harness_json(ax: 0x0100, bx: 0x0000, cx: 0x0000, es: 0x0000, dx: 0x0000),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(40)

    expect(result[:cycles_run]).to eq(40)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x0000)
    expect(sim.peek('observed_flags')).to eq(0)
  end

  it 'returns the floppy drive type through the private INT 13h AH=15 runner bridge without setting carry' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int13_harness_json(ax: 0x1500, bx: 0x0000, cx: 0x0000, es: 0x0000, dx: 0x0000),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(40)

    expect(result[:cycles_run]).to eq(40)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x0100)
    expect(sim.peek('observed_flags')).to eq(0)
  end

  it 'returns unsupported change-line status through the private INT 13h AH=16 runner bridge' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int13_harness_json(ax: 0x1600, bx: 0x0000, cx: 0x0000, es: 0x0000, dx: 0x0000),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(40)

    expect(result[:cycles_run]).to eq(40)
    expect(sim.peek('observed_done')).to eq(1)
    expect(sim.peek('observed_word')).to eq(0x0600)
    expect(sim.peek('observed_flags')).to eq(1)
  end

  it 'renders DOS INT 10h teletype output into text memory through the runner bridge' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int10_harness_json,
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(16)

    expect(result[:cycles_run]).to eq(16)
    expect(sim.runner_read_memory(0xB8000, 4, mapped: false)).to eq([0x41, 0x07, 0x20, 0x07])
    expect(sim.runner_read_memory(0x0450, 2, mapped: false)).to eq([0x01, 0x00])
  end

  it 'renders DOS INT 10h write-string output through the runner bridge' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int10_string_harness_json,
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)
    expect(sim.runner_load_memory('DOS'.bytes, 0x0600, false)).to be(true)

    result = sim.runner_run_cycles(24)

    expect(result[:cycles_run]).to eq(24)
    expect(sim.runner_read_memory(0xB8000, 6, mapped: false)).to eq(['D'.ord, 0x07, 'O'.ord, 0x07, 'S'.ord, 0x07])
    expect(sim.runner_read_memory(0x0450, 2, mapped: false)).to eq([0x03, 0x00])
  end

  it 'consumes queued keyboard input through the DOS INT 16h runner bridge' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int16_harness_json(ax: 0x0000),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)

    result = sim.runner_run_cycles(12, 'd'.ord, true)

    expect(result[:cycles_run]).to eq(12)
    expect(result[:key_cleared]).to be(true)
    expect(sim.peek('observed_word')).to eq(0x2064)
    expect(sim.peek('observed_flags')).to eq(0x01)
  end

  it 'provides a valid RTC to DOS time and date requests on each native engine' do
    # Compile each request once so all three engines consume identical hardware.
    payloads = [0x0200, 0x0400].to_h { |request| [request, dos_int1a_harness_json(ax: request)] }
    %i[interpreter jit compiler].each do |backend|
      read_clock = lambda do |request|
        sim = RHDL::Sim::Native::IR::Simulator.new(payloads.fetch(request), backend: backend)
        sim.runner_run_cycles(24)
        expect(sim.peek('observed_flags')).to eq(0)
        [sim.peek('observed_cx'), sim.peek('observed_dx')].pack('n2').unpack1('H*')
      ensure
        sim&.close if sim.respond_to?(:close)
      end

      time = read_clock.call(0x0200)
      expect(time).to match(/\A(?:[01]\d|2[0-3])[0-5]\d[0-5]\d00\z/)
      expect(time).not_to eq('00000000')
      date = read_clock.call(0x0400)
      expect(date).to match(/\A\d{4}(?:0[1-9]|1[0-2])(?:0[1-9]|[12]\d|3[01])\z/)
    end
  end

  it 'returns BIOS tick state through the DOS INT 1Ah runner bridge' do
    sim = RHDL::Sim::Native::IR::Simulator.new(
      dos_int1a_harness_json(ax: 0x0000),
      backend: :compiler,
      skip_signal_widths: true,
      retain_ir_json: false
    )

    expect(sim.runner_kind).to eq(:ao486)
    expect(sim.runner_load_memory([0x34, 0x12, 0x78, 0x56, 0x01], 0x046C, false)).to be(true)

    result = sim.runner_run_cycles(24)

    expect(result[:cycles_run]).to eq(24)
    expect(sim.peek('observed_ax')).to eq(0x0001)
    expect(sim.peek('observed_cx')).to eq(0x5678)
    expect(sim.peek('observed_dx')).to eq(0x1234)
    expect(sim.peek('observed_flags')).to eq(0x00)
    expect(sim.runner_read_memory(0x0470, 1, mapped: false)).to eq([0x00])
  end
end

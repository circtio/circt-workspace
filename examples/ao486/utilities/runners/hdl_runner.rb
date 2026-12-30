# frozen_string_literal: true

require 'rhdl/sim/native/abi'
require 'rhdl/sim/native/debug/trace_support'
require_relative 'ir_runner'
require_relative 'hdl_model'

module RHDL
  module Examples
    module AO486
      # Both CPU models clock their PC devices inside the native runner.
      # Ruby handles media setup, batches, input and snapshots.
      class HdlRunner < IrRunner
        def simulator_type
          :"ao486_#{backend}"
        end

        def ensure_sim!
          return @sim if @sim

          bundle = self.class.runtime_bundle(threads: @threads || 1)
          @sim = HostBridge.new(bundle.fetch(:library_path), backend: backend)
          sync_loaded_artifacts_to_sim!
          sync_runtime_windows!
          @runtime_loaded = true
          @sim
        end

        # Bind the PC's keyboard, geometry and snapshot extensions alongside
        # the standard runner ABI. Both CPU implementations share this API.
        class HostBridge < RHDL::Sim::Native::ABI::Simulator
          include RHDL::Sim::Native::ABI

          # AO486-specific sim_blob payloads, after the shared ABI's 0..6.
          PC_HISTORY = 7
          DISK_HISTORY = 8
          SERIAL = 9
          INT13 = 10
          INT1A = 11
          PC_FIELDS = %i[trace decode arch cs_cache exception_vector exception_eip].freeze
          DISK_FIELDS = %i[function ax bx cx dx es drive cylinder head sector lba result_ax flags].freeze
          INT13_FIELDS = %i[ax bx cx dx es result_ax result_bx result_cx result_dx flags].freeze
          INT1A_FIELDS = %i[ax cx dx result_ax result_cx result_dx flags].freeze
          GEOMETRY = %i[bytes_per_sector sectors_per_track heads cylinders drive_type total_sectors].freeze
          DEFAULT_FLOPPY_GEOMETRY = {
            bytes_per_sector: 512, sectors_per_track: 18, heads: 2, cylinders: 80, drive_type: 4
          }.freeze
          HDD = 2
          REPLACE = 4

          def initialize(library_path, backend:)
            super(lib_path: library_path, backend_label: "AO486 #{backend}", signal_widths_by_name: HdlModel::PORTS)
            validate_runner!(backend)
            RHDL::Sim::Native::Debug::TraceSupport.attach(self, module_name: 'ao486')
            args = [Fiddle::TYPE_VOIDP, Fiddle::TYPE_UINT]
            @run_keys = bind_function('ao486_run_keys', [*args, *args], Fiddle::TYPE_INT)
            @geometry = bind_function('ao486_geometry', [*args, Fiddle::TYPE_VOIDP], Fiddle::TYPE_VOID)
            @io_read = bind_function('ao486_io_read', [*args, Fiddle::TYPE_UINT], Fiddle::TYPE_UINT)
            @io_write = bind_function('ao486_io_write', [*args, Fiddle::TYPE_UINT, Fiddle::TYPE_UINT], Fiddle::TYPE_VOID)
          end

          def runner_run_cycles(count, key_data = 0, key_ready = false)
            validate_cycles!(count)
            key = key_data.to_i & 0xFF
            super(count, key < 128 ? key : key - 256, key_ready) # Fiddle binds the key as a signed char.
          end

          def runner_run_with_keys(count, keys)
            validate_cycles!(count)
            dirty = @run_keys.call(@ctx, count, keys, keys.bytesize)
            raise ArgumentError, 'too many keys for AO486 batch' if dirty.negative?

            { cycles_run: count, text_dirty: dirty.positive? }
          end

          # AO486 accepts mapped RAM loads here. The shared ABI's third
          # argument selects ROM, which AO486 loads via runner_load_rom.
          def runner_load_memory(data, offset = 0, _mapped = false)
            super(data, offset, false)
          end

          def floppy_geometry=(geometry)
            set_floppy_geometry(0, geometry)
          end

          def set_floppy_geometry(drive, geometry)
            set_geometry(drive.to_i & 1, DEFAULT_FLOPPY_GEOMETRY.merge(geometry || {}))
          end

          def set_hdd_geometry(geometry)
            set_geometry(HDD, geometry || {})
          end

          def runner_load_hdd(data, offset = 0)
            load_disk(data, offset, HDD)
          end

          def runner_load_disk_for_drive(data, drive, offset = 0)
            load_disk(data, offset, drive.to_i & 1)
          end

          def runner_replace_disk(data)
            load_disk(data, 0, REPLACE)
          end

          def runner_read_disk(offset, length, drive = 0)
            return [] unless length.positive?

            runner_mem_read(RUNNER_MEM_SPACE_DISK, offset, length, drive.to_i & 1)
          end

          def runner_ao486_last_io_read
            io_request(super)
          end

          def runner_ao486_last_io_write
            request = io_request(runner_ao486_last_io_write_meta)
            request&.merge(data: runner_ao486_last_io_write_data)
          end

          def runner_ao486_last_irq_vector
            super.nonzero?
          end

          def runner_ao486_pc_history
            core_blob(PC_HISTORY).unpack('q*').each_slice(PC_FIELDS.size).map { |row| PC_FIELDS.zip(row).to_h }
          end

          def runner_ao486_dos_int13_state
            INT13_FIELDS.zip(core_blob(INT13).unpack('S*')).to_h
          end

          def runner_ao486_dos_int13_history
            core_blob(DISK_HISTORY).unpack('q*').each_slice(DISK_FIELDS.size).map do |row|
              DISK_FIELDS.zip(row.map { |value| value == -1 ? nil : value }).to_h
            end
          end

          def runner_ao486_dos_int10_state
            bios_state(super)
          end

          def runner_ao486_dos_int16_state
            value = super
            bios_state(value).merge(flags: value >> 32)
          end

          def runner_ao486_dos_int1a_state
            INT1A_FIELDS.zip(core_blob(INT1A).unpack('S*')).to_h
          end

          def serial_output
            core_blob(SERIAL).b
          end

          private

          def validate_runner!(backend)
            return if runner_supported? && runner_kind == :ao486 && @fn_runner_run && @fn_runner_mem

            close
            raise "Expected batched AO486 runner ABI for #{backend}"
          end

          def validate_cycles!(count)
            raise IOError, 'AO486 simulator is closed' if closed?
            raise ArgumentError, 'cycles must be a nonnegative integer' unless count.is_a?(Integer) && count >= 0
            raise RangeError, 'cycle count exceeds the native batch size' if count > 0xFFFF_FFFF
          end

          def io_request(value)
            { address: value >> 8, length: value & 0xFF } unless value.zero?
          end

          def bios_state(value)
            { ax: value & 0xFFFF, result_ax: (value >> 16) & 0xFFFF }
          end

          def set_geometry(drive, geometry)
            @geometry.call(@ctx, drive, geometry.values_at(*GEOMETRY).map(&:to_i).pack('L*'))
          end

          def load_disk(data, offset, flags)
            bytes = data.is_a?(String) ? data : Array(data).pack('C*')
            runner_mem(RUNNER_MEM_OP_LOAD, RUNNER_MEM_SPACE_DISK, offset, bytes, flags) == bytes.bytesize
          end

          def read_io_byte(address)
            @io_read.call(@ctx, address, 1)
          end

          def write_io_value(address, length, data)
            @io_write.call(@ctx, address, length, data & 0xFFFF_FFFF)
          end
        end
      end
    end
  end
end

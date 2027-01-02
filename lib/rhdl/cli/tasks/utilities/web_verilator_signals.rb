# frozen_string_literal: true

require 'rhdl/codegen'

module RHDL
  module CLI
    module Tasks
      # The flattened CIRCT view uses "__" for instance paths. Verilator's
      # --public-flat-rw names the same paths with "__DOT__". Generate direct
      # field references so a renamed/missing net fails the C++ build instead
      # of silently displaying zero. Only external inputs are writable.
      module WebVerilatorSignals
        def board_design
          top_class.to_circt_design(top_name: self::TOP_MODULE, fresh: true)
        end

        # Use the same elaboration for both sides of the generated C++ ABI.
        def generate_model_sources(design = board_design)
          raise ArgumentError, "Expected top #{self::TOP_MODULE}, got #{design.top_name}" unless design.top_name == self::TOP_MODULE

          File.write(self::VERILOG_FILE, RHDL::Codegen.verilog(design))
          File.write(self::WRAPPER_SOURCE, build_wrapper_source(design))
        end

        def internal_field(name)
          "rootp->#{self::TOP_MODULE}__DOT__#{name.gsub('__', '__DOT__')}"
        end

        def build_signal_entries(design = board_design)
          view = design.flat
          ports = view.ports.map do |pin|
            { name: pin.name.to_s, width: pin.width, kind: pin.direction, field: pin.name.to_s }
          end
          internals = { net: view.nets, reg: view.regs }.flat_map do |kind, signals|
            signals.filter_map do |signal|
              next if signal.width > 32 # a snapshot slot is one u32

              name = signal.name.to_s
              { name: name, width: signal.width, kind: kind, field: internal_field(name) }
            end
          end
          ports + internals
        end

        def signal_adapter(design)
          entries = build_signal_entries(design)
          ports = ->(kind) { entries.filter_map { |entry| entry[:name] if entry[:kind] == kind } }
          names = entries.map { |entry| entry[:name].dump }.join(', ')
          widths = entries.map { |entry| entry[:width] }.join(', ')
          sorted = entries.each_index.sort_by { |index| entries[index][:name] }.join(', ')
          reads = entries.each_with_index.map do |entry, index|
            "    case #{index}: return ctx->dut->#{entry[:field]};"
          end
          writes = entries.each_with_index.filter_map do |entry, index|
            next unless entry[:kind] == :in

            mask = (1 << entry[:width]) - 1
            "    case #{index}: ctx->dut->#{entry[:field]} = value & #{mask}u; return true;"
          end
          <<~CPP
            static constexpr uint32_t SIGNAL_COUNT = #{entries.size};
            static constexpr uint32_t REGISTER_COUNT = #{entries.count { |e| e[:kind] == :reg }};
            static constexpr const char* signals[] = { #{names} };
            static constexpr uint8_t widths[] = { #{widths} };

            static uint32_t signal_index(const char* name) {
              if (!name) return SIGNAL_COUNT;
              static constexpr uint32_t order[] = { #{sorted} };
              uint32_t low = 0, high = SIGNAL_COUNT;
              while (low < high) {
                uint32_t mid = (low + high) / 2;
                int cmp = std::strcmp(name, signals[order[mid]]);
                if (!cmp) return order[mid];
                if (cmp < 0) high = mid;
                else low = mid + 1;
              }
              return SIGNAL_COUNT;
            }

            static uint32_t signal_read(SimContext* ctx, uint32_t index) {
              switch (index) {
            #{reads.join("\n")}
                default: return 0;
              }
            }

            static bool signal_write(SimContext* ctx, uint32_t index, uint32_t value) {
              switch (index) {
            #{writes.join("\n")}
                default: return false;
              }
            }

            extern "C" {
            __attribute__((export_name("sim_signal")))
            int sim_signal(SimContext* ctx, uint32_t op, const char* name, uint32_t index,
                           uint32_t value, uint32_t* out) {
              if (!ctx || !out) return 0;
              if (op != 4 && op != 5) index = signal_index(name);
              *out = 0;
              if (op == 0) { *out = index < SIGNAL_COUNT; return 1; }
              if (index >= SIGNAL_COUNT) return 0;
              switch (op) {
                case 1: *out = index; return 1;
                case 2: case 4: *out = signal_read(ctx, index); return 1;
                case 3: case 5: return signal_write(ctx, index, value);
                case 6: *out = widths[index]; return 1;
                default: return 0;
              }
            }

            // Trace ports by default. Inspection of internal slots does not
            // opt the user into streaming a waveform for every internal net.
            __attribute__((export_name("sim_blob")))
            uint32_t sim_blob(SimContext*, uint32_t op, void* dst, uint32_t size) {
              const char* csv = op == 0 ? "#{ports.call(:in).join(',')}" : op == 1 ? "#{ports.call(:out).join(',')}" : "";
              const uint32_t length = std::strlen(csv);
              if (!dst || !size) return length;
              if (size > length) size = length;
              std::memcpy(dst, csv, size);
              return size;
            }
            }
          CPP
        end
      end
    end
  end
end

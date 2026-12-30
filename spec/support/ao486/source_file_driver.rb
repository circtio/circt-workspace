# frozen_string_literal: true

require_relative 'runtime_import_session'
require_relative '../icarus_trace'

module RHDL
  module Examples
    module AO486
      module Unit
        module SourceFileDriver
          module_function

          def install_examples(example_group, source_relative_path:, module_names:)
            example_group.include AO486UnitSupport::RuntimeImportRequirements

            example_group.let(:ao486_runtime_session) do
              require_reference_tree!
              require_import_tool!
              AO486UnitSupport::RuntimeImportSession.current
            end

            example_group.let(:ao486_source_records) do
              ao486_runtime_session.records_for_source(source_relative_path)
            end

            example_group.it "records the original RTL and staged contents of #{source_relative_path}" do
              session = ao486_runtime_session
              metadata = session.package.metadata
              records = ao486_source_records
              names = records.map { |record| metadata.fetch('modules').fetch(record.module_name).fetch('definition') }
              expect(names.uniq.sort).to eq(module_names.sort)
              records.each do |record|
                hashes = metadata.fetch('ao486').fetch('files').fetch(source_relative_path)
                expect(Digest::SHA256.file(record.source_path).hexdigest).to eq(hashes.fetch('source_sha256'))
                expect(Digest::SHA256.file(record.staged_source_path).hexdigest).to eq(hashes.fetch('staged_sha256'))
                expect(record.component_class.verilog_module_name).to eq(record.module_name)
                expect(File.file?(record.generated_ruby_path)).to be(true)
              end
            end

            example_group.it "matches #{source_relative_path} through fresh Ruby and FIRRTL", timeout: 480 do
              expect(ao486_source_records).not_to be_empty
              ao486_source_records.each do |record|
                original = ao486_runtime_session.reference(record.module_name)
                SourceFileDriver.check_compiled_outputs!(
                  original, record.component_class, parameters: record.parameters, session: ao486_runtime_session
                )
              end
            end
          end

          CLOCK_INPUTS = %w[clk clk_sys clk_uart1 clk_uart2 clk_vga clk_mpu clk_audio br_clk
                            inclock outclock clock0 clock1].freeze

          def check_compiled_outputs!(reference, component_class, parameters: {}, session: nil)
            name = reference.top_name
            options = { top_name: name, fresh: true }
            options[:parameters] = parameters unless parameters.empty?
            fresh = component_class.to_circt_design(**options)
            raise "#{name} skipped FIRRTL" unless fresh.provenance.fetch('lowering') == 'firrtl'

            check_design_outputs!(reference, fresh, session: session)
          end

          def check_design_outputs!(reference, fresh, session: nil)
            name = reference.top_name
            raise "#{name} compared to #{fresh.top_name}" unless fresh.top_name == name

            # Independent frontends may retain different temporary nets and
            # state names. Require identical public interfaces and all outputs.
            interface = ->(design) { design.top.ports.map { |port| [port.name.to_s, port.direction, port.width] }.sort }
            raise "#{name} changed its interface" unless interface.call(reference) == interface.call(fresh)

            inputs, outputs = reference.top.ports.partition { |port| port.direction == :in }
            return if outputs.empty?

            clocks = inputs.select { |port| CLOCK_INPUTS.include?(port.name.to_s.downcase) }
            checkpoints = {}
            vectors = comparison_vectors(name, inputs, checkpoints: checkpoints)
            # circt-verilog miscompiles some Avalon byte-enable expressions.
            # Use the original RTL in a separate process as the value oracle.
            rtl = sample_original(session, name, inputs - clocks, outputs, clocks, vectors) if session
            RHDL::Sim::Session.open(reference, backend: :interpreter) do |original|
              RHDL::Sim::Session.open(fresh, backend: :interpreter) do |regenerated|
                vectors.each_with_index do |pins, step|
                  (clocks.empty? ? [nil] : [0, 1]).each do |level|
                    clocks.each { |clock| pins[clock.name] = level }
                    [original, regenerated].each do |sim|
                      pins.each { |pin, value| sim.poke(pin, value) }
                      sim.commit unless level.nil?
                      sim.evaluate
                    end
                    word = rtl&.fetch(level.nil? ? step : step * 2 + level)
                    offset = 0
                    sample = outputs.to_h do |port|
                      bits = word&.slice(offset, port.width)
                      offset += port.width
                      [port.name.to_s, bits]
                    end
                    outputs.each do |port|
                      expected = expected_output(name, port.name.to_s, sample, step: step, level: level, inputs: pins) do
                        original.peek(port.name)
                      end
                      regenerated.expect(port.name, expected)
                    end
                    if level == 1
                      checkpoints[step]&.each { |pin, expected| regenerated.expect(pin, expected) }
                    end
                  end
                end
              end
            end
          end

          def expected_output(name, pin, sample, step:, level:, inputs:)
            bits = sample.fetch(pin)
            return yield unless bits # Synthetic MLIR-only comparator tests.
            raise "#{name}.#{pin} has a high-impedance output at step=#{step} clk=#{level}" if bits.include?('z')
            return bits.to_i(2) unless bits.include?('x')

            unless allowed_unknown?(name, pin, sample, step, level, inputs)
              raise "#{name}.#{pin} has unexpected X at step=#{step} clk=#{level || 'combinational'}: #{bits}"
            end

            # Icarus owns every known bit. Even allowed X bits must still
            # agree with the deterministic two-state original.
            (yield & bits.tr('01x', '001').to_i(2)) | bits.tr('x', '0').to_i(2)
          end

          def allowed_unknown?(name, pin, sample, step, level, inputs)
            return false if level.nil?

            # Only the first low phase precedes the synchronous reset edge.
            # Qualify data with strobes from the original Icarus sample.
            edges = step + level
            before_reset = edges.zero? && (inputs['rst_n'] == 0 || inputs['RESET'] == 1 || inputs['reset'] == 1)
            idle = lambda do |strobe, inactive = '0'|
              sample[strobe] == inactive || (before_reset && sample[strobe] == 'x')
            end

            case [name, pin]
            in ['ao486' | 'avalon_mem' | 'memory', 'avm_address' | 'avm_writedata' | 'avm_byteenable']
              idle.call('avm_read') && idle.call('avm_write')
            in ['avalon_mem', 'snoop_addr' | 'snoop_be' | 'snoop_data']
              idle.call('snoop_we')
            in ['avalon_mem', 'readburst_data_out']
              idle.call('readburst_done')
            in ['l1_icache', 'CPU_DATA']
              idle.call('CPU_VALID') && idle.call('CPU_DONE')
            in ['l1_icache', 'MEM_ADDR']
              idle.call('MEM_REQ')
            in ['icache', 'readcode_address']
              idle.call('readcode_do')
            in ['icache', 'prefetchfifo_write_data']
              idle.call('prefetchfifo_write_do')
            in ['memory' | 'prefetch_fifo', 'prefetchfifo_accept_data']
              idle.call('prefetchfifo_accept_empty', '1')
            in ['simple_fifo_mlab' | 'simple_fifo_mlab_0', 'q']
              idle.call('empty', '1')
            in ['memory' | 'memory_read', 'read_data']
              sample['read_done'] == '0' || (edges < 2 && sample['read_done'] == 'x')
            # read_done_next and delivered_eip first latch after reset.
            in ['memory' | 'memory_read', 'read_done'] | ['prefetch', 'delivered_eip']
              edges < 2
            in ['read', 'rd_debug_read']
              edges < 2 && idle.call('rd_ready')
            # The multiplier has two stages, plus one in the execute block.
            in ['simple_mult', 'out']
              edges < 2
            in ['execute_multiply', 'mult_result' | 'exe_mult_overflow']
              edges < 2 && idle.call('mult_busy', '1')
            in ['execute', 'exe_mult_overflow']
              edges < 3 && idle.call('exe_ready')
            else
              before_reset
            end
          end

          def sample_original(session, name, inputs, outputs, clocks, vectors)
            stage = session.stage
            module_info = session.package.metadata.fetch('modules').fetch(name)
            ports = [inputs, outputs].map { |group| group.to_h { |port| [port.name, port.width] } }
            rows = vectors.map { |pins| ports.first.keys.map { |pin| pins.fetch(pin, 0) } }
            Dir.mktmpdir('ao486-icarus') do |dir|
              IcarusTrace.sample(
                dir, module_info.fetch('definition'), [stage.fetch(:wrapper_path)], ports, rows,
                parameters: module_info.fetch('parameters'), clocks: clocks.map(&:name),
                include_dirs: stage.fetch(:staged_include_dirs), both_phases: !clocks.empty?
              )
            end
          end

          def comparison_vectors(name, inputs, checkpoints: {})
            random = Random.new(486)
            vectors = Array.new(32) do |step|
              inputs.to_h { |port| [port.name, stimulus(port, step, random)] }
            end
            case name
            when 'l1_icache', 'l2_cache'
              cache_vectors(name, inputs, vectors, checkpoints)
            when 'tlb_memtype'
              # A uniform 32-bit address rarely hits the 128 KiB VGA window.
              [0x9ffff, 0xa0000, 0xbffff, 0xc0000].each { |address| vectors << { 'physical' => address } }
            when 'condition'
              condition_vectors(vectors)
            when 'execute_divide', 'execute_multiply'
              arithmetic_vectors(name, vectors, checkpoints)
            end
            vectors
          end

          def condition_vectors(vectors)
            flags = %w[oflag cflag sflag zflag pflag]
            16.times do |index|
              (1 << flags.size).times do |bits|
                pins = { 'index' => index }
                flags.each_with_index { |flag, i| pins[flag] = bits[i] }
                vectors << pins
              end
            end
          end

          def cache_startup(inputs, vectors)
            # Both caches initialize 128 tag rows. Allow two more clocks
            # for the L2 reset pipeline before checking an external request.
            idle = inputs.to_h { |port| [port.name.to_s, 0] }.merge('RESET' => 0)
            vectors << idle.merge('RESET' => 1)
            130.times { vectors << idle.dup }
            idle
          end

          def cache_vectors(name, inputs, vectors, checkpoints)
            idle = cache_startup(inputs, vectors)
            if name == 'l1_icache'
              request = idle.merge('CPU_ADDR' => 0x1234, 'DISABLE' => 1)
              vectors.push(request.merge('CPU_REQ' => 1), request)
              checkpoints[vectors.size - 1] = { 'MEM_REQ' => 1, 'MEM_ADDR' => 0x1220 }
            else
              vectors << idle.merge('CPU_WE' => 1, 'CPU_ADDR' => 0x101, 'CPU_DIN' => 0x1122_3344, 'CPU_BE' => 15)
              checkpoints[vectors.size - 1] = { 'DDRAM_WE' => 1, 'DDRAM_ADDR' => 0x80, 'DDRAM_BE' => 0xf0,
                                                'DDRAM_DIN' => 0x1122_3344_1122_3344, 'DDRAM_BURSTCNT' => 1 }
            end
          end

          # Command numbers follow rtl/ao486/autogen/defines.v. Hold one
          # operation through completion with reset and exe_ready released.
          def arithmetic_vectors(name, vectors, checkpoints)
            divide = name == 'execute_divide'
            busy = divide ? 'div_busy' : 'mult_busy'
            operations = divide ? %i[div idiv aam] : %i[mul imul aad]
            operations.each do |op|
              widths = %i[aam aad].include?(op) ? [8] : [8, 16, 32]
              widths.each do |width|
                inputs, outputs = divide ? divide_case(op, width) : multiply_case(op, width)
                pins = inputs.merge('rst_n' => 1, 'exe_reset' => 0, 'exe_is_8bit' => width == 8 ? 1 : 0,
                                    'exe_operand_16bit' => width == 16 ? 1 : 0, 'exe_operand_32bit' => width == 32 ? 1 : 0)
                vectors << pins.transform_values { 0 }.merge('exe_reset' => 1)
                # Divide loads width + 2 into the counter on the first edge.
                cycles = divide ? width + 3 : 2
                cycles.times do |cycle|
                  checkpoints[vectors.size] = cycle == cycles - 1 ? outputs.merge(busy => 0) : { busy => 1 }
                  vectors << pins.dup
                end
              end
            end
          end

          def divide_case(op, width)
            # Exercise a nonzero upper half, a negative dividend, and AAM's
            # low-byte-only dividend. Signed division rounds toward zero.
            cmd, eax, edx, src, quotient, remainder =
              case op
              when :div then [42, width == 8 ? 257 : 1, width == 8 ? 0 : 1, 3, ((1 << width) + 1) / 3, 2]
              when :idiv then [43, 0xffff_fff3, 0xffff_ffff, 3, 0xffff_fffc, 0xffff_ffff] # -13 / 3
              when :aam then [32, 0x107b, 0, 10, 12, 3]
              end
            [{ 'exe_cmd' => cmd, 'exe_ready' => 0, 'eax' => eax, 'edx' => edx, 'src' => src },
             { 'div_result_quotient' => quotient, 'div_result_remainder' => remainder, 'exe_div_exception' => 0 }]
          end

          def multiply_case(op, width)
            mask = (1 << width) - 1
            cmd, src, dst, product, overflow =
              case op
              when :mul then [59, mask, 3, mask * 3, 1]
              when :imul then [54, -7 & mask, 3, (1 << 66) - 21, 0]
              when :aad then [31, 10, 0x0307, 30, 0]
              end
            [{ 'exe_cmd' => cmd, 'src' => src, 'dst' => dst },
             { 'mult_result' => product, 'exe_mult_overflow' => overflow }]
          end

          def stimulus(port, step, random)
            case port.name.to_s
            when 'rst_n' then step.zero? || step == 16 ? 0 : 1
            when 'RESET', 'reset' then step.zero? || step == 16 ? 1 : 0
            else
              case step
              when 0 then 0
              when 1 then (1 << port.width) - 1
              when 2 then 1 << (port.width - 1)
              when 3 then 1
              else random.rand(1 << port.width)
              end
            end
          end

        end
      end
    end
  end
end

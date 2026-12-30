# frozen_string_literal: true

module SparcT1
  module Diagnostics
    # Independently of the trap mask and memory check, prove each strand
    # retired the diagnostic body. The input is the entire W-stage trace.
    class Witness
      # Strict steps must be adjacent in a strand's trace. Only the kernel
      # between the bootstrap and the test can run intervening code.
      Step = Struct.new(:label, :va, :pa, :count, :strict, :paired) do
        def matches?(address, physical)
          address == va && (physical == pa || (paired && physical == va))
        end
      end

      def initialize(symbols:, name:)
        @symbols = symbols
        @by_va = {}
        @by_pa = {}
        @spins = {}
        @steps = case name
                 when 'red_pcr_pic:chip8_mini' then [red_path]
                 when 'red_tlb:chip8_mini' then [tlb_path]
                 when 'fitod_rnd_near:chip8_full' then [conversion_path('fitod', 7)]
                 when 'fitos_rnd_near:chip8_full' then [conversion_path('fitos', 45)]
                 when 'tso_fs8cvs:chip8' then tso_paths
                 else raise ArgumentError, "unsupported diagnostic #{name.inspect}"
                 end
        @completed = {}
        @counts = Hash.new(0)
      end

      def observe(strand:, va:, pa:)
        unless strand.is_a?(Integer) && strand.between?(0, @steps.length - 1)
          raise ArgumentError, "unexpected strand #{strand.inspect}"
        end
        raise ArgumentError, "invalid VA/PA on strand #{strand}" unless pc?(va, 48) && pc?(pa, 40)
        if strand > @counts['INT_VEC_DIS']
          raise ArgumentError, "strand #{strand} started before its INT_VEC_DIS store"
        end

        if @completed.key?(strand)
          # Both good loops execute rd, wr, nop, branch and its delay slot
          # (htraps.s:2153 and traps.s:2207). No code outside them is valid.
          base_va, base_pa, offset = @completed.fetch(strand)
          unless va == base_va + offset && pa == base_pa + offset
            raise ArgumentError, format('strand %d left loop after good trap, VA 0x%x PA 0x%x', strand, va, pa)
          end
          @completed[strand] = [base_va, base_pa, (offset + 4) % 20]
          return
        end

        path = @steps.fetch(strand)
        spin = @spins[path.first.va]
        path.unshift(*spin) if spin && spin.first.matches?(va, pa)
        step = path.first
        return check_other_pc(step, strand, va, pa) unless step.matches?(va, pa)

        # Each strict path includes exactly one counter STB. No peer can
        # fall through the LDUB polling loop until all have published.
        if step.count == 'barrier_exit' && @counts['barrier_stb'] != @steps.size
          raise ArgumentError, "strand #{strand} left the barrier after #{@counts['barrier_stb']} counter stores"
        end
        path.shift
        @counts[step.count] += 1 if step.count
        @completed[strand] = [va, pa, 4] if path.empty?
      end

      def validate!
        @steps.each_with_index do |path, i|
          raise ArgumentError, "strand #{i} did not retire #{path.first.label}" unless path.empty?
        end
        { 'strands' => @completed.size, 'checkpoints' => @counts.dup }
      end

      private

      def point(symbol, offset = 0, strict: false, count: symbol.split('.').last, fault: false, paired: false)
        item = @symbols.fetch(symbol)
        va = item.fetch(:va)[0, 48] + offset
        pa = fault ? va : item.fetch(:pa) + offset
        label = offset.zero? ? symbol : format('%s+0x%x', symbol, offset)
        @by_va[va] = @by_pa[pa] = Step.new(label, va, pa, count, strict, paired && va[2] == 1)
      end

      def words(symbol, offsets, counters = { 0 => symbol.split('.').last }, paired: [])
        offsets.step(4).map do |offset|
          point(symbol, offset, strict: true, count: counters[offset], paired: paired.include?(offset))
        end
      end

      def reset
        # Six-word setx, indirect jump, delay slot.
        words('.RED_EXT_SEC.Power_On_Reset', 0..28)
      end

      def red_path
        # Every word of red_pcr_pic.s through both comparisons and the
        # branch delay slots. The T_BAD_TRAP targets must never be reached.
        reset + words('.RED_SEC0.check', 0..0x3c) + words('.RED_SEC0.read_pic', 0..0) +
          words('.RED_SEC0.set_red', 0..16) + words('.RED_EXT_SEC.RED_Mode_Other_Reset', 0..32) +
          words('.RED_SEC0.pcr', 0..16) + words('.RED_SEC0.pic', 0..20) + words('.HTRAPS.good_trap', 0..0)
      end

      def tlb_path
        # Sun's red_tlb writes ASIs 0x55 and 0x5d for every row. The
        # trailing membar runs once after the last branch delay slot.
        setup = reset + words('.RED_SEC0.check', 0..12) + words('.RED_SEC0.wr_tlbs', 0..8)
        write = words('.RED_SEC0.tlb_data_access_loop_wr', 0..24, { 0 => 'write_itlb', 4 => 'write_dtlb' })
        enter = words('.RED_SEC0.tlb_data_access_loop_wr', 28..28, {}) + words('.RED_SEC0.set_red', 0..16) +
                words('.RED_EXT_SEC.RED_Mode_Other_Reset', 0..28) + words('.RED_SEC0.red_tlb', 0..8)
        # Require both reads and both comparisons against the used bit
        # (1 << 47) on all 64 rows. Neither branch to bad_end may be taken.
        read = words('.RED_SEC0.tlb_data_access_loop', 0..0, { 0 => 'read_itlb' }) +
               words('.RED_SEC0.itlb_check', 0..16, { 12 => 'check_itlb' }) +
               words('.RED_SEC0.dtlb', 0..0, { 0 => 'read_dtlb' }) +
               words('.RED_SEC0.dtlb_check', 0..36, { 12 => 'check_dtlb' })
        finish = words('.RED_SEC0.dtlb_check', 40..48, {}) + words('.HTRAPS.good_trap', 0..0)
        setup + write * 64 + enter + read * 64 + finish
      end

      def data_miss
        words('.HTRAPS.HT0_Fast_Data_Access_MMU_Miss_0x68', 0..32, { 0 => 'DTLB_miss' }) +
          words('.HTRAPS.dmmu_trap_done', 0..64, { 64 => 'retry' })
      end

      def conversion_path(op, count)
        # On the first user fetch the ITLB misses. pc_cmp sees only the
        # offset (zero) before the handler fills the mapping and retries.
        # Limit the next-instruction bypass to paired slots seen in the
        # Sun trace. The first pair in each cold 32-byte line translates.
        paired = (4..0xb0).step(8).reject { |offset| offset % 32 == 4 }
        main = words('.MAIN.main', 0..0xb0, paired: paired)
        entry = Step.new('.MAIN.main ITLB miss', main.first.va, 0, 'entry_fault', false, false)
        instruction = words('.HTRAPS.HT0_Fast_Instr_Access_MMU_Miss_0x64', 0..32, { 0 => 'ITLB_miss' }) +
                      words('.HTRAPS.immu_trap_done', 0..68, { 68 => 'iretry' })
        data = data_miss
        @handler = instruction + data
        setup = reset + words('.RED_EXT_SEC.HRedmode_Reset_Handler', 0..0x38) + [entry] + instruction + main

        # Both tst2s programs load FSR on the first data-page access,
        # fault, and retry the same instruction after the DTLB fill.
        label = ".MAIN.#{op}_loop"
        fault = point(label, strict: true, fault: true, count: 'fsr_fault')
        stores = { 0x10 => op, 0x14 => 'store_result', 0x18 => 'store_fsr', 0x6c => 'check_result' }
        # The two bne,a to test_fail annul their delay slots. Only the
        # taken loop branches execute the nop at +0x8c.
        paired = (8..0x68).step(8).to_a - [0x20, 0x28]
        body = words(label, 0..0x6c, stores, paired: paired) +
               words(label, 0x74..0x78, { 0x78 => 'check_fsr' }, paired: [0x78]) +
               words(label, 0x80..0x88, {}, paired: [0x88])
        again = body + words(label, 0x8c..0x8c, {})
        setup + [fault] + data + again * (count - 1) + body +
          words('.MAIN.test_pass', 0..0) + words('.TRAPS.good_trap', 0..0)
      end

      def barrier
        # Each LDSTUB and LDUB spin can repeat as a complete block until
        # it falls through. The shared counter increment and STB occur once.
        inc = '.RED_EXT_SEC.sync_thr_wait_for_inc'
        wait = '.RED_EXT_SEC.sync_thr_wait_for_all'
        inc_exit = words(inc, 16..20, { 20 => 'barrier_stb' })
        wait_exit = words(wait, 16..16, { 16 => 'barrier_exit' })
        inc_spin = @spins[inc_exit.first.va] = words(inc, 0..12, {})
        wait_spin = @spins[wait_exit.first.va] = words(wait, 0..12, {})
        words('.RED_EXT_SEC.skip_start_th', 0..40) + inc_spin + inc_exit + wait_spin + wait_exit
      end

      def tso_paths
        # macros.m4 start_th_expand (CIOP). All strands load coreavail
        # and take the brnz delay slot. Only strand zero falls through
        # to the address setup and 31 mov/sllx/or/stx blocks in ID order.
        handler = '.RED_EXT_SEC.HRedmode_Reset_Handler'
        common = reset + words(handler, 0..0x5c, { 0 => 'HRedmode_Reset_Handler', 0x30 => 'coreavail', 0x58 => 'brnz' })
        dispatch = words(handler, 0x60..0x70, {})
        (1..31).each do |i|
          dispatch.concat(words(".RED_EXT_SEC.start_th_#{i}", 0..12, { 12 => 'INT_VEC_DIS' }))
        end
        sync = barrier

        # The W-stage event on the first loop1 is a fault. Sun's pc_cmp
        # reports untranslated PC bits here. Require the fast DTLB vector,
        # dmmu_trap_done through retry and an immediate translated reissue.
        fault = point('.MAIN.loop1', strict: true, fault: true, count: 'loop1_fault')
        @handler = data_miss

        # sparc_ifu_fcl.v:2730-2736 can reuse the second word of a fetch
        # via the next-instruction register. Depending on thread scheduling,
        # this skips an ITLB access (1327-1341, 1147-1150). For those
        # sequential slots only, pc_cmp.v:565-605 can sample the VA page
        # from the bypass mux in bw_r_tlb.v:475-494. Require either the
        # exact VA or the mapped PA.
        setup = words('.MAIN.go', 0..32, {}, paired: [4, 12, 20, 28])
        stores = words('.MAIN.loop1', 0..16, paired: [8, 16]) * 4
        finish = words('.MAIN.loop1', 20..36, {}, paired: [24, 32]) +
                 words('.MAIN.check_done', 0..8) + words('.MAIN.good_end', 0..0, {}) +
                 words('.TRAPS.good_trap', 0..0)
        Array.new(32) do |i|
          name = ".MAIN.th_main_#{i}"
          entry = [point(name, count: 'th_main')] + words(name, 4..8, {}, paired: [8])
          common + (i.zero? ? dispatch : []) + sync + entry + setup + [fault] + @handler + stores + finish
        end
      end

      def check_other_pc(expected, strand, va, pa)
        # The fault and retry share a VA but have distinct monitor PAs.
        actual = @by_pa[pa] || @by_va[va]
        return unless actual || expected.strict
        if va == expected.va || pa == expected.pa || (actual && !actual.matches?(va, pa))
          raise ArgumentError, "VA/PA disagreement for #{expected.label} on strand #{strand}"
        end
        # The kernel can take its own TLB misses before entering user code.
        return if %w[entry_fault th_main].include?(expected.count) && @handler.include?(actual)

        got = actual&.label || format('VA 0x%x PA 0x%x', va, pa)
        raise ArgumentError, "strand #{strand} expected #{expected.label}, got #{got}"
      end

      def pc?(address, width)
        address.is_a?(Integer) && address >= 0 && address.bit_length <= width && (address & 3).zero?
      end
    end
  end
end

# frozen_string_literal: true

module SparcT1
  module Processor
    # The input revision and file hashes are checked by Source.verify!. Limit
    # two-state substitutions to named results in that release. Do not
    # substitute operands of X/Z comparisons or change global definitions.
    module Simulation
      INVALID_RESULTS = {
        'srams/rtl/bw_r_icd.v' => [[[634, 635], "136'bx", 'Instruction array read/write collision']],
        'srams/rtl/bw_r_idct.v' => [
          [[291], "1'bx", 'Tag array read/write collision'],
          [[304], "1'bx", 'Disabled tag read']
        ],
        'srams/rtl/bw_r_rf16x32.v' => [
          [[233], "4'bx", 'Disabled valid bit read'],
          [[293], "4'bxxxx", 'Concurrent valid bit set on previous zero']
        ],
        'srams/rtl/bw_r_rf32x80.v' => [[[480, 534], "80'hx", 'Trap stack read/write collision']],
        'srams/rtl/bw_r_rf32x152b.v' => [[[225], "152'hx", 'Data queue read/write collision']],
        'srams/rtl/bw_r_scm.v' => [[[313, 319, 325], "8'bxxxx_xxxx", 'Store CAM thread outside 0..3']],
        'srams/rtl/bw_r_tlb.v' => [
          [[1453], "43'bx", 'TLB multiple hits invalidate data in all matching rows'],
          [[1455], "43'bx", 'TLB read data is undefined on a miss or multiple hits']
        ],
        'srams/rtl/bw_r_irf.v' => [
          [[2331, 2353, 2372, 2394], "1'bx", 'Integer register read/write collision'],
          [[2340, 2359, 2380, 2402], "1'bx", 'Disabled integer register read'],
          [[2416], "1'bx", 'Two writes to the same integer register'],
          [[2518, 2530, 2531, 2558, 2569, 2580, 2592, 2593, 2605, 2606, 2618, 2619],
           "1'bx", 'Overlapping window swaps on the same strand']
        ],
        'srams/rtl/bw_r_frf.v' => [[[110], "1'bx", 'Floating-point register read/write collision']],
        'common/rtl/swrvr_clib.v' => [
          [[580, 581, 593, *630..635, *676..688], "1'bx", 'Invalid one-hot select']
        ],
        'common/rtl/swrvr_dlib.v' => [
          [[48, 93, 94, 141, 142, 201, 202, 243], "1'bx", 'Invalid encoded or one-cold mux select']
        ],
        'sparc/lsu/rtl/lsu_excpctl.v' => [[[913], "9'hxxx", 'No memory exception selected']],
        'sparc/lsu/rtl/lsu_qctl1.v' => [[[817], "2'bxx", 'No secondary load hit']],
        'sparc/lsu/rtl/lsu_qctl2.v' => [[[600], "6'bxx_xxxx", 'No CPX thread selected']],
        'sparc/mul/rtl/sparc_mul_dp.v' => [[[98, 101], "64'hxx", 'Conflicting or absent multiplier operand selects']],
        'sparc/ffu/rtl/sparc_ffu_ctl.v' => [[[1532], "3'bxxx", 'No floating-point trap selected']],
        'sparc/tlu/rtl/tlu_tcl.v' => [
          [[995], "3'bxxx", 'No trap-level thread selected'],
          [[1001], "4'bxxx", 'No interrupt-level thread selected'],
          [[3414], "3'bxxx", 'No reset cause selected']
        ]
      }.freeze

      # Preserve the surrounding next-state logic in both default arms.
      MONITORS = {
        'srams/rtl/bw_r_idct.v' => [361..412],
        'srams/rtl/bw_r_rf16x32.v' => [393..446],
        'sparc/ifu/rtl/sparc_ifu_fcl.v' => [1439..1455],
        'sparc/ifu/rtl/sparc_ifu_milfsm.v' => [252..267],
        'sparc/ifu/rtl/sparc_ifu_thrfsm.v' => [175..185]
      }.freeze

      # Verilator --x-assign 0 otherwise turns "enable == 1'bx" into
      # "enable == 0", aborting legal idle cycles. Retain every diagnostic
      # and its actual X literal. The raw four-state oracle is unchanged.
      X_CHECKS = {
        'srams/rtl/bw_r_rf16x128d.v' => [120, 158, 163, 200],
        'srams/rtl/bw_r_rf16x160.v' => [551, 621, 625, 629, 644],
        'srams/rtl/bw_r_rf16x32.v' => [404, 412],
        'srams/rtl/bw_r_rf32x152b.v' => [248, 249, 250, 266, 267]
      }.freeze

      # cmp_top.v:1052–1059 disables monitor errors until the first
      # jbus_grst_l release. Before it, two-state zeroes look like asserted
      # active-low selects, and the JBI margin CSR has yet to sample reset.
      STARTUP_CHECKS = {
        'srams/rtl/bw_rf_16x65.v' => { 283 => :conflict, 311 => :conflict, 336 => :conflict, 401 => :margin },
        'srams/rtl/bw_rf_16x81.v' => { 391 => :margin }
      }.freeze

      module_function

      def reference(path, text, record)
        file = path.delete_prefix('design/sys/iop/')
        return startup_checks(file, text, record) if STARTUP_CHECKS.key?(file)

        checks = X_CHECKS[file]
        return text unless checks

        lines = text.lines
        checks.each do |line|
          unless lines.fetch(line - 1).sub!(/(?<!=)==(?=\s*\d+'[bh][xX]+\))/, '===')
            raise ArgumentError, "Unreviewed X monitor at #{path}:#{line}"
          end
          record.call(:monitor, "Line #{line}: compare X by case equality so the two-state reference cannot mistake zero for X")
        end
        lines.join
      end

      def startup_checks(file, text, record)
        lines = text.lines
        STARTUP_CHECKS.fetch(file).each do |line, kind|
          unless lines.fetch(line - 1).sub!(/\$error (?=\("sram_#{kind}",)/, 'if (chip8_monitor_enabled) $error ')
            raise ArgumentError, "Unreviewed startup monitor at #{file}:#{line}"
          end
          record.call(:monitor, "Line #{line}: enable the #{kind} report at the first chip8 jbus_grst_l release")
        end
        # Keep single-array tests independent of any chip hierarchy. No
        # control, memory or collision output in the cell is conditioned.
        lines.insert(59, <<~SV)
          `ifdef CIRCT_T1_MONITOR_RESET_L
            reg chip8_monitor_enabled = 1'b0;
            initial begin
              wait (`CIRCT_T1_MONITOR_RESET_L === 1'b0);
              @(posedge `CIRCT_T1_MONITOR_RESET_L);
              chip8_monitor_enabled = 1'b1;
            end
          `else
            wire chip8_monitor_enabled = 1'b1;
          `endif
        SV
        lines.join
      end

      def prepare(path, text, record)
        file = path.delete_prefix('design/sys/iop/')
        return text unless INVALID_RESULTS.key?(file) || MONITORS.key?(file)

        lines = text.lines
        INVALID_RESULTS.fetch(file, []).each do |locations, literal, reason|
          locations.each do |number|
            line = lines.fetch(number - 1)
            replacement = literal.tr('xX', '00')
            if line.match?(/[!=]=+\s*#{Regexp.escape(literal)}/) || !line.sub!(literal, replacement)
              raise ArgumentError, "Unreviewed invalid result at #{file}:#{number}"
            end
            record.call(:invalid_result, "Line #{number}: #{reason} (#{literal} becomes #{replacement})")
          end
        end
        MONITORS.fetch(file, []).each do |range|
          block = lines[(range.first - 1)..(range.last - 1)].join
          raise ArgumentError, "Unreviewed monitor at #{file}:#{range}" unless block.include?('translate_off') && block.include?('translate_on')

          range.each { |line| lines[line - 1] = "\n" }
          record.call(:monitor, "Lines #{range}: leave the simulation-only assertion in the independent reference")
        end
        lines.join
      end
    end
  end
end

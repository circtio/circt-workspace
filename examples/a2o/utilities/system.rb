# frozen_string_literal: true

module A2O
  # Import the exact LiteX configuration. All edits below are to the
  # disposable archive, never to the reference checkout.
  module System
    TOP = MODEL
    COUNT = 932
    REQUIRED = %w[c a2l2wb iuq iuq_cpl iuq_cpl_ctrl iuq_rn_map rv xu fu lq mmq pcq].freeze
    DIRS = %w[a2o_litex work trilib unisims].freeze
    # These are the floating inputs and undriven wires used by the fixed
    # single-thread model. Keep the list explicit so a new hole is an error.
    ZERO = {
      c: %w[cp_axu_t1_i0_t1_p cp_axu_t1_i0_t1_t cp_axu_t1_i1_t1_p cp_axu_t1_i1_t1_t
            cp_t1_flush_itag cp_t1_next_itag rv_axu0_s1_t rv_axu0_s2_t rv_axu0_s3_t
            scan_in_ic scan_in_lq scan_in_rv scan_out],
      fu: %w[gnd vdd], fu_fpr: %w[gptr_scan_in gptr_scan_out],
      fu_oscr: %w[cfpscr_thr1_l2 upd_i0_thr1 upd_i1_thr1],
      iuq: %w[gnd vdd iu_pc_err_btb_parity], iuq_cpl: %w[force_t thold_0_b],
      iuq_cpl_top: %w[act_dis clkoff_b d_mode delay_lclkr mpw1_b mpw2_b],
      iuq_ifetch: %w[gnd vdd], lq: %w[gnd vdd], pcq: %w[gptr_scan_out],
      pcq_local_fir2: %w[mode_d1clk mode_d2clk scom_mode_d1clk scom_mode_d2clk],
      tri_128x34_4w_1r1w: %w[vcs], tri_144x78_2r4w: %w[scan_out], tri_512x162_4w_0: %w[vcs],
      tri_64x72_1r1w: %w[tidn], tri_bthmx: %w[gd vd], tri_debug_mux4: %w[coretrace_ctrls_in],
      tri_iuq_cpl_arr: %w[reset scan_out], tri_rlmlatch_p: %w[d_mode], tri_rlmreg_p: %w[d_mode],
      tri_ser_rlmreg_p: %w[d_mode], xu: %w[gnd vdd],
      xu_rf: (1..4).flat_map { |i| %W[r#{i}a r#{i}e r#{i}e_e w#{i}a w#{i}d w#{i}e_e] }
    }.flat_map { |mod, pins| pins.map { |pin| ["#{mod}.#{pin}", 0] } }.to_h.freeze
    module_function

    def stage(root)
      A2O.prepare(root)
      dirs = DIRS.map { |name| "dev/verilog/#{name}" }
      files = dirs.flat_map { |dir| Dir.glob("#{dir}/*.v", base: root) }.sort
      files.reject! { |file| %w[c_wrapper.v RAMB16_S18_S18.v RAMB16_S9_S9.v].include?(File.basename(file)) }
      raise 'Expected the 302 LiteX files' unless files.size == 302

      files.each do |name|
        path = File.join(root, name)
        text = File.binread(path)
        normalize(text, name)
        connect(text, File.basename(name))
        File.binwrite(path, text)
      end
      File.open(File.join(root, 'root.sv'), 'w') do |file|
        file.puts '`timescale 1ns/1ps'
        files.each { |name| file.puts %(`include "#{name}") }
      end
      { include_dirs: [root] + dirs.map { |dir| File.join(root, dir) }, bindings: ZERO }
    end

    def build_args(rtl, _dir)
      ['-DSYNTHESIS', '--x-initial', '0', rtl]
    end

    def normalize(text, path)
      return if path.include?('/unisims/')

      # The physical power pins have no active drivers in this model.
      text.gsub!(/^([ \t]*)inout(?=\s+(?:vd|gd|gnd|vdd|vcs)\b)/, '\1input')
      if path.include?('/trilib/')
        width = path.end_with?('/tri_rlmlatch_p.v') ? '0' : 'WIDTH-1'
        text.gsub!(/parameter\s+INIT\s*=\s*0;/, "parameter [0:#{width}] INIT = 0;")
        gates(text)
      end

      # Unpacked collections of wires and combinational temporary words
      # have a separate driver per lane. Pack the outer dimensions first,
      # retaining their direction. The actual RAMs stay unpacked.
      text.gsub!(/^([ \t]*)(wire|reg)\s*(\[[^\]\n]+\])?\s+(\w+)\s*((?:\s*\[[^\]\n]+\])+)\s*(?:\/\*verilator (?:public|split_var)\*\/)?;/) do |decl|
        indent, kind, bits, name, indices = Regexp.last_match.captures
        name == 'mem' ? decl : "#{indent}#{kind} #{indices}#{bits} #{name};"
      end
    end

    def gates(text)
      ops = { 'and' => '&', 'nand' => '&', 'or' => '|', 'nor' => '|', 'not' => '', 'xor' => '^', 'xnor' => '^' }
      text.gsub!(/^([ \t]*)(not|nor|or|and|nand|xor|xnor)\s+I\d+\(([^\n;]*)\);/) do
        indent, op, args = Regexp.last_match.captures
        out, *inputs = args.split(',').map(&:strip)
        invert = %w[not nor nand xnor].include?(op) ? '~' : ''
        "#{indent}assign #{out} = #{invert}(#{inputs.join(" #{ops.fetch(op)} ")});"
      end
    end

    def connect(text, name)
      case name
      when 'bram_model.v'
        # CIRCT cannot inline a preset vector for two independent clocks.
        # Preserve both clocks and let the two-state board clear the RAM.
        init = /initial begin: init\s+integer i;\s+for \(i = 0; i < 2\*\*addr_w; i = i \+ 1\)\s+MEM\[i\] = 0;\s+end/
        raise 'Expected zero-initialized RAM' unless text.sub!(init, '')
      when 'iuq_ic_ierat.v', 'lq_derat.v', 'mmq_spr.v'
        # Declare functional clocks before their first use, beside IBM's
        # commented-out multi-phase clock declarations.
        text.sub!(/^[ \t]*wire lcb_lclk;$/, '')
        text.sub!(%r{^([ \t]*//wire.*\blcb_lclk;)}, "\\1\n   wire lcb_lclk;")
        # The sequencer defines all eight 3-bit states. Give the unused
        # default arm a value too so it cannot introduce a latch.
        text.sub!('case (por_seq_q)', "por_hold_req = 0;\n      case (por_seq_q)")
      when 'pcq_regs.v'
        text.sub!(/^[ \t]*wire cfg_slat_lclk;$/, '')
        text.sub!(/^   wire /, "   wire cfg_slat_lclk;\n   wire ")
        # Functional scan is disabled at the board. The 177-bit SCOM
        # scan loop passes through the same module's vector port.
        scan = /\.func_scan_in\(func_siv\[ SCOMFUNC_OFFSET:[^\n]+\]\)/
        raise 'Missing SCOM scan chain' unless text.sub!(scan, ".func_scan_in(177'b0)")
      when 'a2owb.v'
        # The board already ties these controls low. Its bridge drives a
        # redundant copy from configuration bits the board never writes.
        before, after = text.split('a2l2wb n0(')
        %w[an_ac_pm_thread_stop an_ac_pm_fetch_halt].each do |pin|
          raise "Missing #{pin}" unless after.sub!(".#{pin}(#{pin})", ".#{pin}()")
        end
        text.replace(before + 'a2l2wb n0(' + after)
      when 'c.v'
        text.sub!('pc_xu_instr_trace_tid;', 'pc_xu_instr_trace_tid; assign pc_xu_instr_trace_tid[1] = 0;')
      when 'iuq.v'
        text.sub!('iu2_btb_rd_data;', 'iu2_btb_rd_data; assign iu2_btb_rd_data[43:63] = 0;')
      when 'lq_stq.v'
        # Permanent last entry outside the queue, used by shift-down.
        text.sub!(/initial begin\s+stq_cp_next_itag\[(.*?)\] = 0;\s+set_stqe_odq_resolved\[(.*?)\] = 0;\s+end/,
                  "assign stq_cp_next_itag[\\1] = 0;\n   assign set_stqe_odq_resolved[\\2] = 0;")
      when 'iuq_dispatch.v'
        text.sub!(/initial(\s+begin: thread1_credit_proc)/, 'always_comb\1')
      when 'tri_cam_16x143_1r1w1c.v', 'tri_cam_32x143_1r1w1c.v'
        # Both writes update the same row. Merge their byte enables
        # into one 63-bit write while preserving the old unselected bits.
        matchline(text)
      when 'tri_iuq_cpl_arr.v'
        text.gsub!(/\.SPO\(unused_SPO_[01]\)/, '.SPO()')
      when 'tri_128x34_4w_1r1w.v', 'tri_512x162_4w_0.v', 'tri_256x144_8w_1r1w.v'
        # Each bank connects its unused second port or cascade outputs
        # to the very same dummy net. Disconnect those unused pins.
        text.gsub!(/\.(CASCADEOUT(?:LAT|REG)[AB]|DOB|DOPB)\((cascadeout\w+\[arr\]|dob|dopb)\)/, '.\1()')
        text.gsub!(/(\s)(?:cascadeout\w+|dob|dopb)\s*,/, "\\11'b0,")
      when 'mmq_tlb_cmp.v', 'tri_32x70_2w_1r1w.v', 'tri_st_mult.v'
        # Scan disabled. These chains have overlapping drivers or gaps.
        bus = name == 'mmq_tlb_cmp.v' ? 'sov_2' : 'sov'
        text.gsub!(/\.(scout|scan_out)\(#{bus}\[[^\n]*?\]\)/, '.\1()')
        text.sub!(/(\bwire\s*\[.*?\]\s*#{bus}\s*;)/, "\\1 assign #{bus} = 0;")
      end
    end

    def matchline(text)
      writes = /if \(bram0_wea\) begin\s+mem\[bram0_addra\]\[0:55\].*?mem\[bram0_addra\]\[56:62\].*?end/m
      raise 'Missing dual CAM write' unless text.sub!(writes, <<~SV.chomp)
        if (bram0_wea || bram1_wea) begin
          mem[bram0_addra] <= {bram0_wea ? wr_array_data_bram[0:55] : mem[bram0_addra][0:55],
                               bram1_wea ? wr_array_data_bram[66:72] : mem[bram0_addra][56:62]};
        end
      SV
    end
  end
end

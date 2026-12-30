# frozen_string_literal: true

require 'fileutils'
require_relative 'source'
require_relative 'output'
require_relative 'processor'
require_relative 'physical'
require_relative 'fabric'
require_relative 'l2/arrays'

module SparcT1
  class Stage
    Bundle = Struct.new(:root, :path, :defines, :include_dirs, :files, :changes, keyword_init: true) do
      def bindings
        [Physical, Fabric, Processor, L2::Arrays].each_with_object({}) do |group, combined|
          combined.merge!(group.bindings) do |pin, previous, level|
            raise "Conflicting two-state defaults for #{pin}" unless previous == level

            level
          end
        end
      end

      def options
        include_dirs.map { |dir| "-I#{dir}" } + defines.map { |name, value| "-D#{name}=#{value}" }
      end
    end

    def initialize(source: Source.new)
      @source = source
    end

    def build(out_dir:, profile: :raised)
      raise ArgumentError, "Unexpected profile #{profile.inspect}" unless %i[reference raised].include?(profile)

      @source.verify!
      root = Output.create(out_dir, reference: @source.root)

      @changes = {}
      texts = (@source.files + @source.headers).to_h { |file| [file, @source.read(file)] }
      Fabric.check_async!(texts) if profile == :raised
      texts.each { |file, text| texts[file] = prepare(file, text, profile) }
      # The local clock buffers have a fixed delay from the global phase.
      thread_phase!(texts) if profile == :raised
      texts.each do |file, text|
        if text == @source.read(file)
          # Source.read normalizes CRLF for pattern matching. Preserve every
          # byte of untouched inputs, including the FPGA register file.
          text = File.binread(@source.abs(file))
        else
          raise "Undocumented adaptation to #{file}" unless @changes.key?(file)
          text = "// Modified by circtio on 2026-12-30 for the chip8 digital model.\n" + text
        end
        destination = File.join(root, file)
        FileUtils.mkdir_p(File.dirname(destination))
        File.binwrite(destination, text)
      end
      path = File.join(root, 'root.sv')
      File.open(path, 'w') do |io|
        io.puts '`timescale 1ps/1ps'
        io.puts '`define CIRCT_T1_MONITOR_RESET_L OpenSPARCT1.jbus_grst_l' if profile == :reference
        @source.files.each { |file| io.puts %(`include "#{file}") }
        io.puts '`undef CIRCT_T1_MONITOR_RESET_L' if profile == :reference
      end
      Bundle.new(root: root, path: path, defines: @source.defines,
                 include_dirs: [root] + @source.includes.map { |dir| File.join(root, dir) },
                 files: @source.files, changes: @changes)
    end

    private

    def record(file, kind, reason)
      list = (@changes[file] ||= [])
      list << { kind: kind.to_s, reason: reason } unless list.any? { |item| item[:kind] == kind.to_s && item[:reason] == reason }
    end

    def prepare(file, text, profile)
      log = ->(kind, reason) { record(file, kind, reason) }
      case file
      when %r{/iop/(?:analog|pads|ctu|efc|rtl)/}, %r{/bw_r_efa\.v\z}
        text = Physical.prepare(file, text, log, profile: profile, source: @source)
      when %r{/iop/(?:sparc|fpu|pr_macro|common|srams)/}
        handler = file.match?(%r{/(?:bw_r_l2\w*|bw_r_rf32x108)\.v\z}) ? L2::Arrays : Processor
        text = handler.prepare(file, text, log, profile: profile)
      end
      # Leave comments and strings (including copyright notices) intact.
      modern = text.gsub(%r{//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\])*"|\b(?:ref|do|logic)\b}m) do |token|
        %w[ref do logic].include?(token) ? "sun_#{token}" : token
      end
      log.call(:keyword, 'Disambiguate legacy port and instance names in SystemVerilog') unless modern == text
      text = modern

      # Legacy Verilog permits a single unsuffixed parameter with no
      # parentheses. Slang expects a parameter list even in legacy mode.
      normalized = text.gsub(/^([ \t]*(?:dffr?_s|(?:dp_)?mux[234][de]s)[ \t]+)#\s*(\d+)\b(\s+\w+\s*\()/, '\1#(\2)\3')
      log.call(:parameter, 'Parenthesize the positional cell width') unless normalized == text

      normalized = prepare_monitors(file, normalized, log, profile)
      Fabric.prepare(file, normalized, log, profile: profile)
    end

    def prepare_monitors(file, normalized, log, profile)
      if profile == :reference && file == Source::IOP
        # cmp_top.v:1052–1059. The chip8 input J_CLK[0] follows j_clk.
        # Once enabled, monitor errors remain fatal across later resets.
        log.call(:monitor, 'Enable Sun CTU and L2 errors on the first internal JBus reset release')
        log.call(:monitor, 'Enable JBI errors after power-on and suppress them during each external JBus reset')
        return Fabric.replace(normalized, /^endmodule\b/, <<~SV.strip)
          reg chip8_monitor_enabled = 1'b0;
          initial begin
            while (jbus_grst_l !== 1'b0) @(posedge J_CLK[0]);
            @(posedge jbus_grst_l);
            chip8_monitor_enabled = 1'b1;
          end
          // cmp_top.v:837–845 and 1153–1169. The JBI PLI has its own
          // enable. A subsequent external reset suppresses JBI errors.
          reg chip8_pwron_done = 1'b0;
          initial begin
            @(posedge PWRON_RST_L);
            @(posedge J_RST_L);
            chip8_pwron_done = 1'b1;
          end
          wire chip8_dispmon_enabled = chip8_pwron_done && J_RST_L;
          endmodule
        SV
      end
      return normalized unless file.match?(%r{/iop/(?:jbi|ctu|scdata|sctag)/})

      # Only monitor blocks in the reviewed chip8 sources may be removed.
      # The clock mux is functional logic, even inside synthesis pragmas.
      if file.end_with?('/bw_ctu_clk_sync_mux.v')
        functional = normalized.gsub(/(\/\/[^\n]*)translate_(off|on)/, '\1simulation_\2')
        log.call(:clock, 'Preserve both functional clock paths inside synthesis pragmas') unless functional == normalized
        return functional
      end
      if profile == :reference && !file.include?('/iop/jbi/')
        return reference_checks(normalized, log)
      end

      stripped = normalized.gsub(%r{//[^\n]*?translate_off\b.*?//[^\n]*?translate_on\b[^\n]*}m) do |block|
        if profile == :reference
          code = block.gsub(%r{//[^\n]*}, '').strip
          unless code.empty? || code.scan(/\$\w+/).uniq.sort == %w[$dispmon $time]
            raise "Unreviewed JBI monitor in #{file}"
          end
          next reference_jbi_checks(block) unless code.empty?
        end
        "\n" * block.count("\n")
      end
      unless stripped == normalized
        if profile == :reference && normalized.include?('$dispmon')
          log.call(:monitor, 'Replace JBI $dispmon tags 49 and 0 with reset-gated errors and plain messages')
        elsif profile == :reference
          log.call(:monitor, 'Omit empty JBI synthesis regions')
        else
          log.call(:monitor, 'Omit testbench checks, debug buses and PLI monitors')
        end
      end
      stripped
    end

    # verif/env/iss/pli/monitor/c/monitor.cc:125,199–200,792–827.
    # Tag 49 stops simulation on the first enabled error. Tag 0 logs
    # unconditionally. Keep Sun's delays, helper signals and event controls.
    def reference_jbi_checks(block)
      retained = block.gsub(/(\/\/[^\n]*)translate_(off|on)/, '\1simulation_\2')
      retained = retained.gsub(/^([ \t]*)\$dispmon\s*\(\s*"(\w+)"\s*,\s*(\d+)\s*,\s*"([^;]*?)\);/) do
        indent, unit, tag, args = Regexp.last_match.captures
        case tag
        when '49' then "#{indent}begin if (OpenSPARCT1.chip8_dispmon_enabled) $error(\"#{unit}: #{args}); end"
        when '0' then "#{indent}$display(\"#{unit}: #{args});"
        else raise "Unknown JBI monitor tag #{tag}"
        end
      end
      if retained.gsub(%r{//[^\n]*}, '').include?('$dispmon')
        raise 'Unsupported JBI monitor call'
      end

      retained
    end

    # Keep the original sensitivity lists, timing and predicates, including
    # case comparisons against X. Sun's $error PLI reports during startup
    # but does not finish while disabled (tools/pli/utility/mon_pli.c:444).
    def reference_checks(text, log)
      retained = text.gsub(/(\/\/[^\n]*)translate_(off|on)/, '\1simulation_\2')
      return text if retained == text

      retained = retained.sub('`define CTU_PATH cmp_top.iop.ctu', '`define CTU_PATH OpenSPARCT1.ctu')
      log.call(:monitor, 'Retain Sun CTU and L2 monitors, reporting startup errors without terminating')
      retained.gsub(/\$error\s*(\(.*?\);)/m) do |call|
        args = Regexp.last_match(1)
        "begin if (OpenSPARCT1.chip8_monitor_enabled) #{call} else $display#{args} end"
      end
    end

    PHASE_PORT = /\binput\b[^;]*\bphase_10ps\b/

    def thread_phase!(texts)
      affected = {}
      modules = {}
      texts.each do |file, text|
        text.scan(/^[ \t]*module\s+(\w+)\b(.*?)\bendmodule\b/m) do |name, body|
          modules[name] = [file, body]
          affected[name] = true if body.match?(PHASE_PORT)
        end
      end
      return if affected.empty?

      # A closure over named-port instantiations, including intermediate
      # repeaters. Leave every unrelated module's interface alone.
      loop do
        previous = affected.size
        instance = /^[ \t]*\b(?:#{affected.keys.join('|')})\s+\w+\s*\(/
        modules.each { |name, (_, body)| affected[name] = true if body.match?(instance) }
        break if previous == affected.size
      end
      affected.keys.map { |name| modules.fetch(name).first }.uniq.each do |file|
        text = texts.fetch(file)
        updated = text.gsub(/^[ \t]*module\s+(\w+)\b.*?\bendmodule\b/m) do |original|
          next original unless affected[$1]

          body = original.gsub(/^([ \t]*(?:#{affected.keys.join('|')})\s+\w+\s*\()(?!\s*\.phase_10ps\b)/,
                               '\1.phase_10ps(phase_10ps), ')
          unless body.match?(PHASE_PORT)
            body = body.sub(/(\bmodule\s+\w+\s*\()(.*?\)\s*;)/m, '\1phase_10ps, \2 input phase_10ps;')
          end
          body
        end
        next if text == updated

        record(file, :phase, 'Propagate the delayed local clock sample from the harness')
        texts[file] = updated
      end
    end
  end
end

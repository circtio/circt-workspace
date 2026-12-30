# frozen_string_literal: true

require_relative 'source'
require_relative 'physical/pads'
require_relative 'physical/clock'
require_relative 'physical/analog'
require_relative 'physical/cells'
require_relative 'physical/reset'

module SparcT1
  # Adapt Sun's transistor-level interfaces at the boundary of a two-state
  # simulator. Changes are recorded against the original chip8 inputs by Stage.
  module Physical
    module_function

    # The scan chains below are open in the original simulation RTL.
    # Physical boundary scan and JTAG data connections stay intact.
    OPEN_SCAN = %w[
      bw_u1_syncff_4x.sd bw_io_dtl_pad.so_bscan bw_iodll.so bw_iodll_code_adjust.so
      efc.efc_ctu_scanout efc.MT_long_chain_so_0 efc.short_chain_so_0 ctu.MT_long_chain_so_0
      ctu_clsp_clkgn_1div.si ctu_clsp_clkgn_ddiv.so ctu_clsp_clkgn_ddiv.si ctu_clsp_clkgn_fstlog.so
      bw_zzctu_sync.si bw_zzctu_sync.sib
    ].freeze

    # Sun does not model thermal or analog measurements and chip8 does
    # not enable RTL_PAD_PCM. Neither powers down the digital delay path.
    ANALOG_ONLY = %w[
      bw_tsr.dout bw_tsr.testio bw_tsr.i50 bw_tsr.v0p5
      bw_iodll.iodll_lock bw_iodll.overflow bw_iodll.strobe bw_io_ddr_rptr_vddcom.vdd_com
      OpenSPARCT1.pcm_io_pmo OpenSPARCT1.pcm_misc_oe
    ].freeze

    # Zero only the padding lanes of the fixed-width repeater macros.
    PADDING = %w[unused_ccx_iob_rptri unused_iob_ccx_rptr_bufi unused_iob_jbi_rptr_1i].concat(
      %w[cpx pcx].product(0.upto(3).to_a).map { |bus, n| "unused_sctag_#{bus}_rptr_#{n}i" }
    ).map { |pin| "OpenSPARCT1.#{pin}" }.freeze

    def bindings = (OPEN_SCAN + ANALOG_ONLY + PADDING).to_h { |key| [key, 0] }

    def prepare(path, text, record, profile: :raised, source: nil)
      if Pads.applies?(path)
        text = Pads.for(source || (@default_source ||= Source.new)).prepare(text, record)
      end
      name = File.basename(path, '.v')
      text = Clock.prepare(name, text, record, profile)
      text = Analog.prepare(name, text, record, profile)
      text = Reset.prepare(name, text, record)
      profile == :raised ? Cells.prepare(name, text, record) : text
    end

    def replace(text, pattern, replacement = nil, &block)
      result = block ? text.sub(pattern) { |s| block.call(s, Regexp.last_match) } : text.sub(pattern, replacement)
      raise "Expected Sun physical netlist pattern #{pattern.inspect}" if result == text

      result
    end

    def ports(text, type, names)
      replace(text, /(^[ \t]*module\s+#{type}\s*\()(.*?\)\s*;)/m) do |_, match|
        start, arguments = match.captures
        declarations = names.map { |pin, dir| "#{dir} #{pin};" }.join("\n")
        "#{start}#{names.keys.join(', ')}, #{arguments}\n#{declarations}"
      end
    end

    def connect(text, type, instance, names)
      replace(text, /^[ \t]*#{type}\s+#{instance}\s*\(/) do |call|
        call + names.keys.map { |pin| ".#{pin}(#{pin}), " }.join
      end
    end
  end
end

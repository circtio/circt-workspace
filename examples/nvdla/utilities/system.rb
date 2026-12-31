# frozen_string_literal: true

module NVDLA
  module System
    TOP = 'NV_nvdla'
    COUNT = 339
    # nv_small omits the SDP lookup table and its six return signals.
    ZERO = %w[hybrid int_data le_hit lo_hit oflow uflow].to_h do |port|
      ["NV_NVDLA_SDP_reg.dp2reg_lut_#{port}", 0]
    end.freeze
    REQUIRED = %w[NV_NVDLA_cacc NV_NVDLA_cdma NV_NVDLA_cmac NV_NVDLA_CMAC_CORE_mac NV_NVDLA_csc
                  NV_NVDLA_sdp NV_NVDLA_pdp NV_NVDLA_cdp NV_NVDLA_mcif NV_NVDLA_cbuf].freeze
    # VERILINT excludes the two translate_off checks in NV_CLK_gate_power.
    CONFIG = %w[NO_PLI_OR_EMU NO_PLI DESIGNWARE_NOEXIST SYNTHESIS VERILINT].freeze
    VMOD = 'outdir/nv_small/vmod'
    # The two paths must elaborate the same SRAMs. NVIDIA's FPGA models
    # implement the memory interfaces without ASIC macro timing or MBIST.
    RTL = File.readlines(File.join(__dir__, 'rtl-files.txt'), chomp: true).to_h do |name|
      base = name.start_with?('rams/fpga/') ? 'vmod' : VMOD
      [name, File.join(base, name)]
    end.freeze
    module_function

    # CFGROM uses only the offsets of the 104 consecutive, read-only
    # 32-bit words in the pinned SystemRDL. Generate that subset of the
    # manual header directly, keeping NVIDIA's ROM contents in the RTL.
    def rom_header(root)
      rdl = File.read(File.join(root, 'spec/manual/NVDLA_CFGROM.rdl'))
      registers = rdl.scan(/^\s*\}(CFGROM_\w+);/).flatten
      rtl = File.read(File.join(root, 'vmod/nvdla/cfgrom/NV_NVDLA_CFGROM_rom.v'))
      expected = rtl.scan(/\(NVDLA_CFGROM_(CFGROM_\w+)_0 &/).flatten
      raise 'Unexpected configuration ROM map' unless registers.size == 104 && registers == expected

      dir = File.join(root, 'outdir/nv_small/spec/manual')
      FileUtils.mkdir_p(dir)
      File.open(File.join(dir, 'NVDLA_CFGROM.vh'), 'w') do |file|
        registers.each_with_index { |name, i| file.puts format("#define NVDLA_CFGROM_%s_0 32'h%08x", name, i * 4) }
      end
    end

    def expand(root)
      rom_header(root)
      NVDLA.make(root, 'vmod/include')
      targets = RTL.values.select { |path| path.start_with?("#{VMOD}/") }
      targets.group_by { |path| File.dirname(path.delete_prefix('outdir/nv_small/')) }.each do |dir, files|
        relative = '../' * dir.split('/').length
        NVDLA.make(root, dir, *files.map { |file| relative + file })
      end
    end

    def stage(root)
      NVDLA.prepare(root)
      inputs(root)
    end

    def inputs(root)
      File.open(File.join(root, 'units.sv'), 'w') do |output|
        output.puts '`timescale 1ns/1ps'
        RTL.each do |name, source|
          text = File.binread(File.join(root, source))
          normalize(text)
          path = File.join(root, 'import', name)
          FileUtils.mkdir_p(File.dirname(path))
          File.binwrite(path, text)
          output.puts %(`include "import/#{name}")
        end
      end
      python = ENV.fetch('CIRCT_SLANG_PYTHON', 'python3')
      unless system(python, File.join(__dir__, 'normalize.py'), *CONFIG, chdir: root)
        raise 'NVDLA declaration ordering failed'
      end
      { include_dirs: [root], bindings: ZERO }
    end

    def normalize(text)
      # Match synthesis by excluding register logging and diagnostics.
      text.gsub!(%r{^\s*// synopsys translate_off\b.*?^\s*// synopsys translate_on\b[^\n]*}m, '') if text.include?('arreggen_dump')
      # Split initializers before moving declarations above the logic.
      text.gsub!(/^(\s*wire\s+(?:signed\s+)?(?:\[[^\]\n]+\]\s*)?)(\w+)\s*=\s*/, '\1\2; assign \2 = ')
    end

    def build_args(rtl, _dir)
      ['--x-initial', '0', '-DSYNTHESIS', rtl]
    end
  end
end

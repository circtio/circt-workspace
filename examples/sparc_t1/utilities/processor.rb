# frozen_string_literal: true

require_relative 'processor/controls'
require_relative 'processor/memories'
require_relative 'processor/simulation'

module SparcT1
  # Stage only the processor, FPU and common cells in Sun's chip8 profile.
  module Processor
    # The simulation release deliberately leaves scan-only ports open on
    # unstitched instances. Do not force connected inputs or driven outputs.
    OPEN_SCAN = %w[
      bw_u1_soffm2_4x.sd dff_s.si dffe_s.si dffr_s.si dffre_s.si dffrl_async.si dffrl_s.si
      lsu_dcache_lfsr.si lsu_dcache_lfsr.so lsu_pcx_qmon.si lsu_rrobin_picker2.si
      mul64.si mul_booth.si sparc_mul_dp.si sparc_ifu_mbist.mbist_so bw_r_rf16x160.so_r bw_r_rf16x160.so_w
      dffrle_s.si bw_rf_16x65.si bw_rf_16x81.si dcm_panel.si dcm_panel_pair.si
      test_stub_scan.short_chain_so_0 test_stub_scan.short_chain_so_1 test_stub_scan.short_chain_so_2
      test_stub_scan.long_chain_so_1 test_stub_scan.long_chain_so_2
      bw_r_dcm.so_0 bw_r_dcm.so_1
    ].freeze
    UNUSED_SCAN_OUT = %w[
      bw_r_rf16x128d bw_r_cm16x40 bw_r_cm16x40b
      bw_r_dcd bw_r_icd bw_r_idct bw_r_irf bw_r_tlb bw_r_rf16x32 bw_r_rf32x80 bw_r_rf32x152b
      dcm_panel dcm_panel_pair
      cpx_spc_rpt fpu_add_ctl fpu_add_exp_dp fpu_add_frac_dp fpu_div_ctl fpu_div_exp_dp
      fpu_div_frac_dp fpu_in_ctl fpu_in_dp fpu_mul_ctl fpu_mul_exp_dp fpu_mul_frac_dp
      fpu_out_ctl fpu_out_dp lsu_dcdp lsu_dctl lsu_dctldp lsu_pcx_qmon lsu_qdp1 lsu_qdp2
      lsu_excpctl lsu_qctl1 lsu_qctl2 lsu_rrobin_picker2 lsu_stb_ctl lsu_stb_ctldp
      lsu_stb_rwctl lsu_stb_rwdp lsu_tagdp
      lsu_tlbdp mul64 mul_booth sparc_exu_alu sparc_exu_byp sparc_exu_div sparc_exu_ecc
      sparc_exu_ecl sparc_exu_rml sparc_ffu_dp sparc_ifu_ctr5 sparc_ifu_dcl sparc_ifu_dec
      sparc_ifu_errctl sparc_ifu_errdp sparc_ifu_fdp sparc_ifu_ifqdp sparc_ifu_imd
      sparc_ifu_invctl sparc_ifu_lru4 sparc_ifu_rndrob sparc_ifu_sscan sparc_ifu_swl
      sparc_ffu_ctl sparc_ifu_milfsm sparc_ifu_thrfsm sparc_ifu_wseldp sparc_mul_dp
      sparc_mul_top sparc_tlu_intctl sparc_tlu_intdp tlu_tcl
      spu_ctl spu_lsurpt1 spu_madp test_stub_bist tlu_hyperv tlu_misctl tlu_mmu_ctl
      tlu_mmu_dp tlu_pib tlu_tdp
    ].freeze

    module_function

    def bindings
      scan = (OPEN_SCAN + UNUSED_SCAN_OUT.map { |name| "#{name}.so" }).to_h { |pin| [pin, 0] }
      # Sun's chip8 D-cache model declares the redundancy readback but
      # implements no fuse registers. Model an unprogrammed repair array.
      scan.merge('bw_r_dcd.dcd_fuse_repair_value' => 0, 'bw_r_dcd.dcd_fuse_repair_en' => 0)
    end

    def prepare(path, text, record, profile: :raised)
      text = Controls.prepare(path, text, record)
      return Simulation.reference(path, text, record) if profile == :reference
      raise ArgumentError, "unknown T1 processor profile #{profile}" unless profile == :raised

      text = Simulation.prepare(path, text, record)
      case path
      when %r{\Adesign/sys/iop/srams/rtl/}
        Memories.prepare(File.basename(path), text, record)
      when %r{\Adesign/sys/iop/common/rtl/cluster_header(?:_dup|_ctu)?\.v\z}
        with_clock_phase(path, text, record)
      when 'design/sys/iop/common/rtl/swrvr_clib.v'
        record.call(:latch, 'Declare the clken_buf transparent-low clock enable latch')
        replace_one(text, 'always @ (rclk or enb_l or tmb_l)', 'always_latch')
      when 'design/sys/iop/sparc/spu/rtl/spu_mactl.v'
        record.call(:net, 'Drive the existing spu_lsu_unc_error_w output without a late wire redeclaration')
        replace_one(text, 'wire spu_lsu_unc_error_w =', 'assign spu_lsu_unc_error_w =')
      when 'design/sys/iop/sparc/ifu/rtl/sparc_ifu_swl.v'
        # Each of the four thread FSMs and the LRU has an undriven so pin.
        # Combining five Z drivers is legal in RTL but has no two-state value.
        sites = /\.so\s*\(so\)/
        raise ArgumentError, 'Unexpected thread scan fan-in' unless text.scan(sites).length == 5

        record.call(:scan, 'Open the five unstitched so outputs on the thread FSMs and LRU')
        text.gsub(sites, '.so()')
      else
        text
      end
    end

    # A repeater captures on gclk. The downstream synchronizer must see that
    # *new* value on rclk, even when both are nominally on the same edge.
    # Retain the original clock gate, scan lock-up and asynchronous reset cells.
    def with_clock_phase(path, text, record)
      result = replace_one(text, "   se\n   );", "   se, phase_10ps\n   );")
      result = replace_one(result, 'input       gclk;', 'input       gclk; input phase_10ps;')
      result = if path.end_with?('_ctu.v')
                 replace_one(result, 'always @(gclk)  rclk_reg = #10 gclk;',
                             'always @(posedge phase_10ps) rclk_reg <= gclk;')
               else
                 replace_one(result, 'assign #10 rclk = gclk & sync_enable;',
                             'reg rclk_reg; always @(posedge phase_10ps) rclk_reg <= gclk & sync_enable; assign rclk = rclk_reg;')
               end
      record.call(:clock_phase, 'Sample the original rclk driver 10 ps after each gclk transition')
      result
    end
    private_class_method :with_clock_phase

    def replace_one(text, old, replacement)
      raise ArgumentError, "expected one Sun RTL site #{old.inspect}" unless text.include?(old) && text.index(old) == text.rindex(old)

      text.sub(old) { replacement }
    end
    private_class_method :replace_one
  end
end

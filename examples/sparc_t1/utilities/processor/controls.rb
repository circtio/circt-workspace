# frozen_string_literal: true

module SparcT1
  module Processor
    # The chip8 testbench normally reaches through the RTL hierarchy. Expose
    # those nets explicitly so they survive module lowering and inlining.
    module Controls
      BOOT = { fast_boot: 'input' }.freeze
      FCL = { retire_valid: 'output', retire_strand: 'output [1:0]' }.freeze
      FDP = { retire_pc: 'output [47:0]' }.freeze
      IFQDP = { observe_imiss_paddr_s: 'output [39:0]' }.freeze
      IFU = FCL.merge(FDP, retire_pa: 'output [39:0]').freeze
      INTERFACES = {
        'rtl/sparc.v' => [IFU.merge(BOOT), { 'sparc_ifu ifu' => IFU, 'tlu tlu' => BOOT }],
        'tlu/rtl/tlu.v' => [BOOT, { 'tlu_tdp tdp' => BOOT }],
        'tlu/rtl/tlu_tdp.v' => [BOOT, {}],
        'ifu/rtl/sparc_ifu.v' => [IFU, { 'sparc_ifu_fcl fcl' => FCL, 'sparc_ifu_fdp fdp' => FDP,
                                         'sparc_ifu_ifqdp ifqdp' => IFQDP }],
        'ifu/rtl/sparc_ifu_ifqdp.v' => [IFQDP, {}],
        'ifu/rtl/sparc_ifu_fdp.v' => [FDP, {}],
        'ifu/rtl/sparc_ifu_fcl.v' => [FCL, {}]
      }.freeze

      module_function

      def prepare(path, text, record)
        entry = INTERFACES[path.delete_prefix('design/sys/iop/sparc/')]
        return text unless entry

        ports, children = entry
        mod = File.basename(path, '.v')
        result = text.dup
        declarations = ports.map { |name, type| "#{type} #{name};" }.join(' ')
        declarations += ' wire [39:0] observe_imiss_paddr_s;' if mod == 'sparc_ifu'
        header = /^(module #{mod}\s*\()(.*?\);)/m
        raise "Missing header in #{path}" unless result.sub!(header) { "#{$1}#{ports.keys.join(', ')}, #{$2} #{declarations}" }

        children.each do |instance, pins|
          type, name = instance.split
          links = pins.keys.map { |pin| ".#{pin}(#{pin})" }.join(', ')
          matches = result.gsub!(/^[ \t]*#{type}\s+#{name}\s*\(/) { |prefix| "#{prefix}#{links}, " }
          raise "Missing #{instance} in #{path}" unless matches
        end

        case mod
        when 'tlu_tdp'
          site = 'assign tlu_rstvaddr_base[33:0] = `RSTVADDR_BASE;'
          unless result.sub!(site, "assign tlu_rstvaddr_base[33:0] = fast_boot ? 34'h10 : `RSTVADDR_BASE;")
            raise "Missing reset base in #{path}"
          end
        when 'sparc_ifu_fcl'
          # Sun verif/env/cmp/pc_cmp.v derives sas_m in M and registers it
          # for the W-stage PC and thread. Killed and ECC-replayed ops drop.
          result.sub!(/^endmodule/, <<~VERILOG.chomp)
            reg retire_valid;
            always @(posedge clk)
              retire_valid <= inst_vld_m & ~kill_thread_m & ~(exu_ifu_ecc_ce_m & inst_vld_m & ~trap_m);
            assign retire_strand = sas_thrid_w;
            endmodule
          VERILOG
        when 'sparc_ifu_fdp'
          result.sub!(/^endmodule/, "assign retire_pc = pc_w[47:0];\nendmodule")
        when 'sparc_ifu_ifqdp'
          result.sub!(/^endmodule/, "assign observe_imiss_paddr_s = imiss_paddr_s;\nendmodule")
          record.call(:retirement, 'Expose the translated IFQ S-stage instruction address to the observer')
        when 'sparc_ifu'
          result.sub!(/^endmodule/, physical_pc + 'endmodule')
          record.call(:retirement, 'Track the 40-bit physical W PC as in verif/env/cmp/pc_cmp.v:565–605')
        end
        record.call(:reset_vector, "Expose the Sun 34'h10 fast-boot override while retaining RSTVADDR_BASE") if ports.key?(:fast_boot)
        record.call(:retirement, 'Expose Sun pc_cmp writeback valid, thread and 48-bit PC') if ports.key?(:retire_valid) || ports.key?(:retire_pc)
        result
      end

      # The physical tag belongs to the S-stage fetch. Sun delays the
      # active-low fetch selectors one cycle and saves a PC per strand
      # for holds and rollbacks. None of these nets drive the processor.
      def physical_pc
        save = 4.times.map do |i|
          <<~SV
            if (!obs_pcf[#{i}]) obs_s#{i} <= observe_imiss_paddr_s;
            else if (!obs_pcs[#{i}]) obs_s#{i} <= obs_s#{i};
            else if (!obs_pcd[#{i}]) obs_s#{i} <= obs_e;
            else if (!obs_pce[#{i}]) obs_s#{i} <= obs_m;
          SV
        end.join
        select = 4.times.map do |i|
          "if (!fcl_fdp_thr_s2_l[#{i}]) obs_d <= obs_pcf[#{i}] ? obs_s#{i} : observe_imiss_paddr_s;"
        end.join("\nelse ")
        <<~SV
          reg [3:0] obs_pcf, obs_pcs, obs_pcd, obs_pce;
          reg [39:0] obs_s0, obs_s1, obs_s2, obs_s3, obs_d, obs_e, obs_m, retire_pa;
          always @(posedge rclk) begin
            obs_pcf <= fcl_fdp_nextpcs_sel_pcf_f_l;
            obs_pcs <= fcl_fdp_nextpcs_sel_pcs_f_l;
            obs_pcd <= fcl_fdp_nextpcs_sel_pcd_f_l;
            obs_pce <= fcl_fdp_nextpcs_sel_pce_f_l;
            #{save}
            #{select}
            obs_e <= obs_d;
            obs_m <= obs_e;
            retire_pa <= obs_m;
          end
        SV
      end
    end
  end
end

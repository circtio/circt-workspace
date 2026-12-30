# frozen_string_literal: true

require_relative 'physical/dram'

module SparcT1
  module Fabric
    # In these controllers Sun specifies X for unselected bus payloads,
    # invalid command encodings and out-of-range FIFO states. Match the
    # reference's --x-assign 0, reserving wildcard positions in *patterns*.
    # Check the pinned file and each original line before specialization.
    INVALID = {
      'jbi_dbg_ctl_qctl.v' => [144],
      'jbi_min_parse.v' => [544, 903],
      'jbi_min_rq_issue.v' => [214, 316, 345, 388],
      'jbi_min_rq_rhq_ctl.v' => [223, 243],
      'jbi_min_rq_tag.v' => [172],
      'jbi_min_wdq_ctl.v' => [433, 529, 749, 876],
      'jbi_demux_4to16.v' => [49],
      'jbi_j_pack_out_gen.v' => [89, 90],
      'jbi_jid_to_yid_pool.v' => [285],
      'jbi_mout.h' => [36, 37, 61, 77, 92],
      'jbi_pktout_ctlr.h' => [37],
      'jbi_pktout_mux.v' => [372],
      'jbi_sct_out_queues.h' => [66, 74],
      'jbi_sctrdq.v' => [84],
      'jbi_timer.v' => [60],
      'jbi_ncio_makq_ctl.v' => [164],
      'jbi_ncio_mrqq_ctl.v' => [225, 275],
      'jbi_ncio_prqq_ctl.v' => [237, 326, 498],
      'jbi_ncio_prtq_ctl.v' => [271],
      'jbi_ssi_sif.v' => [298, 384, 542, 754, 756, 791, 793],
      'jbi_ssi_ucbif.v' => [254],
      'c2i_sctrl.v' => [260],
      'iobdg_1r1w_rf32.v' => [204],
      'iobdg_1r1w_rf4.v' => [115]
    }.freeze
    MASKS = { 'x' => "1'b?", 'T_X' => "4'b????", 'TT_X' => "2'b??", 'LRQ_X' => "3'b???" }.freeze
    module_function

    # The chip8 release deliberately leaves production scan chains open.
    # Apply these values only where the specific pin has no driver.
    OPEN_SCAN = %w[
      ff_jbi_sc0_1.int_scanout ff_jbi_sc0_2.int_scanout ff_jbi_sc1_1.int_scanout ff_jbi_sc1_2.int_scanout
      ff_jbi_sc2_1.int_scanout ff_jbi_sc2_2.int_scanout ff_jbi_sc3_1.int_scanout ff_jbi_sc3_2.int_scanout
      ff_dram_sc_bank0.so ff_dram_sc_bank1.so ff_dram_sc_bank2.so ff_dram_sc_bank3.so
      sc_2_3_dbg_rptr.int_scanout sc_0_1_dbg_rptr.int_scanout sctag_arbdecdp.so dram_mem.si jbi.jbusr_jbi_si
      ctu_bottom_rptr2.int_scanout ctu_bottom_rptr.int_scanout ctu_top_rptr2.int_scanout ctu_top_rptr.int_scanout
      bw_clk_cl_iobdg_cmp.si bw_clk_cl_iobdg_jbus.si bw_clk_cl_jbi_cmp.si bw_clk_cl_jbi_jbus.si
      bw_r_dcm.so_0 bw_r_dcm.so_1 ccx_arb_atomq.scan_out ccx_arbctl.scan_out cluster_header_sync.si
      cpx_buf_pt.so cpx_datacx2_ff.so cpx_dp0.scan_in cpx_dp2.scan_in cpx_dp4.scan_in cpx_dp6.scan_in
      cpx_dp_halfarray.scan_out cpx_dp_maca_l.scan_out cpx_dp_maca_r.scan_out cpx_dp_macb_l.scan_out
      cpx_dp_macb_r.scan_out cpx_dp_macc_l.scan_out cpx_dp_macc_r.scan_out cpx_io_grant_ff.so
      dcm_panel_pair.so dram.cpu_cluster_si dram.dram_cluster_si dram.dram_so dram.jbus_cluster_si
      dram.long_chain_so_0 dram.short_chain_so_0 dram_mem.so io_cpx_reqdata_ff.scan_out iobdg.iob_scanout
      iobdg.long_chain_so_0 iobdg.short_chain_so_0 iobdg_1r1w_rf16x160.si_r iobdg_1r1w_rf16x160.si_w
      jbi.MT_long_chain_so_0 jbi.MT_short_chain_so_0 jbi.jbi_ddr3_scanout18 jbi.jbi_jbusr_se
      jbi.jbi_jbusr_so jbi_1r1w_16x160.si_r jbi_1r1w_16x160.si_w pcx_buf_pt.so pcx_buf_pt1.so
      pcx_data_px2.so pcx_dp0.scan_in pcx_dp1.scan_in pcx_dp2.scan_in pcx_dp3.scan_in pcx_dp4.scan_in
      pcx_dp_array02.scan_out pcx_dp_array134.scan_out pcx_dp_maca_l.scan_out pcx_dp_maca_r.scan_out
      pcx_dp_macb_l.scan_out pcx_dp_macb_r.scan_out pcx_dp_macc_l.scan_out pcx_dp_macc_r.scan_out
      scbuf_evict.so scbuf_fbd.so scbuf_rdmard.so scdata_ctr_io.so scdata_efuse_hdr.so
      scdata_periph_io.so sctag.sctag_scbuf_scanout sctag_arbaddrdp.so sctag_arbctl.so sctag_arbdatadp.so
      sctag_csr.so sctag_csr_ctl.so sctag_dbgdp.so sctag_decc_ctl.so sctag_deccdp.so sctag_dir_ctl.so
      sctag_dir_in.so sctag_dir_out.so sctag_dirrep.so sctag_dirvec_dp.so sctag_evicttag_dp.so
      sctag_fbctl.so sctag_iqctl.so sctag_iqdp.so sctag_mbctl.so sctag_mbist.so sctag_oqctl.so
      sctag_oqdp.so sctag_rdmatctl.so sctag_retdp.so sctag_scbufrep.so sctag_snpctl.so sctag_snpdp.so
      sctag_tagctl.so sctag_tagdp.so sctag_tagdp_ctl.so sctag_tagl_dp.so sctag_ua_dp.so sctag_vd_dp.so
      sctag_vuad_ctl.so sctag_vuad_dpm.so sctag_vuaddp_ctl.so sctag_wbctl.so
    ].freeze

    def bindings = OPEN_SCAN.to_h { |pin| [pin, 0] }

    def prepare(path, text, record, profile:)
      file = File.basename(path)
      case file
      when 'bw_clk_cl_scdata_cmp.v', 'bw_clk_cl_ccx_cmp.v'
        text = duplicate_clock(text, record)
      when 'ccx.v', 'scdata.v'
        type = file.delete_suffix('.v')
        text = ports(text, type, 'clock_disagree', 'output clock_disagree;')
        text = replace(text, /^[ \t]*bw_clk_cl_#{type}_cmp\s+\w+\s*\(/, '\0.clock_disagree(clock_disagree), ')
        record.call(:clock, 'Observe both parallel local clocks')
      when 'dram.v', 'dramctl.v', 'dram_dctl.v', 'dram_que.v'
        text = dram_queue(text, file.delete_suffix('.v'), record)
      when 'iop.v'
        text = observations(text, record)
      end
      return text if profile == :reference

      case file
      when 'ccx_arbctl.v', 'dram_mem.v'
        pin, count = (file == 'ccx_arbctl.v') ? ['scan_out', 8] : ['so', 4]
        sites = /^[ \t]*\.#{pin}\s*\(#{pin}\)/
        raise "Unexpected #{file} scan drivers" unless text.scan(sites).size == count

        # Each unstitched leaf has no scan driver. Driving the same net
        # from all of them is legal in Verilog, but not in FIRRTL.
        text = text.gsub(sites, "    .#{pin}()")
        record.call(:scan, "Open #{count} unstitched parallel #{pin} connections")
      when /\Acpx_dp[0246]\.v\z/
        text = replace(text, /^endmodule\b/, "assign scan_out[2] = 1'b0;\nassign scan_out[5] = 1'b0;\nendmodule")
        record.call(:scan, 'Define unused CPX scan lanes 2 and 5')
      when 'sctag_arbdecdp.v'
        reserved = /assign\s+fbf_inst_px2\[`L2_RSVD\]\s*=\s*1'b0\s*;/
        raise 'Expected duplicate RSVD drivers' unless text.scan(reserved).size == 2

        text = text.sub(reserved, '')
        record.call(:reserved, 'Coalesce identical zero assignments to fbf_inst_px2[L2_RSVD]')
      end
      case path
      when 'lib/u1/u1.behV' then u1(text, record)
      when %r{/iop/(?:jbi|iobdg)/} then ios(file, text, record)
      else text
      end
    end

    def replace(text, pattern, replacement)
      raise "Expected a single chip8 site #{pattern.inspect}" unless text.scan(pattern).one?

      text.sub(pattern, replacement)
    end

    def ports(text, type, ports, declarations)
      replace(text, /(^[ \t]*module\s+#{type}\s*\()(.*?\)\s*;)/m, "\\1#{ports}, \\2\n#{declarations}")
    end

    # slam_init.v samples all four real queue pointers to release the
    # accelerated reset sequence. Keep the queue internals inside the DUT.
    def dram_queue(text, name, record)
      port = 'physical_dram_queue_empty'
      text = ports(text, name, "fast_boot, #{port}", "input fast_boot; output #{port};")
      record.call(:observe, 'Export the chip8 reset predicate for DRAM initialization')
      case name
      when 'dram_que'
        text = Physical::Dram.prepare(text, record)
        replace(text, /^endmodule\b/, "assign #{port} = (que_pos == 5'he);\nendmodule")
      when 'dram'
        text = replace(text, /^dramctl\s+dramctl0\s*\(/, "wire [1:0] channels_empty;\n\\0.fast_boot(fast_boot), .#{port}(channels_empty[0]), ")
        text = replace(text, /^dramctl\s+dramctl1\s*\(/, "\\0.fast_boot(fast_boot), .#{port}(channels_empty[1]), ")
        replace(text, /^endmodule\b/, "assign #{port} = &channels_empty;\nendmodule")
      else
        child = name == 'dramctl' ? 'dram_dctl' : 'dram_que'
        replace(text, /^#{child}\s+#{child}\s*\(/, "\\0.fast_boot(fast_boot), .#{port}(#{port}), ")
      end
    end

    def observations(text, record)
      text = ports(text, 'OpenSPARCT1', 'fast_boot, retire_valid, retire_strand, retire_pc, retire_pa, clock_disagree, dram_read, dram_write, dram_address', <<~SV)
        input fast_boot;
        output [7:0] retire_valid;
        output [15:0] retire_strand;
        output [383:0] retire_pc;
        output [319:0] retire_pa;
        output [4:0] clock_disagree;
        output [3:0] dram_read, dram_write;
        output [159:0] dram_address;
      SV
      8.times do |i|
        text = replace(text, /\bsparc\s+sparc#{i}\s*\(/, <<~SV)
          \\0.fast_boot(fast_boot), .retire_valid(retire_valid[#{i}]),
          .retire_strand(retire_strand[#{2 * i + 1}:#{2 * i}]), .retire_pc(retire_pc[#{48 * i + 47}:#{48 * i}]),
          .retire_pa(retire_pa[#{40 * i + 39}:#{40 * i}]),
        SV
      end
      text = replace(text, /\bccx\s+ccx\s*\(/, '\0.clock_disagree(clock_disagree[4]), ')
      4.times do |i|
        text = replace(text, /\bscdata\s+scdata#{i}\s*\(/, "\\0.clock_disagree(clock_disagree[#{i}]), ")
      end
      %w[dram02 dram13].each do |instance|
        text = replace(text, /\bdram\s+#{instance}\s*\(/, '\0.fast_boot(fast_boot), ')
      end
      requests = 4.times.map do |i|
        src = "sctag#{i}_dram#{i.even? ? '02' : '13'}"
        <<~SV
          assign dram_read[#{i}] = #{src}_rd_req;
          assign dram_write[#{i}] = #{src}_wr_req;
          assign dram_address[#{40 * i + 39}:#{40 * i}] = {#{src}_addr, 5'b0};
        SV
      end.join
      text = replace(text, /^endmodule\b/, requests + 'endmodule')
      record.call(:observe, 'Report every L2 request requiring external DRAM')
      record.call(:observe, 'Pack eight retirement traces and five duplicate clock checks, expose +fast_boot')
      text
    end

    def duplicate_clock(text, record)
      name = text[/^\s*module\s+(\w+)/, 1]
      text = ports(text, name, 'clock_disagree', <<~SV)
        output clock_disagree;
        wire secondary_rclk;
      SV
      text = replace(text, /^endmodule\b/, "assign clock_disagree = rclk ^ secondary_rclk;\nendmodule")
      record.call(:clock, 'Use the primary cluster clock, check the parallel driver at the chip boundary')
      replace(text, /(Iseconadry\s*\(\s*\.rclk\s*\()rclk\b/, '\1secondary_rclk')
    end

    def ios(file, text, record)
      if (lines = INVALID[file])
        source = text.lines
        lines.each do |line|
          before = source.fetch(line - 1)
          after = before.gsub(/'[bh][xX_]+\b/) { |value| value.tr('xX', '00') }
          raise "Unexpected placeholder at #{file}:#{line}" if before == after

          source[line - 1] = after
        end
        record.call(:invalid, "Resolve invalid I/O payloads as zero at #{lines.join(', ')}")
        text = source.join
      end
      return text unless text.match?(/\bcasex\b/)

      result = text.gsub(/^[ \t]*\{[^\n{}]*\}\s*:/) do |item|
        item.gsub(/\b(?:x|T_X|TT_X|LRQ_X)\b/, MASKS)
      end
      record.call(:mask, 'Keep JBus casex wildcard constants as masks in case items') if text != result
      result
    end

    # q_data | q_set implements Sun's dual-control cell only when at least
    # one asynchronous control is held inactive for the life of the cell.
    # Check both levels of use in the pinned simulation sources.
    def check_async!(sources)
      usage = Hash.new(0)
      types = 'bw_u1_soffasr_2x|ctu_clksel_async_synchronizer'
      sources.each do |file, text|
        next unless text.match?(/#{types}/)

        code = text.gsub(%r{//[^\n]*|/\*.*?\*/}m, '')
        code.scan(/^\s*(#{types})\s+\w+(?:\s*\[[^\]]+\])?\s*\((.*?)\);/m) do |type, args|
          pins = args.scan(/\.(r_l|s_l|arst_l|aset_l)\s*\((.*?)\)/m).to_h.transform_values(&:strip)
          if type == 'ctu_clksel_async_synchronizer'
            usage[[pins['arst_l'], pins['aset_l']]] += 1
          elsif file.end_with?('/ctu_lib.v') && pins == { 'r_l' => 'arst_l', 's_l' => 'aset_l' }
            usage[:forwarded] += 1
          elsif pins.key?('r_l') && pins['s_l'] == "1'b1"
            usage[:clear_only] += 1
          else
            raise "Unsupported asynchronous control pair in #{file}"
          end
        end
      end
      expected = { clear_only: 536, forwarded: 3, ['io_pwron_rst_l', "1'b1"] => 3, ["1'b1", 'io_pwron_rst_l'] => 1 }
      raise "Unverified asynchronous cell connections #{usage.inspect}" unless usage == expected

      true
    end

    def u1(text, record)
      inactive = /default: z = 1'bx;/
      raise 'Unexpected U1 inversion mux defaults' unless text.scan(inactive).size == 2

      text = text.gsub(inactive, "default: z = 1'b0;")
      record.call(:invalid, 'Unselected or conflicting U1 inverted mux outputs resolve to zero')
      # These scalar U1 gates are Verilog primitives in the simulation
      # library. Moore needs the equivalent continuous assignments.
      gates = /^[ \t]*(buf|nand|nor|not)\s*\(([\w ,]+)\)\s*;/
      raise 'Unexpected U1 gate set' unless text.scan(gates).size == 30

      text = text.gsub(gates) do
        op = Regexp.last_match(1)
        out, *args = Regexp.last_match(2).split(',').map(&:strip)
        expression = args.join(op == 'nor' ? ' | ' : ' & ')
        "    assign #{out} = #{op == 'buf' ? '' : '~'}(#{expression});"
      end
      record.call(:gate, 'Expand the 30 ideal scalar gates as boolean expressions')
      text = text.gsub(/always @ \(\s*(?:ck or sd(?: or se)?|rclk or en_l or tm_l)\s*\)/, 'always_latch')
      record.call(:latch, 'Declare the scan lockups and low-phase enable latch')

      # In chip8 each user ties either r_l or s_l inactive, including
      # u_bypclk_sync (preset) and the global reset repeaters (clear).
      # Independent async clear and preset registers preserve both choices.
      text = replace(text, /(module zsoffasr_prim\b.*?)(  reg q;.*?)(  assign so = q \| ~se;)/m, <<~'SV')
        \1  reg q_data, q_set;
          wire so;
          // The extra preset term is inactive on a clear-only cell, even before its first clock.
          initial q_set = 1'b0;
          always @(posedge ck or negedge r_l)
            if (!r_l) q_data <= 1'b0;
            else q_data <= se ? sd : d;
          always @(posedge ck or negedge s_l)
            if (!s_l) q_set <= 1'b1;
            else q_set <= 1'b0;
          assign q = q_data | q_set;
        \3
      SV
      record.call(:async, 'Separate asynchronous clear and preset for single-control chip8 users')
      text
    end
  end
end

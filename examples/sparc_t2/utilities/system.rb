# frozen_string_literal: true

module SparcT2
  # Elaborate Sun's FPGA file list in a private archive. Keep the reference
  # in Verilog-2005 and expose the same signals as ordinary ports for Slang.
  module System
    TOP = 't2'
    COUNT = 2755
    REQUIRED = %w[spc ccx spc2wbm pku pku_pck_ctl exu fgu lsu mmu].freeze
    module_function

    def stage(root)
      files = SparcT2.sources(root)
      files.each do |name|
        path = File.join(root, name)
        text = File.binread(path)
        adapt(text, File.basename(name))
        File.binwrite(path, text)
      end
      File.open(File.join(root, 'root.sv'), 'w') do |file|
        file.puts '`timescale 1ns/1ps'
        files.each { |name| file.puts %(`include "#{name}") }
      end
      dirs = %w[. libs design/fpga/opencores design/fpga/rtl]
      { include_dirs: dirs.map { |dir| File.expand_path(dir, root) },
        defines: { 'FPGA' => 1, 'LIB' => 1, 'INITLATZERO' => 1 } }
    end

    def build_args(rtl, _dir)
      ['-DSYNTHESIS', rtl]
    end

    def monitor(text, name, width, signal)
      raise "Missing #{name}" unless text.sub!(/(module\s+#{name}\s*\()([^;]+;)/) do
        "#{Regexp.last_match(1)}monitor, #{Regexp.last_match(2)}\n output [#{width - 1}:0] monitor;\n"
      end
      text.sub!('endmodule', "assign monitor = #{signal};\nendmodule")
    end

    def adapt(text, name)
      # Slang treats "context" as a keyword. Primitive gates here are
      # single-output, zero-delay connections in the FPGA model.
      text.gsub!(/\bcontext\b/, 'mmu_context') if name == 'mmu_asi_ctl.v'
      text.gsub!(/^([ \t]*)(buf|not|or)\s*\(([^,\n]+),\s*([^\n;]+)\);/) do
        indent, gate, output, inputs = Regexp.last_match.captures
        "#{indent}assign #{output} = #{gate == 'not' ? '~' : ''}#{inputs.tr(',', '|')};"
      end
      if name == 'cl_rtl_ext.v'
        # Preserve the wildcard in a one-hot mux selector before applying
        # the two-state policy to unknown *data* and disabled scan values.
        text.gsub!(/(\d+'b)x([01]+):/, '\10\2, \11\2:')
        text.gsub!('casex ( sel )', 'case ( sel )')
      end
      text.gsub!(/(\d+'[bh])[xX]+\b/, '\10')
      case name
      when 't2.v'
        text.replace(SparcT2.board(text, monitors: true))
        text.sub!('endmodule', "assign scan_out = 0;\nendmodule")
      when 'spc.v'
        monitor(text, 'spc', 8, 'pku_pick_p')
      when 'spc2wbm.v'
        monitor(text, 'spc2wbm', 3, 'spc2wbm_thread')
        text.gsub!(/^([ \t]*)\$display\([^;]*\);/, '\1begin end')
      when 'spu.v'
        # This FPGA stub only passes through the ASI ring.
        text.sub!(/^   always @\(l2clk\)$/, '   always_comb')
      when 'spc_lb_ctl.v'
        %w[frl1clk l1clk_pm1].each { |pin| text.sub!("wire #{pin};", "wire #{pin} = 0;") }
      when 'ifu_cmu_lsi_ctl.v'
        text.gsub!('.out(out)', '.out()') # unused spare cells
      when 'n2_clk_ccx_cmp_cust.v', 'n2_clk_spc_cmp_cust.v'
        text.sub!('assign #1 l2clk', 'assign l2clk')
      when 'clkgen_ccx_cmp.v', 'clkgen_spc_cmp.v'
        # Physical clock-tree replicas have identical functional outputs.
        text.gsub!(/(n2_clk_\w+_cmp_cust\s+(?:xleft|xtop)\s*\(\s*\.l2clk\s*\()l2clk\)/, '\1)')
      when 'cl_rtl_ext.v', 'cl_sc1.v'
        latches(text)
      when 'ccx_arc_ctl.v', 'n2_l2d_sp_512kb_cust.v'
        text.gsub!(/always @ *\(l2clk or stop or pce or pce_ov *\)/, 'always_latch')
        if name == 'n2_l2d_sp_512kb_cust.v'
          # sel0 and sel1 are complements. Whenever alatch_in selects
          # div_clk, final_mux is selecting gclk. Feed it directly to
          # remove the apparent feedback path through the divider latch.
          branch = /(cl_sc1_aomux2_1x alatch_in \([^;]*?\.in1 \( )div_clk( \))/
          raise 'Missing clock bypass' unless text.sub!(branch, '\1gclk\2')
        end
      else
        memory(text, name)
      end
    end

    # Keep both latch phases explicit. The two-state backend already starts
    # latches at zero. Remove duplicate initial procedural drivers only here.
    def latches(text)
      text.gsub!(/module\s+(scm_msff_lat|tisram_msff|new_dlata|cl_sc1_[ab]latch_4x)\s*\(.*?endmodule/m) do |cell|
        cell.gsub!(/initial\s+[msq](\[SIZE-1:0\])?\s*=[^;]+;/, '')
        cell.gsub!(/always @\(l1clk or (d or si or siclk|siclk or soclk or d or si or se)\)/, 'always_latch')
        if cell.include?('tisram_msff')
          cell.sub!(/assign so\[SIZE-1:0\]\s*=\s*s\[SIZE-1:0\];/, "assign so[SIZE-1:0] = {SIZE{1'b0}};")
        elsif cell.include?('cl_sc1_alatch_4x')
          # Its only instantiation is in the cluster divider. Both scan
          # clocks and se are tied low, so the scan-only master never opens.
          cell.sub!(/if \(siclk\)\s+l1 <= si;/, "l1 = 1'b0;")
        end
        cell
      end
    end

    def memory(text, name)
      case name
      when 'n2_tlb_tl_64x59_cust.v'
        # Loop-local priority flag is only read during the search.
        text.gsub!(/(always @\(ram_rwl[^\n]+ or tlb_rd_flopped\)\s*begin)/, '\1 done=0;')
      when 'n2_dva_dp_32x32_cust.v'
        text.sub!(/always @\(clk or vbit\)\s+begin\s+if \(clk\)/, 'always @(posedge clk) begin')
      when 'n2_dca_sp_9kb_cust.v'
        text.sub!(/initial begin\s+red_reg_d_bl.{1,420}?end\s+always @\(red_reg_clk_ or red_data or red_enable\)/m,
                  'always_latch')
        text.sub!(/always @\(l1clk\)(?= begin\s+if \(~l1clk\) begin\s+local_dout)/, 'always_latch')
      when 'n2_irf_mp_128x72_cust.v'
        register_file(text)
      when /\An2_com_dp_/
        text.gsub!(/^\s*local_dout = \d+'b0;/, '')
        # Read controls are held for the high phase. Sun schedules the
        # data update after the rising edge (<=). A combinational latch
        # here would bypass the following register in the same cycle.
        text.gsub!('always @(rclk or rd_en or wr_en or rd_adr or wr_adr)', 'always @(posedge rclk)')
      when 'n2_stb_cm_64x45_cust.v'
        text.gsub!(/always @ *\(clk or write_vld or rw_addr or camwr_data or cam_vld\)/, 'always @(posedge clk)')
        text.gsub!('if (clk & write_vld) begin', 'if (write_vld) begin')
        # Keep the CAM's address and mask aligned with the store data.
        text.gsub!('always @(clk or read_vld or rw_addr or write_vld)', 'always @(posedge clk)')
      when 'n2_icd_sp_16p5kb_cust.v'
        icache(text)
      end
    end

    # The read address is held during the high phase. The write-control
    # flop changes on the rising edge, so its old address can briefly
    # indicate a false conflict. Keep Sun's three transparent reads and
    # present the settled values to the next stage as the array closes.
    def register_file(text)
      read = /always @\(clk or rd_en_p0 or rd_en_p1 or rd_en_p2 or thr_rs1[^)]*\)(.*?)(?=always @\(negedge clk\))/m
      changed = text.sub!(read) do
        body = Regexp.last_match(1).gsub('rd_data_p', 'open_data_p')
        <<~SV
          reg [71:0] open_data_p0, open_data_p1, open_data_p2;
          always_latch#{body}
          always @(negedge clk) begin
            rd_data_p0 <= open_data_p0;
            rd_data_p1 <= open_data_p1;
            rd_data_p2 <= open_data_p2;
          end
        SV
      end
      raise 'Unexpected T2 register-file read ports' unless changed
    end

    # The fill data can change during the high phase. Hold the final data,
    # row and write enable through the falling edge, then commit once. Both
    # repair shifters contain out-of-range selects in unreachable branches.
    def icache(text)
      text.sub!('always @(l1clk_fuse or red_arst_ff or red_wen_ff)', 'always_latch')
      text.gsub!(/^\s*local_dout = \{(144|136) \{1'b0\}\};/, '')
      writes = 0
      text.gsub!(/module\s+n2_icd_(lft|rgt)_sb_array\s*\(.*?endmodule/m) do |cell|
        side = Regexp.last_match(1)
        width = side == 'lft' ? 144 : 136
        cell.sub!("always @(reg_en_#{side}[1:0] or reg_d_#{side} or din)",
                  "wire [#{width + 7}:0] padded_din = {8'b0,din,8'b0};\n" \
                  "always @(reg_en_#{side} or reg_d_#{side} or padded_din)")
        cell.gsub!('wr_data[n] = din[n];', 'wr_data[n] = padded_din[n+8];')
        cell.gsub!('wr_data[n] = din[(n - 8)];', 'wr_data[n] = padded_din[n];')
        write = /always @\(l1clk or wr_data\[[^)]+\) begin\s+if .*?mem\[adr_ac_h\] <= wr_data\[\d+:0\];\s+end\s+end/m
        if cell.sub!(write, <<~SV.chomp)
          reg fill_en;
          reg [5:0] fill_addr;
          reg [#{width - 1}:0] fill_data;
          always_latch if (l1clk) begin
            fill_en <= ~quaden_f_l & (~wr_word_en_ac_l[1] | ~wr_word_en_ac_l[0]) & vnw_ary;
            fill_addr <= adr_ac_h;
            fill_data <= wr_data;
          end
          always @(negedge l1clk) if (fill_en) mem[fill_addr] <= fill_data;
        SV
          writes += 1
        end
        cell.sub!(/always @\(l1clk or adr_ac_h\[[^)]+\)/, 'always_latch')
        cell
      end
      raise 'Expected both instruction-cache write ports' unless writes == 2
    end
  end
end

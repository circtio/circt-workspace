# frozen_string_literal: true

require_relative 'buffer_ports'

module SparcT1
  module Processor
    # Physical memories in Sun's simulation library use event lists and
    # procedural updates to model access phases. Express the same interface and
    # phases as synthesizable memory ports. The reference retains Sun's events.
    module Memories
      SENSE_LATCHES = {
        'bw_r_rf16x32.v' => [288, 'high', 'vbit_sa'],
        'bw_r_idct.v' => [311, 'low', 'rdtag_sa_y'],
        'bw_r_icd.v' => [664, 'low', 'fetdata_sa and topdata_sa']
      }.freeze

      # Sun comments out memory sensitivity in these AUTOSENSE lists.
      # The I-cache invalidates reads on a write. The directory and TLB
      # compare tags in separate CAM transactions between writes.
      ASYNC_READS = {
        'bw_r_idct.v' => [284..285, 'ictag_ary'],
        'bw_r_icd.v' => [627..628, 'icdata_ary'],
        'bw_r_tlb.v' => [1519..1521, 'tte_tag_ram'],
        'bw_r_dcm.v' => [384..385, 'addr_array']
      }.freeze

      module_function

      def prepare(file, text, record)
        if ASYNC_READS.key?(file)
          range, memory = ASYNC_READS.fetch(file)
          record.call(:memory, "Lines #{range}: include #{memory} in the asynchronous read sensitivity list")
          text = splice(text, range, %r{always\s*@\s*\(\s*/\*AUTOSENSE\*/ /\*memory or\*/}, "   always @*\n")
        end
        if SENSE_LATCHES.key?(file)
          line, phase, name = SENSE_LATCHES.fetch(file)
          record.call(:latch, "Line #{line}: declare #{name} as a transparent-#{phase} sense latch")
          return splice(text, line..line, /^\s*always @ \(.*clk or /, "   always_latch\n")
        end

        case file
        when 'bw_r_irf.v'
          integer_reads(text, record)
        when 'bw_r_dcm.v'
          directory_panel(text, record)
        when 'bw_rf_16x65.v', 'bw_rf_16x81.v'
          jbi_array(text, record, width: file.end_with?('x65.v') ? 65 : 81)
        when 'bw_r_rf16x128d.v'
          record.call(:memory, 'Lines 84..220: decode the 16 one-hot word lines, retaining scan hold and registered access')
          record.call(:invalid_result, 'Lines 113..137, 192..209: no write for illegal word lines, zero data on no line or read/write collision')
          record.call(:monitor, 'Keep X-only read and write pointer checks in the independent reference')
          splice(text, 84..220, /always @\(.*rd_wl_d1/, BufferPorts.one_hot_array(cam: false))
        when 'bw_r_cm16x40.v', 'bw_r_cm16x40b.v'
          phase_two = file.end_with?('40b.v')
          range = phase_two ? (112..350) : (105..373)
          first = phase_two ? /`ifdef DEFINE_0IN/ : /always\s+@\(.*adr_w_d1/
          lookup = phase_two ? 'falling-edge compare, rising-edge transfer' : 'first-phase compare'
          record.call(:memory, "Lines #{range}: preserve 16 one-hot rows and the #{lookup} of both tag and index")
          record.call(:invalid_result, "Line #{phase_two ? 295 : 318}: zero read data on a same-row read/write conflict")
          record.call(:monitor, "Lines #{range}: leave illegal multiple-word-line diagnostics in the reference. Skip writes and hold data on invalid selects")
          record.call(:invalid_result, 'Lines 120..212: mask tag and index results on a simultaneous same-row write') unless phase_two
          ports = BufferPorts.one_hot_array(cam: true) + BufferPorts.lookup(phase_two: phase_two)
          splice(text, range, first, ports)
        when 'bw_r_tlb.v'
          # rst_tri_en_lat changes on each clock transition. Hold its
          # sampled value through the phase, including changes to scan.
          record.call(:memory, 'Lines 1338..1341: sample the TLB CAM inhibit on both edges and hold between edges')
          text = splice(text, 1338..1341, /^reg rst_tri_en_lat;/, <<~VERILOG)
            reg rst_tri_en_hi, rst_tri_en_lo;
            always @(posedge clk) rst_tri_en_hi <= rst_tri_en;
            always @(negedge clk) rst_tri_en_lo <= rst_tri_en;
            wire rst_tri_en_lat = clk ? rst_tri_en_hi : rst_tri_en_lo;
          VERILOG
          # rw_disable prevents writes while async_reset is asserted. The
          # separate release-time clear can never clear an intervening write.
          record.call(:reset, 'Lines 1626..1650: combine the asynchronous valid clear with the falling-edge TLB updates')
          text = splice(text, 1644..1650, /always\s+@ \(async_reset\)/, '')
          splice(text, 1626..1626, /always @ \(negedge clk\)/, <<~VERILOG)
            always @(negedge clk or posedge async_reset)
              if (async_reset) tlb_entry_vld <= 64'b0; else
          VERILOG
        when 'bw_r_dcd.v'
          data_cache(text, record)
        when 'bw_r_rf32x152b.v'
          record.call(:monitor, 'Lines 246..283: retain X address checks in the independent data queue reference')
          record.call(:invalid_result, 'Lines 235..239: hold the last data queue output across invalid reset transitions until a new read')
          text = splice(text, 246..283, /always @ \(posedge clk\)/, '')
          splice(text, 235..239, /always @ \( ~reset_l \)/, '')
        when 'bw_r_rf32x80.v'
          record.call(:memory, 'Lines 470..543: latch trap stack controls during low clock, commit at rising clock or high-phase reset release')
          splice(text, 470..543, /always @ \( negedge reset_l\)/, trap_stack_ports)
        when 'bw_r_rf16x160.v'
          record.call(:memory, 'Lines 537..679: sample the 16x160 queue write on wr_clk with the original scan hold and byte/word masks')
          record.call(:invalid_result, 'Lines 569..583: simultaneous read and write returns zero only in conflicting enabled bits')
          record.call(:monitor, 'Lines 547..557, 617..635, 640..650: leave X-only queue diagnostics in the reference')
          splice(text, 537..679, /always @\(.*byte_wen_d1/, queue_ports)
        else
          text
        end
      end

      def splice(text, range, first, replacement)
        lines = text.lines
        unless lines.fetch(range.first - 1).match?(first) && range.last <= lines.length
          raise ArgumentError, "Missing Sun memory logic at lines #{range}"
        end

        padding = [range.size - replacement.count("\n"), 0].max
        lines[(range.first - 1)..(range.last - 1)] = [replacement + "\n" * padding]
        lines.join
      end
      private_class_method :splice

      # Sun samples each operand on the falling edge. The following rising
      # edge invalidates it via NBA *after* the bypass flops consume it.
      # Hold the sample through that edge. A combinational clk mux would
      # feed zero to those flops and allow late enables to change the read.
      def integer_reads(text, record)
        lines = text.lines
        { 2323 => 2343, 2346 => 2361, 2364 => 2383, 2386 => 2405 }.each do |first, last|
          unless lines[first - 1].strip == 'always @ ( clk ) begin' &&
                 lines[first].match?(/\A\s*if \(clk\) irf_byp_rs(?:1|2|3|3h)_data_d(?:\[71:0\])? <= \{72\{1'bx\}\};\s*\z/) &&
                 lines[first + 1].strip == 'else begin' && lines[last - 1].strip == 'end'
            raise ArgumentError, "Unreviewed integer read at bw_r_irf.v:#{first}"
          end
          lines[first - 1] = "   always @(negedge clk) begin\n"
          lines[first] = lines[first + 1] = lines[last - 1] = "\n"
          record.call(:memory, "Lines #{first}..#{last}: capture on falling edge and hold through rising-edge sampling in place of high-phase X")
        end
        lines.join
      end
      private_class_method :integer_reads

      # The directory keeps an image for ph1 CAM compares. A write changes
      # just the addressed valid bit in ph2. All 64 invalidations happen in
      # parallel using Sun's hit comparators and their eight group masks.
      def directory_panel(text, record)
        record.call(:memory, 'Lines 372..377, 744..818: combine the CAM valid clear, reset and falling-edge directory write')
        record.call(:monitor, 'Lines 770..782, 800..809: keep illegal read/CAM versus write checks in the reference')
        text = splice(text, 372..377, /always\s+@\(posedge rclk\)/, <<~VERILOG)
          reg cam_out;
          wire clear_valid = !rst_l | (rst_warm & ~(rst_tri_en | rst_tri_en_d1));
          always @(posedge rclk)
            valid_bit <= clear_valid ? 64'b0 : cam_out ? valid_bit & ~reset_valid : valid;
        VERILOG
        text = splice(text, 744..752, /if\( !rst_l .*rst_warm/, '')
        splice(text, 763..818, /always @\(negedge rclk\)/, <<~VERILOG)
          always @(negedge rclk or posedge clear_valid) begin
            if (clear_valid)
              valid <= 64'b0;
            else if (wr_en_d & ~rst_tri_en)
              valid[rw_addr_d] <= wr_data[0];
            else if (cam_out)
              valid <= valid_bit & ~reset_valid;
          end

          always @(negedge rclk) begin
            if (wr_en_d & ~rst_tri_en) begin
              rd_data <= {wr_data[32:3], wr_data[1:0]};
              parity[rw_addr_d] <= wr_data[1];
              addr_array[rw_addr_d] <= wr_data[32:3];
            end else if (rd_en_d & ~rst_tri_en)
              rd_data <= {addr_array[rw_addr_d], parity[rw_addr_d], valid_bit[rw_addr_d]};
          end
        VERILOG
      end
      private_class_method :directory_panel

      # The JBI scan chain has distinct read and write clocks, plus a
      # lockup latch across the two sides. Sun's low-phase read masters
      # close on the rising edge. Their address and enable cannot change
      # during the following high phase, and writes do not retrigger Sun's
      # read block. Sample those masters on the edge so downstream flops
      # still see the previous packet before the high output latch opens.
      # Write address, enable and data are stable for the write-low phase.
      def jbi_array(text, record, width:)
        if width == 65
          latches = [131, 142, 159, 170, 185, 206, 227, 355, 361, 377]
          ports, collision, margin = 249..268, 271..348, 390..408
        else
          latches = [130, 141, 158, 169, 184, 205, 226, 347, 353, 369]
          ports, collision, margin = 244..263, 266..341, 382..397
        end
        record.call(:latch, "Lines #{latches.join(', ')}: declare the JBI master, output and scan latches")
        record.call(:memory, "Lines #{ports}: write on the falling edge and read the master latches on the rising edge. Disabled reads yield all ones")
        record.call(:invalid_result, "Line #{ports.last - 3}: an unknown read enable is outside the two-state JBI interface")
        record.call(:invalid_result, "Line #{width == 65 ? 279 : 272}: a cross-clock address collision has no defined read result")
        record.call(:monitor, "Lines #{collision}, #{margin}: keep same-address collision and margin timing checks in the independent reference")
        latches.each do |line|
          text = splice(text, line..line, /^always @\(.*clk.*\) begin/, "always_latch begin\n")
        end
        [collision, margin].each do |range|
          text = splice(text, range, %r{^// synopsys translate_off}, '')
        end
        splice(text, ports, /always @\(wr_ssclk or wr_a_ff/, <<~VERILOG)
          always @(negedge wr_ssclk)
            if (!wr_enable_l)
              memarray[wr_a_ff] <= di_ff;
          always @(posedge rd_ssclk)
            array_out <= (csn_rd_ff_inst_mdata | scan_en) ? {#{width}{1'b1}} : memarray[rd_a_ff_inst_mdata];
        VERILOG
      end
      private_class_method :jbi_array

      # The array sees the same command when reset_l rises in high clock
      # as it would have seen at the last posedge, not new input pins.
      def trap_stack_ports
        <<~VERILOG
          reg [4:0] read_row, write_row;
          reg read_enable, write_enable;
          reg [79:0] write_word, nibble_mask;
          always_latch if (!clk) begin
            read_row <= sehold_rd_adr;
            write_row <= sehold_wr_adr;
            read_enable <= sehold_rd_en;
            write_enable <= sehold_wr_en;
            write_word <= sehold_din;
            nibble_mask <= write_mask;
          end
          wire row_clk = clk & reset_l;
          wire write_access = write_enable & ~rst_tri_en;
          always @(posedge row_clk)
            if (write_access)
              tsa_mem[write_row] <= (tsa_mem[write_row] & ~nibble_mask) | (write_word & nibble_mask);
          always @(posedge row_clk or negedge reset_l) begin
            if (!reset_l) local_dout <= 80'b0;
            else if (read_enable)
              local_dout <= write_access && read_row == write_row ? 80'b0 : tsa_mem[read_row];
          end
        VERILOG
      end
      private_class_method :trap_stack_ports

      # The original high-phase one-hot decode is used only on the falling
      # edge, qualified by the registered reader and writer. Preserve that
      # phase with a row-address latch instead of 128 inferred write ports.
      def data_cache(text, record)
        record.call(:memory, 'Lines 285..327, 595..629: one latched data cache address and a falling-edge read and masked write per way')
        text = splice(text, 285..297, /always @ \(clk or dcache_rwaddr_m/, <<~VERILOG)
          reg [6:0] dcache_row;
          always_latch if (clk) dcache_row <= dcache_rwaddr_m[10:4];
        VERILOG
        text = splice(text, 315..327, /always @ \(negedge clk\)/, <<~VERILOG)
          always @(negedge clk) if (dcache_rvld_m) begin
            temp_w0a_reg <= w0[dcache_row];
            temp_w1a_reg <= w1[dcache_row];
            temp_w2a_reg <= w2[dcache_row];
            temp_w3a_reg <= w3[dcache_row];
          end
        VERILOG
        writes = 4.times.map do |way|
          <<~VERILOG
            if (dcache_wvld_m & dcache_wr_rway_m[#{way}])
              w#{way}[dcache_row] <= (w#{way}[dcache_row] & way_mask_inv) | (dcache_wdata_m & way_mask);
          VERILOG
        end.join
        splice(text, 595..629, /for \(j=0;j<128/, writes)
      end
      private_class_method :data_cache

      # In the simulation RTL changing the registered write pins updates the
      # selected SRAM row immediately. Feed the D side of those flops to a
      # single clocked write port so the operation takes the same edge.
      def queue_ports
        byte_mask = ->(name) { 19.downto(0).map { |i| "{8{#{name}[#{i}]}}" }.join(",\n    ") }
        <<~VERILOG
          wire [3:0] queue_row = sehold ? wrptr_d1 : wr_adr;
          wire [159:0] queue_data = sehold ? wrdata_d1 : din;
          wire [3:0] queue_words = sehold ? word_wen_d1 : word_wen;
          wire [19:0] queue_bytes = sehold ? byte_wen_d1 : byte_wen;
          wire [159:0] write_mask = {40{queue_words}} & {
            #{byte_mask.call('queue_bytes')}};
          wire [159:0] conflict_mask = {40{word_wen_d1}} & {
            #{byte_mask.call('byte_wen_d1')}};
          always @(posedge wr_clk)
            if (reset_l && !rst_tri_en && (sehold ? wr_en_d1 : wr_en))
              inq_ary[queue_row] <= (queue_data & write_mask) | (inq_ary[queue_row] & ~write_mask);

          wire conflict = wr_en_d1 && !rst_tri_en && rdptr_d1 == wrptr_d1;
          always_latch begin
            if (!reset_l) dout <= 160'b0;
            else if (ren_d1)
              dout <= inq_ary[rdptr_d1] & ~(conflict ? conflict_mask : 160'b0);
          end
        VERILOG
      end
      private_class_method :queue_ports
    end
  end
end

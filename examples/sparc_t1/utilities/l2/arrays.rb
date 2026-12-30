# frozen_string_literal: true

module SparcT1
  module L2
    module Arrays
      extend self

      def bindings
        %w[bw_r_l2t.so bw_r_l2t_subbank.sin bw_r_l2t_subbank.sout bw_r_l2d_32k.so bw_r_rf32x108.so]
          .to_h { |pin| [pin, 0] }
      end

      def prepare(path, text, record, profile: :raised)
        return reference(path, text, record) if profile == :reference

        case path
        when 'design/sys/iop/srams/rtl/bw_r_rf32x108.v'
          record.call(:memory, 'Lines 242..346: sample VUAD writes on rclk and retain disabled reads')
          record.call(:invalid_result, 'Lines 267..275: same-row collisions invalidate only the selected interleaved bits')
          record.call(:monitor, 'Lines 251..260 and 305..328: retain X-only pointer checks in the reference')
          splice(text, 242..346, /always .*rdptr_d1/, vuad_ports)
        when 'design/sys/iop/srams/rtl/bw_r_l2d_32k.v'
          data_array(text, record)
        when 'design/sys/iop/srams/rtl/bw_r_l2t.v'
          tag_array(text, record)
        else
          text
        end
      end

      private

      # In two-state Verilator, "if (enable == 1'bx)" becomes "if (!enable)"
      # and aborts on valid idle cycles. Use case equality only for those
      # diagnostics, preserving every access, timing and one-hot check.
      def reference(path, text, record)
        positions = case path
                    when 'design/sys/iop/srams/rtl/bw_r_rf32x108.v' then [253, 307, 321]
                    when 'design/sys/iop/srams/rtl/bw_r_l2d_32k.v' then [221, 241]
                    when 'design/sys/iop/srams/rtl/bw_r_l2t.v' then [889, 904, 943]
                    else return text
                    end
        lines = text.lines
        positions.each do |number|
          unless lines.fetch(number - 1).sub!(/==(?=\s*\d+'bx\b)/, '===')
            raise ArgumentError, "unexpected Sun L2 X monitor #{path}:#{number}"
          end
          record.call(:monitor, "Line #{number}: use case equality so Verilator does not flag zero as X")
        end
        lines.join
      end

      # Retain source line numbers following each local replacement.
      def splice(text, range, start, replacement)
        lines = text.lines
        unless lines.fetch(range.first - 1).match?(start) && replacement.count("\n") <= range.size
          raise ArgumentError, "unexpected Sun L2 memory source at lines #{range}"
        end

        lines[(range.first - 1)..(range.last - 1)] = [replacement + "\n" * (range.size - replacement.count("\n"))]
        lines.join
      end

      def vuad_ports
        <<~SV
          wire [4:0] write_row = sehold ? wrptr_d1 : wr_adr;
          wire [3:0] lanes = sehold ? word_wen_d1 : word_wen;
          wire [107:0] mask = {27{lanes}};
          wire [107:0] write_data = sehold ? wrdata_d1 : din;
          always @(posedge rclk)
            if (reset_l && !rst_tri_en && (sehold ? wr_en_d1 : wr_en))
              inq_ary[write_row] <= (write_data & mask) | (inq_ary[write_row] & ~mask);

          // The Sun read sensitivity list samples the inhibit via its dummy flop.
          wire conflict = wr_en_d1 && !rst_tri_en_d1 && rdptr_d1 == wrptr_d1;
          always_latch begin
            if (!reset_l) dout <= 108'b0;
            else if (ren_d1)
              dout <= inq_ary[rdptr_d1] & ~(conflict ? {27{word_wen_d1}} : 108'b0);
          end
        SV
      end

      def data_array(text, record)
        record.call(:memory, 'Lines 215..302: use the D inputs of the access flops for both masked 156-bit SRAM writes')
        record.call(:monitor, 'Lines 218..248: retain X-only address and write checks in the reference')
        record.call(:invalid_result, 'Line 309: drive zero in the first, invalid cycle of a two-cycle data read')
        record.call(:latch, 'Lines 335..430: retain both transparent fuse phases, sharing the duplicated master reset')
        text = splice(text, 215..302, /always .*acc_en_d1/, data_ports)
        text = splice(text, 309..309, /156'bX/, text.lines.fetch(308).sub("156'bX", "156'b0"))
        text = splice(text, 335..338, /always .*fuse_clk1/, "   always_latch begin\n")
        text = splice(text, 387..404, /always .*fuse_clk2/, "   always_latch begin\n")
        text.gsub(/([ms]_red_reg\d)\[8:0\] = /, '\1 <= ')
      end

      def data_ports
        <<~SV
          wire [155:0] write_mask = {{39{word_en_sehold[3]}}, {39{word_en_sehold[2]}},
                                     {39{word_en_sehold[1]}}, {39{word_en_sehold[0]}}};
          wire [155:0] old_data = way_sel_sehold[0] ? way0_decc[set_sehold] : way1_decc[set_sehold];
          wire [155:0] merged = (old_data & ~write_mask) | (~decc_in_l & write_mask);
          always @(posedge rclk) begin
            if (col_offset && wr_en_sehold && way_sel_sehold[0]) way0_decc[set_sehold] <= merged;
            if (col_offset && wr_en_sehold && way_sel_sehold[1]) way1_decc[set_sehold] <= merged;
          end
          always_comb begin
            if (acc_en_d1 && !wr_en_d1)
              decc_out_tmp = way_sel_d1[0] ? way0_decc[set_d1] : way1_decc[set_d1];
            else decc_out_tmp = 156'b0;
          end
        SV
      end

      def tag_array(text, record)
        record.call(:monitor, 'Lines 125..151, 887..912 and 940..951: keep one-hot and X checks in reference RTL')
        record.call(:reset, 'Lines 774..811: retain writes on reset release as well as rising fuse clocks')
        record.call(:memory, 'Lines 884..969: keep falling-edge tag writes, precharge and clocked lookup outputs')
        record.call(:invalid_result, 'Lines 913..916: simultaneous tag read and write returns the precharged zero')
        text = splice(text, 125..151, /ifdef.*INNO_MUXEX/, '')
        text = splice(text, 774..811, /posedge fclk1 or arst_l/, tag_fuses)
        splice(text, 884..969, /always\s+.*index_d1/, <<~SV)
          always_comb begin
            temp_tag_way0 = rden_d1 && !wren_d1 ? way0[index_d1] : 28'b0;
            temp_tag_way1 = rden_d1 && !wren_d1 ? way1[index_d1] : 28'b0;
          end
          always @(negedge rclk) begin
            if (wren_d1 && !rst_tri_en && way_d1 == 2'b01) way0[index_d1] <= ~wd_b_l;
            if (wren_d1 && !rst_tri_en && way_d1 == 2'b10) way1[index_d1] <= ~wd_b_l;
          end
        SV
      end

      # Sun's "posedge fclk1 or arst_l" writes on *both* reset release and
      # fuse-clock rises. An async clear alone would drop the former event.
      def tag_fuses
        code = +<<~SV
          reg [12:0] release_write;
          always @(posedge arst_l)
            release_write <= gbl_red_wr_en ? {red_reg, gbl_red_reg_d, gbl_red_reg_en} : 13'b0;
        SV
        8.times do |i|
          key = i < 4 ? 8 + i : i
          bits = i % 4 < 2 ? 8 : 9
          name = "rid_subbank#{i / 4}_reg#{i % 4}"
          code << <<~SV
            reg [#{bits}:0] fuse#{i};
            always @(posedge fclk1 or negedge arst_l) if (!arst_l) fuse#{i} <= 0;
              else if (gbl_red_wr_en && red_reg == 4'd#{key}) fuse#{i} <= {1'b1, gbl_red_reg_d[#{bits - 3}:0], gbl_red_reg_en};
            always_comb #{name} = fuse#{i}[#{bits}] ? fuse#{i}[#{bits - 1}:0] : (arst_l && release_write[12:9] == 4'd#{key}) ? release_write[#{bits - 1}:0] : #{bits}'b0;
          SV
        end
        code
      end
    end
  end
end

# frozen_string_literal: true

module SparcT1
  module Processor
    # The L2 miss data array and tag CAMs use one-hot read and write selects.
    # Their event-driven bodies see the input registers *after* posedge rclk.
    # Use those same registers' D-side values at the memory edge. Q still
    # implements scan hold and drives the phase-one CAM lookup.
    module BufferPorts
      module_function

      def one_hot_array(cam:)
        width, memory, reset, write, read, data, wen, ren = if cam
          [40, 'mb_cam_data', 'rst_l', 'adr_w', 'adr_r', 'din', 'write_en', 'read_en']
        else
          [128, 'inq_ary', 'reset_l', 'wr_wl', 'rd_wl', 'wrdata', 'wr_en', 'read_en']
        end
        held_write, held_read = cam ? %w[mb_wen_d1 mb_ren_d1] : %w[wr_en_d1 ren_d1]
        absent = cam ? "40'hff_ffff_ffff" : "128'b0"
        <<~VERILOG
          wire [15:0] write_lines = sehold ? #{write}_d1 : #{write};
          wire [15:0] read_lines = sehold ? #{read}_d1 : #{read};
          wire [#{width - 1}:0] write_payload = sehold ? #{data}_d1 : din;
          wire writing = (sehold ? #{held_write} : #{wen}) && !rst_tri_en;
          wire reading = sehold ? #{held_read} : #{ren};
          wire [3:0] write_row = #{index('write_lines')};
          wire [3:0] read_row = #{index('read_lines')};
          wire selected_write = |write_lines && !(|(write_lines & (write_lines - 16'd1)));
          wire selected_read = |read_lines && !(|(read_lines & (read_lines - 16'd1)));

          always @(posedge rclk)
            if (#{reset} && writing && selected_write)
              #{memory}[write_row] <= write_payload;

          always @(posedge rclk or negedge #{reset}) begin
            if (!#{reset}) dout <= #{width}'b0;
            else if (reading) begin
              if (rst_tri_en) dout <= {#{width}{1'b1}};
              else if (!read_lines) dout <= #{absent};
              else if (writing && read_lines == write_lines) dout <= #{width}'b0;
              else if (selected_read) dout <= #{memory}[read_row];
            end
          end
        VERILOG
      end

      def index(lines)
        masks = %w[ff00 f0f0 cccc aaaa]
        '{' + masks.map { |mask| "|(#{lines} & 16'h#{mask})" }.join(', ') + '}'
      end
      private_class_method :index

      def lookup(phase_two:)
        key = phase_two ? 'key' : 'key_d1'
        comparisons = (0...16).map do |i|
          <<~VERILOG
            assign tag_hits[#{i}] = mb_cam_data[#{i}][39:8] == #{key}[39:8];
            assign index_hits[#{i}] = mb_cam_data[#{i}][17:8] == #{key}[17:8];
          VERILOG
        end.join
        <<~VERILOG
          wire [15:0] tag_hits, index_hits;
          #{comparisons}
          #{phase_two ? registered_lookup : immediate_lookup}
        VERILOG
      end

      def immediate_lookup
        <<~VERILOG
          wire [15:0] compare_enable = {16{rst_l && lookup_en_d1}} & ~(adr_w_d1 & {16{mb_wen_d1}});
          assign match_p = compare_enable & tag_hits;
          assign match_idx_p = compare_enable & index_hits;
        VERILOG
      end
      private_class_method :immediate_lookup

      # Match outputs transfer through the original posedge output registers.
      # Release during low clock is itself a lookup event in Sun's model.
      def registered_lookup
        <<~VERILOG
          wire lookup_phase = ~rclk & rst_l;
          always @(posedge lookup_phase or negedge rst_l) begin
            if (!rst_l) begin
              match_p <= 16'b0;
              match_idx_p <= 16'b0;
            end else begin
              match_p <= lookup_en ? tag_hits : 16'b0;
              match_idx_p <= lookup_en ? index_hits : 16'b0;
            end
          end
        VERILOG
      end
      private_class_method :registered_lookup
    end
  end
end

# frozen_string_literal: true

module SparcT1
  module Physical
    module Analog
      EFA = {
        'physical_efa_word0' => 'input [31:0]', 'physical_efa_ack' => 'input',
        'physical_efa_request' => 'output', 'physical_efa_valid' => 'output'
      }.freeze
      RNG = { 'physical_rng_step' => 'input' }.freeze
      module_function

      def prepare(name, text, record, profile)
        case name
        when 'bw_r_efa'
          record.call(:efuse, 'Expose the fuse image first row and a 45 ns read-valid handshake. No margin sensing')
          fuses(text, profile)
        when 'bw_rng'
          record.call(:rng, 'Sample the low bit of the seed-2 Verilog simulation RNG every 500 ns')
          rng(text)
        when 'efc'
          record.call(:efuse, 'Route the read delay and image pins through the eFuse controller')
          Physical.connect(Physical.ports(text, name, EFA), 'bw_r_efa', 'u_efa', EFA)
        when 'ctu'
          record.call(:rng, 'Route the analog random sampler step through the CTU')
          Physical.connect(Physical.ports(text, name, RNG), 'bw_rng', 'u_rng', RNG)
        when 'iop'
          record.call(:analog, 'Expose eFuse image and latency handshake and random sampler timing')
          text = Physical.ports(text, 'OpenSPARCT1', EFA.merge(RNG))
          text = Physical.connect(text, 'efc', 'efc', EFA)
          Physical.connect(text, 'ctu', 'ctu', RNG)
        else
          text
        end
      end

      def fuses(text, profile)
        text = Physical.ports(text, 'bw_r_efa', EFA)
        if profile == :reference
          # Keep Sun's independent delayed read and one-bit programming model.
          # The image in cmp_top has exactly one nonzero word. Allow an
          # explicit +efuse_data_file to exercise the original loader too.
          text = Physical.replace(text, /for \(i=0;i<=63;i=i\+1\) begin.*?\bend\b/m) do |init|
            "#{init}\n      efuse_array[0] = physical_efa_word0;"
          end
          text = Physical.replace(text, /^endmodule\b/, "#{handshake}\nendmodule")
          return text
        end

        # Request launch is on the gated l1clk. A wall-time acknowledge
        # preserves read latency across clock changes and power-down. Data
        # is sampled before any simultaneous one-way programming update.
        Physical.replace(text, %r{//\*\* Parameters and define \*\*//.*?(?=^endmodule)}m, <<~SV)
          wire l1clk = clk & ~sbc_efa_power_down;
          reg [2047:0] programmed = 2048'b0;
          reg [31:0] read_word;
          reg [31:0] held_data;
          wire [31:0] factory = sbc_efa_word_addr == 0 ? physical_efa_word0 : 32'b0;
          wire [31:0] row = programmed[{sbc_efa_word_addr, 5'b0} +: 32] | factory;
          #{handshake}
          always @(posedge l1clk) begin
            if (pi_efa_prog_en & pwr_ok & por_n)
              programmed[{sbc_efa_word_addr, sbc_efa_bit_addr}] <= 1'b1;
            if (sbc_efa_read_en & ~reading)
              read_word <= row;
          end
          always_latch begin
            if (!por_n)
              held_data <= 32'b0;
            else if (physical_efa_valid)
              held_data <= sbc_efa_sup_det_rd ? 32'h0000000f : read_word;
          end
          assign efa_sbc_data = held_data;
          assign so = se & si;

        SV
      end

      def handshake
        <<~SV
          reg reading;
          reg request;
          always @(posedge l1clk or negedge por_n) begin
            if (!por_n) begin
              request <= 1'b0;
              reading <= 1'b0;
            end else begin
              if (sbc_efa_read_en & ~reading)
                request <= ~request;
              reading <= sbc_efa_read_en;
            end
          end
          assign physical_efa_request = request;
          assign physical_efa_valid = por_n & pwr_ok & sbc_efa_read_en &
            (sbc_efa_sup_det_rd | (reading & (physical_efa_ack == request)));
        SV
      end

      def rng(text)
        text = Physical.ports(text, 'bw_rng', RNG)
        # The result of $random(seed) is ANDed with one bit in bw_rng.
        # Reproduce that bit of the IEEE 1364 LCG and its signed conversion,
        # including rounding at the lower edge of a 2**23 interval.
        Physical.replace(text, %r{//synopsys translate_off.*?//synopsys translate_on}m, <<~SV)
          reg [31:0] seed = 32'd2;
          reg rng_clk = 1'b0;
          reg rng_data = 1'b0;
          wire [31:0] next_seed = seed * 32'd69069 + 32'd1;
          wire sample = next_seed[23] ^ (~next_seed[31] & ~|next_seed[22:9]);
          always @(posedge physical_rng_step) begin
            seed <= next_seed;
            rng_clk <= ~rng_clk;
            rng_data <= sample & rst_l;
          end
        SV
      end
    end
  end
end

// A fill can arrive after l1clk rises. Capture both words in each way
// and make sure a later masked write leaves the other three ways intact.
module fill_tb;
`ifdef RIGHT_HALF
  localparam WIDTH = 16;
  wire [4:0] reg_d_rgt = 0;
  wire [1:0] reg_en_rgt = 0;
`else
  localparam WIDTH = 17;
  wire [4:0] reg_d_lft = 0;
  wire [1:0] reg_en_lft = 0;
`endif
  reg l1clk = 0;
  reg [5:0] adr_ac_h = 6'd17;
  wire [5:0] adr_ac_l = ~adr_ac_h;
  wire vnw_ary = 1, rd_en_a_l = 0, quaden_f_l = 0;
  reg [1:0] wr_word_en_ac_l = 3, rd_worden_ac_l = 2;
  reg [3:0] wr_waysel0_ac_l = 15, wr_waysel1_ac_l = 15;
  reg [WIDTH-1:0] din0_a = 0, din1_a = 0;
  wire [WIDTH-1:0] ref_out [0:3], ruby_out [0:3];
  reg [WIDTH-1:0] expected [0:3][0:1];
  integer way, word, i;

  `ORIGINAL ref_mem(.dout_wy0_bc(ref_out[0]), .dout_wy1_bc(ref_out[1]),
                    .dout_wy2_bc(ref_out[2]), .dout_wy3_bc(ref_out[3]), .*);
  ruby_array translated(.dout_wy0_bc(ruby_out[0]), .dout_wy1_bc(ruby_out[1]),
                        .dout_wy2_bc(ruby_out[2]), .dout_wy3_bc(ruby_out[3]), .*);

  initial begin
    for (way = 0; way < 4; way = way + 1) begin
      wr_word_en_ac_l = 0;
      wr_waysel0_ac_l = ~(4'b1 << way);
      wr_waysel1_ac_l = wr_waysel0_ac_l;
      din0_a = 0;
      din1_a = 0;
      #2 l1clk = 1;
      #2 din0_a = (1 << (WIDTH-1)) | (16'h3210 + way);
      din1_a = 16'h5430 + way;
      expected[way][0] = din0_a;
      expected[way][1] = din1_a;
      #2 l1clk = 0;
      #2 wr_word_en_ac_l = 3;
      for (word = 0; word < 2; word = word + 1) begin
        rd_worden_ac_l = word ? 1 : 2;
        #2 l1clk = 1;
        #2 l1clk = 0;
        #2;
        for (i = 0; i <= way; i = i + 1)
          if (ref_out[i] !== expected[i][word] || ruby_out[i] !== ref_out[i])
            $fatal(1, "way %0d word %0d expected %h reference %h ruby %h",
                   i, word, expected[i][word], ref_out[i], ruby_out[i]);
      end
    end
    $display("Matched late %0d-bit instruction fills in all four ways", WIDTH);
    $finish;
  end
endmodule

# frozen_string_literal: true

require_relative 'support'

RSpec.describe SparcT1::Physical, 'receiver controls' do
  include T1PhysicalSupport

  # Both halves of the receiver use casex with an X default. Keep the real
  # stateful muxes together so the complementary enables and one-hot selects
  # are checked against the four-state source, including during serial shifts.
  %w[dtl hstl].each do |kind|
    it "matches Sun's #{kind.upcase} receiver across all 8192 two-state input patterns" do
      driver = "bw_io_#{kind}_edgelogic"
      bank = kind == 'dtl' ? 'pad_jbus_common' : 'pad_misc'
      files = ["pads/#{bank}/rtl/#{driver}.v", 'pads/pad_jbus_common/rtl/bw_io_dtlhstl_rcv.v']
      extra = if kind == 'dtl'
                '.up_open(code[10]), .down_25(code[11]), .pad_dn25_l(result[10]),'
              else
                '.obsel(code[11:10]), .ckd(code[12]),'
              end
      top = <<~SV
        module Receive(input [12:0] code, input clk, output [10:0] result);
          #{kind == 'hstl' ? "assign result[10] = 1'b0;" : ''}
          #{driver} gates(.clk(clk), .bsr_data_to_core(code[1]), .si(code[2]), .reset_l(code[3]),
            .sel_bypass(code[4]), .bsr_mode(code[5]), .se(code[6]), .por_l(code[7]),
            .data(code[8]), .oe(code[9]), #{extra}
            .pad_clk_en_l(result[0]), .cmsi_clk_en_l(result[1]), .cmsi_l(result[2]), .se_buf(result[3]),
            .pad_up(result[4]), .pad_dn_l(result[5]), .bsr_up(result[6]), .bsr_dn_l(result[7]), .por(result[8]));
          bw_io_dtlhstl_rcv receiver(.pad(code[0]), .ref(1'b0), .clk(clk), .pad_clk_en_l(result[0]),
            .cmsi_clk_en_l(result[1]), .cmsi_l(result[2]), .se_buf(result[3]), .vddo(1'b1), .out(result[9]));
        endmodule
      SV
      cells = sun('common/rtl/swrvr_clib.v')[/^module dff_s\b.*?\bendmodule\b/m]
      source = [cells, *files.map { |path| sun(path) }, top].join("\n")
      source = source.gsub(/\b(?:Receive|dff_s|#{driver}|bw_io_dtlhstl_rcv)\b/) { |name| "sun_#{name}" }
      original = "`begin_keywords \"1364-2005\"\n#{source}\n`end_keywords"
      staged = ["`timescale 1ps/1ps", cells, *files.map { |path| stage(path) }, top].join("\n").gsub(/\bref\b/, 'sun_ref')

      tb = <<~SV
        module tb;
          reg [12:0] code;
          reg clk=0;
          wire [10:0] expected, actual;
          sun_Receive sun(.clk(clk), .code(code), .result(expected));
          Receive dut(.clk(clk), .code(code), .result(actual));
          integer i;
          initial begin
            code=0;
            #10 clk=1; #10 clk=0;
            for (i=0; i<8192; i=i+1) begin
              code=i*6557;
              #5;
              if ((^expected === 1'bx) || expected[0] === expected[1] || actual !== expected)
                $fatal(1,"before clock code=%h expected=%b actual=%b", code, expected, actual);
              clk=1; #5;
              if ((^expected === 1'bx) || actual !== expected)
                $fatal(1,"after clock code=%h expected=%b actual=%b", code, expected, actual);
              clk=0;
            end
            $display("ok");
          end
        endmodule
      SV
      expect(run_icarus(original, raised_sv('Receive', staged), tb)).to eq("ok\n")
    end
  end
end

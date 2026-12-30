# frozen_string_literal: true

require_relative 'support'

RSpec.describe SparcT1::Physical, 'cell arrays' do
  include T1PhysicalSupport

  it 'preserves bit ordering, scalar fanout, both synchronizer phases and the EFC low latch' do
    files = %w[ctu/common/rtl/ctu_lib.v efc/rtl/efc_lib.v]
    staged = files.map { |file| stage(file) }.join("\n")
    expect(staged.scan(/bw_u1_\w+\s+\w+\s*\[SIZE-1:0\]/)).to be_empty
    tops = %w[ctu_synchronizer ctu_clksel_async_synchronizer ctu_mux21 bw_efc_latch]
    sections = tops.map { |name| /module\s+#{name}\b.*?\bendmodule\b/m }
    original = files.map { |file| stage(file, profile: :reference) }.join("\n")
    original = sections.map { |re| original[re].sub('module ', 'module sun_') }.join("\n")
    adapted = sections.map { |re| staged[re] }.join("\n")
    cells = File.read(File.join(T1PhysicalSupport::SOURCE, 'lib/u1/u1.behV'))
    tb = <<~SV
      module tb;
        reg clk=1, reset_l=1, set_l=1;
        reg [5:0] d;
        wire [5:0] m0, m1, l0, l1, a0, a1, b0, b1;
        integer i;
        sun_ctu_mux21 #(6) sm(.d0(d), .d1(~d), .s(clk), .z(m0));
        ctu_mux21 #(6) dm(.d0(d), .d1(~d), .s(clk), .z(m1));
        sun_bw_efc_latch #(6) sl(.d(m0), .c(clk), .q(l0));
        bw_efc_latch #(6) dl(.d(m1), .c(clk), .q(l1));
        sun_ctu_synchronizer #(6) sa(.presyncdata(l0), .clk(clk), .syncdata(a0));
        ctu_synchronizer #(6) da(.presyncdata(l1), .clk(clk), .syncdata(a1));
        sun_ctu_clksel_async_synchronizer #(6) sb(.presyncdata(a0), .clk(clk),
          .arst_l(reset_l), .aset_l(set_l), .syncdata(b0));
        ctu_clksel_async_synchronizer #(6) db(.presyncdata(a1), .clk(clk),
          .arst_l(reset_l), .aset_l(set_l), .syncdata(b1));
        initial begin
          for (i=0; i<64; i=i+1) begin
            d=i;
            reset_l=(i!=1);
            set_l=(i!=34);
            #10 clk=~clk;
            #10;
            if ({m0,l0,a0,b0} !== {m1,l1,a1,b1}) $fatal(1,"cell array mismatch %d",i);
          end
          $display("ok");
        end
      endmodule
    SV
    expect(run_icarus(cells, original, adapted, tb)).to eq("ok\n")
  end
end

# frozen_string_literal: true

require_relative 'support'

RSpec.describe SparcT1::Physical, 'eFuse and ancillary analog cells' do
  include T1PhysicalSupport

  it 'matches Sun fuse reads at 45 ns, holding data, power-down, supply detection and one-way programming' do
    path = 'srams/rtl/bw_r_efa.v'
    original = sun(path).sub('module bw_r_efa', 'module sun_efa')
    inputs = <<~SV
      .vpp(1'b1), .pi_efa_prog_en(prog_en), .sbc_efa_read_en(read_en), .sbc_efa_word_addr(word_index),
      .sbc_efa_bit_addr(bit_index), .sbc_efa_margin0_rd(1'b0), .sbc_efa_margin1_rd(1'b0),
      .pwr_ok(ok), .por_n(por_n), .sbc_efa_sup_det_rd(supply_test), .sbc_efa_power_down(power_down),
      .si(1'b0), .se(1'b0), .vddo(1'b1), .clk(clk)
    SV
    tb = <<~SV
      module tb;
        reg [31:0] first;
        reg [5:0] word_index=0;
        reg [4:0] bit_index=0;
        reg por_n=1, ok=0, clk=0, read_en=0, prog_en=0, power_down=0, supply_test=0, ack=0;
        wire [31:0] actual, expected;
        wire req, valid;
        sun_efa orig(.efa_sbc_data(expected), #{inputs});
        bw_r_efa dut(.physical_efa_word0(first), .physical_efa_ack(ack),
            .physical_efa_request(req), .physical_efa_valid(valid), .efa_sbc_data(actual), #{inputs});

        always @(req) ack <= #45000 req;
        task tick;
          begin
            #2500 clk=1;
            #2500 clk=0;
          end
        endtask

        task check_read(input [5:0] index, input [31:0] value);
          begin
            word_index=index;
            read_en=1;
            repeat (9) tick();
            #2499;
            if (valid !== 0) $fatal(1,"early eFuse data");
            #2;
            if (valid !== 1 || expected !== value || actual !== expected)
              $fatal(1,"row %d expected %h Sun %h raised %h valid=%b",index,value,expected,actual,valid);
            #2499 read_en=0;
            tick();
            if (actual !== expected || actual !== value) $fatal(1,"data must hold");
          end
        endtask

        initial begin
          if (!$value$plusargs("word0=%h",first)) $fatal(1,"missing row0");
          #1 por_n=0; tick();
          if (actual !== 0 || actual !== expected) $fatal(1,"reset");
          por_n=1;
          ok=1;
          check_read(0, first);
          check_read(1, 0);
          prog_en=1;
          word_index=63;
          bit_index=0; tick();
          bit_index=31; tick();
          bit_index=30; ok=0; tick();
          ok=1; power_down=1; tick();
          prog_en=0; power_down=0;
          check_read(63, 32'h80000001);
          check_read(0, first);
          supply_test=1; read_en=1; tick();
          if (actual[3:0] !== expected[3:0] || actual[3:0] !== 4'hf)
            $fatal(1,"supply detect");
          $display("ok");
          $finish;
        end
      endmodule
    SV
    raised = raised_sv('bw_r_efa', stage(path))
    { 'default' => 'e60000ff', 'core7' => 'f6000080' }.each do |image, word0|
      data = File.join(T1PhysicalSupport::SOURCE, "verif/diag/efuse/#{image}.dat")
      expect(File.readlines(data, chomp: true).last(64)).to eq([word0] + Array.new(63, '00000000'))
      args = ["+efuse_data_file=#{data}", "+word0=#{word0}"]
      [stage(path, profile: :reference), raised].each do |rtl|
        expect(run_icarus(original, rtl, tb, args: args)).to include("\nok\n")
      end
    end
  end

  it 'samples the same data bit and reset as Sun’s seeded Verilog random source at each 500 ns transition' do
    path = 'analog/bw_rng/rtl/bw_rng.v'
    original = sun(path).sub('module bw_rng', 'module sun_rng')
    tb = <<~SV
      module tb;
        integer i;
        reg tick=0, reset_l=1;
        wire c0, d0, c1, d1;
        sun_rng orig(.rst_l(reset_l), .rng_clk(c0), .rng_data(d0));
        bw_rng dut(.rst_l(reset_l), .rng_clk(c1), .rng_data(d1), .physical_rng_step(tick));
        initial begin
          #1;
          for (i=0; i<65536; i=i+1) begin
            reset_l=(i%257)!=0;
            #499999 tick=1;
            #1 tick=0;
            if ({c0,d0} !== {c1,d1}) $fatal(1,"RNG mismatch at %d Sun %b%b raised %b%b",i,c0,d0,c1,d1);
          end
          $display("ok");
          $finish;
        end
      endmodule
    SV
    expect(run_icarus(original, raised_sv('bw_rng', stage(path)), tb)).to start_with("ok\n")
  end
end

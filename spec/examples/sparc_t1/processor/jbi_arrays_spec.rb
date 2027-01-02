# frozen_string_literal: true

require 'spec_helper'
require_relative 'parity'

RSpec.describe 'OpenSPARC T1 JBI clock-crossing arrays', timeout: 120 do
  include SparcT1::ProcessorParity

  # A plain Icarus comparison can miss a race here. In Verilator a
  # combinational feedback latch can open before the consumer's posedge
  # flop samples its input. Exercise it with the real generated circuit.
  it 'captures the previous packet when the new read disables the array or changes row', :slow, timeout: 240 do
    arrays = %w[bw_rf_16x65 bw_rf_16x81]
    paths = arrays.map { |name| "design/sys/iop/srams/rtl/#{name}.v" }
    bench = <<~VERILOG
      reg rd=0, wr=0, csn_rd=1, csn_wr=1, accept=0;
      reg [3:0] rd_a=0, wr_a=0;
      reg [80:0] data=0;
      wire [64:0] q65;
      wire [80:0] q81;
      reg [145:0] packet;
      bw_rf_16x65 #(1,1,1) low(.rd_clk(rd), .wr_clk(wr), .csn_rd(csn_rd), .csn_wr(csn_wr),
        .hold(1'b0), .testmux_sel(1'b0), .scan_en(1'b0), .margin(5'b10101),
        .rd_a(rd_a), .wr_a(wr_a), .di(data[64:0]), .si(1'b0), .so(), .do(q65), .listen_out());
      bw_rf_16x81 #(1,1,1) high(.rd_clk(rd), .wr_clk(wr), .csn_rd(csn_rd), .csn_wr(csn_wr),
        .hold(1'b0), .testmux_sel(1'b0), .scan_en(1'b0), .margin(5'b10101),
        .rd_a(rd_a), .wr_a(wr_a), .di(data), .si(1'b0), .so(), .do(q81), .listen_out());
      always @(posedge rd)
        if (accept) packet <= {q81, q65};
      task tick(input read_clk, input write_clk); begin
        #416 rd=read_clk; wr=write_clk;
        #416 rd=0; wr=0; #1;
      end endtask
      initial begin
        tick(1,1);
        csn_wr=0; data=81'h1234508201b9800000830; tick(0,1);
        wr_a=1; data=81'h0fedcba98765432100123; tick(0,1);
        csn_wr=1; tick(0,1);
        csn_rd=0; tick(1,0);
        $display("sample %h %h",q81,q65);
        accept=1; csn_rd=1; rd_a=1; tick(1,0);
        $display("sample %h %h %h",packet,q81,q65);
        accept=0; csn_rd=0; tick(1,1);
        accept=1; rd_a=0; tick(1,1);
        $display("sample %h %h %h",packet,q81,q65);
        // The JBI and MONDO same-clock configurations disable Sun's three
        // cross-clock checks. Read the old word before the falling write.
        csn_wr=0; wr_a=0; data=81'h1a57a; #416 rd=1; wr=1; #100;
        $display("sample %h %h %h",packet,q81,q65);
        #316 rd=0; wr=0; #1;
        $display("sample %h %h %h",packet,q81,q65);
        csn_wr=1; tick(1,1);
        $display("sample %h %h %h",packet,q81,q65);
        $finish;
      end
    VERILOG
    oracle = simulate_source(paths, bench)
    generated = arrays.zip(paths).map do |array, path|
      raise_verilog(array, [path], simulator: :verilator)
    end
    tb = File.join(@directory, 'consumer.sv')
    # The three monitor parameters do not exist in the raised module.
    candidate = bench.gsub(' #(1,1,1)', '').gsub('.do(', '.sun_do(')
    File.write(tb, "module test;\n#{candidate}\nendmodule\n")
    obj = File.join(@directory, 'consumer')
    log, status = Open3.capture2e('verilator', '--binary', '--timing', '--timescale', '1ps/1ps',
                                  '--top-module', 'test', '--Mdir', obj, '-Wno-fatal', '-Wno-UNOPTFLAT',
                                  '--x-initial', '0', '--x-assign', '0', *generated, tb)
    expect(status.success?).to be(true), log
    log, status = Open3.capture2e(File.join(obj, 'Vtest'))
    expect(status.success?).to be(true), log
    expect(log.lines.grep(/^sample /)).to eq(oracle)
  end

  [65, 81].each do |width|
    it "preserves the #{width}-bit interfaces, disabled reads, listen port, bypass and scan chain" do
      top = "bw_rf_16x#{width}"
      compare_sram(top, <<~VERILOG)
        reg rd=0, wr=0, csn_rd=1, csn_wr=1, hold=0, testmux=0, scan=0, si=0;
        reg [3:0] rd_a=0, wr_a=0;
        reg [#{width - 1}:0] data=0;
        wire [#{width - 1}:0] q, listen;
        wire so;
        #{top} dut(.rd_clk(rd), .wr_clk(wr), .csn_rd(csn_rd), .csn_wr(csn_wr),
          .hold(hold), .testmux_sel(testmux), .scan_en(scan), .margin(5'b10101),
          .rd_a(rd_a), .wr_a(wr_a), .di(data), .si(si), .so(so), .do(q), .listen_out(listen));
        task tick(input read_clk, input write_clk); begin
          #10 rd=read_clk; wr=write_clk;
          #10 rd=0; wr=0; #10;
        end endtask
        task check(input [#{width - 1}:0] expected); begin
          if (q !== expected) $fatal(1,"JBI read %h expected %h",q,expected);
          $display("sample %h",q);
        end endtask
        integer i;
        initial begin
          tick(1,1);
          csn_wr=0; wr_a=15; data={1'b1,#{width - 1}'h1234}; tick(0,1);
          wr_a=0; data=#{width}'h123; tick(0,1);
          csn_wr=1; tick(0,1);
          csn_rd=0; rd_a=15; tick(1,0); check({1'b1,#{width - 1}'h1234});
          rd_a=0; tick(1,0); check(#{width}'h123);
          if (listen !== {1'b1,#{width - 1}'h1234}) $fatal(1,"listen latency");
          $display("sample %h",listen);
          hold=1; rd_a=15; tick(1,0); check(#{width}'h123);
          hold=0; csn_rd=1; tick(1,0); check(~#{width}'b0);
          testmux=1; data=#{width}'hfe22; tick(0,1); check(#{width}'hfe22);
          // Prime both halves with ones. Shifting all zeros enables both
          // ports at address zero and trips Sun's collision check.
          testmux=0; data=~#{width}'b0; wr_a=15; rd_a=15;
          tick(1,1); tick(1,1);
          scan=1;
          // Follow one zero across two data paths and both 5-bit controls.
          for(i=0; i<#{2 * width + 12}; i=i+1) begin
            si=(i!=0); tick(1,1);
            if(so !== (i!=#{2 * width + 9})) $fatal(1,"scan bit %d",i);
            $display("sample %b",so);
          end
          $finish;
        end
      VERILOG
    end
  end
end

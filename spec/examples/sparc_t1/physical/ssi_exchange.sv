`timescale 1ps/1ps
module tb;
  reg clk=0, arst_n=1, rst_n=0, req=0, is_read=0, miso=0;
  reg [1:0] size=0;
  reg [27:0] addr=0;
  reg [63:0] wdata=0;
  wire [63:0] rdata;
  wire busy, expired, parity, valid, out_pin, clk_pin;
  SerialBridge dut(.*);
  always #2500 clk=~clk;
  always @(negedge clk)
    if (rst_n && {expired,parity} !== 2'b00) $fatal(1,"JBI timeout or parity failure");

  // The board sends one response bit for every MOSI bit, including idle.
  integer answer;
  always @(posedge clk_pin) if (rst_n) begin
    #1;
    if (^out_pin === 1'bx) $fatal(1,"unknown MOSI");
    $display("MOSI %b",out_pin);
    $fflush();
    if ($fscanf(32'h80000000,"%d",answer)!=1) $fatal(1,"no MISO data");
    miso=answer[0];
  end

  task transfer(input rd, input [1:0] bytes, input [27:0] pa, input [63:0] data);
    begin
      @(negedge clk);
      req=1; is_read=rd; size=bytes; addr=pa; wdata=rd ? 0 : data;
      while (busy!==0) @(negedge clk);
      @(negedge clk); req=0;
      if (rd) begin
        while (valid!==1) @(negedge clk);
        if (rdata!==data) $fatal(1,"expected %h, received %h",data,rdata);
      end else while (busy!==0) @(negedge clk);
    end
  endtask

  initial begin
    #1 arst_n=0;
    repeat (5) @(negedge clk);
    arst_n=1;
    repeat (8) @(negedge clk);
    rst_n=1;
    repeat (4) @(negedge clk);
    transfer(1,3,28'h120,64'ha0a1a2a3a4a5a6a7);
    transfer(1,2,28'h124,64'ha4a5a6a7a4a5a6a7);
    transfer(0,0,28'h123,64'h000000ab00000000);
    transfer(1,1,28'h122,64'ha2aba2aba2aba2ab);
    transfer(1,0,28'h123,64'habababababababab);
    $display("ok");
    $finish;
  end
  initial #100000000 $fatal(1,"No SSI response");
endmodule

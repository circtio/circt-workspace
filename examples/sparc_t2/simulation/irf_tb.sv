// A read of %g5 can follow a write of %g5 by the same strand. The write
// control flop still names the previous access when the read clock rises.
module irf_tb;
  reg clk = 0;
  reg [1:0] tid = 0;
  reg [1:0] write_port = 0;
  reg [71:0] value = 0;
  wire [71:0] ref0, ref1, ref2, ruby0, ruby1, ruby2;
  integer i;

`define IRF_INPUTS \
    .clk(clk), .tcu_array_wr_inhibit(1'b0), .a_rd_tid(tid), \
    .a_rd_en_p0(1'b1), .a_rd_en_p1(1'b1), .a_rd_en_p2(1'b1), \
    .a_rd_addr_p0(5'd5), .a_rd_addr_p1(5'd5), .a_rd_addr_p2(5'd5), \
    .a_wr_en_p0(write_port[0]), .a_wr_tid_p0(tid), .a_wr_addr_p0(5'd5), .a_wr_data_p0(value), \
    .a_wr_en_p1(write_port[1]), .a_wr_tid_p1(tid), .a_wr_addr_p1(5'd5), .a_wr_data_p1(value), \
    .a_save_tid(2'b0), .a_save_global_tid(2'b0), .a_save_global_addr(2'b0), \
    .a_save_even_addr(2'b0), .a_save_odd_addr(2'b0), .a_save_local_addr(3'b0), \
    .a_save_global_en(1'b0), .a_save_even_en(1'b0), .a_save_odd_en(1'b0), .a_save_local_en(1'b0), \
    .a_restore_tid(2'b0), .a_restore_global_tid(2'b0), .a_restore_global_addr(2'b0), \
    .a_restore_even_addr(2'b0), .a_restore_odd_addr(2'b0), .a_restore_local_addr(3'b0), \
    .a_restore_global_en(1'b0), .a_restore_even_en(1'b0), .a_restore_odd_en(1'b0), .a_restore_local_en(1'b0)

  `ORIGINAL sun(`IRF_INPUTS, .a_rd_data_p0(ref0), .a_rd_data_p1(ref1), .a_rd_data_p2(ref2));
  ruby_array dut(`IRF_INPUTS, .a_rd_data_p0(ruby0), .a_rd_data_p1(ruby1), .a_rd_data_p2(ruby2));

  initial begin
    for (i = 0; i < 4; i = i + 1) begin
      tid = i;
      value = 72'h890000000000000000 | (i << 3);
      #2 clk = 1;
      #1 write_port = i[0] ? 2'b10 : 2'b01;
      #2 clk = 0;
      #2 clk = 1;
      #1 write_port = 0;
      #2 clk = 0;
      #2;
      if ({ref0,ref1,ref2} !== {3{value}} || {ruby0,ruby1,ruby2} !== {ref0,ref1,ref2})
        $fatal(1,"strand %d expected %h reference %h Ruby %h",tid,value,ref1,ruby1);
    end
    $display("Matched T2 register-file reads after writes on both ports");
    $finish;
  end
endmodule

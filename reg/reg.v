`timescale 1ns/1ps

module mymux(input wire in0, input wire in1, input wire sel, output wire out);

assign out = (!sel & in0) | (sel & in1);

endmodule

module mylatch(input wire cmd, input wire d, output wire q);

  mymux mux0(q, d, cmd, q);

endmodule

module myreg(input wire clk, input wire d, output wire q);

  wire q0;

  mylatch l0(~clk, d, q0);
  mylatch l1(clk, q0, q);

endmodule

module testreg ();

reg clk=0, d=0;
wire q;
always clk = #5 ~clk;

myreg r0(clk, d, q);

initial begin
  $dumpfile("dump.vcd");
  $dumpvars;
  #6;
  d = 0; #20;
  d = 1; #20;
  d = 0; #20;
  $finish;
end

endmodule




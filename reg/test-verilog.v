`timescale 1ns/1ps
module t1;

reg [3:0] a=0, b=0;
reg [31:0] cnt=0;

initial begin
	$dumpfile("dump.vcd");
	$dumpvars();
	#100;
	$finish;
end

reg clk=0;
always begin
#5 clk <= ~clk;
end

`define BLOCKSIZE 512

reg [7:0] m[0:`BLOCKSIZE-1];
integer i;
initial for(i=0; i < `BLOCKSIZE; i=i+1) m[i] <= i;
reg mw=0, mr=0, serwr=0;
reg [7:0] mdata=0, serdata=0;
reg [7:0] mout=0;
reg [31:0] maddr=0;
always @ (posedge clk) begin
        if(mw)
                m[maddr] <= mdata;
        mout <= m[maddr];
end
//assign mout = m[maddr];


wire [1:0] c;
assign c = a == 1 ? 1 : 2;
always @(posedge clk) begin

	cnt <= cnt + 1;
	maddr <= cnt;

	if(cnt == 5)
		a <= 1;
	else
		a <= 0;

	if(c == 1)
		b <= 1;
	else
		b <= 0;

	if(cnt < 10) 
		$display("time %d cnt=%d a=%x b=%x c=%x maddr=%x mout=%x", $time, cnt, a, b, c, maddr, mout);

end

endmodule

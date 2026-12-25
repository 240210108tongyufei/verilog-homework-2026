`timescale 1ms/1ms
module DE1_SoC(KEY_N,LEDR,HEX0_N);
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	reg por;
	wire [9:0] q;
	wire clk1;
	wire clk2;
	wire [6:0] seg;

	initial
	begin
		por=1;
		#1 por=0;
	end

	cd4017 u_cd4017(~KEY_N[0],por|q[3],1'b0,,q);
	clk_gen_o u_clk1(8'd50,16'd1000,clk1);
	clk_gen_o u_clk2(8'd50,16'd500,clk2);
	cd4511 u_cd4511(q[1],q[2],1'b0,1'b0,seg[0],seg[1],seg[2],seg[3],seg[4],seg[5],seg[6]);
	assign HEX0_N=~seg;
	assign LEDR={9'b000000000,q[1]?clk1:q[2]?clk2:1'b0};
endmodule
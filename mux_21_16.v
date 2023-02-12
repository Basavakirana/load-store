module mux_21_16	(
			input [15:0] a ,
			input [15:0] b ,
			input sel ,

			output [15:0] out

			) ;

assign out = sel ? b : a ;

endmodule 

//test_bench

/*

module tb;

reg [15:0] a,b;
reg  sel;

wire [15:0] out;

mux_21_16 m2116 (

		.a(a) ,
		.b(b) ,
		.sel(sel) ,
		.out(out) 

		) ;

initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end

initial begin

a = 1 ;
b = 2 ;

sel = 0;#5
sel = 1;#5

$finish;

end

endmodule

*/

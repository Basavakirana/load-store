module mux_41_8 (

		input [7:0] a ,
		input [7:0] b ,
		input [7:0] c ,
		input [7:0] d ,
		input [1:0] sel ,

		output [7:0] out

		) ;

assign out = sel[1] ? ( sel[0] ? d : c ) : (sel[0] ? b : a ) ;

endmodule


//test_bench

/*

module tb;

reg [7:0] a,b,c,d;
reg [1:0] sel;

wire [7:0] out;

mux_41_8 m418 (

		.a(a) ,
		.b(b) ,
		.c(c) ,
		.d(d) ,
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
c = 3 ;
d = 4 ;

sel = 0;#5
sel = 1;#5
sel = 2;#5
sel = 3;#5

$finish;

end

endmodule

*/

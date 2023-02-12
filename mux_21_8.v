module mux_21_8 (

		input [7:0] a    	,
		input [7:0] b    	,
		input       sel  	,

		output [7:0] out 	

		);

assign out = sel ? b : a ;

endmodule


//test_bench

/*

module tb;

reg [7:0] a,b ;
reg sel;

wire [7:0] out ;

mux_21_8 m1 (

		.a(a) ,
		.b(b) ,
		.sel(sel) ,
		.out(out)

		) ;

initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF") ;

end


initial begin

a = 10 ; b = 20 ;
sel = 0 ;#5
sel = 1 ;#5

$finish;

end


endmodule

*/

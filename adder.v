module 		adder 		(

				input [31:0] a 	,
				input [31:0] b 	,

				output [31:0] out

				) ;

assign 		out = a + b 	;


endmodule

//test_bench

/*
 
module adder_tb ;

reg [31:0] a ;
reg [31:0] b ;

wire [31:0] out ;


adder adder_tb_instance 	(

				.a(a) ,
				.b(b) ,
				.out(out)

				) ;


initial begin

$shm_open("wave.shm") ;
$shm_probe ("ACTMF") ;

end


initial begin

a = 10 ; b = 5 ; #5
a = 20 ; b = 7 ; #5
a = 31 ; b = 1 ; #5
a = 55 ; b = 4 ; #5

$finish ;

end


endmodule

*/

module sign_extention_8_32 	(

				input [7:0] in ,

				output [31:0] out

				) ;

assign out = {{24{in[7]}},in} ;

endmodule



///test_bench


/*
module tb;

reg [7:0] in ;
wire [31:0] out ;

sign_extention_8_32 se0(

			.in(in) ,
			.out(out) 

			) ;

initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end

initial begin

in = 8'b 0000_1111 ; #5
in = 8'b 1000_1111 ; #5
$finish;

end


endmodule

*/

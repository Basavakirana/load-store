module sign_extention_14_32 (

				input [13:0] in ,

				output [31:0] out

				) ;

assign out = {{18{in[13]}},in} ;


endmodule

////test_bench

/*module tb;

reg [13:0] in ;
wire [31:0] out ;

sign_extention_14_32 se1(

			.in(in) ,
			.out(out) 

			) ;

initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end

initial begin

in = 14'b 00_1111_1111_0000 ; #5
in = 14'b 10_1111_1111_0000 ; #5
$finish;

end


endmodule */

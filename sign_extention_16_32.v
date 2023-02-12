module sign_extention_16_32 (

				input [15:0] in ,

				output [31:0] out

				) ;

assign out = {{16{in[15]}},in[15:0]} ;


endmodule

////test_bench

/*module tb;

reg [15:0] in ;
wire [31:0] out ;

sign_extention_16_32 se1(

			.in(in) ,
			.out(out) 

			) ;

initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end

initial begin

in = 16'b 0000_1111_1111_0000 ; #5
in = 16'b 1000_1111_1111_0000 ; #5
$finish;

end


endmodule */




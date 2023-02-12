module zero_extention_14_32 	(

				input [13:0] in ,

				output [31:0] out

				) ;

assign out = {{18{1'b0}},in} ;

endmodule


///test_bench

/*  

module tb;

reg [13:0] in ;
wire [31:0] out ;

zero_extention_14_32 ze1(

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

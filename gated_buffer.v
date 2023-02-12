module gated_buffer (

			input [31:0] in ,
			input en ,

			output [31:0] out

			) ;

assign out = en ? in : 32'bz ;

endmodule


//test_bench

/*

module tb;

reg [31:0] in;
reg en;

wire [31:0] out;

gated_buffer gb (
		
		.in(in) ,
		.en(en) ,
		.out(out)

		) ;

initial begin 

$shm_open("wave.shm");
$shm_probe("ACTMF");

end


initial begin

en=1;
in=10;#5
in=5;#5

en=0;
in=10;#5
in=5;#5

$finish;
end


endmodule

*/

module MAR_register (

			input             ld_mar 	,
			input      [31:0] mar_in 	,

			output reg [31:0] mar_out

			);

always@(*)
begin

if(ld_mar)
mar_out = mar_in ;

end

endmodule

//test_bench

/*

module tb ;

reg ld_mar ;
reg [31:0] mar_in ;

wire [31:0] mar_out ;

MAR_register MAR(

		.ld_mar(ld_mar) ,
		.mar_in(mar_in) ,
		.mar_out(mar_out)

		) ;


initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end


initial begin

ld_mar = 1 ;
mar_in = 10 ;#5
mar_in = 20 ;#5

ld_mar = 0 ;
mar_in = 10 ;#5
mar_in = 20 ;#5

$finish;

end


endmodule

*/

module MDR_register (

			input             ld_mdr 	,
			input      [31:0] mdr_in 	,

			output reg [31:0] mdr_out

			);

always@(*)
begin

if(ld_mdr)
mdr_out = mdr_in ;

end

endmodule

//test_bench

/*

module tb ;

reg ld_mdr ;
reg [31:0] mdr_in ;

wire [31:0] mdr_out ;

MDR_register MDR (

		.ld_mdr(ld_mdr) ,
		.mdr_in(mdr_in) ,
		.mdr_out(mdr_out)

		) ;


initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end


initial begin

ld_mdr = 1 ;
mdr_in = 10 ;#5
mdr_in = 20 ;#5

ld_mdr = 0 ;
mdr_in = 10 ;#5
mdr_in = 20 ;#5

$finish;

end


endmodule

*/

module memory_block (

			input            wr_en 		,
			input            rd_en 		,
			input [7:0]      data_in 	,
			input [29:0]     address 	,

			output reg [7:0] data_out

			);

reg [7:0] mem [0 : (1 << 4) -1] 	;


// write_operation

always@(*)		
begin

if(wr_en)
mem[address] = data_in 		;

end

//read_operation

always@(*)		
begin

if(rd_en)
data_out = mem[address]		;

end



endmodule


//test_bench

/*
 
module tb ;

reg wr_en,rd_en;
reg [7:0] data_in ;
reg [31:0] address ;

wire [7:0] data_out ;

memory_block mb (

		.wr_en(wr_en) ,
		.rd_en(rd_en) ,
		.address(address) ,
		.data_in(data_in) ,
		.data_out(data_out)

		) ;


initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end


initial begin

wr_en = 0 ;
rd_en = 0 ;
address = 10 ;
data_in = 1 ; #5

wr_en = 1 ;
rd_en = 0 ;
address = 10 ;
data_in = 5 ; #5

wr_en = 1 ;
rd_en = 0 ;
address = 20 ;
data_in = 4 ; #5

wr_en = 0 ;
rd_en = 0 ;
address = 10 ;
data_in = 1 ; #5

wr_en = 0 ;
rd_en = 1 ;
address = 10 ;
data_in = 3 ; #5

wr_en = 0 ;
rd_en = 1 ;
address = 20 ;
data_in = 2 ; #5

wr_en = 1 ;
rd_en = 1 ;
address = 10 ;
data_in = 7 ; #5

wr_en = 0 ;
rd_en = 0 ;
address = 10 ;
data_in = 1 ; #5

$finish;

end


endmodule

*/


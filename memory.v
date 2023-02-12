module memory 	(

		input wr_en_B0 ,
		input wr_en_B1 ,
		input wr_en_B2 ,
		input wr_en_B3 ,

		input rd_en_B0 ,
		input rd_en_B1 ,
		input rd_en_B2 ,
		input rd_en_B3 ,

		input [29:0] address ,
		
		input [7:0] data_in_B0 ,
		input [7:0] data_in_B1 ,
		input [7:0] data_in_B2 ,
		input [7:0] data_in_B3 ,

		output [7:0] data_out_B0 ,
		output [7:0] data_out_B1 ,
		output [7:0] data_out_B2 ,
		output [7:0] data_out_B3 

		) ;


memory_block B0  	(

			.wr_en(wr_en_B0) 		,
			.rd_en(rd_en_B0)		,
			.data_in(data_in_B0)	 	,
			.address(address)		,
			.data_out(data_out_B0)	

			);

memory_block B1  	(

			.wr_en(wr_en_B1) 		,
			.rd_en(rd_en_B1)		,
			.data_in(data_in_B1)	 	,
			.address(address)		,
			.data_out(data_out_B1)	

			);


memory_block B2  	(

			.wr_en(wr_en_B2) 		,
			.rd_en(rd_en_B2)		,
			.data_in(data_in_B2)	 	,
			.address(address)		,
			.data_out(data_out_B2)	

			);



memory_block B3 	(

			.wr_en(wr_en_B3) 		,
			.rd_en(rd_en_B3)		,
			.data_in(data_in_B3)	 	,
			.address(address)		,
			.data_out(data_out_B3)	

			);


endmodule

module	 align_memory	 	(

				input 	[31:0] 	ls_in	,
				input 	[31:0] 	MAR 	,
				input 	[1:0] 	BC	,
				input 	[1:0] 	OPCODE 	,
				input 		CT	,

				output 	[31:0] MEM_OUT 

				);



wire 	[7:0] data_out_B0 	;
wire 	[7:0] data_out_B1 	;
wire 	[7:0] data_out_B2 	;
wire 	[7:0] data_out_B3 	;

wire 	[7:0] data_in_B0 	;
wire 	[7:0] data_in_B1 	;
wire 	[7:0] data_in_B2 	;
wire 	[7:0] data_in_B3 	;

wire	wr_en_B0 		;
wire	wr_en_B1 		;
wire	wr_en_B2 		;
wire	wr_en_B3 		;

wire	rd_en_B0 		;
wire	rd_en_B1 		;
wire	rd_en_B2 		;
wire	rd_en_B3 		;
	


assign MEM_OUT = {data_out_B0,data_out_B1,data_out_B2,data_out_B3} 	;



mem_controller mc	(

   			.MAR(MAR[1:0])		,	
			.MDR(ls_in)		,		
			.BC(BC)			,	
			.OPCODE(OPCODE)		,	 
			.CT(CT)			,	

			.data_in_B0(data_in_B0)	,	
			.data_in_B1(data_in_B1)	,	
 			.data_in_B2(data_in_B2)	,	
			.data_in_B3(data_in_B3) ,	

			.wr_en_B0(wr_en_B0)	,	
			.wr_en_B1(wr_en_B1)	, 	
			.wr_en_B2(wr_en_B2) 	,	
			.wr_en_B3(wr_en_B3)	,	

			.rd_en_B0(rd_en_B0)	,	
			.rd_en_B1(rd_en_B1)	,	
			.rd_en_B2(rd_en_B2)	,	
			.rd_en_B3(rd_en_B3)
					
			);


memory_block B0  	(

			.wr_en(wr_en_B0) 		,
			.rd_en(rd_en_B0)		,
			.data_in(data_in_B0)	 	,
			.address(MAR[31:2])		,
			.data_out(data_out_B0)	

			);

memory_block B1  	(

			.wr_en(wr_en_B1) 		,
			.rd_en(rd_en_B1)		,
			.data_in(data_in_B1)	 	,
			.address(MAR[31:2])		,
			.data_out(data_out_B1)	

			);


memory_block B2  	(

			.wr_en(wr_en_B2) 		,
			.rd_en(rd_en_B2)		,
			.data_in(data_in_B2)	 	,
			.address(MAR[31:2])		,
			.data_out(data_out_B2)	

			);



memory_block B3 	(

			.wr_en(wr_en_B3) 		,
			.rd_en(rd_en_B3)		,
			.data_in(data_in_B3)	 	,
			.address(MAR[31:2])		,
			.data_out(data_out_B3)	

			);



endmodule


//test_bench

/*
 
module tb ;

reg [31:0] MAR,ls_in ;
reg [1:0] BC , OPCODE ;
reg CT ;

wire [31:0] MEM_OUT ;


align_memory am 	(

			.MAR(MAR) ,
			.ls_in(ls_in) ,
			.BC(BC) ,
			.OPCODE(OPCODE) ,
			.CT(CT) ,
			.MEM_OUT(MEM_OUT) 

			) ;



initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end


initial begin

//store word instruction

ls_in = 32'h1234_5678 ;
MAR = 32'h0000_0000 ;
BC = 2'b01 ;
CT = 1 ;
OPCODE = 2'b00 ;#5

// store lower halfword instruction

ls_in = 32'h7190_ABCD ;
MAR = 32'h0000_0004 ;
BC = 2'b01 ;
CT = 1 ;
OPCODE = 2'b01 ;#5

//store  byte instruction

ls_in = 32'h1357_0861 ;
MAR = 32'h0000_0008;
BC = 2'b01 ;
CT = 1 ;
OPCODE = 2'b10 ;#5

//store  byte instruction

ls_in = 32'h0011_FDCD ;
MAR = 32'h0000_000A;
BC = 2'b01 ;
CT = 1 ;
OPCODE = 2'b10 ;#5

//store upper half_word instruction

ls_in = 32'hFFEE_CCBB ;
MAR = 32'h0000_000E;
BC = 2'b01 ;
CT = 1 ;
OPCODE = 2'b11 ;#5


// load word
ls_in = 32'h0123_FECD ;
MAR = 32'h0000_0000 ;
BC = 2'b01 ;
CT = 0 ;
OPCODE = 2'b00 ;#5

// load word

MAR = 32'h0000_0004 ;
BC = 2'b01 ;
CT = 0 ;
OPCODE = 2'b00 ;#5

// load word

MAR = 32'h0000_0008 ;
BC = 2'b01 ;
CT = 0 ;
OPCODE = 2'b00 ;#5

// load word

MAR = 32'h0000_000C ;
BC = 2'b01 ;
CT = 0 ;
OPCODE = 2'b00 ;#5


// no load or store instruction

MAR = 32'h0000_0000 ;
BC = 2'b00 ;
CT = 0 ;
OPCODE = 2'b00 ;#5

// no load or store instruction

MAR = 32'h0000_0004 ;
BC = 2'b10 ;
CT = 0 ;
OPCODE = 2'b00 ;#5

$finish ;

end


endmodule

*/

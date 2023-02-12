module 		mem_controller 		(

   					input [1:0]  MAR	,	// last 2 bits for memory_block selection
					input [31:0] MDR	,	// the data which is to store and load
					input [1:0]  BC		,	// bit class
					input [1:0]  OPCODE	,	// last 2 bits of opcode 
					input        CT		,	// class type

					output [7:0] data_in_B0	,	// 8 bits data for memory_block_B0
					output [7:0] data_in_B1	,	// 8 bits data for memory_block_B1
 					output [7:0] data_in_B2	,	// 8 bits data for memory_block_B2
					output [7:0] data_in_B3	,	// 8 bits data for memory_block_B3

					output reg   wr_en_B0	,	// write_enable pin for memory_block_B0
					output reg   wr_en_B1	, 	// write_enable pin for memory_block_B1
					output reg   wr_en_B2	,	// write_enable pin for memory_block_B2
					output reg   wr_en_B3	,	// write_enable pin for memory_block_B3

					output reg   rd_en_B0	,	// read_enable pin for memory_block_B0
					output reg   rd_en_B1	,	// read_enable pin for memory_block_B1
					output reg   rd_en_B2	,	// read_enable pin for memory_block_B2
					output reg   rd_en_B3		// read_enable pin for memory_block_B3
			
			);


/*
reg 	[7:0] 	data_in_B0 	;
reg 	[7:0] 	data_in_B1 	;
reg 	[7:0] 	data_in_B2 	;
reg 	[7:0] 	data_in_B3 	;
*/



wire 	[7:0] 	wire_1 		;
wire 	[7:0] 	wire_2 		;
reg 		sel_16		; 
reg 		sel_17		;
reg		sel_18		;
reg 		sel_19		;
reg 		sel_20		;
reg 		sel_21 		;



mux_21_8   	mux_16_instance   	(

					.a(MDR[31:24])	,   
					.b(MDR[7:0])	,  	
					.sel(sel_16)	,  
					.out(wire_1)      	
				
					);


mux_21_8   	mux_17_instance   	(
				
					.a(wire_1)	,   
					.b(MDR[15:8])  ,  	
					.sel(sel_17)  ,  
					.out(data_in_B0)  

					);



mux_21_8   	mux_18_instance   	(
	
					.a(MDR[23:16]),   		
					.b(MDR[7:0])   ,  		
					.sel(sel_18)  ,  
					.out(data_in_B1)  

					);



mux_21_8   	mux_19_instance   	(

					.a(MDR[15:8]) ,   
					.b(MDR[7:0])   ,  
					.sel(sel_18)  ,  
					.out(wire_2)      

					);



mux_21_8   	mux_20_instance   	(

					.a(wire_2)    ,   
					.b(MDR[31:24]) ,  
					.sel(sel_20)  ,  
					.out(data_in_B2)  

					);



mux_21_8   	mux_21_instance   	(

					.a(MDR[23:16]),   
					.b(MDR[7:0])   ,  
					.sel(sel_21)  ,  
					.out(data_in_B3)  

					);




always@(*)

begin

if(BC == 2'b01)			// load or store instructions
begin

case(CT)

1'b0 : begin			// load operations

wr_en_B0 = 0;
wr_en_B1 = 0;
wr_en_B2 = 0;
wr_en_B3 = 0;

rd_en_B0 = 1;
rd_en_B1 = 1;
rd_en_B2 = 1;
rd_en_B3 = 1;

end

1'b1 : begin			// store operation

rd_en_B0 = 0;
rd_en_B1 = 0;
rd_en_B2 = 0;
rd_en_B3 = 0;

casex(OPCODE)

2'b00 : begin			// store_word operation

wr_en_B0 = 1;
wr_en_B1 = 1;
wr_en_B2 = 1;
wr_en_B3 = 1;

end

2'bX1 : begin			//store_halfword operation

case(MAR[1])

1'b0 : begin			// writing halfwors to memory_block B0 and B1

wr_en_B0 = 1;
wr_en_B1 = 1;
wr_en_B2 = 0;
wr_en_B3 = 0;

end

1'b1 : begin			// writing halfword to memory_block B2 and B3

wr_en_B0 = 0;
wr_en_B1 = 0;
wr_en_B2 = 1;
wr_en_B3 = 1;

end

endcase

end

2'b10 : begin			// store_byte operation

case(MAR)

2'b00 : begin			// writing byte to memory_block B0

wr_en_B0 = 1;
wr_en_B1 = 0;
wr_en_B2 = 0;
wr_en_B3 = 0;

end

2'b01 : begin			// writing byte to memory_block B1

wr_en_B0 = 0;
wr_en_B1 = 1;
wr_en_B2 = 0;
wr_en_B3 = 0;

end

2'b10 : begin			// writing byte to memory_block B2

wr_en_B0 = 0;
wr_en_B1 = 0;
wr_en_B2 = 1;
wr_en_B3 = 0;

end

2'b11 : begin			// writing byte to memory_block B3

wr_en_B0 = 0;
wr_en_B1 = 0;
wr_en_B2 = 0;
wr_en_B3 = 1;

end

endcase

end

endcase

end

endcase

end



else begin			//instruction is not load/store

wr_en_B0 = 0;
wr_en_B1 = 0;
wr_en_B2 = 0;
wr_en_B3 = 0;

rd_en_B0 = 0;
rd_en_B1 = 0;
rd_en_B2 = 0;
rd_en_B3 = 0;

end

end


// without mux

/*

always@(*)
begin

case(OPCODE)

2'b00 : begin			// word

data_in_B0 = MDR[31:24] ;
data_in_B1 = MDR[23:16] ;
data_in_B2 = MDR[15:8] ;
data_in_B3 = MDR[7:0] ;

end

2'b01 : begin			//lower halfword

data_in_B0 = MDR[15:8] ;
data_in_B1 = MDR[7:0] ;
data_in_B2 = MDR[15:8] ;
data_in_B3 = MDR[7:0] ;

end

2'b10 : begin			// byte

data_in_B0 = MDR[7:0] ;
data_in_B1 = MDR[7:0] ;
data_in_B2 = MDR[7:0] ;
data_in_B3 = MDR[7:0] ;

end

2'b11 : begin			// upper halfword

data_in_B0 = MDR[31:24] ;
data_in_B1 = MDR[23:16] ;
data_in_B2 = MDR[31:24] ;
data_in_B3 = MDR[23:16] ;

end

endcase

end

*/

//with mux
 

 
always@(*)
begin

case(OPCODE)

2'b00 : begin				//select the MDR data to store_word

sel_16 = 0;
sel_17 = 0;
sel_18 = 0;
sel_19 = 0;
sel_20 = 0;
sel_21 = 1;

end

2'b01 : begin				// select the MDR data to store lower_halfword

sel_16 = 1'bx;
sel_17 = 1;
sel_18 = 1;
sel_19 = 0;
sel_20 = 0;
sel_21 = 1;

end

2'b10 : begin				// select the MDR data to store byte

sel_16 = 1;
sel_17 = 0;
sel_18 = 1;
sel_19 = 1;
sel_20 = 0;
sel_21 = 1;

end

2'b11 : begin				// select the MDR data to store upper_halfword

sel_16 = 0;
sel_17 = 0;
sel_18 = 0;
sel_19 = 1'bx;
sel_20 = 1;
sel_21 = 0;

end

endcase

end




endmodule



//test_bench

/*
 
module tb ;

reg [31:0] MDR ;
reg [1:0] MAR , OPCODE ,BC ;
reg CT ;

wire [7:0] data_in_B0 ;
wire [7:0] data_in_B1 ;
wire [7:0] data_in_B2 ;
wire [7:0] data_in_B3 ;

wire wr_en_B0 ;
wire wr_en_B1 ;
wire wr_en_B2 ;
wire wr_en_B3 ;

wire rd_en_B0 ;
wire rd_en_B1 ;
wire rd_en_B2 ;
wire rd_en_B3 ;


mem_controller mc (

		.MDR(MDR) ,
		.MAR(MAR) ,
		.OPCODE(OPCODE) ,
		.BC(BC) ,
		.CT(CT) ,

		.data_in_B0(data_in_B0) ,
		.data_in_B1(data_in_B1) ,
		.data_in_B2(data_in_B2) ,
		.data_in_B3(data_in_B3) ,

		.wr_en_B0(wr_en_B0) ,
		.wr_en_B1(wr_en_B1) ,
		.wr_en_B2(wr_en_B2) ,
		.wr_en_B3(wr_en_B3) ,

		.rd_en_B0(wr_en_B0) ,
		.rd_en_B1(wr_en_B1) ,
		.rd_en_B2(wr_en_B2) ,
		.rd_en_B3(wr_en_B3) 

		) ;


initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF") ;

end

initial begin

//load instruction

MDR = 32'h 12345678 ;    
BC = 2'b01 ;
CT = 0 ;

// for word instruction

OPCODE = 2'b00 ; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5 

// for lower_halfword instruction

OPCODE = 2'b01; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5

// for byte instruction

OPCODE = 2'b10 ; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5 

// for upper_halfword instruction

OPCODE = 2'b11; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5



// store instruction


MDR = 32'h 12345678 ;    
BC = 2'b01 ;
CT = 1 ;

// for word instruction

OPCODE = 2'b00 ; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5 

// for lower_halfword instruction

OPCODE = 2'b01; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5

// for byte instruction

OPCODE = 2'b10 ; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5 

// for upper_halfword instruction

OPCODE = 2'b11; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5


// for non load store instruction


MDR = 32'h 12345678 ;    
BC = 2'b00 ;
CT = 0 ;

// for word instruction

OPCODE = 2'b00 ; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5 

// for lower_halfword instruction

OPCODE = 2'b01; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5

// for byte instruction

OPCODE = 2'b10 ; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5 

// for upper_halfword instruction

OPCODE = 2'b11; 
		
MAR = 2'b00 ;#5
		
MAR = 2'b01 ;#5		

MAR = 2'b10 ; #5 	

MAR = 2'b11 ;#5

$finish ;

end


endmodule

*/

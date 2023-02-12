module 		mar_logic 	(

				input [31:0] data_from_rs1 	,
				input [31:0] PC 		,
				input [31:0] data_from_rs2 	,
				input [13:0] immediate 		,
				input sel_pc 			,
				input sel_rs2 			,
				input sel_imm_1			,
				input sel_imm_2			,
				input sel_rs1 			,

				output [31:0] out

				) ;


wire 	[31:0] 		extended_imm 	;
wire 	[31:0] 		to_adder_a 	;
wire 	[31:0] 		to_adder_b 	;
wire 	[31:0] 		to_mux_10_0 	;
wire 	[31:0] 		to_mux_11_0 	;
wire 	[31:0] 		to_mux_12_0 	;



zero_extention_14_32 		zero_extention_14_mar_instance 		(

									.in(immediate) 		,
									.out(extended_imm)

									) ;



mux_21_32  			mux_8_instance 				(

									.a(data_from_rs1) 	,
									.b(PC) 			,
									.sel(sel_pc) 		,
									.out(to_adder_a)

									) ;


mux_21_32  			mux_9_instance 				(

									.a(data_from_rs1) 	,
									.b(data_from_rs2) 			,
									.sel(sel_rs2) 		,
									.out(to_mux_10_0)

									) ;


mux_21_32  			mux_10_instance 				(

									.a(to_mux_10_0) 	,
									.b(extended_imm) 	,
									.sel(sel_imm_1) 		,
									.out(to_adder_b)

									) ;



adder 				adder_instance 				(

									.a(to_adder_a) 		,
									.b(to_adder_b) 		,
									.out(to_mux_11_0) 
		
									) ;



mux_21_32 			mux_11_instance 			(

									.a(to_mux_11_0) 	,
									.b(extended_imm) 	,
									.sel(sel_imm_2) 		,
									.out(to_mux_12_0) 

									) ;


mux_21_32 			mux_12_instance 			(

									.a(to_mux_12_0) 	,
									.b(data_from_rs1) 	,
									.sel(sel_rs1) 		,
									.out(out) 

									) ;



endmodule


// test_bench

/*

module tb ;

reg [31:0] data_from_rs1,data_from_rs2,pc ;
reg [13:0] immediate ;
reg sel_pc,sel_rs2,sel_imm_1,sel_imm_2,sel_rs1;

wire [31:0] out ;


mar_logic 	mar_logic_inst (

				.data_from_rs1(data_from_rs1) ,
				.data_from_rs2(data_from_rs2) ,
				.PC(pc) ,
				.immediate(immediate) ,
				.sel_pc(sel_pc) ,
				.sel_rs2(sel_rs2) ,
				.sel_imm_1(sel_imm_1) ,
				.sel_imm_2(sel_imm_2) ,
				.sel_rs1(sel_rs1) ,
				.out(out) 

				) ;


initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF") ;

end


initial begin

// load register + register addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 0 ;
sel_rs2 = 1 ;
sel_imm_1 = 0 ;
sel_imm_2 = 0 ;
sel_rs1 = 0 ;#5
	
// load PC + register addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 1 ;
sel_rs2 = 1 ;
sel_imm_1 = 0 ;
sel_imm_2 = 0 ;
sel_rs1 = 0 ;#5

//load direct addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 0 ;
sel_rs2 = 0 ;
sel_imm_1 = 0 ;
sel_imm_2 = 1 ;
sel_rs1 = 0 ;#5

// load register + offset addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 0 ;
sel_rs2 = 0 ;
sel_imm_1 = 1 ;
sel_imm_2 = 0 ;
sel_rs1 = 0 ;#5

// load PC + offset addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 1 ;
sel_rs2 = 0 ;
sel_imm_1 = 1 ;
sel_imm_2 = 0 ;
sel_rs1 = 0 ;#5

// store register addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 0 ;
sel_rs2 = 1 ;
sel_imm_1 = 0 ;
sel_imm_2 = 0 ;
sel_rs1 = 1 ;#5
	
// load PC + register addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 1 ;
sel_rs2 = 0 ;
sel_imm_1 = 0 ;
sel_imm_2 = 0 ;
sel_rs1 = 0 ;#5

//load direct addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 0 ;
sel_rs2 = 0 ;
sel_imm_1 = 0 ;
sel_imm_2 = 1 ;
sel_rs1 = 0 ;#5

// load register + offset addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 0 ;
sel_rs2 = 0 ;
sel_imm_1 = 1 ;
sel_imm_2 = 0 ;
sel_rs1 = 0 ;#5

// load PC + offset addressing mode

data_from_rs1 = 10 ;
pc = 20 ;
data_from_rs2 = 30 ;
immediate = 40 ;
sel_pc = 1 ;
sel_rs2 = 0 ;
sel_imm_1 = 1 ;
sel_imm_2 = 0 ;
sel_rs1 = 0 ;#5


$finish ;  

end  

endmodule

*/

module load_immediate_logic 	(

				input [13:0] immediate 		,
				input sel_ex 			,
				input ld_imm_reg 		,

				output [31:0] load_imm_to_reg  

				) ;


wire 	[31:0] 		zero_extended_imm 	;
wire 	[31:0] 		sign_extended_imm 	;
wire 	[31:0] 		to_mux_14_0 		;
wire 	[31:0] 		to_mux_14_1 		;
wire 	[31:0] 		to_mux_15_0 		;
wire 	[31:0] 		to_mux_15_1 		;
wire 	[31:0] 		to_gated_buffer 	;



zero_extention_14_32 		zero_extention_14_instance 	(

								.in(immediate)			 ,
								.out(zero_extended_imm) 

								) ;




sign_extention_14_32 		sign_extention_14_instance	 (

								.in(immediate) 			,
								.out(sign_extended_imm) 

								) ;




mux_21_32 			mux_13_instance			(

								.a(sign_extended_imm) 		,
								.b(zero_extended_imm) 		,
								.sel(sel_ex) ,
								.out(to_gated_buffer)

								) ;




gated_buffer 			gated_buffer_imm_instance 	(

								.en(ld_imm_reg) 		,
								.in(to_gated_buffer) 		,
								.out(load_imm_to_reg)

								) ;



endmodule



//test_bench

/*

module tb ;

reg [13:0] immediate ;
reg sel_ex ;
reg ld_imm_reg ;

wire [31:0] load_imm_to_reg ;


load_immediate_logic load_immediate_logic_instance	(

							.immediate(immediate)  ,
							.sel_ex(sel_ex) ,
							.ld_imm_reg(ld_imm_reg) ,
							.load_imm_to_reg(load_imm_to_reg)

							) ;


initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end


initial begin

immediate = 14'b10_1100_1111_0000 ;

// immediate with sign_extention
 
sel_ex = 0;
ld_imm_reg = 1;#5


// immediate with zero_extention
 
sel_ex = 1;
ld_imm_reg = 1;#5

immediate = 14'b00_1100_1101_0000 ;

// immediate with sign_extention
 
sel_ex = 0;
ld_imm_reg = 1;#5


// immediate with zero_extention
 
sel_ex = 1;
sel_ld_imm = 1;
ld_imm_reg = 1;#5


// dont get output 
 
sel_ex = 0;
ld_imm_reg = 0;#5

// dont get output 
 
sel_ex = 0;
ld_imm_reg = 0;#5

$finish ;

end


endmodule

*/

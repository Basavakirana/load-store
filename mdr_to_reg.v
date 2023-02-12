module 		mdr_to_reg 	(

				input [31:0] MDR 		,
				input [1:0] MAR 		,
				input sel_ex 			,
				input sel_hw 			,
				input sel_w 			,
				input ld_mem_reg		,

				output [31:0] mdr_to_reg_out

				) ;



wire 	[7:0] 		to_extention_8 		;
wire 	[15:0] 		to_extention_16 	;
wire 	[31:0] 		to_mux_4_0 		;
wire 	[31:0] 		to_mux_4_1 		;
wire 	[31:0] 		to_mux_5_0 		;
wire 	[31:0] 		to_mux_5_1 		;
wire 	[31:0] 		to_mux_6_0 		;
wire 	[31:0] 		to_mux_6_1 		;
wire 	[31:0] 		to_mux_7_0 		;
wire 	[31:0] 		to_buffer 		;



mux_41_8 		mux_2_instance			(

							.a(MDR[31:24])			,
							.b(MDR[23:16]) 			,
							.c(MDR[15:8]) 			,
							.d(MDR[7:0]) 			,
							.sel(MAR)			,
							.out(to_extention_8)

							) ;



mux_21_16 		mux_3_instance 			(

							.a(MDR[31:16]) 			,
							.b(MDR[15:0]) 			,
							.sel(MAR[1]) 			,
							.out(to_extention_16)

							) ;



sign_extention_8_32 	sign_extention_8_mdr_instance	(

							.in(to_extention_8) 		,
							.out(to_mux_4_0)

							) ;



zero_extention_8_32 	zero_extention_8_mdr_instance 	(

							.in(to_extention_8) 		,
							.out(to_mux_4_1)

							) ;


sign_extention_16_32 	sign_extention_16_mdr_instance 	(

							.in(to_extention_16)		,
							.out(to_mux_5_0)

							) ;



zero_extention_16_32 	zero_extention_16_mdr_instance 	(

							.in(to_extention_16) 		,
							.out(to_mux_5_1)

							) ;



mux_21_32 		mux_4_instance 			(

							.a(to_mux_4_0) 			,
							.b(to_mux_4_1) 			,
							.sel(sel_ex) 			,
							.out(to_mux_6_0)

							) ;



mux_21_32 		mux_5_instance 			(

							.a(to_mux_5_0) 			,
							.b(to_mux_5_1) 			,
							.sel(sel_ex) 			,
							.out(to_mux_6_1)

							) ;



mux_21_32 		mux_6_instance 			(

							.a(to_mux_6_0) 			,
							.b(to_mux_6_1) 			,
							.sel(sel_hw) 			,
							.out(to_mux_7_0)

							) ;



mux_21_32 		mux_7_instance 			(

							.a(to_mux_7_0) 			,
							.b(MDR) 			,
							.sel(sel_w) 			,
							.out(to_buffer)

							) ;



gated_buffer 		gated_buffer_mdr_instance 	(

							.in(to_buffer) 			,
							.en(ld_mem_reg) 		,
							.out(mdr_to_reg_out)

							) ;



endmodule


//test_bench

/*

module tb ;

reg [31:0] MDR ;
reg [1:0] MAR ;
reg sel_ex ;
reg sel_hw ;
reg sel_w ;
reg ld_r ;

wire [31:0] mdr_to_reg_out ;


mdr_to_reg 	mtor	(

			.MDR(MDR) ,
			.MAR(MAR) ,
			.sel_ex(sel_ex) ,
			.sel_hw(sel_hw) ,
			.sel_w(sel_w) ,
			.ld_r(ld_r) ,

			.mdr_to_reg_out(mdr_to_reg_out)

			) ;

initial begin

$shm_open("wave.shm");
$shm_probe("ACTMF");

end


initial begin

MDR = 32'hF2C4B6A8 ;

MAR = 2'b00 ;  			//getting byte from [31:24] MDR with sign_extention
sel_ex = 0 ;
sel_hw = 0 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b00 ;  			//getting byte from [31:24] MDR with zero_extention
sel_ex = 1 ;
sel_hw = 0 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b01 ;  			//getting byte from [23:16] MDR with sign_extention
sel_ex = 0 ;
sel_hw = 0 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b01 ;  			//getting byte from [23:16] MDR with zero_extention
sel_ex = 1 ;
sel_hw = 0 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b10 ;  			//getting byte from [15:8] MDR with sign_extention
sel_ex = 0 ;
sel_hw = 0 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b10 ;  			//getting byte from [15:8] MDR with zero_extention
sel_ex = 1 ;
sel_hw = 0 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b11 ;  			//getting byte from [7:0] MDR with sign_extention
sel_ex = 0 ;
sel_hw = 0 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b11 ;  			//getting byte from [7:0] MDR with zero_extention
sel_ex = 1 ;
sel_hw = 0 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b00 ;  			//getting upper_halfword from MSB MDR with sign_extention
sel_ex = 0 ;
sel_hw = 1 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b00 ;  			//getting upper_halfword from MSB MDR with zero_extention
sel_ex = 1 ;
sel_hw = 1 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b10 ;  			//getting lower_halfword from LSB MDR with sign_extention
sel_ex = 0 ;
sel_hw = 1 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b10 ;  			//getting lower_hafword from LSB MDR with zero_extention
sel_ex = 1 ;
sel_hw = 1 ;
sel_w = 0;
ld_r = 1 ;#5

MAR = 2'b10 ;  			//getting word from LSB MDR with sign_extention
sel_ex = 0 ;
sel_hw = 0 ;
sel_w = 1;
ld_r = 1 ;#5

MAR = 2'b00 ;  			//getting high impedence
sel_ex = 1 ;
sel_hw = 0 ;
sel_w = 0;
ld_r = 0 ;#5

MAR = 2'b11 ;  			//getting high impedence
sel_ex = 1 ;
sel_hw = 1 ;
sel_w = 1;
ld_r = 0 ;#5

$finish;

end



endmodule

*/

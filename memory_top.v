module      memory_top      (
    
                                input   [31:0]  data_in     ,
                                input   [31:0]  MAR         ,
                                input   [1:0]   opcode      ,
                                input   [1:0]   BC          ,
                                input           CT          ,
                                
                                output  [31:0]  MEM_OUT
                            
                            );



wire [7:0] data_out_B0 ;
wire [7:0] data_out_B1 ;
wire [7:0] data_out_B2 ;
wire [7:0] data_out_B3 ;


assign MEM_OUT  = { data_out_B0, data_out_B1, data_out_B2, data_out_B3 } ;



memory_controller_B0      mem_con_B0_instance     (
                                                  
                                                    .BC(BC) ,
                                                    .CT(CT) ,
                                                    .opcode(opcode) ,
                                                    .MAR(MAR) ,
                                                    .data_in(data_in) ,
                                                    .data_out_B0(data_out_B0)

                                                   ) ;


memory_controller_B1      mem_con_B1_instance     (
                                                  
                                                    .BC(BC) ,
                                                    .CT(CT) ,
                                                    .opcode(opcode) ,
                                                    .MAR(MAR) ,
                                                    .data_in(data_in) ,
                                                    .data_out_B1(data_out_B1)

                                                  ) ;


memory_controller_B2      mem_con_B2_instance     (
                                                  
                                                    .BC(BC) ,
                                                    .CT(CT) ,
                                                    .opcode(opcode) ,
                                                    .MAR(MAR) ,
                                                    .data_in(data_in) ,
                                                    .data_out_B2(data_out_B2)

                                                  ) ;


memory_controller_B3      mem_con_B3_instance     (
                                                  
                                                    .BC(BC) ,
                                                    .CT(CT) ,
                                                    .opcode(opcode) ,
                                                    .MAR(MAR) ,
                                                    .data_in(data_in) ,
                                                    .data_out_B3(data_out_B3)

                                                  ) ;




endmodule

//testbench

/*

module tb ;

reg [31:0] data_in,MAR ;
reg [1:0] opcode,BC ;
reg CT;
wire [31:0] MEM_OUT ;


memory_top   mem_top_tb ( .data_in(data_in) , . MAR(MAR) , .BC(BC) , .CT(CT) , .opcode(opcode) , .MEM_OUT(MEM_OUT) ) ; 


initial begin 

    $shm_open("wave.shm");
    $shm_probe("ACTMF") ;
end


initial begin

    //wrire operation

    BC = 2'b01 ;
    CT = 1 ;

    data_in = 32'h1234_5678 ;
    MAR = 0 ;
    opcode = 2'b00; #10
    
    data_in = 32'hABCD_B1C6 ;
    MAR = 4 ;
    opcode = 2'b01; #10
    
    data_in = 32'h3783_A7D1 ;
    MAR = 9 ;
    opcode = 2'b10; #10
    
    data_in = 32'hF2E7_AC31 ;
    MAR = 10 ;
    opcode = 2'b11; #10
    
    data_in = 32'h31D2_EAC3 ;
    MAR = 12 ;
    opcode = 2'b00; #10
    
    data_in = 32'h7790_5345 ;
    MAR = 16 ;
    opcode = 2'b01; #10
    
    data_in = 32'h3768_0921 ;
    MAR = 19 ;
    opcode = 2'b10; #10
    
    data_in = 32'h2021_34AB ;
    MAR = 20 ;
    opcode = 2'b11; #10
    
    data_in = 32'hAC51_23BF ;
    MAR = 24 ;
    opcode = 2'b00; #10
    
    data_in = 32'hB239_1764 ;
    MAR = 28 ;
    opcode = 2'b01; #10
    
    data_in = 32'h2478_012B ;
    MAR = 31 ;
    opcode = 2'b10; #10
    
    data_in = 32'hA6C8_123D ;
    MAR = 32 ;
    opcode = 2'b11; #10
    
    data_in = 32'h7446_2E1C ;
    MAR = 36 ;
    opcode = 2'b00; #10
    
    data_in = 32'h7790_ABD1 ;
    MAR = 40 ;
    opcode = 2'b01; #10
    
    data_in = 32'h2367_0870 ;
    MAR = 42 ;
    opcode = 2'b10; #10
    
    data_in = 32'h2154_9732 ;
    MAR = 46 ;
    opcode = 2'b11; #10


    //read opeation

    BC = 2'b01 ;
    CT = 0 ;

    data_in = 32'h0 ;
    MAR = 0 ;
    opcode = 2'b00; #10
    
    data_in = 32'h0 ;
    MAR = 4 ;
    opcode = 2'b00; #10
    
    data_in = 32'h0 ;
    MAR = 8 ;
    opcode = 2'b0; #10
    
    data_in = 32'h0 ;
    MAR = 12 ;
    opcode = 2'b0; #10
    
    data_in = 32'h0 ;
    MAR = 16 ;
    opcode = 2'b00; #10
    
    data_in = 32'h0 ;
    MAR = 20 ;
    opcode = 2'b00; #10
    
    data_in = 32'h0 ;
    MAR = 24 ;
    opcode = 2'b0; #10
    
    data_in = 32'h0 ;
    MAR = 28 ;
    opcode = 2'b00; #10
    
    data_in = 32'h0 ;
    MAR = 32 ;
    opcode = 2'b0; #10
    
    data_in = 32'h0 ;
    MAR = 36 ;
    opcode = 2'b0; #10
    
    data_in = 32'h0 ;
    MAR = 40 ;
    opcode = 2'b00; #10
    
    data_in = 32'h0 ;
    MAR = 44 ;
    opcode = 2'b00; #10
    
    data_in = 32'h0 ;
    MAR = 48 ;
    opcode = 2'b0; #10
    
    data_in = 32'h0 ;
    MAR = 52 ;
    opcode = 2'b0; #10
    
    data_in = 32'h0 ;
    MAR = 56 ;
    opcode = 2'b00; #10
    
    data_in = 32'h0 ;
    MAR = 60 ;
    opcode = 2'b00; #10
    
    $finish ;

end


endmodule



*/



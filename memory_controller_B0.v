module       memory_controller_B0     (
    
                                            input       [1:0]       BC          ,
                                            input                   CT          ,
                                            input       [1:0]       opcode      ,
                                            input       [31:0]      MAR         ,
                                            input       [31:0]      data_in     ,
                                
                                            output reg  [7:0]       data_out_B0
                            
                                         );



reg     [7:0]   data_in_B0      ;
reg             wr_en_B0        ;
reg             rd_en_B0        ;

reg     [7:0]   mem0            ;
reg     [7:0]   mem1            ;
reg     [7:0]   mem2            ;
reg     [7:0]   mem3            ;
reg     [7:0]   mem4            ;
reg     [7:0]   mem5            ;
reg     [7:0]   mem6            ;
reg     [7:0]   mem7            ;
reg     [7:0]   mem8            ;
reg     [7:0]   mem9            ;
reg     [7:0]   mem10           ;
reg     [7:0]   mem11           ;
reg     [7:0]   mem12           ;
reg     [7:0]   mem13           ;
reg     [7:0]   mem14           ;
reg     [7:0]   mem15           ;

reg [15:0] all_wr_en;



//read_enable logic

always@(*)
begin

    if(BC == 2'b01)
    begin

        if(CT == 1'b0)
            rd_en_B0 = 1;
        else
            rd_en_B0 = 0 ;
    end

    else
        rd_en_B0 = 0 ;

end

//wrire_enable logic

always@(*)
begin

    if(BC == 2'b 01)
    begin

        if(CT == 1)
        begin

            case(opcode)

                2'b00 : wr_en_B0 = 1;
                2'b01 : wr_en_B0 = MAR[1] ? 0 : 1 ;
                2'b10 : wr_en_B0 = (MAR[1:0] == 2'b00)? 1 : 0 ;
                2'b11 : wr_en_B0 = MAR[1] ? 0 :1 ;

            endcase
        end

        else

            wr_en_B0 = 0 ;
    end

    else

        wr_en_B0 = 0 ;

end


//data_in for memory logic

always@(*)
begin

    case(opcode)

        2'b00 : data_in_B0 = data_in[31:24];
        2'b01 : data_in_B0 = data_in[15:8] ;
        2'b10 : data_in_B0 = data_in[7:0];
        2'b11 : data_in_B0 = data_in[31:24] ;

    endcase

end



//chosing one write_enable pin logic

always@(*)
begin 

    if(wr_en_B0)
    begin

        case(MAR[5:2])
            4'b0000 : all_wr_en = 16'b 0000_0000_0000_0001;
            4'b0001 : all_wr_en = 16'b 0000_0000_0000_0010;
            4'b0010 : all_wr_en = 16'b 0000_0000_0000_0100;
            4'b0011 : all_wr_en = 16'b 0000_0000_0000_1000;
            4'b0100 : all_wr_en = 16'b 0000_0000_0001_0000;
            4'b0101 : all_wr_en = 16'b 0000_0000_0010_0000;
            4'b0110 : all_wr_en = 16'b 0000_0000_0100_0000;
            4'b0111 : all_wr_en = 16'b 0000_0000_1000_0000;
            4'b1000 : all_wr_en = 16'b 0000_0001_0000_0000;
            4'b1001 : all_wr_en = 16'b 0000_0010_0000_0000;
            4'b1010 : all_wr_en = 16'b 0000_0100_0000_0000;
            4'b1011 : all_wr_en = 16'b 0000_1000_0000_0000;
            4'b1100 : all_wr_en = 16'b 0001_0000_0000_0000;
            4'b1101 : all_wr_en = 16'b 0010_0000_0000_0000;
            4'b1110 : all_wr_en = 16'b 0100_0000_0000_0000;
            4'b1111 : all_wr_en = 16'b 1000_0000_0000_0000;
            default : all_wr_en = 16'b 0000_0000_0000_0000;
        endcase
    end

    else
        all_wr_en = 16'b0000_0000_0000_0000;
end


//writing to memory logic

always@(*)
begin

    if(all_wr_en[0])
        mem0 = data_in_B0;

end


always@(*)
begin

    if(all_wr_en[1])
        mem1 = data_in_B0;

    
end


always@(*)
begin

    if(all_wr_en[2])
        mem2 = data_in_B0;
end


always@(*)
begin

    if(all_wr_en[3])
        mem3 = data_in_B0;
    
    
end


always@(*)
begin

    if(all_wr_en[4])
        mem4 = data_in_B0;
    
    
end


always@(*)
begin

    if(all_wr_en[5])
        mem5 = data_in_B0;
    
end


always@(*)
begin

    if(all_wr_en[6])
        mem6 = data_in_B0;
    
end


always@(*)
begin

    if(all_wr_en[7])
        mem7 = data_in_B0;
    
end


always@(*)
begin

    if(all_wr_en[8])
        mem8 = data_in_B0;
    
end


always@(*)
begin

    if(all_wr_en[9])
        mem9 = data_in_B0;
    
end


always@(*)
begin

    if(all_wr_en[10])
        mem10 = data_in_B0;

end


always@(*)
begin

    if(all_wr_en[11])
        mem11 = data_in_B0;

end

always@(*)
begin

    if(all_wr_en[12])
        mem12 = data_in_B0;
    
end

always@(*)
begin

    if(all_wr_en[13])
        mem13 = data_in_B0;
       
end


always@(*)
begin

    if(all_wr_en[14])
        mem14 = data_in_B0;
    
end

always@(*)
begin

    if(all_wr_en[15])
        mem15 = data_in_B0;
    
end


//read operation


always@(*)
begin

    if(rd_en_B0)
    begin

        case(MAR[5:2])

            4'b0000 : data_out_B0 = mem0    ;
            4'b0001 : data_out_B0 = mem1    ;            
            4'b0010 : data_out_B0 = mem2    ;
            4'b0011 : data_out_B0 = mem3    ;
            4'b0100 : data_out_B0 = mem4    ;
            4'b0101 : data_out_B0 = mem5    ;
            4'b0110 : data_out_B0 = mem6    ;
            4'b0111 : data_out_B0 = mem7    ;
            4'b1000 : data_out_B0 = mem8    ;
            4'b1001 : data_out_B0 = mem9    ;
            4'b1010 : data_out_B0 = mem10   ;
            4'b1011 : data_out_B0 = mem11   ;
            4'b1100 : data_out_B0 = mem12   ;
            4'b1101 : data_out_B0 = mem13   ;
            4'b1110 : data_out_B0 = mem14   ;
            4'b1111 : data_out_B0 = mem15   ;
            default : data_out_B0 = 32'd0   ;
        endcase
    end
end

  

endmodule


//test_bench

/*

module tb ;

reg [1:0] BC,opcode;
reg CT;
reg [31:0] MAR,data_in ;

wire [7:0] data_out_B0 ;


memory_controller_B0  mem_con_B0_tb ( 
    
                                    .data_in(data_in)           , 
                                    .MAR(MAR)                   , 
                                    .BC(BC)                     , 
                                    .CT(CT)                     , 
                                    .opcode(opcode)             , 
                                    .data_out_B0(data_out_B0) 
                                
                                );


initial begin
    $shm_open("wave.shm");
    $shm_probe("ACTMF");

end


initial begin

    //write operations

    BC = 2'b01;
    CT = 1'b1;

    MAR = 0;
    data_in=32'H12345678;
    opcode = 2'b00 ;#4
    
    MAR = 4;
    data_in=32'H4FE5_1CDA;
    opcode = 2'b01 ;#4
    
    MAR = 8;
    data_in=32'H23F1_DCF1;
    opcode = 2'b10 ;#4
    
    MAR = 12;
    data_in=32'H4F89_1CDA;
    opcode = 2'b11 ;#4
    
    MAR = 10;
    data_in=32'H246B_AB21;
    opcode = 2'b10 ;#4
    
    MAR = 11;
    data_in=32'H3456_ABCD;
    opcode = 2'b11 ;#4
    

    //read_operation

    BC = 2'b01;
    CT = 1'b0;

    MAR = 0;
    data_in=32'H0;
    opcode = 2'b00 ;#4
    
    MAR = 4;
    data_in=32'H0;
    opcode = 2'b00 ;#4

    
    MAR = 8;
    data_in=32'H0;
    opcode = 2'b10 ;#4
    
    MAR = 12;
    data_in=32'H0;
    opcode = 2'b11 ;#4

    $finish;

end


endmodule


*/

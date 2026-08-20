`timescale 1ns / 1ps




module Counter
#( 
        parameter N = 16
 )
    
 (
        input rst,
        input clk,
        input input_enb,
        input [N-1:0]total_input,
        output [N-1:0]count,
        output reg count_signal
              
        
 );
 
 
            wire [N-1:0]w5,w6;
            wire w4;
            
            
 
 
            D_Flipflop_Nbit #(.N(N)) DFF1(

                .d_in (w6), 
                .q    (w5),   
                .enb(input_enb),
                .clk(clk),
                .rst(rst)
            );
            
            
            RCA_Nbit #(.N(N)) RCA1 (

                .A   (w5), 
                .B   ({{N-1{1'b0}}, 1'b1}),  
                .Cin (1'b0),
                .S   (w6),         
                .C   (w4)
            );
            
            assign count = w5;          // there should be w6 = count but at clk 0, DFF1 is giving a ZERO output and RCA1 is giving 1 so it is 1  clk ahead which creates the problem 
            
            
            
            always@(posedge clk)
                begin
                       
                       if(count == total_input)
                       begin
                            count_signal <= 1'b1;
                       end
                       else 
                       begin
                           count_signal <= 1'b0; 
                       end
                       
                       
                end
 
        
        
        
        
    
         
endmodule

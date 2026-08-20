`timescale 1ns / 1ps


module Nbit_Accumulator
#(
    parameter N = 64
 )
 
 (
   input  [N-1:0]i_accu,
   input  clk,
   input  rst,
   input  enb,
   //input  [N-1:0]B_accu,
   // as accumulator takes only one input and adds it to the sum and not performs  A+B first
   output [N-1:0]Y_accu,
   output Cout
   
   
 );
 
 
        wire [N-1:0]w2;
        wire w4;
       // wire [N-1:0]w5;
        
        // w1 is for carrying A+B
        // w2 is for carrying the output of RCA2 to the D_flipflop
        // w3 is for the feedback of next state to the present state
        // w4 is for carrying the output carry of RCA1 to RCA2
        //w5 is for qbar as we cannot leave it unconnected
            
RCA_Nbit #(.N(N)) RCA1 (

                .A   (i_accu), 
                .B   (Y_accu),   
                .Cin (1'b0),
                .S   (w2),         
                .C   (Cout)
            );
            
            
D_Flipflop_Nbit #(.N(N)) DFF(

                .d_in (w2), 
                .q    (Y_accu), 
                .enb  (enb),  
                //.qbar (w5),
                .clk(clk),
                .rst(rst)
            );
            
            
       
endmodule

`timescale 1ps / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.06.2026 15:39:30
// Design Name: 
// Module Name: BCD_Adder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module BCD_Adder(
    
    input [3:0]A,
    input [3:0]B,              
    // input Cin1           (Already RCA me input carry define kr diya 0 tab alag se input cin ke liye no need)
    output [3:0]S,
    output Cout
    );
    
    wire [3:0]T, B_rca;  
    wire w1, w2, w3, Cout_temp;
    
     RCA_4bit RCA1(A,B,1'b0, T, Cout_temp);
     
     and a1(w1, T[3],T[2]);
     and a2(w2, T[3],T[1]);
     or o1(w3, w1, w2);
     
     assign B_rca[0]=0;
     assign B_rca[3]=0;
     assign B_rca[2]=w3;
     assign B_rca[1]=w3;
     
     RCA_4bit RCA2(T,B_rca,1'b0, S, Cout);
     
     
     
endmodule
 
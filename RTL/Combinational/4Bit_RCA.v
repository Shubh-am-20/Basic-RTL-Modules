`timescale 1ps / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.06.2026 09:53:53
// Design Name: 
// Module Name: 4Bit_RCA
// Project Name: -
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


module RCA_4bit(
input [3:0]A,
input[3:0]B,
input Cin,
output [3:0]S,
output C

    );
    wire w1, w2, w3;
    
    FA_behavioral FA1(A[0], B[0], Cin, S[0], w1);
    FA_behavioral FA2(A[1], B[1], w1, S[1], w2);
    FA_behavioral FA3(A[2], B[2], w2, S[2], w3);
    FA_behavioral FA4(A[3], B[3], w3, S[3], C);
    

endmodule

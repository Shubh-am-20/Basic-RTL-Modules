`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.06.2026 16:41:44
// Design Name: 
// Module Name: Half_Subtractor_behavioral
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


module Half_Subtractor_behavioral(input a, b, output reg D, B

    );
    
    always@(*)
    begin
        D=a^b;
        B=~a&b;
    end
endmodule

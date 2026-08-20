`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.06.2026 09:26:47
// Design Name: 
// Module Name: Full_Subtractor_Behavioral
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


module Full_Subtractor_Behavioral(
    input a, b, bin, output reg D, B

    );
    
    always@(*)
    begin
        D = a^b^bin;
        B = ~a&b|~a&bin|b&bin;
    end
endmodule

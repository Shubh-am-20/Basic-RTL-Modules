`timescale 1ps / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.06.2026 14:18:38
// Design Name: 
// Module Name: HA_behavioral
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


module HA_behavioral(input a,b, output reg sum, carry

    );
    always@(a,b)
    begin
        sum=a^b;
        carry=a&b;
    end
endmodule

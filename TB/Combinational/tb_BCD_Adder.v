`timescale 1ps / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.06.2026 18:59:41
// Design Name: 
// Module Name: tb_BCD_Adder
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

module tb_BCD_Adder;

    reg  [3:0] A_tb;
    reg  [3:0] B_tb;
    wire [3:0] S_tb;
    wire Cout_tb;

    BCD_Adder DUT(A_tb, B_tb, S_tb, Cout_tb);

    initial begin

        A_tb = 4'd3; B_tb = 4'd4; #1;   // 3+4=7
        A_tb = 4'd5; B_tb = 4'd4; #8;   // 5+4=9
        A_tb = 4'd6; B_tb = 4'd5; #16;   // 6+5=11
        A_tb = 4'd9; B_tb = 4'd9; #4;   // 9+9=18

        $finish;
    end

    initial begin
        $monitor("t=%0t A=%d B=%d S=%d Cout=%b",
                  $time, A_tb, B_tb, S_tb, Cout_tb);
    end

endmodule

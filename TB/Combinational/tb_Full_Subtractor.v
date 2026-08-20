`timescale 1ps / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.06.2026 09:33:04
// Design Name: 
// Module Name: tb_Full_Subtractor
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


module tb_Full_Subtractor(

    );
    
    reg a_tb, b_tb, bin_tb;
    wire D_tb, B_tb;
    
    Full_Subtractor_Behavioral dut(a_tb,b_tb,bin_tb,D_tb,B_tb);
    
    initial 
        begin
            {a_tb,b_tb,bin_tb}=0;
        end
        
    initial
        begin
            a_tb=1'b1;
            b_tb=1'b0;
            bin_tb=1'b1;
            
            #1;
            a_tb=1'b0;
            b_tb=1'b0;
            bin_tb=1'b1;
            
            #1;
            a_tb=1'b1;
            b_tb=1'b1;
            bin_tb=1'b1;
            
            #1;
            a_tb=1'b1;
            b_tb=1'b0;
            bin_tb=1'b0;
            
            #1;
            a_tb=1'b0;
            b_tb=1'b1;
            bin_tb=1'b0;
            
            
        end
endmodule

`timescale 1ps / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.06.2026 16:47:43
// Design Name: 
// Module Name: tb_Half Subtractor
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


module tb_Half_Subtractor(

    );
    
    reg a_tb, b_tb;
    wire D_tb, B_tb;
    
    Half_Subtractor_behavioral dut(a_tb, b_tb, D_tb, B_tb);
    
    initial
        begin
        {a_tb,b_tb}=0;
        end 
        
        initial
            begin
            a_tb=1'b1;
            b_tb=1'b0;
            
            #1;
            a_tb=1'b0;
            b_tb=1'b0;
            
            #1;
            a_tb=1'b1;
            b_tb=1'b1;
            
            #1;
            a_tb=1'b1;
            b_tb=1'b0;
            
            #1;
            a_tb=1'b0;
            b_tb=1'b0;
            
            
               
            end
endmodule

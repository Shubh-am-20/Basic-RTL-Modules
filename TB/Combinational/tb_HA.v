`timescale 1ps / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.06.2026 14:23:29
// Design Name: 
// Module Name: tb_HA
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


module tb_HA(
    );
    
    reg a_tb, b_tb;
    wire sum_tb,carry_tb;
    
    HA_behavioral dut(a_tb,b_tb,sum_tb,carry_tb);
    
    initial 
        begin 
        {a_tb,b_tb}=0;
        end
        
        initial 
        begin
            a_tb=0;
            b_tb=1;
            #1;
            $display("Sum is %d & Carry is %d", sum_tb,carry_tb);
            
           
            a_tb=1;
            b_tb=1;
            #1;
            $display("sum is %d & carry is %d", sum_tb,carry_tb);
            
            #1;
            end 
            
           
        
        
endmodule

`timescale 1ns / 1ps



module tb_FA(

    );
    
    reg a_tb, b_tb,cin_tb;
    wire S_tb, C_tb;
    
    FA_behavioral dut(a_tb,b_tb,cin_tb,S_tb,C_tb);
    
    initial
    begin
    {a_tb,b_tb,cin_tb}=0;
    end
    
    initial
    begin
    $monitor("a_tb = %d b_tb = %d cin_tb = %d",a_tb,b_tb,cin_tb);
    
     a_tb=1'b1;
     b_tb=1'b1;
     cin_tb=1'b1;
    
    #1
     a_tb=1'b0;
     b_tb=1'b1;
     cin_tb=1'b1;
    
    #1;
     a_tb=1'b1;
     b_tb=1'b0;
     cin_tb=1'b1;
    
    #1;
     a_tb=1'b1;
     b_tb=1'b1;
     cin_tb=1'b0;
    
    #1;
     a_tb=1'b1;
     b_tb=1'b0;
     cin_tb=1'b0;
    
     #1
     a_tb=1'b0;
     b_tb=1'b0;
     cin_tb=1'b1;
    
     #1
     a_tb=1'b0;
     b_tb=1'b1;
     cin_tb=1'b1;
     
     $finish;
     
     end

    endmodule

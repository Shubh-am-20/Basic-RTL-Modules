`timescale 1ns / 1ps
module tb_MULTIPLIER_Nbit;

    parameter N = 4;
    
    reg  [N-1:0]   A, B;
    wire            carry;
    wire [2*N-1:0] Y;
    
    MULTIPLIER_Nbit #(.N(N)) uut (
        .A(A), .B(B), .carry(carry), .Y(Y)
    );
    
    initial begin
        $monitor("A=%0d  B=%0d  Y=%0d", A, B, Y);
        
        A=0;  B=0;  #10;
        A=1;  B=1;  #10;
        A=2;  B=3;  #10;
        A=3;  B=3;  #10;
        A=4;  B=4;  #10;
        A=7;  B=5;  #10;
       // A=15; B=15; #10;
        
        $finish;
    end

endmodule
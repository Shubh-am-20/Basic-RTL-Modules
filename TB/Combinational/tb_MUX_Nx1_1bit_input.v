`timescale 1ns / 1ps

module tb_MUX_Nx1_1bit_input();
    
    parameter N = 16;
    
    reg [N-1:0]I_tb;
    reg [$clog2(N)-1:0]S_tb;
    wire Y_tb;
    
    integer i;
    
    MUX_1bit_input #(.N(N)) dut(.I(I_tb), .S(S_tb), .Y(Y_tb));
    
    initial
        begin
               I_tb = 'hA5A5;   // Example pattern

        for(i=0; i<N; i=i+1)
        begin
            S_tb = i;
            #10;
        end

        $finish;
        end
        
   initial
        
        begin
        $monitor("Time=%0t I=%b S=%b Y=%b",
                  $time, I_tb, S_tb, Y_tb);
        end
    
    
endmodule

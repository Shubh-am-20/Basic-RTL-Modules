`timescale 1ns/1ps

module D_Flipflop_Nbit
#(

parameter N =8

)
(
        input clk,
        input rst,
        input [N-1:0]d_in,
        output reg [N-1:0]q
        //output reg [N-1:0]qbar there is no need of qbar


);

    always@(posedge clk)
        begin
            if(rst)
            begin
                q<=0;
                //qbar<=1;
            end
            
            else
            begin
                q<=d_in;
                //qbar<=~d_in;
            end
            
        end

endmodule
`timescale 1ns / 1ps

module SR_Latch(
        input enb, rst, S, R, 
        output reg q, qbar
    );
    
    always@(enb)
    begin
        if(enb)
        begin
            if(rst)
                begin
                q = 1'b0;
                qbar = 1'b1;
                end   
               else if(S==0 && R==1)
               begin
                    q = 1'b0;
                    qbar = 1'b1;
               end 
               else if(S==1 && R==0)
               begin
                    q = 1'b1;
                    qbar = 1'b0;
               end 
               else if(S==0 && R==0)
               begin
                    q = q;
                    qbar = qbar;
               end 
               else if(S==1 && R==1)
               begin
                    q = 'bx;
                    qbar = 'bx;
               end 
            end      
    end
endmodule

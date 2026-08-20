`timescale 1ns / 1ps

module FA_behavioral(
input a_fa,b_fa, cin, 
output reg S,
output reg C
    
    );
    
    always@(*)
    begin
    S = a_fa^b_fa^cin;
    C = (a_fa&b_fa|b_fa&cin|cin&a_fa);
    end
endmodule

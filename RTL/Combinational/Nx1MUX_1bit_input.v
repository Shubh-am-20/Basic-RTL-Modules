`timescale 1ns / 1ps
module MUX_1bit_input
#(
     parameter N = 16
 )
 (
    input [N-1:0]I,
    input [$clog2(N)-1:0]S,
    output Y 
 );
 
 assign Y = I[S];
 
 
endmodule

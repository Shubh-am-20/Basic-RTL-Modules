`timescale 1ns / 1ps
module DEMUX_1xN_1bit_input
#(
     parameter N = 8
 )
 (
    input I,
    input [$clog2(N)-1:0]S,
    output reg [N-1:0]Y
 );
 
 integer k;
 
 always @(*)
  begin
     for (k = 0; k < N; k = k + 1)
      begin
         if (S == k)
         begin
             Y[k] = I;       // Match found: route the input
         end 
         else 
         begin
             Y[k] = 1'b0; // No match: force channel to 0
         end
     end
 end
 
endmodule

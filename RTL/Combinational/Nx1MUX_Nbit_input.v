`timescale 1ns / 1ps
module Nx1MUX_Nbit_input
#(
    parameter N = 16,   // number of inputs
    parameter M = 8     // bits per input
)
(
    input  [N*M-1:0]        I,  // ? flattened: 16 inputs × 8 bits = 128 bits total
    input  [$clog2(N)-1:0]  S,
    output [M-1:0]          Y
);

    assign Y = I[S*M +: M];  // slice M bits starting at index S*M

endmodule
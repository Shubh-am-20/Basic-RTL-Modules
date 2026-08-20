`timescale 1ns / 1ps
module MULTIPLIER_Nbit
#(
    parameter N = 16
)
(
    input  [N-1:0]   A,
    input  [N-1:0]   B,
    output            carry,
    output [2*N-1:0] Y
);

    wire [2*N-1:0] pp_shifted [N-1:0];   // shifted partial product
    wire [2*N-1:0] sum [N:0];           // to calculate the sum
    wire [N-1:0]c;                     // per-stage carry (intermediate)

    genvar k;
    generate
        for (k = 0; k < N; k = k + 1) begin : PP_GEN
            // in order to add using the rca we need to make its bits equal
            assign pp_shifted[k] = {{N{1'b0}}, (A & {N{B[k]}})} << k;
        end
    endgenerate

    assign sum[0] = {2*N{1'b0}};        // initializing the sum as all zero bits

    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) begin : RCA_STAGE
            RCA_Nbit #(.N(2*N)) RCA (
                .A   (sum[i]),           // previous accumulated sum
                .B   (pp_shifted[i]),    // current shifted partial product (previous sum + current shifted pp)
                .Cin (1'b0),
                .S   (sum[i+1]),         // result passed to next stage
                .C   (c[i])
            );
        end
    endgenerate

    assign Y     = sum[N];               // final multiplication result
    assign carry = c[N-1];              // carry out of last stage

endmodule
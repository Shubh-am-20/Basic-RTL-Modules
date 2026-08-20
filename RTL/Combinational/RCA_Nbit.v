`timescale 1ns / 1ps

module RCA_Nbit
#(
    parameter N = 8
)
(
    input  [N-1:0] A,
    input  [N-1:0] B,
    input   Cin,
    output [N-1:0] S,
    output  C
);

    wire [N:0] carry;

    assign carry[0] = Cin;
    assign C = carry[N];

    genvar i;

    generate
        for(i = 0; i < N; i = i + 1)
        begin : FA_STAGE

            FA_behavioral FA
            (
                .a_fa  (A[i]),
                .b_fa (B[i]),
                .cin (carry[i]),
                .S   (S[i]),
                .C   (carry[i+1])
            );

        end
    endgenerate

endmodule
module DEMUX_1XN_MBit_input
#(
    parameter N = 8,   // number of inputs
    parameter W = 4    // bits per input
)
(
    input  [W*N-1:0]        I,  // flattened: 32 bits total
    input  [$clog2(N)-1:0]  S,
    output reg [W-1:0]      Y
);

integer k;

always @(*) begin
    for (k = 0; k < N; k = k + 1) begin
        if (S == k)
            Y = I[(k+1)*W-1 -: W];  // slice W bits for channel k
    end
end

endmodule
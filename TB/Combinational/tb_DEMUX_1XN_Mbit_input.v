`timescale 1ns / 1ps

module tb_DEMUX_1XN_Mbit_input();

    parameter N         = 8;
    parameter W         = 4;
    parameter SEL_WIDTH = 3;  // log2(8) = 3

    reg  [W*N-1:0]       I;
    reg  [SEL_WIDTH-1:0] S;
    wire [W-1:0]         Y;

    DEMUX_1XN_MBit_input #(
        .N(N),
        .W(W)
    ) dut (
        .I(I),
        .S(S),
        .Y(Y)
    );

    initial begin
        $display("Time\t S\t I[S] (expected)\t Y (got)");
        $display("--------------------------------------------------");
        $monitor("%0dns\t %0d\t %h\t\t\t %h", $time, S, I[S*W +: W], Y);

        I = 0; S = 0; #10;

        I[0*W +: W] = 4'hA;
        I[1*W +: W] = 4'hB;
        I[2*W +: W] = 4'hC;
        I[3*W +: W] = 4'hD;
        I[4*W +: W] = 4'hE;
        I[5*W +: W] = 4'h5;
        I[6*W +: W] = 4'h6;
        I[7*W +: W] = 4'h7;

        S = 0; #10;
        S = 1; #10;
        S = 2; #10;
        S = 3; #10;
        S = 4; #10;
        S = 5; #10;
        S = 6; #10;
        S = 7; #10;

        $finish;
    end

endmodule

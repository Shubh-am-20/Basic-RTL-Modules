`timescale 1ns / 1ps
module tb_DEMUX_1xN_1bit_input();

    parameter N         = 8;
    parameter SEL_WIDTH = 3;  // ? hardcode: log2(8) = 3

    reg                   I;
    reg  [SEL_WIDTH-1:0]  S;  // ? use the parameter, NOT $clog2()
    wire [N-1:0]          Y;

    DEMUX_1xN_1bit_input #(
        .N(N)
    ) dut (
        .I(I),
        .S(S),
        .Y(Y)
    );

    initial begin
        $display("Time\t Select(S)\t Input(I)\t Output Bus (Y)");
        $display("-----------------------------------------------");
        $monitor("%0dns\t %d\t\t %b\t\t %b", $time, S, I, Y);

        I = 0; S = 0; #10;
        I = 1; S = 0; #10;  // Channel 0
        I = 1; S = 1; #10;  // Channel 1
        I = 1; S = 3; #10;  // Channel 3
        I = 1; S = 7; #10;  // Channel 7
        I = 0; S = 7; #10;
        I = 0; S = 2; #10;
        $finish;
    end

endmodule
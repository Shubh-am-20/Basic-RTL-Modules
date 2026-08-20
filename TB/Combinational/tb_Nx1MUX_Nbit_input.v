`timescale 1ns / 1ps

module tb_Nx1MUX_Nbit_input;

    parameter N = 16;
    parameter M = 8;

    reg  [N*M-1:0]       I;
    reg  [$clog2(N)-1:0] S;
    wire [M-1:0]         Y;

    // DUT Instantiation
    Nx1MUX_Nbit_input #(
        .N(N),
        .M(M)
    ) DUT (
        .I(I),
        .S(S),
        .Y(Y)
    );

    integer k;

    initial begin

        // Initialize input bus
        I = 0;

        // Assign unique values to each M-bit input
        for(k = 0; k < N; k = k + 1)
        begin
            I[k*M +: M] = k;
        end

//        $display("------------------------------------------------");
//        $display(" Time(ns) |  S  |     Y");
//        $display("------------------------------------------------");

        for(k = 0; k < N; k = k + 1)
        begin
            S = k;
            #10;
            $display(" %8t | %2d | 0x%0h", $time, S, Y);
        end

        $display("------------------------------------------------");
        $finish;

    end

endmodule
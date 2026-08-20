module tb_DEMUX_1xN_1bit_input_02();

    parameter N = 8;

    reg I;
    reg [$clog2(N)-1:0] S;   // 3-bit select
    wire [N-1:0] Y;

    DEMUX_1xN_1bit_input #(
        .N(N)
    ) dut (
        .I(I),
        .S(S),
        .Y(Y)
    );

    initial begin

        I = 0; S = 0; #10;

        I = 1; S = 0; #10;  // Y[0]
        I = 1; S = 1; #10;  // Y[1]
        I = 1; S = 3; #10;  // Y[3]
        I = 1; S = 7; #10;  // Y[7]

        I = 0; S = 7; #10;
        I = 0; S = 2; #10;

        $finish;
    end

endmodule
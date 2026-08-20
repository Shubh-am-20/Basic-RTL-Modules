`timescale 1ns / 1ps

module MULTIPLIER_using_opertor_tb ;

    parameter N = 16;

    reg  [N-1:0]   A_mac;
    reg  [N-1:0]   B_mac;
    reg            clk;
    reg            rst;
    reg            enb;
    wire [4*N-1:0] O_mac;

    // ---------------------------------------------------------
    // DUT instantiation
    // ---------------------------------------------------------
    MAC #(.N(N)) uut (
        .A_mac (A_mac),
        .B_mac (B_mac),
        .O_mac (O_mac),
        .clk   (clk),
        .rst   (rst),
        .enb   (enb)
    );

    // ---------------------------------------------------------
    // Clock: 10 ns period
    // ---------------------------------------------------------
    initial clk = 0;
    always #5 clk = ~clk;

    // ---------------------------------------------------------
    // Stimulus
    // ---------------------------------------------------------
    initial begin
        // Init
        rst   = 1;
        enb   = 0;
        A_mac = 0;
        B_mac = 0;

        // Hold reset for 2 clock cycles
        repeat (2) @(negedge clk);
        rst = 0;

        // Enable and start feeding data
        enb = 1;

        @(negedge clk); A_mac = 3;  B_mac = 4;   // expect product = 12
        @(negedge clk); A_mac = 5;  B_mac = 6;   // expect product = 30
        @(negedge clk); A_mac = 2;  B_mac = 10;  // expect product = 20
        @(negedge clk); A_mac = 1;  B_mac = 1;   // expect product = 1

        // Stop feeding new values but keep clocking so pipeline flushes
        @(negedge clk); enb = 0;

        // Let it run a few more cycles to observe final accumulated value
        repeat (5) @(negedge clk);

        $display("Final O_mac = %0d", O_mac);
        $finish;
    end

    // ---------------------------------------------------------
    // Debug monitor: watch internal DUT wires via hierarchical path
    // ---------------------------------------------------------
    initial begin
        $display(" time | rst enb | A_mac B_mac |  w4   w5  |   w2(product) |   O_mac");
        $monitor("%5t |  %b   %b  |  %0d    %0d   |  %0d   %0d  |     %0d       |   %0d",
                   $time, rst, enb, A_mac, B_mac,
                   uut.w4, uut.w5, uut.w2, O_mac);
    end

endmodule
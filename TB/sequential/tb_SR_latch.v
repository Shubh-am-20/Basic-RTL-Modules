`timescale 1ns / 1ps

module tb_SR_Latch();

    // Inputs
    reg enb;
    reg rst;
    reg S;
    reg R;

    // Outputs
    wire q;
    wire qbar;

    // Instantiate DUT
    SR_Latch DUT (
        .enb(enb),
        .rst(rst),
        .S(S),
        .R(R),
        .q(q),
        .qbar(qbar)
    );

    initial
    begin
        // Initialize
        enb = 0;
        rst = 0;
        S   = 0;
        R   = 0;

        // Enable latch
        #10 enb = 1;

        // Reset
        #10 rst = 1;
        #10 rst = 0;

        // Set condition (S=1, R=0)
        #10 S = 1; R = 0;

        // Reset condition (S=0, R=1)
        #10 S = 0; R = 1;

        // Hold condition (S=0, R=0)
        #10 S = 0; R = 0;

        // Invalid condition (S=1, R=1)
        #10 S = 1; R = 1;

        // Back to hold
        #10 S = 0; R = 0;

        // Disable latch
        #10 enb = 0;

        #20 $finish;
    end

endmodule
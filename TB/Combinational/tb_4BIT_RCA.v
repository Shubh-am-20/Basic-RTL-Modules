`timescale 1ps/1ps

module RCA_4bit_tb;

    reg  [3:0] A;
    reg  [3:0] B;
    reg        Cin;

    wire [3:0] S;
    wire       C;

  
    RCA_4bit DUT(A, B, Cin, S, C);

    initial begin
        $monitor("Time=%0t A=%b B=%b Cin=%b --> S=%b C=%b",
                  $time, A, B, Cin, S, C);

        A = 4'b0000; B = 4'b0000; Cin = 0; #1;
        A = 4'b0001; B = 4'b0001; Cin = 0; #1;
        A = 4'b0011; B = 4'b0101; Cin = 0; #1;
        A = 4'b0110; B = 4'b0011; Cin = 1; #1;
        A = 4'b1111; B = 4'b0001; Cin = 0; #1;
        A = 4'b1111; B = 4'b1111; Cin = 0; #1;
        A = 4'b1111; B = 4'b1111; Cin = 1; #1;
        A = 4'b1010; B = 4'b0101; Cin = 0; #1;

        $finish;
    end

endmodule
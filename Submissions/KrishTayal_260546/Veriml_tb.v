`timescale 1ns/1ps

module Veriml_tb;
    reg  signed [15:0] x1, x2;
    wire signed [15:0] y;

    // Instantiate the neuron (uses the W1, W2, B parameters set inside neuron.v)
    Veriml uut (
        .x1(x1),
        .x2(x2),
        .y(y)
    );

    initial begin
        $dumpfile("Veriml.vcd");
        $dumpvars(0, Veriml_tb);

        $display("   x1     |    x2     |  y (Q8.8) | y (decimal)");
        $display("------------------------------------------------");

        // Test 1: Positive, Positive (1.0, 1.0)
        x1 = 16'sd256;  x2 = 16'sd256;  #10;
        $display("%8.4f | %8.4f | %9d | %8.4f", $itor(x1)/256.0, $itor(x2)/256.0, y, $itor(y)/256.0);

        // Test 2: Negative, Positive (-1.0, 0.5)
        x1 = -16'sd256; x2 = 16'sd128;  #10;
        $display("%8.4f | %8.4f | %9d | %8.4f", $itor(x1)/256.0, $itor(x2)/256.0, y, $itor(y)/256.0);

        // Test 3: Positive, Negative (0.5, -1.5)
        x1 = 16'sd128;  x2 = -16'sd384; #10;
        $display("%8.4f | %8.4f | %9d | %8.4f", $itor(x1)/256.0, $itor(x2)/256.0, y, $itor(y)/256.0);

        // Test 4: Negative, Negative (-1.0, -1.0)
        x1 = -16'sd256; x2 = -16'sd256; #10;
        $display("%8.4f | %8.4f | %9d | %8.4f", $itor(x1)/256.0, $itor(x2)/256.0, y, $itor(y)/256.0);

        // Test 5: Zero, Zero (0.0, 0.0)
        x1 = 16'sd0;    x2 = 16'sd0;    #10;
        $display("%8.4f | %8.4f | %9d | %8.4f", $itor(x1)/256.0, $itor(x2)/256.0, y, $itor(y)/256.0);

        $finish;
    end
endmodule
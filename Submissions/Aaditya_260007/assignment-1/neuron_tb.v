`timescale 1ns/1ps

module neuron_tb;
    reg  signed [15:0] x1, x2;
    wire signed [15:0] y;

    neuron dut (
        .x1(x1),
        .x2(x2),
        .y(y)
    );

    initial begin
        $dumpfile("neuron.vcd");
        $dumpvars(0, neuron_tb);

        $display("-----+---------------+---------------+-------------");
        $display("Test |   x1 (real)   |   x2 (real)   |   y (real)  ");
        $display("-----+---------------+---------------+-------------");

        // Test 1: (0, 0)
        x1 = 16'sd0;    x2 = 16'sd0;
        #10;
        $display("  1  | %4d (%6.3f) | %4d (%6.3f) | %3d (%5.3f) ",
                 x1, $itor(x1)/256.0, x2, $itor(x2)/256.0, y, $itor(y)/256.0);

        // Test 2: (0, 1)
        x1 = 16'sd0;    x2 = 16'sd256;
        #10;
        $display("  2  | %4d (%6.3f) | %4d (%6.3f) | %3d (%5.3f) ",
                 x1, $itor(x1)/256.0, x2, $itor(x2)/256.0, y, $itor(y)/256.0);

        // Test 3: (-1, -1)
        x1 = -16'sd256; x2 = -16'sd256;
        #10;
        $display("  3  | %4d (%6.3f) | %4d (%6.3f) | %3d (%5.3f) ",
                 x1, $itor(x1)/256.0, x2, $itor(x2)/256.0, y, $itor(y)/256.0);

        // Test 4: (-1, 0)
        x1 = -16'sd256; x2 = 16'sd0;
        #10;
        $display("  4  | %4d (%6.3f) | %4d (%6.3f) | %3d (%5.3f) ",
                 x1, $itor(x1)/256.0, x2, $itor(x2)/256.0, y, $itor(y)/256.0);

        // Test 5: (0.5, 1)
        x1 = 16'sd128;  x2 = 16'sd256;
        #10;
        $display("  5  | %4d (%6.3f) | %4d (%6.3f) | %3d (%5.3f) ",
                 x1, $itor(x1)/256.0, x2, $itor(x2)/256.0, y, $itor(y)/256.0);

        $display("-----+---------------+---------------+-------------");
        $finish;
    end
endmodule
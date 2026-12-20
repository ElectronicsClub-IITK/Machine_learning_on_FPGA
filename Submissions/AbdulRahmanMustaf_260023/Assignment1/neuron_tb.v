`timescale 1ns / 1ps

module neuron_tb;

    reg  signed [15:0] x1, x2;
    wire signed [15:0] y;

    // Instantiate the neuron
    neuron uut (
        .x1(x1),
        .x2(x2),
        .y(y)
    );

    initial begin
        $display("=== Hardware Neuron Verification (Q8.8 Fixed-Point) ===");
        $display("Weights: W1=-8.2930 (-2123), W2=-8.2930 (-2123), B=+12.2461 (3135)");
        $display("---------------------------------------------------------");
        $display("Case |   x1 (real)   |   x2 (real)   | y (int) | y (real)");
        $display("---------------------------------------------------------");

        // Case 1: Both zero (positive output = bias)
        x1 = 16'sd0;     x2 = 16'sd0;     #10;
        $display("  1  | %10.4f    | %10.4f    | %7d | %8.4f", x1/256.0, x2/256.0, y, y/256.0);

        // Case 2: Both 1.0 (negative sum -> ReLU clamps to 0)
        x1 = 16'sd256;   x2 = 16'sd256;   #10;
        $display("  2  | %10.4f    | %10.4f    | %7d | %8.4f", x1/256.0, x2/256.0, y, y/256.0);

        // Case 3: x1 = 1.0, x2 = 0.0 (positive output)
        x1 = 16'sd256;   x2 = 16'sd0;     #10;
        $display("  3  | %10.4f    | %10.4f    | %7d | %8.4f", x1/256.0, x2/256.0, y, y/256.0);

        // Case 4: x1 = -0.5, x2 = 0.5 (mixed signs, positive output)
        x1 = -16'sd128;  x2 = 16'sd128;   #10;
        $display("  4  | %10.4f    | %10.4f    | %7d | %8.4f", x1/256.0, x2/256.0, y, y/256.0);

        // Case 5: x1 = 2.0, x2 = 1.0 (large negative sum -> ReLU clamps to 0)
        x1 = 16'sd512;   x2 = 16'sd256;   #10;
        $display("  5  | %10.4f    | %10.4f    | %7d | %8.4f", x1/256.0, x2/256.0, y, y/256.0);

        $display("---------------------------------------------------------");
        $finish;
    end

endmodule
// Testbench for Assignment 1b: Hardware Neuron

`timescale 1ns/1ps

module neuron_tb;

    reg  signed [7:0]  x1;
    reg  signed [7:0]  x2;
    wire signed [15:0] y;

    neuron dut (
        .x1(x1),
        .x2(x2),
        .y(y)
    );

    // Helper task to display one test
    task run_test;
        input signed [7:0] tx1;
        input signed [7:0] tx2;
        input signed [15:0] expected; // Q8.8
        input [128*8-1:0] label;
        begin
            x1 = tx1;
            x2 = tx2;
            #1; // allow combinational propagation
            $display("%0s", label);
            $display("  x1=%0d (Q4.4)  x2=%0d (Q4.4)", $signed(x1), $signed(x2));
            $display("  y (Q8.8 int) = %0d  expected = %0d", $signed(y), $signed(expected));
            $display("  y (real)     = %0f  expected = %0f", $itor(y)/256.0, $itor(expected)/256.0);
            if (y === expected)
                $display("  RESULT: PASS");
            else
                $display("  RESULT: FAIL");
            $display("");
        end
    endtask

    initial begin
        $display("=== Neuron Testbench (Q4.4 inputs/params, Q8.8 output, ReLU) ===");
        $display("Fixed params: w1=3.625 (58), w2=-2.25 (-36), b=-0.75 (-12)");
        $display("");

        // Test 1: (0,0) -> z=-0.75, y=0
        run_test(8'sd0,   8'sd0,   16'sd0,    "Test 1: x1=0, x2=0");

        // Test 2: (0,1) -> z=-3.0, y=0 (negative pre-activation -> ReLU clamps)
        run_test(8'sd0,   8'sd16,  16'sd0,    "Test 2: x1=0, x2=1");

        // Test 3: (1,0) -> z=2.875, y=2.875 (736/256)
        run_test(8'sd16,  8'sd0,   16'sd736,  "Test 3: x1=1, x2=0");

        // Test 4: (1,1) -> z=0.625, y=0.625 (160/256)
        run_test(8'sd16,  8'sd16,  16'sd160,  "Test 4: x1=1, x2=1");

        // Test 5: (2,1) -> z=4.25, y=4.25 (1088/256)  (positive larger)
        run_test(8'sd32,  8'sd16,  16'sd1088, "Test 5: x1=2, x2=1");

        // Test 6: (-1,2) -> z=-8.875, y=0 (negative inputs / negative pre-activation)
        run_test(-8'sd16, 8'sd32,  16'sd0,    "Test 6: x1=-1, x2=2");

        // Test 7: (1,-1) -> z=5.125, y=5.125 (1312/256) (mixed signs)
        run_test(8'sd16,  -8'sd16, 16'sd1312, "Test 7: x1=1, x2=-1");

        $display("=== End of tests ===");
        $finish;
    end

endmodule

`timescale 1ns/1ps

module neuron_tb;
    reg  signed [15:0] x1, x2;
    wire        [15:0] y;
    neuron dut (.x1(x1), .x2(x2), .y(y));

    task check(input signed [15:0] a, input signed [15:0] b, input [15:0] exp);
        begin
            x1 = a; x2 = b; #10;
            $display("x1=%6.3f x2=%6.3f y=%6.4f raw=%0d expected=%0d %s",
                     a/256.0, b/256.0, y/256.0, y, exp, (y === exp) ? "PASS" : "FAIL");
        end
    endtask

    initial begin
        check( 16'sd0,    16'sd0,    16'd236);   // XOR 0,0
        check( 16'sd0,    16'sd256,  16'd8);     // XOR 0,1
        check( 16'sd256,  16'sd0,    16'd8);     // XOR 1,0
        check( 16'sd256,  16'sd256,  16'd0);     // XOR 1,1
        check(-16'sd256,  16'sd0,    16'd256);   // negative input
        check( 16'sd128,  16'sd0,    16'd81);    // negative pre-activation
        check( 16'sd128, -16'sd128,  16'd236);   // mixed signs
        $finish;
    end
endmodule
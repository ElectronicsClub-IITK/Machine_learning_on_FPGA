`timescale 1ns/1ps
module tb_neuron1;
    reg  signed [15:0] x1, x2;
    wire signed [15:0] z, y;
    real TOL = 0.05;
    real yr, err;
    integer pass_count = 0, fail_count = 0;

    neuron1 dut (.x1(x1), .x2(x2), .z(z), .y(y));

    task check(input signed [15:0] a, input signed [15:0] b,
               input signed [15:0] exp_z, input signed [15:0] exp_y,
               input real ref);
        begin
            x1 = a; x2 = b;
            #10;
            yr  = y / 4096.0;
            err = yr - ref; if (err < 0) err = -err;
            if (z === exp_z && y === exp_y && err < TOL) begin
                pass_count = pass_count + 1;
                $display("PASS x1=%7.3f x2=%7.3f | z=%8.4f y_hw=%8.5f y_py(tanh)=%8.5f err=%7.5f",
                         a/4096.0, b/4096.0, z/4096.0, yr, ref, err);
            end else begin
                fail_count = fail_count + 1;
                $display("FAIL x1=%7.3f x2=%7.3f | got z=%0d y=%0d, expected z=%0d y=%0d, err=%7.5f",
                         a/4096.0, b/4096.0, z, y, exp_z, exp_y, err);
            end
        end
    endtask

    initial begin
        $dumpfile("tb_neuron1.vcd");
        $dumpvars(0, tb_neuron1);
        check(0, 0, -3795, -2921, -0.728981);
        check(0, 4096, -20313, -4096, -0.999902);
        check(4096, 0, 7342, 3733, 0.946018);
        check(4096, 4096, -9176, -3963, -0.977600);
        check(-4096, 2048, -23191, -4096, -0.999976);
        check(-6144, -4096, -3983, -3015, -0.749720);
        check(1229, -2867, 11108, 4096, 0.991221);
        check(8192, 8192, -14557, -4096, -0.998364);
        check(-8192, 6144, -32768, -4096, -1.000000);
        check(410, 410, -4334, -3191, -0.784868);
        $display("---- %0d passed, %0d failed ----", pass_count, fail_count);
        $finish;
    end
endmodule

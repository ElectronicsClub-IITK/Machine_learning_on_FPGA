`timescale 1ns/1ps

module tb_neuron_q8_8;
    reg  signed [15:0] x1;
    reg  signed [15:0] x2;
    wire signed [15:0] y;

    integer errors;

    neuron_q8_8 #(
        .W1(16'shED5C), // -18.6406
        .W2(16'shED59), // -18.6523
        .B (16'sh1BBF)  //  27.7461
    ) dut (
        .x1(x1),
        .x2(x2),
        .y (y)
    );

    task run_case;
        input integer id;
        input signed [15:0] in1;
        input signed [15:0] in2;
        input signed [15:0] exp_y;
        begin
            x1 = in1;
            x2 = in2;
            #10;
            if (y !== exp_y) begin
                $display("FAIL TC%0d | x1=%h x2=%h | y=%h (exp=%h)", id, x1, x2, y, exp_y);
                errors = errors + 1;
            end else begin
                $display("PASS TC%0d | x1=%h x2=%h | y=%h", id, x1, x2, y);
            end
        end
    endtask

    initial begin
        $dumpfile("neuron_q8_8.vcd");
        $dumpvars(0, tb_neuron_q8_8);

        errors = 0;
        run_case(1, 16'sh0080, 16'shFF80, 16'sh1BC0); // ( 0.50, -0.50) -> 27.7500
        run_case(2, 16'shFF00, 16'sh0080, 16'sh250F); // (-1.00,  0.50) -> 37.0586
        run_case(3, 16'sh0000, 16'sh0000, 16'sh1BBF); // ( 0.00,  0.00) -> 27.7461
        run_case(4, 16'shFF40, 16'shFF80, 16'sh330D); // (-0.75, -0.50) -> 51.0508
        run_case(5, 16'sh0100, 16'sh0040, 16'sh0471); // ( 1.00,  0.25) ->  4.4414
        run_case(6, 16'sh0200, 16'sh0200, 16'sh0000); // ( 2.00,  2.00) ->  0.0000 (ReLU)

        if (errors == 0)
            $display("ALL TEST CASES PASSED");
        else
            $display("FAILED WITH %0d ERROR(S)", errors);

        $finish;
    end
endmodule
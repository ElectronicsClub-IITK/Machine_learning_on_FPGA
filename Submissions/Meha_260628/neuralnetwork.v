`timescale 1ns/1ps

module neuron_q8_8 #(
    parameter signed [15:0] W1 = 16'shED5C, // -18.6406 (from Python W2[0,0])
    parameter signed [15:0] W2 = 16'shED59, // -18.6523 (from Python W2[1,0])
    parameter signed [15:0] B  = 16'sh1BBF  //  27.7461 (from Python b2[0,0])
)(
    input  wire signed [15:0] x1,
    input  wire signed [15:0] x2,
    output reg  signed [15:0] y
);
    wire signed [31:0] prod1 = x1 * W1;
    wire signed [31:0] prod2 = x2 * W2;
    wire signed [31:0] bias_q16_16 = {B, 8'b0};

    wire signed [33:0] acc = {{2{prod1[31]}}, prod1}
                           + {{2{prod2[31]}}, prod2}
                           + {{2{bias_q16_16[31]}}, bias_q16_16};

    wire signed [25:0] acc_shifted = acc >>> 8;
    reg  signed [15:0] z_sat;

    always @(*) begin
        if (acc_shifted > 26'sd32767)
            z_sat = 16'sh7FFF;
        else if (acc_shifted < -26'sd32768)
            z_sat = 16'sh8000;
        else
            z_sat = acc_shifted[15:0];

        y = (z_sat > 16'sd0) ? z_sat : 16'sd0; // ReLU
    end
endmodule
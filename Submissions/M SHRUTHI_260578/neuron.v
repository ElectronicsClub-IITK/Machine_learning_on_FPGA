
module neuron(
    input signed [15:0] x1,
    input signed [15:0] x2,
    output reg signed [15:0] y
);

   
    parameter signed [15:0] W1 = -17651;
    parameter signed [15:0] W2 = 16917;
    parameter signed [15:0] B  = -9249;

    
    wire signed [31:0] product1;
    wire signed [31:0] product2;

    assign product1 = x1 * W1;
    assign product2 = x2 * W2;

       wire signed [33:0] bias_value;

    assign bias_value = {{6{B[15]}}, B, 12'b0};

        wire signed [33:0] weighted_sum;

    assign weighted_sum =
        {{2{product1[31]}}, product1} +
        {{2{product2[31]}}, product2} +
        bias_value;

        always @(*) begin

        if (weighted_sum <= -34'sd67108864)
            y = 16'd0;

        else if (weighted_sum >= 34'sd67108864)
            y = 16'd4096;

        else
            y = 16'd2048 + (weighted_sum >>> 15);

    end

endmodule







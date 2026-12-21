// Assignment 1b: Hardware Neuron (forward pass only)
// Computes: y = ReLU(w1*x1 + w2*x2 + b)

module neuron (
    input  wire signed [7:0]  x1,   // Q4.4
    input  wire signed [7:0]  x2,   // Q4.4
    output wire signed [15:0] y     // Q8.8 (ReLU output, non-negative)
);

    // Fixed weights and bias (Q4.4)
    localparam signed [7:0] W1 = 8'sd58;   //  3.625
    localparam signed [7:0] W2 = -8'sd36;  // -2.25
    localparam signed [7:0] B  = -8'sd12;  // -0.75

    // Products: Q4.4 * Q4.4 = Q8.8 (16-bit)
    wire signed [15:0] p1;
    wire signed [15:0] p2;

    assign p1 = W1 * x1;
    assign p2 = W2 * x2;

    // Sum and bias alignment.
    // Bias is Q4.4; to add to Q8.8 products, shift left by 4 (multiply by 16).
    // Use 17-bit intermediates to safely hold addition carry.
    wire signed [16:0] sum_products;
    wire signed [16:0] b_ext;
    wire signed [16:0] z;

    assign sum_products = $signed({p1[15], p1}) + $signed({p2[15], p2});
    assign b_ext        = $signed({{5{B[7]}}, B, 4'b0000}); // sign-extend B then << 4
    assign z            = sum_products + b_ext;

    // ReLU activation: y = max(z, 0)
    // Output is 16-bit Q8.8. Saturate/trim from 17-bit z.
    assign y = (z[16] == 1'b0) ? z[15:0] : 16'sd0;

endmodule

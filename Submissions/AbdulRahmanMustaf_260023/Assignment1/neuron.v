/*
 * Module: neuron
 * Description: Forward pass of a 2-input, 1-output neuron: y = ReLU(w1*x1 + w2*x2 + b)
 *              Weights and bias taken from the output neuron (W2, b2) of XOR.py.
 *
 * Number Representation:
 *   Signed Q8.8 fixed-point (1 sign bit, 7 integer bits, 8 fractional bits; scale = 256).
 *   Range: [-128.0, +127.996], Resolution: 1/256 (~0.0039).
 *
 * Bit-Width Documentation:
 *   - Inputs  (x1, x2)        : 16-bit signed (Q8.8)
 *   - Weights (W1, W2)        : 16-bit signed (Q8.8)
 *   - Bias    (B)             : 16-bit signed (Q8.8), sign-extended & shifted left by 8 -> 32-bit (Q16.16)
 *   - Products (p1, p2)       : 32-bit signed (Q16.16) = 16-bit * 16-bit
 *   - Sum (sum = p1+p2+b_ext) : 34-bit signed (Q16.16 + 2 guard bits to prevent overflow)
 *   - ReLU output (relu_out)  : 34-bit signed (Q16.16)
 *   - Final output (y)        : 16-bit signed (Q8.8), sliced from relu_out[23:8]
 */

module neuron #(
    parameter signed [15:0] W1 = -16'sd2123,  // -8.2924 * 256 ≈ -2123 (-8.2930)
    parameter signed [15:0] W2 = -16'sd2123,  // -8.2944 * 256 ≈ -2123 (-8.2930)
    parameter signed [15:0] B  =  16'sd3135   //  12.245 * 256 ≈  3135 ( 12.2461)
)(
    input  signed [15:0] x1,  // Q8.8
    input  signed [15:0] x2,  // Q8.8
    output signed [15:0] y    // Q8.8
);

    // 1. Multiplications (16-bit * 16-bit = 32-bit Q16.16)
    wire signed [31:0] p1 = W1 * x1;
    wire signed [31:0] p2 = W2 * x2;

    // 2. Align bias from Q8.8 to Q16.16 (shift left by 8, sign-extended)
    wire signed [31:0] b_ext = {{8{B[15]}}, B, 8'b0};

    // 3. Accumulation with 2 guard bits (34-bit signed)
    wire signed [33:0] sum = p1 + p2 + b_ext;

    // 4. ReLU activation: max(0, sum)
    wire signed [33:0] relu_out = (sum < 0) ? 34'sd0 : sum;

    // 5. Scale back from Q16.16 to Q8.8 (take bits [23:8])
    assign y = relu_out[23:8];

endmodule
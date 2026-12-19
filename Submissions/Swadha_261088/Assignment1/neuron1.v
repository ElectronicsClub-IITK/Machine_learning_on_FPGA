`timescale 1ns/1ps

// Number format: signed fixed-point Q4.12, 16-bit two's complement.
//   value = integer / 4096, range -8.0 to +7.9998, step 1/4096.
//   Chosen because trained weights fit in +/-8 (max |w| = 4.2),
//   negatives need no extra hardware, and 1/4096 steps keep the
//   error against the float model small.
// Bit widths:
//   x1, x2, W1, W2, B : 16-bit signed Q4.12
//   p1, p2 (w*x)      : 32-bit signed Q8.24
//   bias_al, z_full   : 33-bit signed Q8.24 (1 guard bit for the sum)
//   z                 : 16-bit signed Q4.12 (truncated, saturated)
//   y                 : 16-bit signed Q4.12, range [-1, +1]
// Activation: tanh via PLAN piecewise-linear sigmoid,
//   tanh(z) = 2*sigmoid(2z) - 1, using only shifts and adds.

module neuron1 #(
    parameter signed [15:0] W1 =  16'sd11137,
    parameter signed [15:0] W2 = -16'sd16518,
    parameter signed [15:0] B  = -16'sd3795
)(
    input  signed [15:0] x1,
    input  signed [15:0] x2,
    output signed [15:0] z,   
    output signed [15:0] y    
);

    wire signed [31:0] p1 = W1 * x1;
    wire signed [31:0] p2 = W2 * x2;

    wire signed [32:0] bias_al = B <<< 12;
    wire signed [32:0] z_full  = p1 + p2 + bias_al;

   
    wire signed [32:0] z_sh = z_full >>> 12;
    assign z = (z_sh >  33'sd32767)  ? 16'sd32767 :
               (z_sh < -33'sd32768)  ? -16'sd32768 : z_sh[15:0];

   
    wire signed [16:0] zx = z;                    
    wire signed [16:0] za = zx[16] ? -zx : zx;    
    reg  signed [16:0] t;
    always @(*) begin
        if      (za >= 17'sd10240) t = 17'sd4096;              // >= 2.5
        else if (za >= 17'sd4864)  t = (za >>> 3) + 17'sd2816; // >= 1.1875
        else if (za >= 17'sd2048)  t = (za >>> 1) + 17'sd1024; // >= 0.5
        else                       t = za;
    end
    wire signed [15:0] t16 = t[15:0];
    assign y = zx[16] ? -t16 : t16;
endmodule
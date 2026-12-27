/* Output neuron from neural.py and xor_weights.txt
*
* 
*  bit widths
*  inputs (x1, x2), weights (w1, w2), bias (b), output (y)              16-bit signed Q8.8
*  intermediate products (p1 = w1*x1, p2 = w2*x2)                       32-bit signed Q16.16
*  pre-activation (z)                                                   34-bit signed Q18.16
*
*  Q8.8 [-128, 127.996] fits all weights and biases
*/

module neuron(
    input signed [15:0] x1,
    input signed [15:0] x2,
    

    output signed [15:0] y
);
    parameter signed [15:0] w1 = -16'sd2277;
    parameter signed [15:0] w2 = 16'sd2229;
    parameter signed [15:0] b = -16'sd1040;    
    
    wire signed [31:0] p1 = w1*x1;
    wire signed [31:0] p2 = w2*x2;
    wire signed [33:0] z = p1 + p2 + (b <<< 8);

    /* hard sigmoid activation
    *          { 0              x <= -2
    *   f(x) = { x/4 + 0.5      -2 < x < 2
    *          { 1              x >= 2
    *
    *   2 in Q18.16 is 2*2^16 = 131072 = 34'sd131072
    *  -2 in Q18.16 is -2*2^16 = -131072 = -34'sd131072
    *   
    *   wanna go back to Q8.8
    *
    *   0 in Q8.8 is 0 = 16'sd0
    *   1 in Q8.8 is 1*2^8 = 256 = 16'sd256
    *
    *   f(x)_real = x_real/4 + 0.5
    *
    *   f(x) is scaled up by 2^8 in Q8.8 and x_real is scaled by 2^16 in x
    *   f(x) = f(x)_real * 2^8, x = x_real * 2^16
    *   Substituting, f(x) = x/2^10 + 128
    *   f(x) = (x >>> 10) + 16'sd128
    */

    assign y = (z <= -34'sd131072) ? 16'sd0 : ((z >= 34'sd131072) ? 16'sd256 : (z >>> 10) + 16'sd128);


endmodule
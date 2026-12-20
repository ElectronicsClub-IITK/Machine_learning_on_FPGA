module Veriml #(
    parameter signed [15:0] w1=1610 ,
    parameter signed [15:0] w2=1608 ,
    parameter signed [15:0] b=-2326 
) (
    input  signed [15:0] x1,  
    input  signed [15:0] x2,  
    output reg signed [15:0] y
);
    wire signed [31:0] p1 = x1 *w1;
    wire signed [31:0] p2 = x2 * w2;
    wire signed [31:0] b_aligned = b<<8;
    wire signed [33:0] sum = p1 + p2 + b_aligned;
   always @(*)
        if (sum <= -34'sd131072)
            y = 16'sd0;
        else if (sum >= 34'sd131072)
            y = 16'sd256;
        else
            y = (sum >>> 10) + 16'sd128;
endmodule
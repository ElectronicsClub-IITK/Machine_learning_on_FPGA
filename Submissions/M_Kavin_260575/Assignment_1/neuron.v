
module neuron(
    input signed [15:0] x1,
    input signed [15:0] x2,
    output reg signed [15:0] y
);

parameter signed [15:0] W1 = 16'sd929;
parameter signed [15:0] W2 = 16'sd1907;
parameter signed [15:0] B = -16'sd198;

reg signed [31:0] p1;
reg signed [31:0] p2;
reg signed [31:0] sum;
reg signed [31:0] z;
reg signed [31:0] result;

always @(*) begin
    p1 = x1 * W1;
    p2 = x2 * W2;
    sum = p1 + p2 + (B <<< 8);

    if (sum < 0)
        z = -sum;
    else
        z = sum;

    if (z <= 65536)
        result = 128 + ((z * 59) >>> 16);
    else if (z <= 131072)
        result = 187 + (((z - 65536) * 38) >>> 16);
    else if (z <= 262144)
        result = 225 + (((z - 131072) * 13) >>> 16);
    else if (z <= 524288)
        result = 251 + (((z - 262144) * 1) >>> 16);
    else
        result = 255;

    if (sum < 0)
        y = 256 - result;
    else
        y = result;
end

endmodule

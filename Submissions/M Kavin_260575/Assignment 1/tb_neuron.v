
module tb_neuron;

reg signed [15:0] x1;
reg signed [15:0] x2;

wire signed [15:0] y;

neuron uut(
    .x1(x1),
    .x2(x2),
    .y(y)
);

initial begin

    $monitor("x1=%0d x2=%0d y=%0d", x1, x2, y);

    x1 = 0;   x2 = 0;
    #10;

    x1 = 0;   x2 = 256;
    #10;

    x1 = 256; x2 = 0;
    #10;

    x1 = 256; x2 = 256;
    #10;

    x1 = 128; x2 = 128;
    #10;

    $finish;

end

endmodule

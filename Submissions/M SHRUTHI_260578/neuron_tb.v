
module neuron_tb;

    reg signed [15:0] x1;
    reg signed [15:0] x2;

    wire signed [15:0] y;

    
    neuron uut(
        .x1(x1),
        .x2(x2),
        .y(y)
    );

    initial begin

        $display("X1       X2       Output");

                x1 = 4096;
        x2 = 0;
        #10;
        $display("%f  %f  %f",
                 $itor(x1)/4096.0,
                 $itor(x2)/4096.0,
                 $itor(y)/4096.0);
        x1 = 0;
        x2 = 4096;
        #10;
        $display("%f  %f  %f",
                 $itor(x1)/4096.0,
                 $itor(x2)/4096.0,
                 $itor(y)/4096.0);

               x1 = 4096;
        x2 = 4096;
        #10;
        $display("%f  %f  %f",
                 $itor(x1)/4096.0,
                 $itor(x2)/4096.0,
                 $itor(y)/4096.0);

       
        x1 = 2048;
        x2 = -4096;
        #10;
        $display("%f  %f  %f",
                 $itor(x1)/4096.0,
                 $itor(x2)/4096.0,
                 $itor(y)/4096.0);

       
        x1 = -4096;
        x2 = 2048;
        #10;
        $display("%f  %f  %f",
                 $itor(x1)/4096.0,
                 $itor(x2)/4096.0,
                 $itor(y)/4096.0);

       
        x1 = 8192;
        x2 = -2048;
        #10;
        $display("%f  %f  %f",
                 $itor(x1)/4096.0,
                 $itor(x2)/4096.0,
                 $itor(y)/4096.0);

       
        x1 = -4096;
        x2 = -4096;
        #10;
        $display("%f  %f  %f",
                 $itor(x1)/4096.0,
                 $itor(x2)/4096.0,
                 $itor(y)/4096.0);

        $finish;

    end

endmodule

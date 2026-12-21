`timescale 1ns/1ps
module reg8b_tb;
reg clk=0; //start at low
reg reset;
reg [7:0] dataaa;
wire [7:0] valcurr;

  reg8bit inst(clk, reset, dataaa, valcurr);
//positionial input

always #15 clk=~clk; //clock goes up-down (we call it toggle) in 15 ns
initial begin 
        $dumpfile("reg8.vcd"); // Name the waveform file.
  $dumpvars(0, reg8b_tb); // Record all testbench signals.
$monitor("Time=%0t, clk=%b, reset=%b, input=%0d, stored=%0d",
         $time, clk, reset, dataaa, valcurr);
    reset=1; dataaa=255; //maximum but reset pin is prioritized
    #30;

    reset = 0; dataaa = 255;
    #59.3432; // Store maximum value and waits 59.3432ns

    dataaa = 50;
    #32; // Store a new value

    dataaa = 0;
    #39.124; // Store zero

    reset = 1; dataaa = 100;
    #30; // Reset overrides input data

    $finish; // End simulation.
end // End stimulus.
endmodule // End testbench.
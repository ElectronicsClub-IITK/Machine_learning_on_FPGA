`timescale 1ns/1ps 
module fsm_mac_tb; 
reg clk=0; 
reg reset,start; // Controls.
reg [7:0] a,b; // Operands.
reg [15:0] c; // Addend.
wire [16:0] y; // Result.
wire done; // Completion flag.
fsm_mac dut(clk,reset,start,a,b,c,y,done); // Connect MAC.
always #5 clk=~clk; // Generate clock.
initial begin // Run stimulus once.
    $dumpfile("fsm_mac.vcd"); // Name the waveform file.
    $dumpvars(0, fsm_mac_tb); // Record all testbench signals.
    reset=1; start=0; a=0; b=0; c=0; #10; // Initialize.

    reset=0; a=3; b=4; c=5; start=1; #10; // Capture inputs.
    start=0; #20; // Multiply then add.


    if(y !== 17 || done !== 1) $display("FAIL"); // Check result.
    #10; // Return to idle.

    if(done !== 0) $display("FAIL"); // Check pulse.

    a=255; b=255; c=65535; start=1; #10; // Maximum case.
    start=0; #20; // Wait for result.


    if(y !== 130560 || done !== 1) $display("FAIL"); // Check full width.
    $finish; // End simulation.
end // End stimulus.
endmodule // End testbench.

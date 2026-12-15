`timescale 1ns/1ps // Time unit and precision.
module counter8_tb; // Testbench has no external ports.
reg clk=0; // Start clock low.
reg reset; // Reset input.

wire [7:0] q; // Stored value.
counter8 dut(clk,reset,q); // Connect module.
always #5 clk=~clk; // Toggle every 5 ns.
initial begin // Run stimulus once.
    $dumpfile("counter8.vcd"); // Name the waveform file.
    $dumpvars(0, counter8_tb); // Record all testbench signals.
    reset=1; #10; // Initialize.
    if(q !== 0) $display("FAIL"); // Check reset.
    reset=0; #10; // Count once.
    if(q !== 1) $display("FAIL"); // Check increment.
    #2540; // Count to 255.
    if(q !== 255) $display("FAIL"); // Check maximum.
    #10; // Wrap around.
    if(q !== 0) $display("FAIL"); // Check overflow.
    $finish; // End simulation.
end // End stimulus.
endmodule // End testbench.

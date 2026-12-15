`timescale 1ns/1ps // Time unit and precision.
module fsm_tb; 
reg clk=0; 
reg reset,start; // Control inputs.
wire [1:0] state; // Observe state.
fsm dut(clk,reset,start,state); // Connect FSM.
always #5 clk=~clk; // Generate clock.
initial begin // Run stimulus once.
    $dumpfile("fsm.vcd"); // Name the waveform file.
    $dumpvars(0, fsm_tb); // Record all testbench signals.
    reset=1; start=0; #10; // Initialize.
    reset=0; #10; // Wait without start.
    if(state !== 0) $display("FAIL"); // Check idle.
    start=1; #10; // Enter work.
    if(state !== 1) $display("FAIL"); // Check work.
    start=0; #10; // Enter done.
    if(state !== 2) $display("FAIL"); // Check done.
    reset=1; #10; // Reset during done.
    if(state !== 0) $display("FAIL"); // Check reset.
    $finish; // End simulation.
end 
endmodule 

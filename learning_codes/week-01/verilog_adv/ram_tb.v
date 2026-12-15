`timescale 1ns/1ps 
module ram_tb; 
reg clk=0; 
reg we; // Write enable.
reg [1:0] addr; 
reg [7:0] data_in; // to write data
wire [7:0] data_out; // Read data
ram dut(clk,we,addr,data_in,data_out); // dut is the instance name ("Design under test")
always #5 clk=~clk; // Generate clock.. here time for toggling is 5 ns (so 5ns ON then 5ns OFF)
initial begin // Run stimulus once.
    $dumpfile("ram.vcd"); // Name the waveform file.
    $dumpvars(0, ram_tb); // Record all testbench signals.
    
    we=1; addr=0; data_in=5; #10; // Write address 0
    we=1; addr=1; data_in=15; #10; // Write address 1.
    we=1; addr=2; data_in=25; #10; // Write address 2
    we=1; addr=3; data_in=35; #10; // Write address 3.
    we=0; addr=0; #10; // Read address 0.

    if(data_out !== 8'd5) $display("FAIL"); // Check data.
    we=0; addr=1; #10; // Read address 1.
    if(data_out !== 8'd15) $display("FAIL"); // Check data.
    we=0; addr=2; #10; // Read address 2.
    if(data_out !== 8'd25) $display("FAIL"); // Check data.
    we=0; addr=3; #10; // Read address 3.
    if(data_out !== 8'd35) $display("FAIL"); // Check data.
    $finish; // End simulation.
end
endmodule 

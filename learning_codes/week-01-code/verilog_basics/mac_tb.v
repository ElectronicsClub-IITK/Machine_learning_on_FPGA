`timescale 1ns/1ps

module mac_tb;

reg [7:0] a, b;  // Multiplication inputs
reg [15:0] c;    // Value to be added
wire [16:0] y;   // Final MAC result

mac inst(a, b, c, y); // Positional mapping

initial begin
    $dumpfile("mac.vcd");    // Create waveform file
    $dumpvars(0, mac_tb);   // Record all signals

    // Test 1: Normal operation
    a=3; b=4; c=5;
    #10;
    $display("(%d * %d) + %d = %d", a,b,c,y);

    // Test 2: Multiplication by zero
    a=0; b=5; c=7;
    #10;
    $display("(%d * %d) + %d = %d", a,b,c,y);

    // Test 3: Zero addend
    a=1; b=1; c=0;
    #10;
    $display("(%d * %d) + %d = %d", a,b,c,y);

    // Test 4: Maximum possible inputs
    a=255; b=255; c=65535;
    #10;
    $display("(%d * %d) + %d = %d", a,b,c,y);

    // Test 5: Another normal operation
    a=10; b=20; c=30;
    #10;
    $display("(%d * %d) + %d = %d", a,b,c,y);

    $finish;
end

endmodule
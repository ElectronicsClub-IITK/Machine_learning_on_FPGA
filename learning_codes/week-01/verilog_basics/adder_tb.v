`timescale 1ns/1ps 
//time unit for delays.. and precision upto which delays can be mentioned..
//example #3.9841 
module adder_tb;
reg [7:0] num1, num2;
//reg is a datatype (a variable that can hold a value)..
//not exactly hardware register
wire [8:0] fullsum;
//varnames can be different
//wire is the physical connection

adder inst1(.a(num1), .b(num2), .sum(fullsum));
//or we could use positional syntax(num1, num2, fullsum)

initial begin
  $dumpfile("adder.vcd"); // Name the waveform file.
    $dumpvars(0, adder_tb); // Record all testbench signals.
    num1=229; num2=67;
    #10;
  $display("num1 = %d, num2 = %d, sum = %d", num1, num2, fullsum);
    // Test case: Maximum inputs
    num1 = 255; num2 = -55;
    #10;
  $display("num1 = %d, num2 = %d, sum = %d", num1, num2, fullsum);
    $finish;
end
endmodule

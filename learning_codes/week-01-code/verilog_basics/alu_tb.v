`timescale 1 ns/1ps
module alu_tb;
 reg signed[7:0] val1,val2;
 reg signed[2:0] operator;
 wire signed [15:0] result;
alu inst (.a(val1), 
    .b(val2), .op(operator), 
    .res(result)); //creating instance
initial begin
    //initial begin executes only once at the start of simulation
    //always @(*) begin exectues continuouslyin a loop
    $dumpfile("alu.vcd"); // waveform file.
    $dumpvars(0, alu_tb); // Record all testbench signals.
    
    val1=12; val2=3; operator=0; 
    #10; // Add.
    $display("num1 = %d, num2 = %d, sum = %d", val1, val2, result);
    
    val1=12; val2=-3; operator=1; 
    #10; // subtract.
  $display("num1 = %d, num2 = %d, diff = %d", val1, val2, result);
 
 
  //if unsigned variables a,b and result then we would've got unsigned wraparound twice here! 
  //our output would be 65295.
// Step 1: −3 becomes 253 Since val2 is an 8-bit unsigned variable:
// val2=2^8-3=253
// So instead of calculating (12-(-3), ALU calculates:
// 12-253=-241
  
// Step 2: −241 becomes 65295
// Your result is a 16-bit unsigned variable. It cannot represent negative numbers, so it wraps around again.
// 2^{16}=65536

// 65536-241=65295


        val1=12; val2=3; operator=2; 
    #10; // multiply.
  $display("num1 = %d, num2 = %d, prod = %d", val1, val2, result);

        val1=12; val2=3; operator=3; 
    #10; // bitwise AND.
  $display("num1 = %b, num2 = %b, and = %b", val1, val2, result);

        val1=12; val2=3; operator=4; 
    #10; // bitwise OR.
  $display("num1 = %b, num2 = %b, or gives = %b", val1, val2, result);

        val1=12; val2=3; operator=5; 
    #10; // bitwise XOR.
  $display("num1 = %b, num2 = %b, xor value = %b", val1, val2, result);

    
end
endmodule


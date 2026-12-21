module mac(input [7:0] a,b, 
input [15:0] c, 
output [16:0] y); // Unsigned MAC.
assign y = a*b+c; // 17 bits preserve full product plus C.
endmodule // End module.
//our current MAC is combinational logic, just like your adder and ALU.
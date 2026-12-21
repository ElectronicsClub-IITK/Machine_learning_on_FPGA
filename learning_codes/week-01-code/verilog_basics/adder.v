module adder(
    input[7:0] a, 
    input[7:0] b, 
    output [8:0 ] sum);
    //using unsigned adder for simplicity
    //for signed we hv to declare signed input [7:0] a, b
assign sum = a+b;
//9-bit answer to avoid losing carry
//assign is always updated continuously
endmodule
module alu(
     input signed[7:0] a,
     input signed[7:0] b,
    input [2:0] op, //3-bit operation selection
     output reg signed [15:0] res //16 bit to store multiplication
    );

always @(*) begin
    case (op)
    0:res=a+b;
    1:res=a-b;
    2:res=a*b;
    3:res=a&b;
    4:res=a|b; //or
    5:res=a^b; //xor
    default res=16'b 0;
    endcase
end
endmodule

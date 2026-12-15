module reg8bit(
    input clk, reset, input [7:0] d,
    output reg [7:0] q
    );
//An 8-bit register consists of eight flip-flops, each storing one bit.

//d is the data to be stored and q is the "current" data
//clk : clock is a signal that periodically switches bw 0 and 1.
//Reset brings the register to a known initial state.

always @(posedge clk) begin
    //updates at rising edge
    if(reset) q<=0;
    //means When reset is high at a rising clock edge, 
    //then all 8 bits of the register become zero.
    else 
        q<=d;
        //copy the input d into the output register q 
        //at the rising edge.


    end
endmodule
module counter8(input clk, reset, output reg [7:0] q); // Clocked storage.
always @(posedge clk) begin // Update on rising edge.
    if(reset) q <= 0; // Synchronous reset.
    else q <= q + 1'b1; // Increment; wraps at 255.
end // End clocked block.
endmodule // End module.

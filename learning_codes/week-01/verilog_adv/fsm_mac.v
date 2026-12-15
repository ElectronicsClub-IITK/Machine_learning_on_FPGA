module fsm_mac(input clk,reset,start, 
            input [7:0] a,b, 
            input [15:0] c, 
            output reg [16:0] y, 
            output reg done); // Multi-cycle MAC.
reg [1:0] state; // Current state.
reg [7:0] saved_a,saved_b; // Saved operands.
reg [15:0] saved_c, product; // Saved addend and product.
always @(posedge clk) begin // Clocked controller.
    if(reset) begin 
        //for reset pin=1, we Initialize registers.
        //At every rising clock edge, the module first checks reset. 
        //If reset is high, every internal register and output is cleared.
        //This ensures that the hardware starts from a known condition (i.e., the FSM is in state 0)
        state <= 0;                 // Idle.
        y <= 0;                     // Clear output
        done <= 0;                  // Clear completion flag
        saved_a <= 0; saved_b <= 0; // Clear operands.
        saved_c <= 0; product <= 0; // Clear intermediate
         end 
    else begin 
        //If reset is not active, the FSM performs its normal operations.
        done <= 0; // Default: no completion pulse.
        case(state)
            0: if(start) begin
                //When start is detected at a rising clk edge, 
                //it copies all three inputs into internal registers and changes the state to 1.

                saved_a <= a; saved_b <= b; saved_c <= c;
                state <= 1; 
                end 
         //now, at the next rising edge, state becomes 1.. so the saved inputs are multiplied.

            1: begin 
                product <= saved_a*saved_b; // Save product.
                state <= 2; // Go to add.
                end // End multiply.

            2: begin // Add state.
                y <= product+saved_c; // Store full result.
                done <= 1; // Signal completion for one cycle.
                state <= 0; // Return to idle.
                end // End add.

            default: state <= 0; // Recover invalid state.
        endcase // End selection.
    end 
end 
endmodule 

//more stuff:
//done <= 0 matlab? 
//Because we want done to become high for only one clock cycle... whenever a calculation finishes.
//This is called a pulse
module fsm(input clk, reset, 
start, output reg [1:0] state); // Three-state controller.
parameter IDLE=0, WORK=1, DONE=2; // Name of states.
always @(posedge clk) begin 
    if(reset) state <= IDLE; // Initialize.
    else 
    begin // Normal operation.
        case(state) // Examining current state.
            IDLE: if(start) state <= WORK; // Wait for start.
            WORK: state <= DONE; // Complete work.
            DONE: state <= IDLE; // Return to idle.
            default: state <= IDLE; // Recover invalid state.
        endcase 
    end 
end 
endmodule 

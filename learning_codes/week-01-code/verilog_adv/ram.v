module ram(input clk,we, 
            input [1:0] addr, 
            input [7:0] data_in, 
            output [7:0] data_out); 

//remember 8-bit register? It could store only one 8-bit number. 
//but this RAM can store four different 8-bit numbers, 
//and we can choose which number to read..
reg [7:0] mem [0:3]; // this is an Array of four 8-bit words

//we can access individual memory locations:
// mem[0] // First 8-bit word
// mem[1] // Second 8-bit word
// mem[2] // Third 8-bit word
// mem[3] // Fourth 8-bit word

always @(posedge clk) begin 
    if(we) mem[addr] <= data_in; // Write only when enabled.
end 
assign data_out = mem[addr]; // It continuously connects the selected memory location to the output.. not waiting for clock edge
endmodule 

//extra notes:
////WE stands for Write Enable. It controls whether you are allowed to modify the memory.
//if we = 0? then Nothing gets written. All previously stored values are retained.

//ADDR stands for address. It tells the RAM which memory location we want to access.
//Since we have 4 memory locations, we need two bits to select them.(00,01,10,11)
module neuron (
    input  signed [15:0] x1,   
    /* Q8.8, it a representation which used the highest 8 bits for the decimal representation 
    and the lowest 8 bits for the fractional representation*/
    input  signed [15:0] x2,   // Q8.8
    output        [15:0] y     // Q8.8, sigmoid approximation (0..256)
);
    parameter signed [15:0] W1 = -16'sd1669;  // -6.5214 is the final weight a particular neuron in the hidden layer these are the closest approximations
    parameter signed [15:0] W2 = -16'sd1683;  // -6.5728 is the second weight since we have two inputs
    parameter signed [15:0] B  =  16'sd645;   //  2.5199 is the bias for that neuron

    wire signed [31:0] p1  = W1 * x1;                    
    // Q16.16, as multiplication of 2 8 bit numbers can go to 16 bits
    wire signed [31:0] p2  = W2 * x2;                    // Q16.16
    wire signed [33:0] acc = p1 + p2 + ($signed(B) <<< 8); 
    // acc uses 34 bits since we are adding the bias to the weighted sum and the 2 extra bits are guard rails to stop overflow(in case)
    wire signed [33:0] sc  = (acc + 34'sd128) >>> 8;     // back to Q8.8, rounded
    wire signed [15:0] z   = sc[15:0];
    wire        neg = z[15]; // just checking the highest bit to see if the num is -ve or not (1 for negative and 0 for positive in signed values)
    wire [15:0] ax  = neg ? (~z + 16'd1) : z;            // |z|
    reg  [15:0] pos;

    always @(*) begin
        //since I used sigmoid, the hardware needs some way to approximate the sigmoid, which is what resulted in the hieroglyphics down below
        if      (ax >= 16'd1280) pos = 16'd256;              // |z| >= 5 , since the normal sigmoid "almost" saturates to 1 at values greater than 5, we just assign the value 1, the others use an estimated slope and some adjustments
        else if (ax >= 16'd608)  pos = (ax >> 5) + 16'd216;  // 2.375 to 5
        else if (ax >= 16'd256)  pos = (ax >> 3) + 16'd160;  // 1 to 2.375
        else                     pos = (ax >> 2) + 16'd128;  // 0 to 1
    end

    assign y = neg ? (16'd256 - pos) : pos;
endmodule

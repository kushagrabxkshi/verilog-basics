module full_subtractor (
    input  wire a,       // Minuend
    input  wire b,       // Subtrahend
    input  wire bin,     // Borrow-in from previous stage
    output wire diff,
    output wire bout
);
    assign diff = a ^ b ^ bin;                        // Difference
    assign bout = (~a & bin) | (~a & b) | (b & bin); // Borrow-out
endmodule
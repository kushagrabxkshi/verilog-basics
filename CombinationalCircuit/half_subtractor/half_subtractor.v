module half_subtractor (
    input  wire a,       // Minuend
    input  wire b,       // Subtrahend
    output wire diff,
    output wire borrow
);
    assign diff   = a ^ b;    // XOR for Difference
    assign borrow = (~a) & b; // Borrow = A'B (borrow occurs only when A=0, B=1)
endmodule
module demux1to4 (
    input  wire d,        // Single data input
    input  wire s0, s1,   // Select lines
    output wire y0, y1, y2, y3  // 4 Outputs
);
    // Boolean: Y = D · S1' · S0' (etc.)
    assign y0 = d & ~s1 & ~s0;  // S1S0 = 00 → Y0
    assign y1 = d & ~s1 &  s0;  // S1S0 = 01 → Y1
    assign y2 = d &  s1 & ~s0;  // S1S0 = 10 → Y2
    assign y3 = d &  s1 &  s0;  // S1S0 = 11 → Y3
endmodule
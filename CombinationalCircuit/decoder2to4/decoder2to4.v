module decoder2to4 (
    input  wire a, b,     // 2-bit binary input
    input  wire en,       // Enable (active HIGH)
    output wire y0, y1, y2, y3  // 4 outputs
);
    // Only one output goes HIGH for each input combo (when enabled)
    assign y0 = en & ~a & ~b;  // AB = 00 → Y0
    assign y1 = en & ~a &  b;  // AB = 01 → Y1
    assign y2 = en &  a & ~b;  // AB = 10 → Y2
    assign y3 = en &  a &  b;  // AB = 11 → Y3
endmodule
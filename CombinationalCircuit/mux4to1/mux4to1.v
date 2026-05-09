module mux4to1 (
    input  wire i0, i1, i2, i3,  // 4 Data inputs
    input  wire s0, s1,           // Select lines
    output wire y                 // Output
);
    // Boolean: Y = S1'S0'·I0 + S1'S0·I1 + S1S0'·I2 + S1S0·I3
    assign y = (~s1 & ~s0 & i0) |
               (~s1 &  s0 & i1) |
               ( s1 & ~s0 & i2) |
               ( s1 &  s0 & i3);
endmodule
module encoder4to2 (
    input  wire i0, i1, i2, i3,  // 4 inputs (only one HIGH at a time)
    output wire y0, y1            // 2-bit encoded output
);
    // Boolean expressions derived from truth table
    assign y0 = i1 | i3;   // LSB: high when I1 or I3 is active
    assign y1 = i2 | i3;   // MSB: high when I2 or I3 is active
endmodule
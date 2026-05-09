module sr_ff(
    input clk, rst, s, r,
    output reg q
);
    always @(posedge clk)
        if (rst) q <= 0;
        else case({s,r})
            2'b01: q <= 0;
            2'b10: q <= 1;
            2'b11: q <= 1'bx; // invalid state
            default: q <= q;
        endcase
endmodule